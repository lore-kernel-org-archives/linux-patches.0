Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914354;
	b=ciGG2piCGAj7G5qiVuRYTaJISTTtePK1GlejMX1K0t+q0/TSbmoemMaf9pSaPePdzi8P
	 P6x1nVV9zehfezU4tXUBJq+4GoIecv1of0ttwKYGLmyujXb8ijsjphqu2ydtOgCsTjvbg
	 zCMVca0jpPOSaJ17kSpuZBA5XFj6sZ+c7202Wo81bijDohPr8r81Qm65ssIYqVjAEbUqR
	 rODEPf3Lh2a4Tg6wzUIslZ52aK9WkoJo0pUcHUthHMFVAUOnSMhrELihMqP9sgV6V6S4a
	 SMUmVOWuQ7x7n4XH7T+8MK2R7HQ/zMtc9Qq32PEsns11hnbIIaXQpjjRxn8Sh/NuZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4SdHF4G81OrlZ0HI3WI/ndzi6psKRq7doF8MzsXGf0w=;
	b=r2eRwOud8RfyklXocut7BzaU17u9VvScHpTDagIWD3wlbAcl0tVA4imi+cEYqBTA2Oaa
	 1qxP9vAJVqxqatAc83LWZqHKtuc+Vn4z5zihkWtttIIJX5qTy0uVlyph5PL5UzEoASZpt
	 EklmN7rXQmGFECPZlPZ7IS1awqNZ7ucwUyEqC0zRTBeWl90NRJjl89sXZIDIBh0LXnygv
	 Oe84FwPP1YS5gP+TttWbLhCh0csltlh5ctYgCNU7hxj85dpU3iB6vzVTpF2vNdESez5Hz
	 M3It6mMUbwJAiQlzvuE/xaAh6rba+xfQAVdzy6uQpmb3H19w5dPgpk8IFmmyEKgq1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NzWqpPIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFE9606A31A;
	Thu, 10 Dec 2026 14:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NzWqpPIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1E6E1F00A06;
	Thu, 10 Dec 2026 14:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914354;
	bh=4SdHF4G81OrlZ0HI3WI/ndzi6psKRq7doF8MzsXGf0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzWqpPItHkVtoSFTuQ5k5CIM7OTm7Pm7sFuiaE5HU/PjqrzNMECVA5dID4Dkjjk03
	 OivzLNgXe4UeZn+iIcK01vUdiVYPTYK/7iVTy/8zGwCca1+D9XsL4gju15zVpIyf/4
	 9IekLlBcdLBrVAtV5sCHi/rlK+HwOXW8kUtMhcHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengcheng Yang <yangpc@wangsu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 239/592] tcp: only release congestion control if it has been initialized
Date: Thu, 10 Dec 2026 14:35:10 +0100
Message-ID: <20261210134038.540790038@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index d1999b1cedaa1..af3cd3a0d97e0 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3355,7 +3355,7 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->window_clamp = 0;
 	tp->delivered = 0;
 	tp->delivered_ce = 0;
-	if (icsk->icsk_ca_ops->release)
+	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 	icsk->icsk_ca_initialized = 0;
diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index cfef6dbac6421..5b8e46be69200 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -270,8 +270,9 @@ void tcp_cleanup_congestion_control(struct sock *sk)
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



