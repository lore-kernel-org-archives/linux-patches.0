Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914521;
	b=kmQ2MedQdD0P6RQoVgfFUHIR9FFUQrkpW5h3KGddpXKYSJ+fPEt6SQvn/6OOZBng9x72
	 Y/IWzrV+aQqZ7L2S9CN4znm76FI+w9aK/kXmDY37fW+uIlaNArNi804k0XSphc1UAaKm+
	 wATpC3zrUrCTCbTL0U4SEwgMWGxicCFYfgjIYjM0Z7N0/BbiZkmUW9/02dYEcIjyoX2Pk
	 29Z4gQXteNZ3MeuXz2tH109BRXAEAy4jEKPyUPhYCp9iDpFyrl6LfbznqNi9mcHMzFfpg
	 ASR5zIIQYm/E2hT4y/pfGeV303Xsear4rJ98nta3IrgvNQnSe3B57Hn0sUEeo0HKsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvh+GeDCflfE5bA3fDjUfEysSjOgY+IEkceNBLqeFZk=;
	b=UfXBR4QfA/yiSqUxR0L2g5C+pXji+qivU22jkyPKqIh+5Kpdcq+oQGPaOpH65ra0HD2x
	 yb1TFXFpZ1LBL+xKmTlHp2xfYxwUjc09+5SfVNBlIXbwW0ta2CoQqzEfcqdGI1BOodRS+
	 d27G/nEqrpb72srZ/6AW4q4NXmKqEg+JOTSR8SDr3+vymd7UiGhD+lKpOrM4p8aGlckk8
	 yvCxb1APTYbjaw2GvN/UG27Se6eet8N24YSD4yy/1BVfqIskwfpocoXSQVNpE7CO5P5Kz
	 kv8eS2BrXkPNXgXz1+CPagoZUJU9AS4uUhG2TKSss0XRFn57dxNuS8rNtyAWk8S8V2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ECORdNov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7386606A32D;
	Thu, 10 Dec 2026 14:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ECORdNov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6B71F00936;
	Thu, 10 Dec 2026 14:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914521;
	bh=rvh+GeDCflfE5bA3fDjUfEysSjOgY+IEkceNBLqeFZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ECORdNov8ZXTxupuFp3MwncL+ra982QWF/cAbvrxXUg1bHElRQc/8RjhMTK/zxZj1
	 ANd0LBs1SPQQU+0Bg7JG8mxEhKzdXEqbquA1TlpIs1ssNd+nbfhMPZAdQb0Wyidrbo
	 eJcYp7c70qxQvNOhToK8GHwCkk13m0C3pvba/Zj0=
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
Subject: [PATCH 6.12 296/592] ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown
Date: Thu, 10 Dec 2026 14:36:07 +0100
Message-ID: <20261210134039.945367355@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 4f5693ccff9b5..619dd2576dbdc 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -4814,8 +4814,8 @@ static int fib6_ifup(struct fib6_info *rt, void *p_arg)
 	if (rt != net->ipv6.fib6_null_entry && !rt->nh &&
 	    rt->fib6_nh->fib_nh_dev == arg->dev) {
 		rt->fib6_nh->fib_nh_flags &= ~arg->nh_flags;
-		fib6_update_sernum_upto_root(net, rt);
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum_upto_root(net, rt);
 	}
 
 	return 0;
@@ -4918,8 +4918,8 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			}
 			rt6_multipath_nh_flags_set(rt, dev, RTNH_F_DEAD |
 						   RTNH_F_LINKDOWN);
-			fib6_update_sernum(net, rt);
 			rt6_multipath_rebalance(rt);
+			fib6_update_sernum(net, rt);
 		}
 		return -2;
 	case NETDEV_CHANGE:
@@ -4928,6 +4928,7 @@ static int fib6_ifdown(struct fib6_info *rt, void *p_arg)
 			break;
 		rt->fib6_nh->fib_nh_flags |= RTNH_F_LINKDOWN;
 		rt6_multipath_rebalance(rt);
+		fib6_update_sernum(net, rt);
 		break;
 	}
 
-- 
2.53.0



