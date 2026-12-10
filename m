Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910983;
	b=JEyS+Oidh+VNtQHpAA6LcS2MVQCRkUA8vkxXpc94bR1ntNJCkcaW3j5z8hBeZaYTPTFg
	 hkWxv9Z9kZhq/SV0oAEzs5Q32Lg7xUU54a7CdWt+GV8DaFqj2N1XK2fhEnFKLCgd6PoIf
	 MPDFcuVVRSYHbSvJ5Lu8k90LBMp5IHLGs3mNPxDEareqEic1Us2OJmAhNEKai/VSi9SNG
	 RjZPXzJwow7UQcqGWFnUD6SnwUCYF+TR5E2iqaInOu+53sW1H43wXDdKi/LdPSA8x1CPC
	 vS0Mkh6R+IXlEklAFIUH361iZZT3rBoqGIQJ82x5a6pUvqfGlgl8MMkbtKXDghDX3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dkl99M7oZLAdUWhah2vx2LG1Ia/2geuvvKd6sVlrBEY=;
	b=c9UNtnSkVuwXtbEXSKSNqqvSy5d1WoO7XIwxtS/KebUljcpsswWagHL4PonBbzRkMBMS
	 hUE/LrA/gJcKiCGBuA+j6QP4p+9qelQcLbZtviAatdrhDkSzbNGxLnjqwEG5b910VHrxL
	 sK+L1j1biRDA5/2qwPWaQMUd0mYEYzyDdiDn2q/RGc6uWra9CCzzciQe/VxiTq8sxVFhQ
	 dtDSTSYkYIE+Wv5E5EUxec6HKi7mc7+vWBtdOummRmLt9OSvJT+ZGQCX1ntmgjQsI50eu
	 9dpZkGlv6xpKd9+dbQlOubbPAVMeEWO8guX9CFm/8Af3jLdRry1ihNPfyTGoIMShjmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QyNL38/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847C9606A31A;
	Thu, 10 Dec 2026 13:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QyNL38/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80C61F00A04;
	Thu, 10 Dec 2026 13:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910983;
	bh=Dkl99M7oZLAdUWhah2vx2LG1Ia/2geuvvKd6sVlrBEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QyNL38/Qf6BQhhACTM8C00M8aEL6cP6jJwO7Mk39GEztrWhPxN14AKVJyD0659WDs
	 NReN0/+Pg8RYl8C/2+aKIk9uckboT5kLHNl37EiqH0UqSFm/thtA40WPQ2w4oRzaja
	 Vb+UA6vE6j7062XPOx2j+pkklywUBwe3U90NBJQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 306/509] ipv6: skip walkers of other tables when a route leaves the tree
Date: Thu, 10 Dec 2026 14:37:33 +0100
Message-ID: <20261210134031.463015005@linuxfoundation.org>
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
index e1d49897d6ab0..0d0748e31f571 100644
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



