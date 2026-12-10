Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916005;
	b=bAKLy9yaLl7wXPvBrWJrw2Nn/xDvIw2xbEOEbIGsVJ5LfWxva7JtO+1k/9n3r4EEvz6z
	 z4nT3X1rs6I8GdrnAWzuSg3h6j022Q/0ygf005fQ0MpU/5g6lSGbQYaY1jSMbN9zAJk2f
	 a1UFKshcPm6ciBakCLYxTSIkXuSg2nJrNkglPB5DNxXjhuWaDO7ysCldqaoQkda7jFy5b
	 T/5Y9C71Z0Lq5IC96DiEbzKWXAbn12QvBp4AxaQNw2NeaEm6DqeutpYDZnDPCGR9IbMbp
	 NVa0bcOF2mIpx/bkbRrc26dLJGBQiwjbOkhKhdq0ed4ld8RxdcDl7gqtTDMNN6/Sblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MxIhp6wd8b8bMaFLqC/QIASlze3NuevjWX9dg2x4zrY=;
	b=tysUqDIDZSA4FLtJgYBdZXRa5VpiQAYEXjXO2UMQGBnipBdaO7/BMhFejrKkeZNsw3h2
	 UaC/qlpN0Kah4lYUeRFyOHyWQgH505ZaQ356RppRcqgCcfdQk9qbLzqEOYSOlWmtQpl6T
	 cRxclx6lLnjCYD5rlWjb37LKdJUb31RdhMlFW3tCQ57xW09JDCnTZ5CtWSDtAIyxQ7UT7
	 ECGodM7KbAtS0DCVO7drr3frbtsaWcaTIx/Px6b+XO1ffvR6DqOgHfyT4hCMXPAYErNvz
	 1L7gLiwIKUqlKZW18C4oW7B3KpVSz9+IhUibTlYWGBOMym1lI5VHgbZC9MQVeLvbbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0MzMabg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF94606A327;
	Thu, 10 Dec 2026 15:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0MzMabg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED6B1F0092B;
	Thu, 10 Dec 2026 15:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916004;
	bh=MxIhp6wd8b8bMaFLqC/QIASlze3NuevjWX9dg2x4zrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0MzMabg6EZEzAjtUbZLi4PbTKZb58xUJbxbSeiHevE6GRemQJOmOAlMTjtXS3P8No
	 tx1kl9umjv7OSq9wXipCXZDBN6hxSqVbNo0ns08VVQJ8MUikrb9UK/ZfqlI0l5O71A
	 21atPtayhKZLap3r0S8glYnyIDK0a5VoXZxY+eQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengcheng Yang <yangpc@wangsu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 190/502] tcp: only release congestion control if it has been initialized
Date: Thu, 10 Dec 2026 14:35:38 +0100
Message-ID: <20261210134028.245277927@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Pengcheng Yang <yangpc@wangsu.com>

[ Upstream commit cf44bd08cdeeeceb61a439f9dc437ded23adb75d ]

Currently, when cleaning up congestion control, we always call the
release regardless of whether it has been initialized. There is no
need to release when closing TCP_LISTEN and TCP_CLOSE (close
immediately after socket()).

In this case, tcp_cdg calls kfree(NULL) in release without causing
an exception, but for some customized ca, this could lead to
unexpected exceptions. We need to ensure that init and release are
called in pairs.

Signed-off-by: Pengcheng Yang <yangpc@wangsu.com>
Link: https://patch.msgid.link/1729845944-6003-1-git-send-email-yangpc@wangsu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 431f957cb67c ("tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp.c      | 2 +-
 net/ipv4/tcp_cong.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f5db8eabb8258..0cea585d97d0e 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3078,7 +3078,7 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->window_clamp = 0;
 	tp->delivered = 0;
 	tp->delivered_ce = 0;
-	if (icsk->icsk_ca_ops->release)
+	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 	icsk->icsk_ca_initialized = 0;
diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index f9c5bea3fd3ae..a3d4b0b29dc35 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -273,8 +273,9 @@ void tcp_cleanup_congestion_control(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 
-	if (icsk->icsk_ca_ops->release)
+	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
+	icsk->icsk_ca_initialized = 0;
 	bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
 }
 
-- 
2.53.0



