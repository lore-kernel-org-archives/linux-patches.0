Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916151;
	b=pDwlCSK9fqNDTd7WRT7BTcZNHHlmxN6NrGuCFVf+MEvDUG+weLZnD3f6V/1f6Xx57Mv6
	 3hiniCl68g5wjv0FonbRTgfeLYwBFR92olCoSC3n5JHEzZ/Z3Kvj9QCOU+2yCPr5Ay71e
	 PNI4k9iQZq1qmwUUUL/sm/omc7yUJtTpCsMHzuIUPcfuOoNp8/SixnWTvXv5v5vlNZC5d
	 KmXSSTDPUm/7ILfbydNklNPyEnXYPJDa8f9FEw2HkbjJjyAEDiyOJujAx/KqQQXSRfrw4
	 SgjuZtHo//TbCXi/bh8/sH7JJMiCSTU+mG2+RWzw14eJK8EjuB5NSuHNxL269pSxdnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wfqiuE7KmBy/Lekv1A0IlLX/+YBur4/+5rsi9OI4nyw=;
	b=r+K7AOffEdsKAQEnHTiyACIkyh6Ih4zWd73zo9jsxBJ8vLxdkWdfbymfh3mwa5WLP6WV
	 cDjfVdL4Eq9pZ1ChXTogBXu3n6M2KDJoRoJwfDjCVrRdFeiQ09qwV8KzUTcCE9b34hNdq
	 xg65rf2MFhoq0IgBj8yUaSZRD9OIku4kYgfUYD3XILIhwxerDaqCoThjhl1s7ilH15YZV
	 pzQmLotQStHNAYel3/pg9I2nAmlCIp0vD/XcjiAQ2+OAM0cfVe5/GTN4mfEW3TbzhjMnq
	 OxJLm6Ik6tmYirwNSU5d1dyx6diI880OgI52rsK2SeSMjSTj2q2prPbdHxXg3X+FdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kXomzGlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC31606A325;
	Thu, 10 Dec 2026 15:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kXomzGlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4F91F0092B;
	Thu, 10 Dec 2026 15:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916151;
	bh=wfqiuE7KmBy/Lekv1A0IlLX/+YBur4/+5rsi9OI4nyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kXomzGlSt2xlovY54+O078OA163ANcchTiz3JWaJmf8q42UTFpmUqLJuv/opJZGyl
	 dp2pcP/XsrgBkmS2KKicif4l+Db/Gsk5h21wymm99Gv8JCigJ6KUSoxaCuDkINN63x
	 MNwcUTwydOxxocIHlh7/mGTjuMyIjS7AQ68gojyo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jason Zhang <jdz@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 279/502] ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
Date: Thu, 10 Dec 2026 14:37:07 +0100
Message-ID: <20261210134030.580271126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit a0fe1a3f390a75152c7395fdf63fc39da77d7838 ]

When a device is unregistered, rt6_uncached_list_flush_dev()
iterates over uncached routes and switches the dying dev
with blackhole_netdev.

However, rt->from could be cached via sk->sk_rx_dst and
hold the device reference.

Then, unregister_netdevice() gets stuck with the splat
below. [0]

Let's release rt->from in rt6_uncached_list_flush_dev().

Note that ip6_rt_copy_init() could set rt->from even if
in6_dev_get() returns NULL (e.g. mtu < IPV6_MIN_MTU is
set concurrently).

Also, rt->from->nh could be replaced with another device
than rt_dev and rt_idev->dev, and in such a case,
nexthop_flush_dev() sets fib6_destroying before
rt6_uncached_list_flush_dev().

[0]:
unregister_netdevice: waiting for dummy2 to become free. Usage count = 2
ref_tracker: netdev@000000006fb9da8c has 1/1 users at
     netdev_get_by_index+0x14c/0x170
     fib6_nh_init+0x1ae/0x1950
     ip6_route_info_create_nh+0x15d/0x780
     ip6_route_add+0x55/0x150
     inet6_rtm_newroute+0x15d/0x1360
     rtnetlink_rcv_msg+0x606/0x710
     netlink_rcv_skb+0x14f/0x2f0
     netlink_unicast+0x71b/0x940
     netlink_sendmsg+0x595/0x840
     __sock_sendmsg+0x119/0x150
     ____sys_sendmsg+0x3e9/0x5c0
     ___sys_sendmsg+0x157/0x1a0
     __x64_sys_sendmsg+0x119/0x170
     do_syscall_64+0x109/0x330
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

Fixes: 93531c674315 ("net/ipv6: separate handling of FIB entries from dst based routes")
Reported-by: Jason Zhang <jdz@google.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261101064418.2055158-3-kuniyu@google.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Reused the existing handled flag where upstream sets release_fib on a device match. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/route.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index abda860cb6a21..b3c8cfefb6fd3 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -173,7 +173,14 @@ static void rt6_uncached_list_flush_dev(struct net_device *dev)
 		list_for_each_entry_safe(rt, safe, &ul->head, dst.rt_uncached) {
 			struct inet6_dev *rt_idev = rt->rt6i_idev;
 			struct net_device *rt_dev = rt->dst.dev;
+			struct fib6_info *from;
 			bool handled = false;
+			bool release_fib;
+
+			rcu_read_lock();
+			from = rcu_dereference(rt->from);
+			release_fib = from && from->fib6_destroying;
+			rcu_read_unlock();
 
 			if (rt_idev && rt_idev->dev == dev) {
 				rt->rt6i_idev = in6_dev_get(blackhole_netdev);
@@ -188,6 +195,12 @@ static void rt6_uncached_list_flush_dev(struct net_device *dev)
 						   GFP_ATOMIC);
 				handled = true;
 			}
+
+			if (handled || release_fib) {
+				from = unrcu_pointer(xchg(&rt->from, NULL));
+				fib6_info_release(from);
+			}
+
 			if (handled)
 				list_move(&rt->dst.rt_uncached,
 					  &ul->quarantine);
-- 
2.53.0



