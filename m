Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869465;
	b=xjEXN8qK7RK0/OtdnAax1JSIVoQGhwiqW5uV8De9fuqeH/5DgMygFSRefZPbhPXCnu/q
	 FkyqCCVRyeymhwY20s6fqJtoXW1Fd8dADwRMI7mxbWs15V0s6zJJyLwy1t1n4SbNZmbbB
	 XFjdBYuy0MN4zvSt5Tsy5pzo0n3a9WqB0kBIxSlmhdUub/JrL3kr21l252qkRUj+kEtrF
	 BtAecjD08nBN/Rm0lfvw5VNaPEvNl5fMJkbAsZGR+Nw2bEkzv+VdNwbDSzikRxnLgP4ri
	 dsE+gIzcpryZTh0YZVQaqK7xiR1JZyyRySAXg3fHzO9pKpJoSM8p15lKRxRqHGg46bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e2IqvmR2jMd7g3/FYYVFFqemIMxPUYJ4IgD8m5lBUKc=;
	b=G9RdfSm8NgICxiOOjxLaIs4grGkq/kXSB0KxKg6vOovJDWvU9iBBifj7p0GN8lxJThYD
	 vQye1HEDINwkGipQCvMXXbBeZnsr2xMuVrHSMS1rrDZCvri45+tXK2bP8YQYP3bVetGiq
	 1KoQ//f41j0Xn3dXRNJT6AoXyxv6u9qLIJwtkEoxpgQ7k8wEoSBcCZCjD4h9UMgJeRAuO
	 de9Q9RyCS+W2tGsorrMzGIRDmTDSrB0nPSAlYphbYCBmlTSJhmg1/JOtCAtSGTHaSpRxk
	 /8ZIppNeCAGSeWIq9CAA/QexBrL4U0LpFuUFjjfWX9PsQuoAMhi+K0uw9h+trW29XqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FphhinrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1F4606A336;
	Mon, 21 Dec 2026 16:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FphhinrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228931F000DB;
	Mon, 21 Dec 2026 16:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869465;
	bh=e2IqvmR2jMd7g3/FYYVFFqemIMxPUYJ4IgD8m5lBUKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FphhinrL3u+TggNskUHoArG8OtcAQe0dTO1ab7NT6e3X4W8Bg3Nxf5N0uOlITLdU9
	 0IyRyGtncZNkO9Q2fDx7WMz7BG3ikIL1/3whSeH+9BYM8AOHvD0ao/68Ab/N+sWbDx
	 /R7ZvKdrjZOZifGFzViOAbe5OF03aU2sq/MOj+tQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 047/336] tcp_metrics: use SipHash to fix remote infoleak of client addresses
Date: Mon, 21 Dec 2026 16:49:48 +0100
Message-ID: <20261221155104.421806876@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 49e60a8b61018f6882b6f81935f57f1495a8c613 upstream.

The tcp_metrics bucket is derived from a fold of the peer address.
For IPv4 the fold is ipv4_addr_hash(), which returns the address
unchanged. For IPv6 it is ipv6_addr_hash(), which XORs the four
32-bit words of the address. net_hash_mix() is only XORed in after
that fold, so two addresses of either family with the same fold share
a bucket in every netns.

A remote attacker with an IPv6 /64 can thus compute, without knowing
net_hash_mix(), addresses that collide with a chosen IPv4 or IPv6 address:

  w3 = w2 ^ p0 ^ p1 ^ target    /* p0, p1: prefix, w2: free */

A bucket holds six entries and the seventh insert replaces the oldest.
tcp_init_metrics() seeds the initial RTO from the cached RTT, so the
attacker can tell whether an entry it planted was evicted.

This primitive can observe whether two folds share a bucket. Each answer
rules out values of net_hash_mix(), the only unknown, and since XOR and
multiply is not a PRF a few hundred answers recover it. The attacker can
then fill every bucket and observe evictions, each leaking 14 bits of
the client's address. Intersecting multiple observations from 3-5 hosts
recovers the full addresses.

Remote net_hash_mix() recovery followed by remote bucket eviction
observation was tested under different levels of legitimate traffic and
with the attacker machine and victim server being in different
continents:

 legit      attacker    evictions         false or
 conn/s     conn/s      detected          misclassified
 -----      ------      ---------         -------------
 1          944         214 / 214         0
 10         927         2146 / 2165       0
 100        864         22356 / 23576     0
 999        1239        167213 / 286754   0
 2974       1412        118665 / 809618   0

Note that while the attacker must send about 10 times as many
connections to capture all evictions, these cause negligible load on the
victim server. Observing connections made by a specific address does not
need net_hash_mix() recovery and costs about 1 conn/s.

Fix this by hashing the address with SipHash and a random key, as commit
2ee66e948717 ("inetpeer: randomize RB-tree node comparison using SipHash")
did for inet_peer. net_hash_mix() is fed into the SipHash input, as
inet_ehashfn() feeds it into its seed, so each netns gets its own bucket
map. hash_32() is kept to reduce the result to the table size.

Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261210075201.78370-1-juanagusnicco@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_metrics.c |   49 ++++++++++++++++++++++++++++++-------------------
 1 file changed, 30 insertions(+), 19 deletions(-)

--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/tcp.h>
 #include <linux/hash.h>
+#include <linux/siphash.h>
 #include <linux/tcp_metrics.h>
 #include <linux/vmalloc.h>
 
@@ -95,6 +96,25 @@ static unsigned int		tcp_metrics_hash_lo
 static DEFINE_SPINLOCK(tcp_metrics_lock);
 static DEFINE_SEQLOCK(fastopen_seqlock);
 
