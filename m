Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441574;
	b=Y+sUQk09KpoOMhWql+6LeQNXn1MUDgT25GhJgU4SepOrN6xnWEMbdgDYkXxwAqk4VtVr
	 L6WLhq6/mTWvs9JtBcre+KLnm9rxV3mhRuCd4dwpf0F+a/HK0zrDqd7R4yMCdrb2NBkGA
	 zR0TF5tvXoJr5qVbjNIGb7AXBLW1JC/+51kaQWaUnJOYpgdKXADPkkzA11B4ABjeJg9b/
	 KknHwYQG2db3YJ+pNa88FaJXbisBr7/g2p8Jvs/pcUhbp1bolEL5j3rVfbUnv+s1vHzRg
	 jspPcUo1k2fkDaP4CvjeBT6GbHAyqI9V0iRz11ZmoHNMsvvMykoDZdV0IVEaEWUvBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcE/VDWPNwrerRh/hfneomEm0/lmaTbijaZMaGWhg3E=;
	b=VhFZ/M1FvHDDRoLLxGTI/bJ+Quu90fLp2XsooeS453Aj/BvVR0tvLP/B6d+CMbg9/gKd
	 ACOz6UglQOc0wMQ9yOx1qzs08e5kMW/oZo1AvBgHXBlBIsteDR/sLoWh7EEkPcR+jzjOQ
	 tptX6tFUHU6IfKhtpsEoe/YaqUCjEBIFI0bUsVDVf/z/LwMnQcC7kq7ALfLLOp+v1wu5b
	 J+PfbVg4lr3TUJ326pmIF/JeHyV29ZRVrMILyEHoBFXapRK/5J5b4b2TgjbFE7l7PdhI+
	 t0yQpipk2eKFa4Okc696TtpwBCtSQsqoT6CpUODJytRAcxpCre2M3F1oerEfNpPfr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=REZgkx3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6113606A31D;
	Wed, 16 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=REZgkx3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172341F01565;
	Wed, 16 Dec 2026 17:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441574;
	bh=fcE/VDWPNwrerRh/hfneomEm0/lmaTbijaZMaGWhg3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=REZgkx3dygnpw8ekN5NoyZySZJJxJAVMZZyuHFHza82hFXde9/FGVOMCxswHo73Tq
	 69PPwbS4fIgZQpSMWNrnRg8g9wJ02oWZ1rHFbMzInjWsPBxKvIhcWHMAU4pgycyLqy
	 5gbymn+dEmLRQXWn9FTGSCouqI6A0bJUDd1r8dVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 466/747] ipvlan: update port flags only after ipvlan_set_port_mode() succeeds
Date: Wed, 16 Dec 2026 15:48:56 +0100
Message-ID: <20261216145318.651187464@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Wenbo Sun <sunwenbo@cmss.chinamobile.com>

[ Upstream commit 2dc773eeace2600d16e788d788e9e3b5e5b39cef ]

In ipvlan_link_new(), port->flags is updated before calling
ipvlan_set_port_mode(). If ipvlan_set_port_mode() fails (for example,
when switching to L3S mode without CONFIG_IPVLAN_L3S), error unwinding
calls unregister_netdevice(dev) via unlink_netdev.

While unregister_netdevice(dev) destroys the port when creating the
first ipvlan device on a lower interface, struct ipvl_port is shared
across all ipvlan interfaces on the same lower device (tracked via
port->count). If another ipvlan interface already exists,
unregister_netdevice(dev) only drops the extra reference and leaves the
shared port alive with the updated port->flags, unintentionally altering
the flags of existing ipvlan interfaces.

Defer updating port->flags until after ipvlan_set_port_mode() succeeds
so that a failure inside ipvlan_link_new() does not modify port->flags,
matching ipvlan_nl_changelink(). Note that failures occurring in
rtnl_newlink_create() after ops->newlink() returns 0 (such as
do_set_master()) roll back via ops->dellink() (which shares the normal
RTM_DELLINK path and does not revert shared port->mode or port->flags)
and are outside the scope of ipvlan_link_new().

This issue was identified with the assistance of an LLM-based code
review tool, confirmed in a User-Mode Linux (UML) environment by
creating a second ipvlan interface that fails in ipvlan_set_port_mode(),
and verified in UML that the existing interface's port flags remain
unchanged upon failure inside ipvlan_link_new().

Fixes: a190d04db937 ("ipvlan: introduce 'private' attribute for all existing modes.")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Wenbo Sun <sunwenbo@cmss.chinamobile.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261120032438.18789-1-sunwenbo@cmss.chinamobile.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted the patch context because ipvlan_link_new() lacks pnodes_lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ipvlan/ipvlan_main.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 1d7b9381839d1..b9b92537a942a 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -625,12 +625,6 @@ int ipvlan_link_new(struct net *src_net, struct net_device *dev,
 	if (err)
 		goto remove_ida;
 
-	/* Flags are per port and latest update overrides. User has
-	 * to be consistent in setting it just like the mode attribute.
-	 */
-	if (data && data[IFLA_IPVLAN_FLAGS])
-		port->flags = nla_get_u16(data[IFLA_IPVLAN_FLAGS]);
-
 	if (data && data[IFLA_IPVLAN_MODE])
 		mode = nla_get_u16(data[IFLA_IPVLAN_MODE]);
 
@@ -638,6 +632,12 @@ int ipvlan_link_new(struct net *src_net, struct net_device *dev,
 	if (err)
 		goto unlink_netdev;
 
+	/* Flags are per port and latest update overrides. User has
+	 * to be consistent in setting it just like the mode attribute.
+	 */
+	if (data && data[IFLA_IPVLAN_FLAGS])
+		port->flags = nla_get_u16(data[IFLA_IPVLAN_FLAGS]);
+
 	list_add_tail_rcu(&ipvlan->pnode, &port->ipvlans);
 	netif_stacked_transfer_operstate(phy_dev, dev);
 	return 0;
-- 
2.53.0



