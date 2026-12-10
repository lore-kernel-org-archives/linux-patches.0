Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917323;
	b=fOVWR/Q9Cys9A4Nmjhwamy/QjwUNdbKgwJWvyBbtQNVp0apFPZTfYRc6S58MafvN8qZ/
	 deN/tO5J3+yasiB639mTmmDIy7e7m1C0g+6vPkvWFp6BiJCLGO7Or6ISLG0Yt9DZKJlzF
	 iRncrO4dxgOXy37DCnuBIrAE527XDPd6HhEEz2okJnvzfqlk0VT2dPOeLS37ni4Csbqi8
	 CwZt7DD6v01Zizsjk4NvAPtXVdnaoWBexSl5qrNXcc9RScICbbYDb1yIU1oN6i8AsA3nn
	 DSUHmlOaerjVKSC9m0yRiFbyWPi685k2tIt0DEt+7GgU2HM0hDINGoc6iLk08mo6qaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hy1/0bVNO1zg0enGRECZVZjc3iAKYhs2H/ghGE3roIQ=;
	b=o8UVs8sAkrZSxBN1dDNsMpv/3AXHVirayF04vMIFUzJY/rIOCF2E7gwZevhY+FOETUEM
	 0VZuI3+BT829Y3wuB8C2AkfW/gJZYxPeN+S9od2h7hoU0GSzW6DsnZi4M/dyLBVXwabQ0
	 2ignM8oOzwS0T0NAJo0TqTEiwb6O7af9tSlogE/oazNkPvWWhWw+FR8sPnW15LqUTU2KI
	 t+zfuF+luIFPTcXi/CRNa3a61XpLfep/DZH7FzHdGXPNlWJmX1sCatlRKHV3ldxeLfmFz
	 wbP5M/AoR9NACmGS5cDTP5dYx2aWw0bzy9zAEit0DDYj3tkQGyiMK+K2poadnsl4Fig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhDRk743;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9256D606A31A;
	Thu, 10 Dec 2026 15:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhDRk743
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B2B1F0092B;
	Thu, 10 Dec 2026 15:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917323;
	bh=hy1/0bVNO1zg0enGRECZVZjc3iAKYhs2H/ghGE3roIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WhDRk743OsbLqKkQY1/9O4aIGiixFvqvehXMTO4+QkZHmSjFYcHdZsFNlUu0Q0BEP
	 H8HKYt/XFiXuIDD72Smkqxny2MR2VGqtElcKOpFuw7apwJj+JNTfElolJe6rMQ05ub
	 XvqfbbfTM5+U7jcOVxEX/8xbei++MkzvKVoOyoZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengcheng Yang <yangpc@wangsu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 150/443] tcp: only release congestion control if it has been initialized
Date: Thu, 10 Dec 2026 14:35:53 +0100
Message-ID: <20261210134024.043666355@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 19359e35bb8d2..0a63700e98909 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3194,7 +3194,7 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->window_clamp = 0;
 	tp->delivered = 0;
 	tp->delivered_ce = 0;
-	if (icsk->icsk_ca_ops->release)
+	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 	icsk->icsk_ca_initialized = 0;
diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index b12dd42980824..5ca2be0ef147b 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -222,8 +222,9 @@ void tcp_cleanup_congestion_control(struct sock *sk)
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



