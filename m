Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915976;
	b=toO+MwDUvEKeQOCM2y4TImOmWaa9T56cxBv/2/S0Si3aflBmNv1tjr8ZVhD/+4U1ilVw
	 IrcNHRZ1tAIqIiB3S1oIpx9Wwosq9JG+L5N1nqdSDhGwHNBNhm1WqBzZbo8U63ooVY01Y
	 x5/o9pxH1tZRRh42QjAWIEoDClhfY2OiI5D0yEnphedqHKqLmuvHMyBlZkhx7FEgelt+X
	 LjcCwxbEOGlFpi+d6HxULEANwTNT0F8MEjNqKJHjLvC0VTmY0HA/b6Te+mMW7scMerdUb
	 E8yHjdzkp1GLkonn8QmNILO3AOMrYMFcwct9b7lMIdvlhHeNZVrEgduAYP8GfZVd61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1Z9ANSNIZgj1o7n6AM9B2aW0YP3l3vpkRZdXLtFFuw=;
	b=14UaPcbpdoYuFoFzjbcfRhj0vfy7ywZUypwO9YIqDKhU8NqZhzRktNDUokZhADGTesYn
	 svHZlUpE9AY40HZITTS+ljiJ9sPsOAoyHQMRLj02XSCQQsRvKjvbUY0XP6y1exgZ+fMou
	 iFEK1W0G/Oz12QaaifYeuGUJgcM6gJh+3KAuZK4OQWYR29DwIsJ9Y8IZffCPN7wdDxbmO
	 8HE9P0lPqjHpjw3J/xJs2iRNcAu/aEkrDWeVPcvQ0bIIzelvGWBdB/rvaf63+14/pIZ9N
	 gMnxGPf6AspgrYarlintzeVHdCvqMCP637FtuZ7lMsZDQpSTJVzB3b7aP8h6fJPlIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dTxHu4gP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E956C606A31A;
	Thu, 10 Dec 2026 15:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dTxHu4gP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316F41F0092B;
	Thu, 10 Dec 2026 15:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915974;
	bh=T1Z9ANSNIZgj1o7n6AM9B2aW0YP3l3vpkRZdXLtFFuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTxHu4gP/ca5h+WwJPzRqoIK9V5PRhQ+fYF7Mjb2s9JG0CSwa7AwYeavSJ++/bTny
	 PFSnXl1YD48cYggZM8NWEEXFfO9fWQzRyWBn4rrn9oDfXyCvJhUiRM0KT/OjZjPi24
	 2SHKP8pYVmbVr+1nJi7QWgJh8+M4MOzjMsdNEaL8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 217/502] vlan: drop the promisc/allmulti references on the real device on delete
Date: Thu, 10 Dec 2026 14:36:05 +0100
Message-ID: <20261210134028.970667390@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 04ca6fe63d63bafec1e97c187c108f2ddf2328ce ]

Since commit 27b918007d96 ("net: vlan: don't propagate flags on open"),
vlan_dev_change_rx_flags() passes IFF_PROMISC and IFF_ALLMULTI changes
on to the real device whether or not the VLAN device is up, and
vlan_dev_open()/vlan_dev_stop() no longer take or drop those references.
Nothing drops them when the VLAN device is deleted, so the real device
stays promiscuous or allmulti for good:

  ip link add link veth0 name vlan10 type vlan id 10
  ip link set vlan10 promisc on
  ip link del vlan10
  ip -d link show veth0    # promiscuity 1

Drop them in vlan_dev_uninit(). The device flags are still set there,
and no instance lock is held, so this does not bring back the recursive
locking that the commit above removed.

After that, stop passing flag changes on to the real device. When a
VLAN and a VLAN stacked on it are deleted in one batch
("ip link del group N"), the upper VLAN's vlan_dev_uninit() can run
after the lower one's and clear its IFF_PROMISC or IFF_ALLMULTI, which
would drop the real device's reference a second time.

Fixes: 27b918007d96 ("net: vlan: don't propagate flags on open")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/179562437889.3453587.11037378125876087336@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/if_vlan.h |  2 ++
 net/8021q/vlan_dev.c    | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
index 1cab62956589b..a7f0610dc97de 100644
--- a/include/linux/if_vlan.h
+++ b/include/linux/if_vlan.h
@@ -166,6 +166,7 @@ struct netpoll;
  *	@vlan_proto: VLAN encapsulation protocol
  *	@vlan_id: VLAN identifier
  *	@flags: device flags
+ *	@uninit: the promisc/allmulti references on @real_dev were dropped
  *	@real_dev: underlying netdevice
  *	@dev_tracker: refcount tracker for @real_dev reference
  *	@real_dev_addr: address of underlying netdevice
@@ -181,6 +182,7 @@ struct vlan_dev_priv {
 	__be16					vlan_proto;
 	u16					vlan_id;
 	u16					flags;
+	bool					uninit;
 
 	struct net_device			*real_dev;
 	netdevice_tracker			dev_tracker;
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index ea20e187c54a1..9836d5ed71500 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -505,6 +505,8 @@ static void vlan_dev_change_rx_flags(struct net_device *dev, int change)
 {
 	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
 
+	if (vlan_dev_priv(dev)->uninit)
+		return;
 	if (change & IFF_ALLMULTI)
 		dev_set_allmulti(real_dev, dev->flags & IFF_ALLMULTI ? 1 : -1);
 	if (change & IFF_PROMISC)
@@ -645,6 +647,14 @@ void vlan_dev_free_egress_priority(const struct net_device *dev)
 
 static void vlan_dev_uninit(struct net_device *dev)
 {
+	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
+
+	if (dev->flags & IFF_ALLMULTI)
+		dev_set_allmulti(real_dev, -1);
+	if (dev->flags & IFF_PROMISC)
+		dev_set_promiscuity(real_dev, -1);
+	vlan_dev_priv(dev)->uninit = true;
+
 	vlan_dev_free_egress_priority(dev);
 }
 
-- 
2.53.0



