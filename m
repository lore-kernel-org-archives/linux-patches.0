Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911624;
	b=Sf4exiZo7WRglZ4VwjZ7sDxQbKpCAAyxRvMCNt6kgicWM8HF/QKrQ6Rq+Wq+HsQd3wsb
	 DMCtMG/24rXm43w40+N47CWhFRK8e+bdci6zqZqVoOfQ+VAHhpf6n12/oZdIwR/AcAkQT
	 PORuxtGQ5Zt6S6aknogYNr9viscbfLB279EnZnw8GcysCxaYY7k7mA2NyptnsW8EKBJTz
	 23DS+FtkrQF4P3SFJ1UZVDTL75pyRi4wS+TVP2UGZHYRCa7DncayQqCoXTNKXZHnHoz+d
	 IKz+D34a99et2uFnByp0GfhmgcUIvmaBOgVdYBngrb52oaFVYISzGC3GdiWNncyjWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0QBPoMIHMBJrdrIF+eQwQ8vgkrO5JiNETaYqXJmu+UE=;
	b=I814mbG0N22OFj+pDyXeJ1qLoXQpwEzu0ioocpsDeGmUsiMYu4nOmC6beADdREEeQ7/a
	 Z0ncr0ZZwOxDxbEcaPfiVE73xVybUZx1MGth5B32LrLwJMy6mxokfxlvWMt9MB1wGX3pw
	 96F+aGQi6yGVuGbAgF/7AOVMgbyqdni591mXxtz09fwjxag85anLMGv/y3U2MKuhN2ZLq
	 deZrHGmKdEHasvQXJJ6cfY375r/L+SRHnm9lgpM2oy4rjK+bwI2JqRs88cU+cn3PZ4Voc
	 4Wyo4xNlNZBYe3qZxGhMDrxuQ60P3j5Np6aOmzv3GBSaI3Yd7n/ShBsPa+B/OHadC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2dEa3sgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79435606A32E;
	Thu, 10 Dec 2026 14:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2dEa3sgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6E81F00936;
	Thu, 10 Dec 2026 14:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911624;
	bh=0QBPoMIHMBJrdrIF+eQwQ8vgkrO5JiNETaYqXJmu+UE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2dEa3sgsMFfbTIh+zMrIJQRJlRc9/4m+7HUQHJjqyE/Xb5L5vYMnW86LLsiNiFP0b
	 cSYALUQXOea0lxkCTM457h/0eG/ocPGD4/5nRI48MUQ1Le3dlIu5aj7mFGAHFUSId7
	 0b4QlmL60tGhOozJYZlZW/qkBwhVDVX8OZbzzCfg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 026/588] rose: count the length byte when checking the facilities length
Date: Thu, 10 Dec 2026 14:31:38 +0100
Message-ID: <20261210134032.679922154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

Both callers pass rose_parse_facilities() a pointer to the facilities
length byte and packet_len = skb->len - ROSE_CALL_REQ_FACILITIES_OFF,
which counts that length byte too. At most packet_len - 1 bytes of
facilities can follow it, but the check only rejects

	facilities_len > packet_len

so a length equal to packet_len is accepted, and the parsers are
allowed one byte past the end of the skb data. A CALL REQUEST with
facilities "03 00 F6" and nothing after them, for instance, is
accepted although its last byte is missing.

Reject facilities_len >= packet_len.

Tested in user space with AddressSanitizer, by building
rose_parse_facilities(), rose_parse_national() and rose_parse_ccitt()
unchanged: "04 00 00 01" in a 4 byte buffer was accepted after a read
past the buffer, and is now refused with no read. On 3 million random
facilities fields, compared with the code before the change, the only
different results are fields whose length byte equals packet_len.

Fixes: e0bccd315db0 ("rose: Add length checks to CALL_REQUEST parsing")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit b4451d3df3d2fc0194ede1656bd3246ef6c64b68)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/rose_subr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/rose/rose_subr.c b/net/rose/rose_subr.c
index eee86b4fd15b1..3f5effe7977f0 100644
--- a/net/rose/rose_subr.c
+++ b/net/rose/rose_subr.c
@@ -399,7 +399,8 @@ int rose_parse_facilities(unsigned char *p, unsigned packet_len,
 
 	facilities_len = *p++;
 
-	if (facilities_len == 0 || (unsigned int)facilities_len > packet_len)
+	/* packet_len counts the length byte itself */
+	if (facilities_len == 0 || (unsigned int)facilities_len >= packet_len)
 		return 0;
 
 	while (facilities_len >= 3 && *p == 0x00) {
-- 
2.53.0



