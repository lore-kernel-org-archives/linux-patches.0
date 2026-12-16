Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440336;
	b=u9g0BIOr9jjdQ1usq94EPAxYZ/y4UgzjQUW1dAeGCKkG1nBv2MNtvWptKXFoEX7mE05v
	 ZTgbNmLo8sLhKQ4JGNiDtvX7bxikUFGK4OAEIyCMIFcCWoZ/bPcrbVShA+pr2k/UKDwVa
	 MeVDOcjhl5cr+Eb+XmUWrWOZTuhQdSbqBax9wwZFGfRqJt00RsYr8v44vSMYDWX2Se1T+
	 pfhFERMzd9ACuZpZKwPebcVQTPqaOM4MUKvnX+EEAaF5NeaETEQP11GaVdnygi7VaVMPe
	 r9sPhBbJebK+jZeqcFZgAAy8R8ncA/Vu2Zce4MGIhJZu6alKs1Xqe1yRcedR54PYnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=diDOVJndhYMR30MWsR/7hxYmgncJvJ9E44g3NtEqgok=;
	b=l4hU+kvwNyTLLKVBpxNVxF0Yj7F4duAZz8Ef4Xwfp4Kg1jwN9qRFyFGhQcP8sxn7x4wK
	 XV9/DwXogNckJe/+jPyq4i1SLQX39fBg7u7tTtZK9Ix74RAucFQmGbdS+JEfAhyeeptvn
	 xsxKHykd5zIEOw1U1X8SXRaUz2IktrDuTS3l+EVaCuf5jEQrEUq4CZiAwRCjXXY17NzP9
	 bx+LNfdxsMNvPZoZ9IAjB+9GWbqS+JCXgUeZdEFEXbpclHNAxgIyp41N/f4e1X7A0jq4K
	 f7fn/1GMpKNtWavMCviSMei/mI0nBNYy1BBLjvVq5FpJ5zFFoDfPlBL/1vEkH3UxrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mxl7zEre;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5087606A326;
	Wed, 16 Dec 2026 16:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mxl7zEre
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3285C1F00936;
	Wed, 16 Dec 2026 16:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440335;
	bh=diDOVJndhYMR30MWsR/7hxYmgncJvJ9E44g3NtEqgok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mxl7zEre7X2sLtbwuZMegvEneyR74y48vA4QUt0F2T3sIunMEOT1zRI2vvx4NoRF5
	 hYpJbCoR4usZy4nho23xv9UVyCDOj6dI8OwCAjdFlXZ9anQSHZVw/9C87Kc6tR6Vph
	 hrtGUAOCMZ5tkCUVmB832Kfyk+g4JT+KMXMg1J3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 032/747] ipv4: use check_net()
Date: Wed, 16 Dec 2026 15:41:42 +0100
Message-ID: <20261216145306.419731781@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit f12021e68a13f4f867b8d55212254f1f83f75e00 ]

Don't directly acess the namespace count. There's even a dedicated
helper for this.

Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: 780a1d2de86a ("inet: reject unhashed sockets during timewait purge")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 4 ++--
 net/ipv4/tcp_metrics.c        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index 0bc921ccb9986..b4aa6fcea0313 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -323,13 +323,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 					     TCPF_NEW_SYN_RECV))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count))
+			if (check_net(sock_net(sk)))
 				continue;
 
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count)) {
+			if (check_net(sock_net(sk))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index 52bbbd3f83bfd..2e71788047dd9 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -925,7 +925,7 @@ static void tcp_metrics_flush_all(struct net *net)
 		spin_lock_bh(&tcp_metrics_lock);
 		for (tm = deref_locked(*pp); tm; tm = deref_locked(*pp)) {
 			match = net ? net_eq(tm_net(tm), net) :
-				!refcount_read(&tm_net(tm)->ns.count);
+				!check_net(tm_net(tm));
 			if (match) {
 				rcu_assign_pointer(*pp, tm->tcpm_next);
 				kfree_rcu(tm, rcu_head);
-- 
2.53.0



