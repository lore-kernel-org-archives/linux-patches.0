Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870157;
	b=AEQUjLG6beby6WurI8tZ4B6dJlUIHgDmEh48PfDZL7zVk1nV6sm/auOPi6rmn5KY1LFt
	 NIitiyupXldZlmQfW30aSq6C8/zUa7PaNzLhc6l91I71rTFYgqsi3OmSIB/u/IganHQ+m
	 lk/B0+dBNLeAzRv/esR3SaIE2qnaoWjFVnwwq85HAckaVNnNUzx3FzHo0pooSdOirdH8+
	 84HsZOl7BadZsfiU6QCnFhvCnw8W1p9ONgiFdpIh2iMUy3Wk4u2cs2xuwiGYlJNwVFmD6
	 KbkUp1AlXuNwJ04wouP1oWN/HK/HXFE84K+SW4jvooOcWMaE/bY1SSjw1nY+v3+kOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l9LUQGv3tqQsOvnM2ZKpmeXgoB0ffT6TTpA8qdxwI/0=;
	b=pcIV0z/14bmz1LDb3xTqLey8zSjwpqUVakps3YerelzKlVkZNmfpTBYMJkuljSeowFVh
	 xqEqNnsGRgdyZdBhoIoRiQa+lgWUX6zPkKVk78xssVgbdaS7I3Ymz6gsFqupILkn/6m+C
	 5y1wsyLQAyz03tg3uN5heN7+yjqCNkZQzbTPWLqQ8Ig8QFm0M/TmyUlmA74j3M67dpcOh
	 iPMviJjRp4iw6f92N4ZqSr+J8zzF3zuhe8RTrdkeB24esA6E1aRtWpeQMa25EjhA45O9L
	 kCjQFgqX8UfpOpDYYMyFi6N1x1y//mm0dtYW4scB5ALZjAoxoTuUOQ5OfTLfLGvRBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1bliW+fF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77C1606A31A;
	Mon, 21 Dec 2026 16:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1bliW+fF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AC81F000D9;
	Mon, 21 Dec 2026 16:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870157;
	bh=l9LUQGv3tqQsOvnM2ZKpmeXgoB0ffT6TTpA8qdxwI/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1bliW+fFVl0FIoHThKbebEHNU1ncXHcz03ovXw9JLk02vtWDfduoq1xkTymVMskc7
	 9vrGw2H1mm1OKpq0+cxgMDF5pdE5r9BpHGallR6kx3l+1wasaQPXzHonDPenhcwcCM
	 a6RAPfEgDQriy+rsz7/Z7zccgGSLJTQepP04AL4k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 269/336] tls: fix length underflow in tls_enc_record()
Date: Mon, 21 Dec 2026 16:53:30 +0100
Message-ID: <20261221155109.630582668@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index 03d508a45aaee..a60961f986507 100644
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



