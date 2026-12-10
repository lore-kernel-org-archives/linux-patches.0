Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914452;
	b=oNrS6RdJexfBXBJXUTRZ2dw/ML3oz9PZYbf4ULdw5pdrx5Xx8Pb3b3cL88aaODOLXyT/
	 OVXeoDEaDTyv/NMHovNcV9X0aHQEzmaqsGEuvjEhgz9Y0sXGxrKXBQuh6ZMYwmoPa9Uef
	 lP2hGZszIj+RKy7n8griTOa6EAhkwkZCMNWpg4X3MULYlLBwkYS34xxuQuBH6HGJHB5Ds
	 Rri9CUORx/7pzgtXHIj40O9EJKzZxJ0/ZP2QKmqk2zA2/mM/q1929XLWK2Ag2fiJnuSRU
	 VCXZytYPPLpiXtTZ7XXrx3E2qqey/wKMIMYCCm1/Mz4BcX+BJuUobWiMRUg8Q6P8V5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3/IJtltG8R27gpugdGPFfk1k8Xvnlry/QAJdga7eMk=;
	b=hDiGxlor5rAwCV65vhEtXgaptYZMDw4+QY+uHqGpXmnslsJLwmBeyFpB6kZZIOmj/JiH
	 BBAdouX8lCKZgFGnF98etiYthiUmINuTk89yUXa+39w/HrbJBk0PA0m+soLN0ZXKUJMix
	 PUy0z1QU0N7e2GKOaBfRgPHPsopuBkMB4W82SUoedQYaxBnrUcVgzgtdW2sWOb/ZHzjNz
	 sTX3oNL8Pdx/73IAFiWD0PG/aDkQ6TbssuB4ZHzoqIV8Dk5jY8yRs2WdkbsCp/5kwoYrK
	 Mom9+j5OJDW5ixKRda+QfbIkWTbsCSoNbIqPqjVH/lrpcGZ8GRPXzHJ71c+FkE76iqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvXKGqHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E53A606A31A;
	Thu, 10 Dec 2026 14:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GvXKGqHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00311F0092B;
	Thu, 10 Dec 2026 14:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914452;
	bh=c3/IJtltG8R27gpugdGPFfk1k8Xvnlry/QAJdga7eMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GvXKGqHd5Ij9FXSn5lYf4iKzhWdWcNHRuvwwfmek6su1fubLGQHN6qLeGVC4lcuVx
	 wSeeVxBf/1TO9HBrVTjZYk+6QppeP0y54n7NLWnepDh9gsP3hG0aXh2eVn2v/Pemc5
	 AkyubHe+cjIz2Atz7/iI7dC20Iap1Uf4lgqIWD0Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 274/592] ipv6: skip walkers of other tables when a route leaves the tree
Date: Thu, 10 Dec 2026 14:35:45 +0100
Message-ID: <20261210134039.420238293@linuxfoundation.org>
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
index 257318e8c4a40..1e55c0a2b5904 100644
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



