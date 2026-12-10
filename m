Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911094;
	b=frsYKJyFPoXWR2ES4xwxA1Fo1xWdzePMKEAbp2YLqRaxOICLZVzQ5AkKKMgTOMxQHpV3
	 YKi0o16luHE2DJapirBdLbSTgjsEaYWNwN6sMQEPzgpfK+GW0aotZuzXr2E4QeyDj3yqW
	 jq47aXiaG6bQ1HXHKUSVzYoG7n+Ze0fNeMumbMALDOBQDjAtIUyYq3a6dMCxNASpzvMJ3
	 aputQY2/cuTRd5UM4z+ACL7mcjwA8YVh4TWHzkIBQi92/4qcJEPpS7ogc9QMomcun2LAA
	 zR3kJaqMprH0YhnyKr7PrsTnMzvsSnrnzkU+5ADMAVtm0flmYSZjxTzrGqzdpEqh2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NInFH8bdT55aRsIeaBtsMIYObIEdUKopUOmtgd1NRM8=;
	b=upvefodZvmh90l+3BN8M4O+RdDKEwVVoV0uhPIvfU+/8pJ5dQsj2HfoTrG8m1ERsMrc7
	 Fv/JYjcse0qiMEh2k6h1Uv+VzHoQ8wMrhL2cKlo2b3cRdzTulkA3DK78oQHMoXZoq65tq
	 cwrKlffPETflBflbIGxPya8/hR39eNXYjPz9bVV0qRIv+E4d1ZVvf92PzqyEX5HeH33iq
	 U6eH2PaTcAQViatzISWx2wOouQDNuuSkBqDHDau35spXzdRL0rCJw+g/o2q7faosq7MGb
	 zBvPUn12gVS3IzTY4tY2+bzUNK+bVfDRdnf82TYpCZjJaAclWex3lu+OeDghhiM9XEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bawR9I8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE5E606A31A;
	Thu, 10 Dec 2026 13:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bawR9I8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538701F00936;
	Thu, 10 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911093;
	bh=NInFH8bdT55aRsIeaBtsMIYObIEdUKopUOmtgd1NRM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bawR9I8XivgNqpcjO/OWYeGVMHwFL9CPNggZB97fCBaEKLx4o9hyrRP0gvvIAbJrn
	 NWjHjf92jfHfDx1UPIbdJlN55eLX14YxE3TUfW2lqOnj6rzBqkwFVqBn3jIUNJ88mJ
	 GAQQPgvFJgTaUNaXqeue+rXaNv3OObglHJCsFtV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ralf Lici <ralf@mandelbit.com>,
	Xia Yan <yanxia@cmss.chinamobile.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 345/509] ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown
Date: Thu, 10 Dec 2026 14:38:12 +0100
Message-ID: <20261210134032.494146397@linuxfoundation.org>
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

From: Ralf Lici <ralf@mandelbit.com>

[ Upstream commit 2ff07dc136d6c9aed4fa63d7eeea9f51e187b623 ]

fib6_ifup and fib6_ifdown update the node serial before calling
rt6_multipath_rebalance. A lookup that runs between the two can select a
nexthop using the old ECMP upper bounds and read the new serial as its
cookie. The cached dst then passes dst_check although it was selected
from the old state, until the next relevant change.

Update the serial after rt6_multipath_rebalance, so that it is published
only after the routing state it describes. fib6_new_sernum allocates the
serial with a fully ordered atomic_try_cmpxchg, which orders the
rebalance before the serial update. The invalidation scope is unchanged:
fib6_ifup still updates the node and its ancestors, fib6_ifdown only the
node.

Validating dsts against the generation sampled before the lookup, as
proposed in "ipv6: validate cached dsts against the netns route
generation", relies on this order as well: a lookup that reads the new
generation must also observe the routing change it describes.

Reported by Sashiko while reviewing an earlier version of this change.

Fixes: d7dedee184e7 ("ipv6: Calculate hash thresholds for IPv6 nexthops")
Fixes: 4bc852006b62 ("ipv6: update route serial number on NETDEV_CHANGE")
Link: https://lore.kernel.org/netdev/cover.1795642432.git.dahern@nvidia.com/
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261126081353.55240-1-ralf@mandelbit.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/route.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 57892b98df70d..6c92c9f9c6dbd 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -4909,8 +4909,8 @@ static int fib6_ifup(struct fib6_info *rt, void *p_arg)
 	if (rt != net->ipv6.fib6_null_entry && !rt->nh &&
 	    rt->fib6_nh->fib_nh_dev == arg->dev) {
 		rt->fib6_nh->fib_nh_flags &= ~arg->nh_flags;
-		fib6_update_sernum_upto_root(net, rt);
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum_upto_root(net, rt);
 	}
 
 	return 0;
@@ -5013,8 +5013,8 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			}
 			rt6_multipath_nh_flags_set(rt, dev, RTNH_F_DEAD |
 						   RTNH_F_LINKDOWN);
-			fib6_update_sernum(net, rt);
 			rt6_multipath_rebalance(rt);
+			fib6_update_sernum(net, rt);
 		}
 		return -2;
 	case NETDEV_CHANGE:
@@ -5022,8 +5022,8 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 		    rt->fib6_flags & (RTF_LOCAL | RTF_ANYCAST))
 			break;
 		rt->fib6_nh->fib_nh_flags |= RTNH_F_LINKDOWN;
-		fib6_update_sernum(net, rt);
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum(net, rt);
 		break;
 	}
 
-- 
2.53.0



