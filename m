Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436728;
	b=XWskQ+vcN1pvkY+Iw2mSn5lhVvZU6SaSgMAuz6DIndLMfxFB7X709BLO0EnrO1eJQS5i
	 Sj1Sgso28ZySFsiJsZtMP/RvvWYWY4RIcBwVieKP4VILejfk7u+9qe7lVnK3p0L3LGfYZ
	 LWf6yYv6B9yPAyfoJ6qWbilIWRMBlqJR6llgJt41d6k10GwUIYOjpKePmNtbj7sFKYJUu
	 efDWpn8t2rW0mFaLSQntYJ4oODn9z3TrcowNOQf0WfsoDFI20oggkwrjO4D2zUiiSQ6H+
	 rltL/7eRNlAH9dowDfKCjGj5YOD6c3dLpmlWJuV+s47nywIuzHXyES+a/0rOZMeqbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wlYucRdnbn2qNxHi2wO7hc9Hph6oFk2+4aUkW6UcBgs=;
	b=Ubw33vkLA8UPEPjM+9RKmj6UYCm0W+uDKiFmg2WhohOWMoUmZHfnIl6zKPiCekkXI1nI
	 o3p/q6IXsSXK9q5o/+VIbz4DQscjrblG5BYTxz6UUluZyiA3ktEImpogecoPfOfCAm0NM
	 r8zgMQBclvgKz25fQwAmqpzj5i+hWlwetvy9GIoDRpM2Td9+ttDVCO06okP1RsekNn9Jp
	 MZ4XQ7zGGhi1FuZ58rE15dBLQjIXO9fv+F0dbYAuKWTFc7ie8ItA5/Tn96IBbqD+uAuAj
	 vKVjlUYvwOFa83LurUzoJm7cml4WPQc+p/WCRnxyyzWpLozlFi71VEotR0z6oki9Jrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LhZ19LB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC70606A320;
	Wed, 16 Dec 2026 15:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LhZ19LB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C8D1F01562;
	Wed, 16 Dec 2026 15:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436728;
	bh=wlYucRdnbn2qNxHi2wO7hc9Hph6oFk2+4aUkW6UcBgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LhZ19LB6ORfG45KhXsviaaZu/Dwi2cYSue808NaKCPGiewiF9H3RJi35PSVshOEjc
	 UFvzNr+v6VIoaF7RtgPdCL8EY4sZ79kM9s5xxy+OHrLjTiU6gVHA3GUnkllthVusMy
	 5tFrtX9fiI4p+WRCZiJW/i4Y3nk5/w7zY8v8RJgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 037/986] ipv6: do not wait for a running gc in ip6_dst_gc()
Date: Wed, 16 Dec 2026 15:38:16 +0100
Message-ID: <20261216145330.428711487@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 5584a17feee004afa77ffb0df938011d7239de87 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/ip6_fib.h |  1 +
 net/ipv6/ip6_fib.c    | 44 +++++++++++++++++++++++++++++++++++--------
 net/ipv6/route.c      |  4 +++-
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/include/net/ip6_fib.h b/include/net/ip6_fib.h
index 9f8b6814a96a0..b3b77f46770c4 100644
--- a/include/net/ip6_fib.h
+++ b/include/net/ip6_fib.h
@@ -510,6 +510,7 @@ void inet6_rt_notify(int event, struct fib6_info *rt, struct nl_info *info,
 void fib6_age_exceptions(struct fib6_info *rt, struct fib6_gc_args *gc_args,
 			 unsigned long now);
 void fib6_run_gc(unsigned long expires, struct net *net, bool force);
+bool fib6_try_run_gc(struct net *net, int min_interval);
 void fib6_gc_cleanup(void);
 
 int fib6_init(void);
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 90e48c846b595..2acf01c49b313 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2444,34 +2444,62 @@ static void fib6_gc_all(struct net *net, struct fib6_gc_args *gc_args)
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
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 89aca902f9760..c3ddfc8569127 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3370,7 +3370,9 @@ static void ip6_dst_gc(struct dst_ops *ops)
 	if (time_after(rt_last_gc + rt_min_interval, jiffies))
 		goto out;
 
-	fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire), net, true);
+	if (!fib6_try_run_gc(net, rt_min_interval))
+		goto out;
+
 	entries = dst_entries_get_slow(ops);
 	if (entries < ops->gc_thresh)
 		atomic_set(&net->ipv6.ip6_rt_gc_expire, rt_gc_timeout >> 1);
-- 
2.53.0



