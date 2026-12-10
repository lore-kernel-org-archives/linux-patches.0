Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912398;
	b=3UhSFQwVdTVLBpt3/C+l8tKxcWHDk9+FmuiWzn4BHgR+iHHo8f173E9gbj9NY5ZX5xeS
	 AS9Z/URWBp9rKQnHmN4u6mkNWEue2E4eB/0Sc/zESgGHvkr92tCdDhx0p38Z1D66ptbPD
	 e33MnXFGwLwHxHmtgJd8LQ9LDj76gG9Ok7P4YLaj0npoPeTxBvtOifCDPiOtaMi7Dsgvh
	 EAOgT1kRhjdq7gxKtUv45zvWtF3ML2F0t7sr/D9xJh9Ei1/WiPXU4N7xHX2SsK2VYG7B+
	 KZhABSDlO5Z7KK99kSSocbuRqPPS09b6Vpwns/G+FlrBEy0OLo5WjwO6vN4IyfBGymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wU3GN9iRbmjBBmI1DCclO4NT+2cPtOq/YfhhTA001UQ=;
	b=QhU/cPedv3i6Npk9GIrBWio09nnA8VbNczmagZ/MJFWqYK9Q0upGAFRLnBDKRGSwntTH
	 uoKgheQd7SMUEyQqjtnwk8Yc2MoPyt3PoeYs8L9zN3jqqHr00rP7DaSvUUOxEhO2fTEdF
	 isy05AdMT7VyqnpIG0hAjsJNJjedl6C4zfmcVedYr4uvMCDJy3oU9NFnv5Nt+CD1BK7DV
	 pYLt/5hZdnoIoJfg5pkVCH8HrkSvFs5NnW9j/QH+d0YCLvLKHQ5cHJGYUbvuxrut1jcWD
	 2wMBtatNst6Tq1IwkkKm07Dcu5sU7FIF5Uzt6IRQPAnNtdFMlgJeQTEGLKPhg0GslRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t2qdT2M5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C18606A31A;
	Thu, 10 Dec 2026 14:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t2qdT2M5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DEEF1F0092B;
	Thu, 10 Dec 2026 14:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912398;
	bh=wU3GN9iRbmjBBmI1DCclO4NT+2cPtOq/YfhhTA001UQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t2qdT2M5POM9XFJ6fpTWczJMuOWi3FhKyqaDaEAN+32lRndx1d+nLohH6vMmQ1/u9
	 qYdWZdenXeNuz1o7ElU3+ZWTfxUoR1UqbJjQYl9/VBixR8DsfX5ED1ghB9E+3OZv+v
	 N9dFddheJA2gbPvRHGP8XdARXWjGUiShKrAy06FU=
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
Subject: [PATCH 6.18 299/588] ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown
Date: Thu, 10 Dec 2026 14:36:11 +0100
Message-ID: <20261210134039.727797317@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 26de3c09fd2ba..d781210633010 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -4870,8 +4870,8 @@ static int fib6_ifup(struct fib6_info *rt, void *p_arg)
 	if (rt != net->ipv6.fib6_null_entry && !rt->nh &&
 	    rt->fib6_nh->fib_nh_dev == arg->dev) {
 		rt->fib6_nh->fib_nh_flags &= ~arg->nh_flags;
-		fib6_update_sernum_upto_root(net, rt);
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum_upto_root(net, rt);
 	}
 
 	return 0;
@@ -4974,8 +4974,8 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			}
 			rt6_multipath_nh_flags_set(rt, dev, RTNH_F_DEAD |
 						   RTNH_F_LINKDOWN);
-			fib6_update_sernum(net, rt);
 			rt6_multipath_rebalance(rt);
+			fib6_update_sernum(net, rt);
 		}
 		return -2;
 	case NETDEV_CHANGE:
@@ -4984,6 +4984,7 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			break;
 		rt->fib6_nh->fib_nh_flags |= RTNH_F_LINKDOWN;
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum(net, rt);
 		break;
 	}
 
-- 
2.53.0



