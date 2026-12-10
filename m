Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912474;
	b=cWGS7+wR3tH3Acy9qOEwarh0J+wwWN2ZXK4uHrr7PVe9qcVLwIyraapyaB4D3+iKAnRq
	 MMJoYQbOIQNuLaEIxJ3WfmUTTru2GqHUHkH2GzEJEDShQZIpZc60qWhmYqxhxqvZ6fqVT
	 z7LDHwuaFTU0P5SNQTdDabtD5KkcXTuP5+L/qVUM9g9aEbGyea2JNaLonfE/r4exdU1Tm
	 CFUZt8xo/oTwBRwYEvzZwe8eRqoguTibsiUnDHogRs38EOBQ3dw3nOlk4OqDNI0xFB5Pm
	 A7FoWAja23jS1toDNVfMQZwS32K76NiQADBKGWBdTpRx1CahoPzMWnYamXwwc1Q4UfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rC6dlGVgw3g+IULNKwFy/YlxwoB9QAPpdgpX4Jz1pdQ=;
	b=TXYeqkTu7kUitstg0p6I6JRyxiVkqFodUx+OrpQOeHhrbZTmCUX8i/W+pcssO/rrN/nw
	 L09VlpzlDY0y4SS0vrjYry4tBAg6jEO1WH5SQhN0NUTRL2nSrmLQ12+aojCPyl1/l4duf
	 76A35RhBrG7A6uFigy6hHNFZQFXYotls3jn87i8U94/+d+/gobIcOo0e9x5tPz4U5Gix2
	 MJGM58QR8jSohqActBjCMtRNYEcXcTexQ6w4kpgu92ZJmqK5PxbTF1qnNIG8NX0qC6qcn
	 OhPxZJufEBkFEE0pssHYvILPqgXLTlRtOuA4FISLZa6HE2AiEA++2QlWfQ0oXGO1k0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZuJzHecJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C11F606A31D;
	Thu, 10 Dec 2026 14:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZuJzHecJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72BA61F00936;
	Thu, 10 Dec 2026 14:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912474;
	bh=rC6dlGVgw3g+IULNKwFy/YlxwoB9QAPpdgpX4Jz1pdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZuJzHecJKEMFXNM9fzPcWiH6pheEHfiCvvEygpyViO3k0tIytObEPGe1WJZEhfbA0
	 c8R51eGP+vm7trr4815LdTLkhRsPxDrfHA+KgWDw80Itpd1ET9O/lblEP/2tbGN3qK
	 HXDO6631Wky6lfse/k3sfBLn6qCCltNsfUR2W84o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+583f42a41879bb60de32@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 327/588] net: phy: dont require RTNL to detach a PHY from an unregistered netdev
Date: Thu, 10 Dec 2026 14:36:39 +0100
Message-ID: <20261210134040.413239305@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit d1cf56164dc25c2c54853b23eab42369f53c8329 ]

phy_detach_internal() reads dev->hwprov with rtnl_dereference(), but
MAC drivers commonly attach and detach PHYs while their net_device is
not registered, without holding RTNL. Before register_netdev(), a failed
phylink_connect_phy() or phy_attach_direct() unwinds through
phy_detach_internal(). After unregister_netdev(), a driver's remove path
may call phy_disconnect(). Both trip lockdep:

  WARNING: suspicious RCU usage
  drivers/net/phy/phy_device.c:1831 suspicious rcu_dereference_protected() usage!
   phy_detach_internal+0x6a5/0x830 drivers/net/phy/phy_device.c:1831
   phylink_connect_phy+0x22e/0x2b0 drivers/net/phy/phylink.c:2452
   ax88772_bind+0xbb1/0x1520 drivers/net/usb/asix_devices.c:925
   usbnet_probe+0xbb3/0x27e0 drivers/net/usb/usbnet.c:1812

syzbot hits this with an emulated asix device. phy_eee_rx_clock_stop()
fails on a USB MDIO error, so phylink_bringup_phy() fails and the PHY is
detached from inside usbnet_probe(), before the netdev is registered.

hwprov is only set through ethtool, under RTNL, on a registered device.
reg_state also changes only under RTNL. So if the device is not
registered, no one else can reach hwprov, and RTNL is not needed. Tell
lockdep that. A detach from a registered device without RTNL still
warns.

Fixes: 35f7cad1743e ("net: Add the possibility to support a selected hwtstamp in netdevice")
Reported-by: syzbot+583f42a41879bb60de32@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=583f42a41879bb60de32
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Link: https://patch.msgid.link/20261029142423.93573-1-ngocthang2710.1999@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced rtnl_dereference() with rcu_dereference_protected() in phy_detach() instead of phy_detach_internal(), which doesn't exist here, and omitted the upstream comment line that wasn't present. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/phy/phy_device.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 26b08e3dbd1de..879e4b0c89293 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -1853,7 +1853,12 @@ void phy_detach(struct phy_device *phydev)
 	if (dev) {
 		struct hwtstamp_provider *hwprov;
 
-		hwprov = rtnl_dereference(dev->hwprov);
+		/* Drivers may detach without RTNL while dev is unregistered,
+		 * but then nothing else can reach hwprov.
+		 */
+		hwprov = rcu_dereference_protected(dev->hwprov,
+						   lockdep_rtnl_is_held() ||
+						   dev->reg_state != NETREG_REGISTERED);
 		/* Disable timestamp if it is the one selected */
 		if (hwprov && hwprov->phydev == phydev) {
 			rcu_assign_pointer(dev->hwprov, NULL);
-- 
2.53.0



