Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443463;
	b=mcrDtCB1XG8htO0yKvWz5G/iqtJUVkU7f99iLDuqMlZhCuYPtdTXV0gUg2wirOi+cSEM
	 /JHQJ2vXjzfTHQKNucimEozjLo4v9+jpBysgLP2GdmHNP7n0BBYQMOdeZN74Cx/ETnBhF
	 /k9deaaNKSlaw1vlR1ipH4EBrqzaIF55BSHLNdtlKSz6yMfid3Y2APCtx9gBC7CPyRO1w
	 681h7absyhi1AHjzv+yekb6yNgphi63JpfTkdSzaWo8mX3vbmNrAPPbRHkTSFLNjh/v59
	 S++zv4SAh7Ccaw2Qg5h0CAmDixOC9WPDkouzTjqU5H07hpHFbNaS8jJr4c9SLCLLPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gJNzRwzmmioUd/OjnmX95ipZ+81CNJFd3NVvEdht8D8=;
	b=OGvz+AophPh13Vrm346Z40o0yZb1kDMRqisfHAtxLmu/EcWD8IOn48UKw+vnxnb4UshE
	 sauWaE4WBi1R1r1Ib85OujX2SIQQqvP+wUeo7M/YBuIRUS9aoKjTYrnKld6QnizJJI0iA
	 V5bTw/QpAO2xOs/o6PFgYBg2XeKha39AibxTDSssE9La2+IIrXd/slQ8HNKNcUlnNAK3W
	 3iMng1ZkkRGZZWxHQxs64/fJsVzj1akO/BDrRN4Ta4cXsGfJvQaNtDSvQmYfY4h/32EVr
	 ooWYtbYA9C775UlxL0wF32m+H9eizUhXYinnc4flO/yiHjwO70tf1PSJm4/CzfUDOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tpzPFEux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3135606A31D;
	Wed, 16 Dec 2026 17:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tpzPFEux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8261F01562;
	Wed, 16 Dec 2026 17:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443462;
	bh=gJNzRwzmmioUd/OjnmX95ipZ+81CNJFd3NVvEdht8D8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tpzPFEuxY96b4Zc0zO7nF++mAeAsZdfIdvjlHVUPIqUaqCqOL9XWZ78vyO4wjgNOY
	 sgSCAsAaUV1uO3iXCzm1P6ca2Sd2NJFK1MjEm1VFbTURGME0xah8NewIb0rWWMdv3T
	 AIRNwFu2db8OPLBAGjNaBbu9suJ9WJbV37J4Tk4g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 393/631] ipv6: skip walkers of other tables when a route leaves the tree
Date: Wed, 16 Dec 2026 15:49:29 +0100
Message-ID: <20261216145304.472651200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 12d59e1402b7f..8b1908f23d1ab 100644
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



