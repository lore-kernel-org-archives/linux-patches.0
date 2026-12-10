Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917425;
	b=V3kFAnNXFd2os3u00hSFrTpG1F3j47oVo1hy9p2roXN+maG65Gx3xXrM3c9pmFoiEM8t
	 Rh1gOg7Akw5fQ2iS7m6bPDwn0ZrgMjGh4SfpmGBvsyZM03SBZYrQcFfvip24rTVJ8h3FA
	 xMK9b1Bf68HTxAI5d5WXtpzvJwASzmeTX0nZ42TJD3wxmiY1wNKHO7DABoiVSGWX376S6
	 QWtB103tFaIx8M+dk95MVlimxiCh8oAPrHbKekZkNeba+9Rnk+lo7yk5IaU4CjI8lDm0y
	 zsowHtPyJUy6xLebXoCwUbyzqYOMozfxV9TNOcmIUZ1sqJ5LlyCP2tUaw9Y82ZEyX3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=83PwgtiBaJZWyxL1T6Pf7eP4mgTUwZ69f3/OAaXNdhU=;
	b=AlvXAbBmi09vdzdtKjuGykYWdnM1CZpC1CgeRDRlByP/wOIF/uTL7KSM8e4SZ9JBE+nI
	 KPKi+vCP/hsL9Kh3Ve7FymZmwUtfTTz4uy7wwy/OQwnEZggyqqwQFPtiMKj9FxdYcKKpK
	 2UMpYEFtdCJ7Yq5Hzc22JfuLoUkvOqjGMTZZppIaHYIsDBxnpSofPB4ctI/cX4qOng0+n
	 Wtel4Yet+oD+E14/MrNLnTRLzjzSSXa5J/gX/hzLoRj53XenJnmPbuMiOSTHw8tgK6T+2
	 QrYA9dpOJFR6VTnCtOY8PMD1KxNjPpQbFJtDWFvuMuUDfCdJdrqNoXI2GYAgrvUas3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GGdgMCOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006DA606A31A;
	Thu, 10 Dec 2026 15:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GGdgMCOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA3F1F0092B;
	Thu, 10 Dec 2026 15:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917424;
	bh=83PwgtiBaJZWyxL1T6Pf7eP4mgTUwZ69f3/OAaXNdhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GGdgMCORhtDGK2yO5L52ecMLQ1UPdeq7h5VUR/mmgCJdvXapuqHxjkBc2pJjY2AEM
	 pxX8PW7jwskQ4cxgcDJEZc3Do2RUmSsz9njyUsC5aexC1QBqB99Q50OHZ03HyZlJLi
	 WxYD6m+vlaAnYbzws9o+TRM6dheJ4nUlypvfSPJE=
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
Subject: [PATCH 6.1 188/443] ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown
Date: Thu, 10 Dec 2026 14:36:31 +0100
Message-ID: <20261210134025.109962511@linuxfoundation.org>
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
 net/ipv6/route.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 91b97f1f257ec..7fc91454ae1f7 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -4792,8 +4792,8 @@ static int fib6_ifup(struct fib6_info *rt, void *p_arg)
 	if (rt != net->ipv6.fib6_null_entry && !rt->nh &&
 	    rt->fib6_nh->fib_nh_dev == arg->dev) {
 		rt->fib6_nh->fib_nh_flags &= ~arg->nh_flags;
-		fib6_update_sernum_upto_root(net, rt);
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum_upto_root(net, rt);
 	}
 
 	return 0;
@@ -4896,8 +4896,8 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			}
 			rt6_multipath_nh_flags_set(rt, dev, RTNH_F_DEAD |
 						   RTNH_F_LINKDOWN);
-			fib6_update_sernum(net, rt);
 			rt6_multipath_rebalance(rt);
+			fib6_update_sernum(net, rt);
 		}
 		return -2;
 	case NETDEV_CHANGE:
@@ -4906,6 +4906,7 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			break;
 		rt->fib6_nh->fib_nh_flags |= RTNH_F_LINKDOWN;
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum(net, rt);
 		break;
 	}
 
-- 
2.53.0



