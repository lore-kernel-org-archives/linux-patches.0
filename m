Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386442;
	b=GVI2A1qAPFYnHtdajNl+Dl+VwHq5i0TkT7u88CVDkCFqfTgP/8WPT7zjmQms7CxnDPXg
	 o6aOx+usR/OJQ0zYTvqLQetG4Jn5m1DXmLB4/6NHSHKdRi6RFmPFVv1Aei/ko96G5wQr2
	 m736j0dsnKZEFkXcmby6smXUJf3jl4qB6oY20f2x0VFSt+UPNqT0mIU1C83Z8LPoJrSia
	 /693vLMae6sYbasjDsxyvzBCcR4/TIawBMzGrwgWJFSSE9dB6LYT96maijjEiytE+sED0
	 seKrkPLYh43mk1whG3UC1f41cn1O1wgectU+0zuHVE93sAIcXFGpPwiDCFIINFkLbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=STjE5qM0LBp0Eu3IS81xIXAUhX3uvfmrbCzKPgk1CIw=;
	b=p7tH8LJtEHoxGuoKCGRwWsojPavDTAvmQIU6xk8PFCwRItSAWn2wUqvOsN+qMvgFwKZ0
	 zoWyi1s6Zd9Pdhp+8ziyUR7ftaMFwDSL5vH4/0x7FHz3KmpbeQlXktvwno8RUXufFG/1j
	 bSeaLtIhPkymgAnomsD0gfEK8PbSRxQ6udrYv8/bz+rgzzG445hZUixmGkEFhf+2IRl1O
	 0Q3WxD9T2QaJIV7oxYZtUWh598bOWlBiMeO+sitWaCupBU17iPQ1QvEDSavWxQZxaGDXS
	 Ih+XzFn4yAbjqXBlv9MaL8azB+7Pp1rBhZM2k0Ktv5Sc/KLpTjCiOL5sZ2BWDO0oKsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAj4BpXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C31E606A322;
	Fri,  4 Dec 2026 12:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAj4BpXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40241F000CE;
	Fri,  4 Dec 2026 12:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386442;
	bh=STjE5qM0LBp0Eu3IS81xIXAUhX3uvfmrbCzKPgk1CIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAj4BpXclOuBjr/wHlLHB9kpKbno7bquvzrmlgxpI7QIg2ve/qf0RisGXO+jTlyEh
	 sP+kTNCodUnOxfDiuQMYp/ELs/STRvFAhLSq1UCZcfvQXyNUNW/OJLQE4nv/SF8yX4
	 c78eb5VLLG0+JDVn0kH7pdV57cUuNVnXR3Q2N3FI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0964/1167] ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()
Date: Fri,  4 Dec 2026 19:06:31 +0900
Message-ID: <20261204100727.302629262@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 58f419bfa4c3a6797246a7c4e53a535ee34372ae ]

igmp6_group_added() and igmp6_group_dropped() build a link-layer
multicast address in an on-stack buffer with ndisc_mc_map(), which
fills a number of bytes depending on dev->type.

dev_mc_add() and dev_mc_del() then use dev->addr_len bytes of it.

Since IPv6 multicast joins and leaves no longer hold RTNL, dev->type
and dev->addr_len can change between the two steps, for instance with
TUNSETLINK, or when bonding or team change their type.

If addr_len grows (eg ARPHRD_ETHER -> ARPHRD_IP6GRE), dev_mc_add()
copies uninitialized stack bytes into a netdev_hw_addr, which can
later be dumped to user space by /proc/net/dev_mcast and
RTM_GETMULTICAST.

Zero the buffers.

Found by Sashiko AI review of a tun patch, by code inspection only.
Kernels built with CONFIG_INIT_STACK_ALL_ZERO=y are not affected.

Fixes: 1767bb2d47b7 ("ipv6: mcast: Don't hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP.")
Link: https://lore.kernel.org/netdev/179512665919.3136.5931555157250030152@kernel.org/
Cc: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261123124458.205233-1-edumazet@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/mcast.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index 971603ee89799..a1b3c430f2b24 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -712,7 +712,10 @@ bool inet6_mc_check(const struct sock *sk, const struct in6_addr *mc_addr,
 static void igmp6_group_added(struct ifmcaddr6 *mc)
 {
 	struct net_device *dev = mc->idev->dev;
-	char buf[MAX_ADDR_LEN];
+	/* RTNL might not be held: dev->type and dev->addr_len can change.
+	 * Make sure dev_mc_{add|del}() do not use uninitialized bytes.
+	 */
+	char buf[MAX_ADDR_LEN] = {};
 
 	mc_assert_locked(mc->idev);
 
@@ -748,7 +751,10 @@ static void igmp6_group_added(struct ifmcaddr6 *mc)
 static void igmp6_group_dropped(struct ifmcaddr6 *mc)
 {
 	struct net_device *dev = mc->idev->dev;
-	char buf[MAX_ADDR_LEN];
+	/* RTNL might not be held: dev->type and dev->addr_len can change.
+	 * Make sure dev_mc_{add|del}() do not use uninitialized bytes.
+	 */
+	char buf[MAX_ADDR_LEN] = {};
 
 	mc_assert_locked(mc->idev);
 
-- 
2.53.0



