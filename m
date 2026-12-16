Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441040;
	b=aOvA/iTa1xFfIJZ2e/mdAlXoL9djX7QvMKD48I2sccu2wVHlczevbpA21T1LiEsfTwsH
	 tdpK+ntsP7FgChPfxAuF/767pYw9hWSb1QaPAqRRqdEYkwVfpHSyHhM8PsntqfBYzHEn2
	 ymxXg05lPC50v8v0X9wE2YAUAeAjoKgFDNVncnD3bdRrF1RDsjfz2VtxsDKbKHAJrGYea
	 qng7dJXKynssHlOF2V6eRFWuooRCa6WS0F2vPgjtC7ngcjCyoLP54tT8VWuM0PIQkT3k5
	 nuLfa3WwfFFQdSmqS8GpemuNitILsM8KU3a2v1w62t0kVvHfJYzxjpMWxPgO/6fz9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MjJpjCMboRbop7o1jmoTIslhurtBG8wEV7lpwSTyCJA=;
	b=gAH6ONKnfbfjzEA4GQyRS77BVVfR25DOGMFlmxm8XIBtfcHpWMdXZ633RGE6QIl8Tf46
	 CcndI+kh8qWJ6RLL91Yll8911yBJQHNcsWyq0CmGYvH/pjvLQyjCOUz+0r6+uwGx34DmA
	 OnIt4Z5rT/PwjiA0y8U8oSOOKE4/atLrsB8O0ZA1/KM/C2LzA3dfVk86jj7lG6SFMzmYK
	 kmwUYxDxsKhRv6htpebMs1n4P0jW7/JdJmnOV73l6BAvK7HxnByf2NO2GDXLeX8bcJ/qN
	 12CBCdpzTbYedkUb7xqQH0iVgbHeiU7ybl2jpTb1Gw6MQXoqpg1QzDl9s3Tz7dAIeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iM1CAFZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B387606A321;
	Wed, 16 Dec 2026 17:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iM1CAFZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4321F00936;
	Wed, 16 Dec 2026 17:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441040;
	bh=MjJpjCMboRbop7o1jmoTIslhurtBG8wEV7lpwSTyCJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iM1CAFZKQXpckqOWkJHAXSBsR6J0Hl15nk7G4Tx+Jso1OQH3r2IOuxqtPp/ExWYEU
	 PdX3o0M0mlXvkHjpNTMwXDTtXyvmsCoL+MV3upVMdT9I6U/hfuwz2n9YXCUlr/tXQ0
	 n3Qa7uOr25q4ndymz/e4v5yrq12PKVGfntdWULfY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 282/747] bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
Date: Wed, 16 Dec 2026 15:45:52 +0100
Message-ID: <20261216145313.538812572@linuxfoundation.org>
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

From: Kalpesh Solanki <skalpesh942@gmail.com>

[ Upstream commit 297ae15901733df7562a6781613fb49f3d270401 ]

When the first non-Ethernet slave is enslaved to a bond,
bond_setup_by_slave() copies slave_dev->type to the bond device.
However, the bonding driver does not set up subsystem-specific
mid-layer contexts or private structures:

1. IEEE 802.15.4 routines (such as ieee802154_llsec_dump_table(),
   nl-phy.c, and socket callbacks) identify WPAN devices by dev->type
   alone and unconditionally dereference dev->ieee802154_ptr and
   dev->ml_priv (ieee802154_mlme_ops). Because bonding never allocates
   these, this results in a NULL pointer dereference.

2. The 6LoWPAN netdevice notifier (lowpan_event()) identifies devices
   by dev->type == ARPHRD_6LOWPAN and treats netdev_priv(dev) as
   struct lowpan_dev. On a bond master, netdev_priv() is struct bonding,
   so writes to lowpan_dev(dev)->ctx.table flags on events like
   NETDEV_DOWN corrupt the bonding driver's private state.

The team driver closed an identical gap in commit 9043be310c6a ("team:
reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add"). Bonding
previously only blocked CAN devices in commit 8ba68464e478 ("bonding:
refuse to enslave CAN devices").

Reject ARPHRD_IEEE802154, ARPHRD_IEEE802154_MONITOR, and ARPHRD_6LOWPAN
devices in bond_enslave().

Fixes: 872254dd6b1f ("net/bonding: Enable bonding to enslave non ARPHRD_ETHER")
Signed-off-by: Kalpesh Solanki <skalpesh942@gmail.com>
Reviewed-by: Oliver Hartkopp <socketcan@hartkopp.net>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261112130833.233208-1-skalpesh942@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 7d862ade5519d..66397cbe0e803 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1929,9 +1929,12 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	int link_reporting;
 	int res = 0, i;
 
-	if (slave_dev->type == ARPHRD_CAN) {
+	if (slave_dev->type == ARPHRD_CAN ||
+	    slave_dev->type == ARPHRD_IEEE802154 ||
+	    slave_dev->type == ARPHRD_IEEE802154_MONITOR ||
+	    slave_dev->type == ARPHRD_6LOWPAN) {
 		BOND_NL_ERR(bond_dev, extack,
-			    "CAN devices cannot be enslaved");
+			    "CAN, IEEE 802.15.4 and 6LoWPAN devices cannot be enslaved");
 		return -EPERM;
 	}
 
-- 
2.53.0



