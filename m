Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386850;
	b=lZn9d0+XP1mZxCXx024Aytw11qdFYNxWC38bWoL1KE7mUMfb90YJqWEOCfWeB/BFmwMR
	 kHKStp6g6fDO8zZfJEOVA4EFurlRILJ71seuzGvbUAaUoMYVfgfs+i0LPfP1ojuqJe4v8
	 x/6EtSJDtT8XOqp1L3QPE1FK6IWkjVK6E4t13dSCfo6ekXXyHOROruSRuStqtzaa448CX
	 nVjX2k9w/c9dM+Qdbr6+o0nW3J1KqhSqK6qt0y7g7fV6GLHV8W+FgwQsRwOlk704kFfr4
	 o6tsBf0+66kKYbdg8/GcJQN4m8V8IMHNx0rFc/7iyA/K67kQdOUegGlAqtdvY0w7LPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y/JTmuz0Qg6+I0R2pF1SmgwM0jmdmn9JEowlPgooUsQ=;
	b=JKBuMBnLjPQxCL/oZB15rzjdUxro7Z/Fq8pr+GzHK/JyhrQ1tXztWsULJZn5IWJbSPEJ
	 K6UjBLmFpEqxh2rCNZqCGypJxTGPLOogkQx0/Cqbix2QAAIhksT9TpdhvestON7L6/ak5
	 q2be1fKWxxVqXkEPeTOqH1wqN6evHcFyHIAwnEQvDudKglNA2Kql/cP//By+N/NevEoLB
	 dLPpE+sv9F4m6oL0fdzkQYURxO4HHQYOWS4omoWQxyBNUfxbBJqa7bYeD5FAnM8/+YHz9
	 yYQ+b9o+n7hK/7WbVzJKt7XiSLopg2Snexvfc4VDwCUzerqHuyuX32X1tXDEkss+bEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xIS372Cj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1490606A322;
	Fri,  4 Dec 2026 12:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xIS372Cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9CB1F000C2;
	Fri,  4 Dec 2026 12:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386849;
	bh=Y/JTmuz0Qg6+I0R2pF1SmgwM0jmdmn9JEowlPgooUsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xIS372CjwKezFy62q9hSkRFAMf3uYhmG/BRI3W7bARPvoKdZ3muQEYXFpjjrP8gjH
	 dYrE7V1qmy74NKw4gLRlx3kmvlEBbIhgmoh7vHkCJVMstS0yXnuXIR7ITRN8mgX4Et
	 z9Ks0Ba6Nn1aElvHQ4BRNE0Ez1KfTAkPNXOBD2eM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1140/1167] ipv6: Prevent rt6_insert_exception() for dying fib6_info.
Date: Fri,  4 Dec 2026 19:09:27 +0900
Message-ID: <20261204100731.880739081@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 0346ec2f080b40d95ed05b853bb9226289e75212 ]

Before the cited commit, fib6_nh_flush_exceptions() always set
from->exception_bucket_flushed = 1 under rt6_exception_lock to
prevent rt6_insert_exception() from inserting a new exception
for a dying fib6_info.

The flag was replaced with the FIB6_EXCEPTION_BUCKET_FLUSHED
bit stored in nh->rt6i_exception_bucket.

The problem is that now the bit is only set when the bucket
is not NULL and fib6_nh_flush_exceptions() is called from
fib6_nh_release() after fib6_ref has already reached zero.

If rt6_insert_exception() is called while the target fib6_info
is being removed via fib6_purge_rt(), a new exception could be
created successfully because rt6_flush_exceptions() no longer
sets the bit.

This creates a reference cycle between the fib6_info and the
exception route, leaking the fib6_info, its nexthop device,
and all per-CPU routes in fib6_nh->rt6i_pcpu, which stalls netdev
unregistration.

[   34.680602] unregister_netdevice: waiting for gre6 to become free. Usage count = 68
[   44.920675] unregister_netdevice: waiting for gre6 to become free. Usage count = 68
[   55.176582] unregister_netdevice: waiting for gre6 to become free. Usage count = 68

Let's call fib6_drop_pcpu_from() before rt6_flush_exceptions(),
to set fib6_destroying before rt6_exception_lock, and check
f6i->fib6_destroying in rt6_insert_exception().

Note that FIB6_EXCEPTION_BUCKET_FLUSHED logic is dead and
we can clean it up in net-next.

Fixes: cc5c073a693f ("ipv6: Move exception bucket to fib6_nh")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260918082209.2853582-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Kept this tree's two-argument fib6_drop_pcpu_from(rt, table) call when moving it ahead of rt6_flush_exceptions() in fib6_purge_rt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_fib.c | 2 +-
 net/ipv6/route.c   | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index d1fbe2451639c..8293645e0ece7 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1037,8 +1037,8 @@ static void fib6_purge_rt(struct fib6_info *rt, struct fib6_node *fn,
 	struct fib6_table *table = rt->fib6_table;
 
 	/* Flush all cached dst in exception table */
-	rt6_flush_exceptions(rt);
 	fib6_drop_pcpu_from(rt, table);
+	rt6_flush_exceptions(rt);
 
 	if (rt->nh && !list_empty(&rt->nh_list))
 		list_del_init(&rt->nh_list);
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 35a972c7072a2..86818b42d8e44 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1730,6 +1730,11 @@ static int rt6_insert_exception(struct rt6_info *nrt,
 
 	spin_lock_bh(&rt6_exception_lock);
 
+	if (f6i->fib6_destroying) {
+		err = -ENOENT;
+		goto out;
+	}
+
 	bucket = rcu_dereference_protected(nh->rt6i_exception_bucket,
 					  lockdep_is_held(&rt6_exception_lock));
 	if (!bucket) {
-- 
2.53.0