+static siphash_aligned_key_t tcpm_hash_key __read_mostly;
+
+static u32 tcpm_addr_hash(const struct inetpeer_addr *a, const struct net *net)
+{
+	u32 mix = net_hash_mix(net);
+
+	net_get_random_once(&tcpm_hash_key, sizeof(tcpm_hash_key));
+
+	if (a->family == AF_INET)
+		return siphash_2u32((__force u32)a->a4.addr, mix,
+				    &tcpm_hash_key);
+
+	return siphash_3u64(((u64)(__force u32)a->a6.s6_addr32[1] << 32) |
+			    (__force u32)a->a6.s6_addr32[0],
+			    ((u64)(__force u32)a->a6.s6_addr32[3] << 32) |
+			    (__force u32)a->a6.s6_addr32[2],
+			    mix, &tcpm_hash_key);
+}
+
 static void tcpm_suck_dst(struct tcp_metrics_block *tm,
 			  const struct dst_entry *dst,
 			  bool fastopen_clear)
@@ -270,13 +290,11 @@ static struct tcp_metrics_block *__tcp_g
 	case AF_INET:
 		inetpeer_set_addr_v4(&saddr, inet_rsk(req)->ir_loc_addr);
 		inetpeer_set_addr_v4(&daddr, inet_rsk(req)->ir_rmt_addr);
-		hash = ipv4_addr_hash(inet_rsk(req)->ir_rmt_addr);
 		break;
 #if IS_ENABLED(CONFIG_IPV6)
 	case AF_INET6:
 		inetpeer_set_addr_v6(&saddr, &inet_rsk(req)->ir_v6_loc_addr);
 		inetpeer_set_addr_v6(&daddr, &inet_rsk(req)->ir_v6_rmt_addr);
-		hash = ipv6_addr_hash(&inet_rsk(req)->ir_v6_rmt_addr);
 		break;
 #endif
 	default:
@@ -284,7 +302,7 @@ static struct tcp_metrics_block *__tcp_g
 	}
 
 	net = sock_net(req_to_sk(req));
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	for (tm = rcu_dereference(tcp_metrics_hash[hash].chain); tm;
@@ -310,18 +328,15 @@ static struct tcp_metrics_block *tcp_get
 	if (sk->sk_family == AF_INET) {
 		inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 		inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-		hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 	}
 #if IS_ENABLED(CONFIG_IPV6)
 	else if (sk->sk_family == AF_INET6) {
 		if (ipv6_addr_v4mapped(&sk->sk_v6_daddr)) {
 			inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 			inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-			hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 		} else {
 			inetpeer_set_addr_v6(&saddr, &sk->sk_v6_rcv_saddr);
 			inetpeer_set_addr_v6(&daddr, &sk->sk_v6_daddr);
-			hash = ipv6_addr_hash(&sk->sk_v6_daddr);
 		}
 	}
 #endif
@@ -329,7 +344,7 @@ static struct tcp_metrics_block *tcp_get
 		return NULL;
 
 	net = sock_net(sk);
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	tm = __tcp_get_metrics(&saddr, &daddr, net, hash);
@@ -813,15 +828,13 @@ done:
 }
 
 static int __parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			   unsigned int *hash, int optional, int v4, int v6)
+			   int optional, int v4, int v6)
 {
 	struct nlattr *a;
 
 	a = info->attrs[v4];
 	if (a) {
 		inetpeer_set_addr_v4(addr, nla_get_in_addr(a));
-		if (hash)
-			*hash = ipv4_addr_hash(inetpeer_get_addr_v4(addr));
 		return 0;
 	}
 	a = info->attrs[v6];
@@ -830,24 +843,22 @@ static int __parse_nl_addr(struct genl_i
 
 		in6 = nla_get_in6_addr(a);
 		inetpeer_set_addr_v6(addr, &in6);
-		if (hash)
-			*hash = ipv6_addr_hash(inetpeer_get_addr_v6(addr));
 		return 0;
 	}
 	return optional ? 1 : -EAFNOSUPPORT;
 }
 
 static int parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			 unsigned int *hash, int optional)
+			 int optional)
 {
-	return __parse_nl_addr(info, addr, hash, optional,
+	return __parse_nl_addr(info, addr, optional,
 			       TCP_METRICS_ATTR_ADDR_IPV4,
 			       TCP_METRICS_ATTR_ADDR_IPV6);
 }
 
 static int parse_nl_saddr(struct genl_info *info, struct inetpeer_addr *addr)
 {
-	return __parse_nl_addr(info, addr, NULL, 0,
+	return __parse_nl_addr(info, addr, 0,
 			       TCP_METRICS_ATTR_SADDR_IPV4,
 			       TCP_METRICS_ATTR_SADDR_IPV6);
 }
@@ -863,7 +874,7 @@ static int tcp_metrics_nl_cmd_get(struct
 	int ret;
 	bool src = true;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 0);
+	ret = parse_nl_addr(info, &daddr, 0);
 	if (ret < 0)
 		return ret;
 
@@ -880,7 +891,7 @@ static int tcp_metrics_nl_cmd_get(struct
 	if (!reply)
 		goto nla_put_failure;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	ret = -ESRCH;
 	rcu_read_lock();
@@ -949,7 +960,7 @@ static int tcp_metrics_nl_cmd_del(struct
 	int ret;
 	bool src = true, found = false;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 1);
+	ret = parse_nl_addr(info, &daddr, 1);
 	if (ret < 0)
 		return ret;
 	if (ret > 0) {
@@ -960,7 +971,7 @@ static int tcp_metrics_nl_cmd_del(struct
 	if (ret < 0)
 		src = false;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	hb = tcp_metrics_hash + hash;
 	pp = &hb->chain;


