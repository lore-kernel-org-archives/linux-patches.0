Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436825;
	b=lASFvpjHDXV0o6Oi81poYJTzYegcpdPu2YbDV3jVM9yvymVyabGPN4Gbl08epIET05ak
	 kElRSJ64gsIGGUwDd3zTY1J/MibmDxBvHPejt3bBpLPM+m7JPIARgMfUVXo3hFmWIGy3x
	 EmweYuZs8xZ2HPrvKhmhXOzMEW6Ed/pXVx3DlE6Dkjr+58oXTLvb3CrsN7H8h2ZxSTIti
	 8dqGDPPWGLetKJSOTxhrl5M2Zr1K/pvwLjsiYRtA9hcwc3T32foo2d6i3HinA5I6xl+lK
	 GlR7Z7bcFhrFSyq5trFHl5Tge8bFLFIefIvcNaw6BSh/vMdfQBQbSTHEsGIeCtlu2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Epnh+8/PcYsYttP4ZEpdW37mB1ppndvfba2Wq1hDC0E=;
	b=gY5SP6YEk8LbjtEmaTukVO0cKnJnpANZfmOKOA9rPMaUfMpKsDr43WhZ+hzoyJyU6fFy
	 d4xaSbLICRkvrLnlkMz2VQbVezkOZ+r+XVasj+CIdz45ZPBKrbq8XyVmxik8cQCxRtOR3
	 DBiMA2uHbPhlkiCj+bHtvqcFIU1XSoTePKTvSSTka71Vsq+Cpu7ukNELjce9akGXlP94e
	 lRPGeP7QjYi36jAQTHyw/erc0/nq6+phF4wv4GulpoOJCFBm3ZYz985Kz0uHIvawt7blu
	 ZtK1I2Q08Jb2qRgA5dHOtNuqczHu0j/bPodsCk0yxYcxoIZff2YeXKXYDxbgSG4Cpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eQn5LCgn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C4606A31D;
	Wed, 16 Dec 2026 16:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eQn5LCgn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFE21F00936;
	Wed, 16 Dec 2026 16:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436825;
	bh=Epnh+8/PcYsYttP4ZEpdW37mB1ppndvfba2Wq1hDC0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQn5LCgnrSKYfUEdG5/9AJKJz5sGxnTjQlQQfqgFVYOgWnkW2JX06FQJDImIxQX7H
	 ovEqN7lptAnVnCrqWtQ9YSLWT11s04K/N0bqqxApEDO0n3nR7Ce1Y4jCuMTDrNHvQe
	 6ub7qNKmWLCQm76JynvGQ9ODG7+WVEmE2qCC/mVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 072/986] tcp: fix division by zero in tcp_cong_avoid_ai()
Date: Wed, 16 Dec 2026 15:38:51 +0100
Message-ID: <20261216145331.370388393@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 0f99405a78b11..ec7eceb00c895 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -472,6 +472,9 @@ EXPORT_SYMBOL_GPL(tcp_slow_start);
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



