Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434804;
	b=vcyI/6dkazTySu15vWGUK7nHLbRUnUPdJwSepcyKJ1bDnZ4/aJZ02/jfRBj7eBPoE6cf
	 +1hu8pqVcx9J9llnd1+CpNdEPHDh1jtxJfpuBxSNd4dkaQzKG7ObFKPHLqF0fqmCogV+p
	 Wy4vLWAia7EL6s2PWAtMJsBMGAK2cOjcttf4Z0seiVH8lmwn3nE3y3+HbDpJkN4SQNJPC
	 tyKHQj+Xlv+XmA/6FhaSHYZ5Gr/XN9KUPgLI/pdRhb+WJxFtFLJ+V4Ihy2LYMBiclGxMS
	 pCkcI9YLO/jr8RXM4dWHuUk7B0LbZYomgI4HABF40MGZlaJKwqriAX+geXiILE3BDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MiiHnDTgO/NgYTk1qPuywtjw880XnylLyOx6NKedRuo=;
	b=r1VJmzQr2bFTHl2DNZCo5ze1o0pqvWcgBBXKf4BdP7CjukltR+bq0nsgBwSN/XmvfIYX
	 rHc1jlRhDdNsATNZNTL8la139xdA68yBqWYgbEQ4BwnlOAH6LAd8cvrPonfjiQMINtELl
	 p97pX1HCqSX0jjGFnvO4hPYJgW5q92anFs4kBtPiAjYRQAsdY4tpREHPiC62Z/RQcMH9l
	 ghIQ7nJ326Qih+QX0GP8r+U32QV4da86h6q4E2ITu3dQ/cTJQ36b4xJr+IqCq0zCLDZ5j
	 ffNJPaxaT1uOpy2IgcNhWz32x8DXUKvFOO46tsCPMcjrTeZMq/JBShTic0f7JgaGOBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f3oXxDGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83FC606A31D;
	Wed, 16 Dec 2026 15:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f3oXxDGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303D01F00936;
	Wed, 16 Dec 2026 15:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434804;
	bh=MiiHnDTgO/NgYTk1qPuywtjw880XnylLyOx6NKedRuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f3oXxDGfRaFbiaGDQcOZ/I7PpHTiAaXF+pcub2V+xKPSFuB59vhOc9FcmVS/WUDDn
	 zv1pZyTvPRjBXCNt+RICpHNBZfAfwBLZAU++dNSYBWZR4Qzh6+G+JKTh90oYhmh5wn
	 LXOKvl6eJcR2s+vAUrsVOpCssf7jrYzWJf7UKOdI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0475/1124] ipv6: Do not insert a route whose nexthop device left the netns
Date: Wed, 16 Dec 2026 15:43:36 +0100
Message-ID: <20261216145354.371643970@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ido Schimmel <idosch@nvidia.com>

commit 542ad8622023155ced4f0b57d24226563a89d405 upstream.

Since commit 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in
inet6_rtm_newroute()."), nothing prevents the nexthop device of a route
from being moved to another netns between the time the device is looked
up and the time the route is inserted into the FIB. If the route is
inserted after __dev_change_net_namespace() flushed the routes using the
device from the old netns, the route is left in the old netns pointing
to a device in another netns.

Such a route is never flushed, so the device reference is leaked and
the route's cached dsts can be used after the device's netns is freed.
An unprivileged user can trigger a use-after-free of the freed netns
from its own network namespace [1].

Fix by checking under the table lock that the nexthop device is still
listed in the netns before inserting the route. The device is unlisted
before the routes are flushed and both the flush and the insertion take
the table lock, so either the insertion sees the device as unlisted or
the flush sees the route. Checking dev_net(dev) is not enough as it is
only updated after the routes are flushed.

Do the check in fib6_add() so that it covers all the RTNL-less callers:
RTM_NEWROUTE (single path and multipath), SIOCADDRT and anycast joins.
fib6_add() is called with BH disabled, so dev_get_by_index_rcu() can be
used without rcu_read_lock().

[1]
BUG: KASAN: slab-use-after-free in xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
Read of size 2 at addr ffff88811665af40 by task ip6rt_netns_uaf/155

CPU: 0 UID: 1000 PID: 155 Comm: ip6rt_netns_uaf [...]
Call Trace:
 <TASK>
 kasan_report (mm/kasan/report.c:595)
 xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
 xfrm_lookup_route (net/xfrm/xfrm_policy.c:3355)
 ip6_dst_lookup_flow (net/ipv6/ip6_output.c:1299)
 udpv6_sendmsg (net/ipv6/udp.c:1705)
 __sys_sendto (net/socket.c:2283)
 [...]

Allocated by task 155:
 copy_net_ns (net/core/net_namespace.c:571)
 create_new_namespaces (kernel/nsproxy.c:132)
 unshare_nsproxy_namespaces (kernel/nsproxy.c:234)
 ksys_unshare (kernel/fork.c:3321)
 [...]

Freed by task 59:
 cleanup_net (net/core/net_namespace.c:722)
 process_one_work (kernel/workqueue.c:3497)
 worker_thread (kernel/workqueue.c:3580)
 [...]

The buggy address belongs to the object at ffff88811665a240
 which belongs to the cache net_namespace of size 8320

Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm_newroute().")
Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAST.")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261207160121.679151-1-idosch@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/ip6_fib.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -1478,6 +1478,13 @@ int fib6_add(struct fib6_node *root, str
 	if (!allow_create && !replace_required)
 		pr_warn("RTM_NEWROUTE with no NLM_F_CREATE or NLM_F_REPLACE\n");
 
+	if (!rt->nh &&
+	    dev_get_by_index_rcu(info->nl_net, rt->fib6_nh->fib_nh_oif) !=
+	    rt->fib6_nh->fib_nh_dev) {
+		NL_SET_ERR_MSG(extack, "Nexthop device has been removed");
+		return -ENODEV;
+	}
+
 	fn = fib6_add_1(info->nl_net, table, root,
 			&rt->fib6_dst.addr, rt->fib6_dst.plen,
 			offsetof(struct fib6_info, fib6_dst), allow_create,


