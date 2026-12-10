Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914778;
	b=Lv5a6Z79ZFw9lZpG0zStzi2J+i/dY1v20rgilPqL9VG8VKEfPDXImfnprQ7pSlF71GAF
	 94WS40+VTfAHjQ4C2/julfEAQLZGRTGbUGKtcz44dzxkqAjzmHUyi869JEBuGZ23lY1b7
	 YGlO+W2pcKn2wKRHGKn3NpFHW2QKzxGBCz6qA92gsvfMUu328UD6USDIK/PA+pOxXhOve
	 u6HUFW3lIkxOihodok2uuTURftIyqhKE3SQN0sM1Jc3+tJtI+B4ndu8oaxkYm9VWJQkJA
	 LWqen4N1R7mCtN2lD6pct8w0OdEFDnbQSFnxqzDzusF6RafVhj7FosEhdaRC84CmQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LKsiXJQpyVNyfEwDPn4dQuO+/zCo6unStfcDNosAWqk=;
	b=wHiJKvQ0lnTUAzcyyd1DRgBiMbOS4BVFfSmoz+J+bBFMf8/P2Vu471UoNydNT51MldX2
	 P76tqWDiEsFuQs7tq8NWH6d/Lno/LE0PdWZq71/Ll+2f3CZKWVAlsljwbAgYQQZpViijx
	 V9u/TdKcyFMXQncWOk3swdaoWsVbDjcbCwRZoHKr97UxcSZnCT01yp68SR8h3yxiK7b59
	 K0wRmILo3yrThyi4XwzSDYztx3c9+5LZMKokX28m+/lyD7kKRzrb9i1nppLz60lLXeNKQ
	 BaZThOE017M7bobNraBItva4l2qOH+IiAaKeToEcX7c25c/oQAlCHWUAhUp4f3E8L3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYzzrYIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014D0606A31D;
	Thu, 10 Dec 2026 14:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYzzrYIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C621F00A13;
	Thu, 10 Dec 2026 14:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914777;
	bh=LKsiXJQpyVNyfEwDPn4dQuO+/zCo6unStfcDNosAWqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XYzzrYIvlx1PVuTGJnhOGTYX28LLNiIckAjJYSA0iX6QITlbPbGe4aN3x4qbY8DRv
	 beZ4b+lIhkV3hPTxIiOe8SCIEj+nNdeVy00jI2ba38HckPl8DiNZbCmEUNtz0tU8Lj
	 9nJXhMlw7dbn4NJ98v7YPaRDTVh6+rSMRLbaA0kI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jason Zhang <jdz@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 351/592] ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
Date: Thu, 10 Dec 2026 14:37:02 +0100
Message-ID: <20261210134041.273864150@linuxfoundation.org>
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
[ sashal: Adapted the hunk to the older rt6_uncached_list_flush_dev(), which is static, always has a non-NULL dev, and uses a handled flag, instead of the dev ? conditions and blackhole_netdev check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/route.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 619dd2576dbdc..14f115372a5fc 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -173,12 +173,20 @@ static void rt6_uncached_list_flush_dev(struct net_device *dev)
 		list_for_each_entry_safe(rt, safe, &ul->head, dst.rt_uncached) {
 			struct inet6_dev *rt_idev = rt->rt6i_idev;
 			struct net_device *rt_dev = rt->dst.dev;
+			struct fib6_info *from;
+			bool release_fib;
 			bool handled = false;
 
+			rcu_read_lock();
+			from = rcu_dereference(rt->from);
+			release_fib = from && from->fib6_destroying;
+			rcu_read_unlock();
+
 			if (rt_idev && rt_idev->dev == dev) {
 				rt->rt6i_idev = in6_dev_get(blackhole_netdev);
 				in6_dev_put(rt_idev);
 				handled = true;
+				release_fib = true;
 			}
 
 			if (rt_dev == dev) {
@@ -187,7 +195,14 @@ static void rt6_uncached_list_flush_dev(struct net_device *dev)
 						   &rt->dst.dev_tracker,
 						   GFP_ATOMIC);
 				handled = true;
+				release_fib = true;
 			}
+
+			if (release_fib) {
+				from = unrcu_pointer(xchg(&rt->from, NULL));
+				fib6_info_release(from);
+			}
+
 			if (handled)
 				list_del_init(&rt->dst.rt_uncached);
 		}
-- 
2.53.0



