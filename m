Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911382;
	b=gxbKhldHoYrnJ3I4NxX5jXhiDmuC2aQGps2lG86gJAWhipkZP5jNDesKA6KmxtlU99mo
	 uaqqgEq4wJvbntVp7j31xU+s4uwFW2M9fhfPCBdpThbIYiPgW1wTOzjQAH/4Gvm35/kuN
	 jzd8rFvTAid0k1WOmQV4PkOGEVpgE0fGgaXkAMCdGTeOMArLZVNKoxjyv/r63Ar6gTWUC
	 y2VOxEcaPgW1oKa3Z2VL7RzelkqRGucviitNT83LFIJ595VrmscywFJIjLrWNjOC3VVzy
	 hQPiI49O/lfa4IK0rKSNOo2Ih1s9ShKQ+Iz2LkGjEAFaMN50MFxgjKaut+aQfeSO3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sw+VCUYcgfjXyBi9j2FunTnU++cRGitYlf/dBOK5pko=;
	b=jOQHzyDMUNnAWShEX2BR+3YoPGb9W0emODazUl66euyACDMuaSilFfoG+zItHods6DS+
	 FBNfTmfOf8y2k553YypkDrcDZt6tIpMOINCaTbv553ibmq++aD0Pz/7YuxXdCHK1dahq8
	 2iDPNM7NfD3aP2fwMQ0yohMuw03ge+4JN5IEdTIWPwxIVt+OAoQnRgZe+rXkfWBisQhqB
	 h2+R1064JfWcbs0bF/wVkNOj5u5MGnUDhpr3Ze38tS8uR/YbyLsn6NwhNSPizERqSkclV
	 dUl4QGkPZgAEH/AQyYJu7jJh/zwn2rtmAy/VppK6Ret65ERf+gAAk7gruBUhbVbVbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfygdmEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C57606A680;
	Thu, 10 Dec 2026 14:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bfygdmEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D97E1F00A17;
	Thu, 10 Dec 2026 14:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911382;
	bh=sw+VCUYcgfjXyBi9j2FunTnU++cRGitYlf/dBOK5pko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bfygdmEzKLySMi1DB9cgdxTNxPm4hD9MolIW02YLLMTncr7kbslhTXxQq3vO38GGg
	 jq2LtPg0weWhmHtj5kXnNs8Z74kq0pE/TSteAc2qssaYa4rtZ+2Rt++Zk+8FijbO90
	 L005TuRMnbUFN0AsHpEW9HUDJtSsxWKMnlkPvBw8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 445/509] ipv6: do not wait for a running gc in ip6_dst_gc()
Date: Thu, 10 Dec 2026 14:39:52 +0100
Message-ID: <20261210134035.136515496@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

commit 5584a17feee004afa77ffb0df938011d7239de87 upstream.

With more than net.ipv6.route.gc_thresh cached routes, CPUs that
allocate an IPv6 route while the route garbage collector runs can stall
for as many gc runs as there are CPUs waiting, with bottom halves
disabled.

While more than net.ipv6.route.gc_thresh cached routes exist,
dst_alloc() calls ip6_dst_gc(), which starts a gc run, fib6_run_gc(),
unless the last one ended less than gc_min_interval ago. A gc run holds
fib6_gc_lock with bottom halves disabled, and sets ip6_rt_last_gc, the
time at which the last gc run ended, only at its end. But ip6_dst_gc()
tests ip6_rt_last_gc before it takes the lock, so each CPU that passes
the test during a gc run spins for the lock and then starts a gc run of
its own.

Commit 2ac3ac8f86f2 ("ipv6: prevent fib6_run_gc() contention") in v3.11
fixed this contention, which it reported as soft lockups on a
high-traffic router with many processors, by having ip6_dst_gc() only
try the lock unless the number of entries exceeded max_size. Commit
14956643550f ("ipv6: slight optimization in ip6_dst_gc") in v3.16 made
ip6_dst_gc() wait for the lock again in all cases, on the premise that
the number of entries always exceeds max_size at that point. That does
not hold once gc_min_interval has passed since the last gc run.

The fix used here is to give ip6_dst_gc() a variant of fib6_run_gc(),
fib6_try_run_gc(), which returns at once if another CPU holds
fib6_gc_lock, and repeats the test of ip6_rt_last_gc under the lock.

