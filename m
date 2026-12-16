Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438631;
	b=HQU750PH8D6dUoU8qDwXIc4lXYAyAOrLIQ6KwYw6m+nNif1pebylhhZwwYNjj4XEI1O6
	 yvzeUThIqa48siwB455Fcuqf/DnL49w2RQ0O709PT8d4gofPJJAR8DRV+UOPd9atSe0vH
	 wE9Rv2v2OaXK08nGFdNb5nTuuIo/PgO6uQdxpHFFi02B7K/97L+lQTE4tXqbjwbY7T89v
	 QNtklIDqOS5oA/RyIPW5EikfdZwmWL7ZlXOo6cWV+ixwpXPAPRDnL1+tr0oZ4woykbRJr
	 jABwGxtqRa906QWSKRMOlyXOddjhnXi+4aa0Z0Mq2zK7VMC9tqgZofe2za/Z8GTLB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qJKIpg6sAHvl+SBTXEc9zp5nnYREkdg2wPo/IS7rMZ0=;
	b=iDApKxRRKseRlkdCE0Kg2wjsYFz3GBDXeg8LZgts2NgVwV9weMEmQp+xfODKSCQmFKk/
	 DJe5u+mnN97O+PpL8TaeSy4/m0csGGDWc6oqHnhzfhA2/gci4D5hdLmQ5CQ6h3XaEG4Ow
	 JYAqJpNDAD6ATbvMoZ1kQMbUvlTWcE1CUaH8pUH0bd5yhN40uXYa/lgoSmIyHbkhU12Kr
	 iFfudYs1X514TlMuu7LiE6nkLb40GqrL7hVesbvT6i48XNjjmG0lMsi1QGTTiQBN0/FSM
	 2bSNPbkeeDwrl/TawoHgLEjsVImQ8VdhkFCUEPfkDS9xw+nTnoDkTP2990u83udaYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ry5vTCS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BB0606A31D;
	Wed, 16 Dec 2026 16:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ry5vTCS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575CF1F00936;
	Wed, 16 Dec 2026 16:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438630;
	bh=qJKIpg6sAHvl+SBTXEc9zp5nnYREkdg2wPo/IS7rMZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ry5vTCS6AnxhqHEHhIjyN71hg22RKSEIc9eoLCf+odpATRq9bD2/wJW9vNh9zYrZu
	 rvsiukth5ZFAqWlI4UMh1htE8g6LduBdfwgQUTePl2ym8UDRZRaKWXOO/dIbS5tWbf
	 7ou55u9iAGzAkVRa++bRQMIAEJRo+s5bGUi0ig+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 411/986] ipv6: Do not insert a route whose nexthop device left the netns
Date: Wed, 16 Dec 2026 15:44:30 +0100
Message-ID: <20261216145339.005546280@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1476,6 +1476,13 @@ int fib6_add(struct fib6_node *root, str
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


