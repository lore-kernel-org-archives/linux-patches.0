Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869229;
	b=m8T7eMTsjtboPn6N6yrikwD+zEz78tZXdHPA2Rk7P3YUurcLERuLCjK8xRS3LSvPsRr6
	 BKNfVAjIQ1RzsYAW6qV9FLVMxsemrKCqttOGGb87o+7WJWdpqhVPtEUEZxenntHujtwFl
	 IWZYfbKVm8u0Hafx5P4F9G372Qwif/8ST8SNQuO6wTMwc1Qa0PArRUCcQQVytcCF+ELA0
	 A0thFEWebv42Oza4F0kr8zwYR+4eund1QxUJLg/2/0v1vZ7owvwGA13AikDxC9vamhHy/
	 1JnSHDfIxxaUFJhC03kFxKSbwC2wGgFb5gghaH79fO3U7POsES31ZJo3xNmvwXTJLBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGxaLVmxxGgdYgKcLh2HLHwSRM5vL4K3+reSv1epXjo=;
	b=X73NXWTmrRgcujKdKm0B2FQnGx7o+jMTb8MRE4GgDhrkTysOqXC2ReJvGoRFQ6s/4T15
	 iLpeuB4FL7KQ0F7n9Co+u82fBhsfuG2Kg7zgh4XdHdF6be2t8MbOICk99OxA3fJWxAQbV
	 TU6bMDgRq9IdZYgavsTsQMnvARxVN673ZBISX4Wmt7OMzqxEuXNrLeMJWRzqrkoTf3msI
	 ANavF6uo+DgPgYOpHzhkTJIrjOfJStyMj+mqbqZp7+ERyqdhmA+J2/GNzYCB0ZmuO5pth
	 xYKgwruq8y0lrq3OvdG7Zef8ogglTU3oIY2w/5hrMBXG6T895o1rHPeG9doDjDssdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8J0wBR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BE8606A31A;
	Mon, 21 Dec 2026 16:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8J0wBR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3499C1F000D9;
	Mon, 21 Dec 2026 16:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869229;
	bh=HGxaLVmxxGgdYgKcLh2HLHwSRM5vL4K3+reSv1epXjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v8J0wBR9g13r5VCUtlUbIDcwjSyrsPYlmKgAkm/ekF826xFOT/W6NqghqeTgZiD4B
	 x4WVDvDcPynHKZRD+WI+Sixkk07Z/1kRgFyzKVhXbd4fLHDvIXrYvyk10UiLFdtlaM
	 X52lNBT0M6kGruZlOcoxG/KXUncDLLFfsAbqNhcc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 311/359] tls: fix length underflow in tls_enc_record()
Date: Mon, 21 Dec 2026 16:53:31 +0100
Message-ID: <20261221155113.259341084@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

[ Upstream commit 4ad0bfe9eb2d89fe40f23ab09fa4d3a7d85810b3 ]

The software fallback for TLS offload can panic the host if a record is
too short for its IV and tag.

tls_enc_record() subtracts their sizes from the record length without
checking that they fit.  A length of 20, for example, becomes 65532, and
the cipher runs past the end of the packet.  Lengths that are too long
are already trimmed to the packet.

TLS never builds a record that short.  But if a send() from before TLS is
still under way, its data can end up between the records, and be mistaken
for one.

The fix used here is to drop packets whose record is too short.

Found by LLM code inspection, and confirmed with LLM generated
reproducers, which use a module that emulates TLS offload on veth.  Fixed
by LLM, and tested with the reproducers and existing kernel selftests.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Sabrina Dubroca <sd@queasysnail.net>
Link: https://patch.msgid.link/20261209193735.17030-1-mason@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_device_fallback.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 3b7d0ab2bcf17..e6e1a6d144e34 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -66,6 +66,8 @@ static int tls_enc_record(struct aead_request *aead_req,
 		return 0;
 
 	len = buf[4] | (buf[3] << 8);
+	if (len < cipher_desc->iv + cipher_desc->tag)
+		return -EINVAL;
 	len -= cipher_desc->iv;
 
 	tls_make_aad(aad, len - cipher_desc->tag, (char *)&rcd_sn, buf[0], prot);
-- 
2.53.0