Found and fixed with an LLM; reproduced on an unmodified kernel with an
LLM-generated reproducer in a 16-CPU KVM guest. Verified with the
reproducer and IPv6 route selftests (fib_tests.sh, fib_nexthops.sh).

Fixes: 14956643550f ("ipv6: slight optimization in ip6_dst_gc")
Cc: <stable@vger.kernel.org> # 6.18.x: 12eddc685744: ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
Cc: <stable@vger.kernel.org> # 6.18.x
Signed-off-by: Chris Mason <mason@kernel.org>
[willemb: add lockdep_assert_held() and WRITE_ONCE() on ip6_rt_last_gc,
 expand commit message]
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261201015652.38202-1-willemb@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/ip6_fib.h |    1 +
 net/ipv6/ip6_fib.c    |   44 ++++++++++++++++++++++++++++++++++++--------
 net/ipv6/route.c      |    4 +++-
 3 files changed, 40 insertions(+), 9 deletions(-)

--- a/include/net/ip6_fib.h
+++ b/include/net/ip6_fib.h
@@ -539,6 +539,7 @@ void inet6_rt_del_notify(struct fib6_inf
 void fib6_age_exceptions(struct fib6_info *rt, struct fib6_gc_args *gc_args,
 			 unsigned long now);
 void fib6_run_gc(unsigned long expires, struct net *net, bool force);
+bool fib6_try_run_gc(struct net *net, int min_interval);
 void fib6_gc_cleanup(void);
 
 int fib6_init(void);
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2449,34 +2449,62 @@ static void fib6_gc_all(struct net *net,
 	rcu_read_unlock();
 }
 
-void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+static void __fib6_run_gc(unsigned long expires, struct net *net)
 {
 	struct fib6_gc_args gc_args;
 	int ip6_rt_gc_interval;
 	unsigned long now;
 
-	if (force) {
-		spin_lock_bh(&net->ipv6.fib6_gc_lock);
-	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
-		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
-		return;
-	}
+	lockdep_assert_held(&net->ipv6.fib6_gc_lock);
+
 	ip6_rt_gc_interval = READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval);
 	gc_args.timeout = expires ? (int)expires : ip6_rt_gc_interval;
 	gc_args.more = 0;
 
 	fib6_gc_all(net, &gc_args);
 	now = jiffies;
-	net->ipv6.ip6_rt_last_gc = now;
+	WRITE_ONCE(net->ipv6.ip6_rt_last_gc, now);
 
 	if (gc_args.more)
 		mod_timer(&net->ipv6.ip6_fib_timer,
 			  round_jiffies(now + ip6_rt_gc_interval));
 	else
 		timer_delete(&net->ipv6.ip6_fib_timer);
+}
+
+void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+{
+	if (force) {
+		spin_lock_bh(&net->ipv6.fib6_gc_lock);
+	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
+		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
+		return;
+	}
+
+	__fib6_run_gc(expires, net);
 	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
 }
 
+/* For ip6_dst_gc(): neither wait for a run on another CPU, nor make a run
+ * before min_interval has passed since the last one. Only a run raises
+ * ip6_rt_gc_expire. Returns true after a run.
+ */
+bool fib6_try_run_gc(struct net *net, int min_interval)
+{
+	bool run;
+
+	if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock))
+		return false;
+
+	run = !time_after(net->ipv6.ip6_rt_last_gc + min_interval, jiffies);
+	if (run)
+		__fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire),
+			      net);
+	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
+
+	return run;
+}
+
 static void fib6_gc_timer_cb(struct timer_list *t)
 {
 	struct net *arg = timer_container_of(arg, t, ipv6.ip6_fib_timer);
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3381,7 +3381,9 @@ static void ip6_dst_gc(struct dst_ops *o
 	if (time_after(rt_last_gc + rt_min_interval, jiffies))
 		goto out;
 
-	fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire), net, true);
+	if (!fib6_try_run_gc(net, rt_min_interval))
+		goto out;
+
 	entries = dst_entries_get_slow(ops);
 	if (entries < ops->gc_thresh)
 		atomic_set(&net->ipv6.ip6_rt_gc_expire, rt_gc_timeout >> 1);


