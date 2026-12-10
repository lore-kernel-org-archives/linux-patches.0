Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912424;
	b=aCcq76wVYOVk7/7pcZVi0JyPjPFMuiAs5rXWlrWdb3jTneSb1DmGBn1JRxf72Y7LNVFe
	 RGla3FO7Obe+sAsLrKg6aAM4UopnKXkU2IuMIcQCnEjeeTjnjeEFovtVtXlSFKupnr495
	 mHjVG8o4xjfDqVCzvOuHF4u4b0TrkP2zdOdEj7xRYo8HG5QfrTWsvuVhviqHTpPmdpuI0
	 06xKc9KqRA1JAn2qwm0qDA+5aYZQfAtcdsusYVVrrmQroqISw1r959iXjPadA8rt6TnW5
	 Eg88xXtj/f2Gq14At0WWgY/nCRVZ3Gov/zR5P0KxIVB9VVGWe+tpUzlx7j1scmJRj3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zVmfOrbVCSODPwMTOxbmyWnihwUY9rbHzoljV9yzOlY=;
	b=DDYbHlBpYku251tMs+IWSZdTuR/CdDYiS/gNY9ZzAn3aU/HqfLXs0GxmNrWdhYhLTW/o
	 agcMhGd6S2cLf4GeITwBUdB5bFOC5ergtzOSASL5i+V2z6s+L2J58vcr4cCR+N51WDGi0
	 OqbFMK5gPMWm2qIsYiYD7rXxI6Ve3g97b+VAW6np+M8chgbcq2hDbszhfZTheETkvUOJR
	 qdr+eNOHjQQ95z4sb/L5czsbaFexNFCJ/v6c6wiMqWU0AaYeD0Sd0LVIzZHeV+sC2I7sd
	 Tpka4uUkYU6LMRBOZZ9J7s47RqpaEWVsOL6eSmgISEgLviFdJv2UPew796p2+TCCtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XnSUkvqi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6B1606A33F;
	Thu, 10 Dec 2026 14:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XnSUkvqi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBCB1F00A14;
	Thu, 10 Dec 2026 14:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912424;
	bh=zVmfOrbVCSODPwMTOxbmyWnihwUY9rbHzoljV9yzOlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XnSUkvqiyWfHxnfje17J1eAlsl/9oxBYqTwoyO1uRDqs+klREkah4LF6+W5tRqkIF
	 TjBFtQS4Q17cnbqpJMlsBULwvd+/O3dh/+TudAfIqsHNUKoRI6YiNdXcbvUeIekGJJ
	 zLQBsTfdCa/xLtIhOxZKxChZBHd40dSYfzZf7s6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 271/588] ipv6: skip walkers of other tables when a route leaves the tree
Date: Thu, 10 Dec 2026 14:35:43 +0100
Message-ID: <20261210134039.067762794@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 5e16fbd6c96b58d0684cf4f08c309cd114b66283 ]

fib6_walkers_replace_leaf() runs under the tb6_lock of the route's
table but checks every walker of the netns, including walkers of other
tables, which run under their own table's lock. Such a walker can be
anywhere in its walk: fib6_walk_continue() sets w->state to FWS_C
before it sets w->leaf, and the walker of fib6_clean_tree() starts with
an uninitialized w->leaf on the stack. A route delete in one table
while a link change cleans another one compares that value:

  BUG: KMSAN: uninit-value in fib6_del (net/ipv6/ip6_fib.c:103)
   fib6_del (net/ipv6/ip6_fib.c:103 ip6_fib.c:123 ip6_fib.c:2056)
   __ip6_del_rt_siblings (net/ipv6/route.c:4086)
   ip6_route_del (net/ipv6/route.c:4235)
   inet6_rtm_delroute (net/ipv6/route.c:5686)
   rtnetlink_rcv_msg (net/core/rtnetlink.c:7169)
  Local variable c.i created at:
   __fib6_clean_all (net/ipv6/ip6_fib.c:2315 net/ipv6/ip6_fib.c:2344)
   fib6_clean_all (net/ipv6/ip6_fib.c:2355)

A walker of another table never rests on a route of this table, so
skip it.

Fixes: c71099acce93 ("[IPV6]: Multiple Routing Tables")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/179561512100.3216623.16734853197511150282@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_fib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 5914d050252ba..094de7212b42f 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -100,6 +100,9 @@ static void fib6_walkers_replace_leaf(struct net *net, struct fib6_info *old,
 
 	read_lock(&net->ipv6.fib6_walker_lock);
 	FOR_WALKERS(net, w) {
+		/* Only walkers of this table are serialized by its tb6_lock */
+		if (w->root != &old->fib6_table->tb6_root)
+			continue;
 		if (w->state == FWS_C && w->leaf == old) {
 			pr_debug("walker %p adjusted by unlink of %p\n", w, old);
 			w->leaf = new;
-- 
2.53.0



