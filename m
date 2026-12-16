Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442582;
	b=LOCrEPOJI2nc9rKpbjdJUZCTvJJLjQjSGHpybe1JXnvQhhbsybNUgJVx2fYP6XriUMXU
	 0/sa2ygUu6Vyeh2IuEr1BvQHV3TnTlxwxxdB9B0LXTxyr5waaAiN7GSzU7NJ49xEhIVsv
	 I/PLABUPjSdfTOQlkiOui/Z7bzz+b9GGamtKDcRIgc2WN2S6DXOfCewjWDFsHxanuL1CZ
	 s0wIyca/ZnMlrdjNh5p/Pta3MvcmsPH5h2RsVZBf7ZZbYGgJycdoGB5UNEKmBWb2YP67n
	 UEXFroYcvy0Hj5xYeSoKH0eTGdGfgUkejU11hWGP83SuJeqv8EzBD1DsHF0WGEsfyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WoW+W65dzWD+Sdyhxt2JDgx9ReVSBqoAZ+MLwKOL7/k=;
	b=ErlJOb/pvHSX+F4MqozQTdvqnEZg2PWElKJeYFF5oh6oTWLJgyTjq3whjxXXrtF94d78
	 N/D88M77ZVmrgDd805MMPGUjPvM/nEBAEaN/AfNmScVXoFYc5qZh1LLy6jaRo7uLzeRlK
	 C+/aXo2/+u5i4li1c3gRedGwZXedv8o4tR30Fund29qVIQBQMEWiX2/t71PNGwWHOtxwx
	 sQr2wbUxJW8LPk8Pr7TYRHz6j1nZeD6LFMC9ixAsGdPgiY8dbLGMzMNgOWMGjhqvrDGx8
	 xp196kIMG8BQlcRRJnwfbwiW3J04Q6ZZ2iaZvSbvwPc0NNTDsdodiVsfkkdd0tbQLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nRXPD0pU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C0E606A31D;
	Wed, 16 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nRXPD0pU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85FAC1F00936;
	Wed, 16 Dec 2026 17:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442582;
	bh=WoW+W65dzWD+Sdyhxt2JDgx9ReVSBqoAZ+MLwKOL7/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nRXPD0pULdeJUUoMyi8hFyjW0jD/zfHkjUQUAQPJcGEJNI2JHdIP62gbY2gxXygp+
	 Ff9KaFITjZv+C/i0hA8rS/LS9GcHJnWMYu1kmH5Su+vH6r3xED49S0yMe1k9ROBul+
	 tcSLja+SYhVgIOVEeTeS4mhIqD25bb88lLANGTdo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 088/631] tcp: fix division by zero in tcp_cong_avoid_ai()
Date: Wed, 16 Dec 2026 15:44:24 +0100
Message-ID: <20261216145256.406635192@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mohammad Shahid <mdshahid03@gmail.com>

[ Upstream commit 19727ac1afdaa3dac66e0f75daca7c3d156e1ca9 ]

The tcp_cong_avoid_ai() function divides tp->snd_cwnd_cnt by
the argument w without checking whether w is zero.

Since w is an unsigned value, the condition tp->snd_cwnd_cnt
>= w does not prevent division by zero when w is zero.

The function is also exposed as BPF kfunc through the bpf-tcp-cc
allowlist. The BPF verifier does not enforce a nonzero value for
this argument.

Return early when w is zero to prevent division by zero.

Fixes: e78aea8b2170 ("bpf: tcp: Put some tcp cong functions in allowlist for bpf-tcp-cc")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261126164150.8838-1-mdshahid03@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_cong.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 723ef29d20737..1f5e816f39fa2 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -474,6 +474,9 @@ EXPORT_SYMBOL_GPL(tcp_slow_start);
  */
 __bpf_kfunc void tcp_cong_avoid_ai(struct tcp_sock *tp, u32 w, u32 acked)
 {
+	if (unlikely(!w))
+		return;
+
 	/* If credits accumulated at a higher w, apply them gently now. */
 	if (tp->snd_cwnd_cnt >= w) {
 		tp->snd_cwnd_cnt = 0;
-- 
2.53.0



