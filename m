Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389534;
	b=H68fAhH1PQfrkIsHgTgNLkhCj4S+9ZIT7ofijb6w/eg8J/Z2GNVwE5RVz7evDbpTxQ7A
	 Kq9sas9n5i9OKziEzbDg1/dwfikmdPrb8WHy7yH4qUPFBlGJCZJfSGqNJmNCiHoKbOdFN
	 6hKF/isXs1Ar3sNfILYB1FzAta62QWxlx8/AK14zRPii5yskJKokqaWWjSPRSfsLH9YNc
	 cNYMmVgZ4b4C/HjO2RXJXsaDewOLJtZPw/CafWAluiFiI1fOZF9gnD8ckmOqzBZCyceNt
	 3eUHVQqnGIwBEOeCfmG6pl+hqfeE7nSvsXtLz+PL7NgXbNCQ9ILQyiIk2nPL1uVu4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gpj7FZDuF/I0zEpXcbLy6E7b5GU7HcroQW6+0q9frDc=;
	b=iOc4vW5yteAkBR/iZunTj8oa0KLUerh6PUrtZAUTdDpV/dObrvpz4hd+RndHSqhc2yvZ
	 vywjFt5RQEEUrN1NHggU+0/mF6MZ2x9JeZ9z1wYI7arFEzZJ9VQSybffQ0g0+W9x8LEKS
	 I7xga7bBBPQLbAmrEKECW2FkieqCasI7s9IvpfK/UJdvb7c5hETVGrOPZ7kqhaaXJuuHR
	 2T8OPNnMkQgyXvV4Rdb4vDF046fbXorgAZTRCDdV5MJxH1h9tPu6NjiD8IrcimsQxEkBO
	 wZdXDDTFTjJvXv3t01F1yqjwYXEj/+TaLLzdzLGiDBNoxi0onAjOxUN8lps6kuHgMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LjfjbxCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C74606A32C;
	Fri,  4 Dec 2026 13:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LjfjbxCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D761F000CE;
	Fri,  4 Dec 2026 13:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389534;
	bh=Gpj7FZDuF/I0zEpXcbLy6E7b5GU7HcroQW6+0q9frDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LjfjbxCmNBHazZ0+CDqiM0RPRvdGAM8S4JvP7VG9j1yVVVJElF1w26Vw4y3zNeXU/
	 CD5uk7xwIZEsneNNPADDo+sGPlQKp2AcwCRl6fZiETNqhl9+vJ9iAwGIT6+tWsoc8m
	 FtyEx5UVukBLLKWZf4SnNDjb4kD3Y5hfGXSpuC30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1030/1059] ipv6: Prevent rt6_insert_exception() for dying fib6_info.
Date: Fri,  4 Dec 2026 19:09:21 +0900
Message-ID: <20261204100710.650873042@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
[ sashal: Kept this tree's two-argument fib6_drop_pcpu_from(rt, table) call when swapping it ahead of rt6_flush_exceptions(), and left the differing nh_list context untouched. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_fib.c | 2 +-
 net/ipv6/route.c   | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 3e14bb641cbaa..c856bc8005f2c 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1035,8 +1035,8 @@ static void fib6_purge_rt(struct fib6_info *rt, struct fib6_node *fn,
 	struct fib6_table *table = rt->fib6_table;
 
 	/* Flush all cached dst in exception table */
-	rt6_flush_exceptions(rt);
 	fib6_drop_pcpu_from(rt, table);
+	rt6_flush_exceptions(rt);
 
 	if (rt->nh && !list_empty(&rt->nh_list))
 		list_del_init(&rt->nh_list);
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index ed828abac9b64..a82bff6f5bb16 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1723,6 +1723,11 @@ static int rt6_insert_exception(struct rt6_info *nrt,
 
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



