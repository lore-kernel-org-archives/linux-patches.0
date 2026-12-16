Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442422;
	b=Fz1EHGEsMmMGodVzjtZgHT4bzB3SQ+QYikvtvuSARx13T0o0wNQKFfAhl2AlHrvVrwdT
	 bhh36R87v8KWlG05nVWLArYCj1qksqm1ROXmkIY6ldUYlEGUoPmOEb4JfpJY9lxyojCes
	 0UcSsGfwRdp/oxYOaaCoOeLarxWmwrITnyfuPmHffts6Q/7RbyNOqH6mMEqQSuJriANLk
	 TwKSb1xmdd8ClIyja6FIwqxHnTNUiTwqBPLTXX8APknm+z5/LZ+71zNkLZnieAz77YWL/
	 HTZ4ParUG8fjt1bfwnp1JR4Rbz6MzM4byjRrFM4aJaYHp3c8IUK1kEVv6GynX59nnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqZ7n211HDLIPkWR7ar+r6BO5eLo0N6A0x7dh/9n2bI=;
	b=EQWQSKx9Sv5Pppw+xA5ixiufsx7cu79bRBDE5RPi49tva9lbZk3rUL8nofdM+ZgCAuqI
	 XE4O3i+BUIDMBCTFwo/ylVVYy2YE6aKz4dRprLvlJE3qodfKrPbQgo7Xb9wIfKlwenVxB
	 ySpyH196wrMysKDKwH5N5cyH3KegVU6BFWHsHXmz8UgjaMfczwmDODeY1b/De+m7nIKI2
	 14VqHc8MY9QP+88PXOCO3B3n//vN5Ea686ZtCQ77IZMJsJID0rSlZLIXx3Rnj5Cz1I2PC
	 iij0R64v4RHXFJrq3aGCb3HuG5snCWS1JGgjX4+gWT4Y8ADzLKRkNQUpAsz8y2ljuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsLXn85j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E769A606A320;
	Wed, 16 Dec 2026 17:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsLXn85j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AEF1F00936;
	Wed, 16 Dec 2026 17:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442421;
	bh=gqZ7n211HDLIPkWR7ar+r6BO5eLo0N6A0x7dh/9n2bI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsLXn85jbiI9gscVcDGnLSV15Ke3dEtOjqmgGKXchgTf+PYJ3e0fF8dWR+qltMvQj
	 ahEdQmraoEAEHa/kWAVotFiPmEo5ArothsbS3mdVgr4LB+mvYkR7Dwe5lYwez16QyM
	 7DC7XJjW4bd2+pkiG6dt0mB8XXehg0ZlSVnjb7qI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 030/631] ipv4: use check_net()
Date: Wed, 16 Dec 2026 15:43:26 +0100
Message-ID: <20261216145254.734741123@linuxfoundation.org>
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
index 79d04f14e0edf..fc961ca4c7c2b 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -304,13 +304,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 					     TCPF_NEW_SYN_RECV))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count))
+			if (check_net(sock_net(sk)))
 				continue;
 
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count)) {
+			if (check_net(sock_net(sk))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index 3d5a7d046a782..92341b2326099 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -921,7 +921,7 @@ static void tcp_metrics_flush_all(struct net *net)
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



