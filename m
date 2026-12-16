Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444379;
	b=1Ba1kvZseKma9vLDsBi7VPnWg7ha+9P255OyskrHWPp6YmXI9Sw6nmLLxiRF0KYm7hbX
	 AQll4YIA6t2DKvqvh/XldAX06uqAALdcRtPe6OdOZDn5PPCBVtrwUrjjdfcJ0P84c3TmC
	 XVwT1aTWTTaaLpnIR6bj9GetQuF/IcytDOFsW2Nh76xr1o7QTLuNNQ7k2fd+l0WILgR7I
	 DYG3kELSE3lFbIRKe+8i+fZU1y/r4aUQlnvIOhTCbYTVo/e7PdVXrUZK1M+WqGNpb+faA
	 muA3rW8dkfAOgIJcQ4ZASzVoe+mT1/3B6ufw4DyF+BlqYGQsa46xFmYBcioLMxqaTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OGI1FLpNKtm694fMelPgXvqwQcBy9BW9ZuFMjldcwsc=;
	b=H8/VPOrnNtr//OpEcl0o2+osmAB1vRBQgrFmbjUpIPR2kdkEaQyzebcghEJC6hRH/mKd
	 hoKjMKFej5A6jyEnGzq7mKzQxsLcirEdVw0HMPQ8yqFMH0L9yL9XF1VdBkalSofh+1K46
	 2u0VrR03hQUWr1Q6AMOsC9ecNWM32nWz+oidE6AfztoMQsxZfqiGQNUtDGFVMkKMe+e3b
	 1wgkD2WPgDEH6/nPVgaRzoD5BD8ykTHruSWmvaw1UBZodDFkbqhtBOgzK2fnLs3bGe/AB
	 xHUl9wIiHSsOssPcBPyPaRVyhL3C3oyyJ8aMR/7DrsoWy4tR7R+DiByJ+FiEfBQ/U0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lr5v8hH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EA3606A33B;
	Wed, 16 Dec 2026 18:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lr5v8hH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4979B1F00936;
	Wed, 16 Dec 2026 18:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444379;
	bh=OGI1FLpNKtm694fMelPgXvqwQcBy9BW9ZuFMjldcwsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lr5v8hH1BV+NXnWBErk43rkukMijEcSsxyusWBGBviNhmdeP6YmpW/2RJHLVoW7kE
	 t+SxsC2pfGXZ64kgpa5d9wlL0drDNyohkJSOAS6JCLAal0L4ubBxlFg95PxFDGVat5
	 wv6Av8qjl7e5Ic4kSbygAR91N/KWwf068hnBUShs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 090/540] tcp: fix division by zero in tcp_cong_avoid_ai()
Date: Wed, 16 Dec 2026 15:45:47 +0100
Message-ID: <20261216145248.572166848@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index a8f5a090fbaf3..2ef2226417855 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -423,6 +423,9 @@ EXPORT_SYMBOL_GPL(tcp_slow_start);
  */
 void tcp_cong_avoid_ai(struct tcp_sock *tp, u32 w, u32 acked)
 {
+	if (unlikely(!w))
+		return;
+
 	/* If credits accumulated at a higher w, apply them gently now. */
 	if (tp->snd_cwnd_cnt >= w) {
 		tp->snd_cwnd_cnt = 0;
-- 
2.53.0



