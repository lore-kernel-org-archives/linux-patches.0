Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440538;
	b=Jo/n/7yfOmYHLaLM9TlMX6VzN36s+3oT1V8KzeLbSTn1fsJIe4X31tBG3nXnQM3rKaHy
	 ReeR9fX+AUSp7nx7xTnEeyzf4l72vu0dlNFWyAfsU214oJpMMWQuApR7j97Vf6BIfInTT
	 b35Zd3iBN4H8svLVeSP9ecNZsDYryO1yxy/0zfJQJ1rG52HTfFKV6PTHpnkhGNsmcoF/s
	 g/zLqVgwZ6GjTakY9xynslK1gd8/l5EaCnVrYQGxam5MAUHBY1ob3lNr/uh82iSS9cbwJ
	 VAau1pdTNbe+EKKMH+FYaAEABJWDQYM0nV6Z5CgwXpLHBMvlq4UZ17ZCW+Gf9StFISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOckCMYpJNGRYLnLGw1WuARdTSB1w8z9b1Hx0cR2lUk=;
	b=oWs+mUveXtvGYQ13N3B9GewNIeTHAmUFJqvaXaxVxaDEW2uHevkBayfjPO2Y79k4akCV
	 BIxvey5SFDair1TLQhkQuJoqztWuiS2VXPkzcGmYW5VcjkVMbOl2kJrabM4ryITTyTHoA
	 S4GaLW20OTgEI5onQMlC/r27h9JWxeKycMF4/AzBU2v98CZ9TrZr7bZRq1U9GGSf+sROT
	 rSOqOjqJVFp0TGUM2+IYLI7FArZpxPVSWmH57yPOYINbJlS3DU5MVhmjTg1tdCc6hL1+s
	 uGIZYGIuYctFsLd3LWg1b31UElJOk1pGj/V+yaeyUUW3BMydj0dnOhUQNQTc+3SruBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MEt/g6D/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6980E606A320;
	Wed, 16 Dec 2026 17:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MEt/g6D/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCE81F01569;
	Wed, 16 Dec 2026 17:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440538;
	bh=UOckCMYpJNGRYLnLGw1WuARdTSB1w8z9b1Hx0cR2lUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MEt/g6D/9cqJIoLRCudw9hK63zOfZF7ZhdvLiDsFyO9jyjZ8Ew3IK8kINMVlwWLBx
	 PVJn9zuARecdywEFWugmw+hJWnaZXmQiof3Ye2DQxstWNxIJGNjYM5m73kStrwU7qC
	 dwdFw6MctN70BdPhwXCMpfmrqe0V0UQWEs49DH20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 105/747] tcp: fix division by zero in tcp_cong_avoid_ai()
Date: Wed, 16 Dec 2026 15:42:55 +0100
Message-ID: <20261216145308.501207578@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index eba40a8ab3fa1..c53392f8b8650 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -471,6 +471,9 @@ EXPORT_SYMBOL_GPL(tcp_slow_start);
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



