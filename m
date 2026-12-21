Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869264;
	b=IfMvuO+SPA7Mc9UEXVouv53UX7RcGVLyZLeD4hNf/rgu9nKmjfpfyTChWP4lN56kjGCz
	 krpfcI+jjzx0TD8R4A74Nq48FzsWbPn3V1HqfPuG8gu1JcGfYiEggeOz3LakmXM6zdUCw
	 TtBYsYUSAn9P8wTAp9VAYraoeQP5S57YgONN/IS+FpTIg/Z9gfrDYEKCM9WsSpNHGFKwn
	 7tRUlvNgcAwUTvCXEnY1/CMnPGdZq3RjGyAMcNZ8YRJ3796LcU2LYnzc2NS5uaNJPZu9w
	 JmVKL7c60/nVKnojZ2CgpTrKwGQ90nErWveu6fTVjnkmqKnPSj7mk//GAi817yJZ4aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f2w6TTvK/k6ZDcAQQqS1aP1WjhqRkwu2phuhsmr0VYs=;
	b=uMxUX7TcfIQGrz5Dz7/X1taRTkTzz865dowHHGwAccLtmH6CKnShePePbQ8c+FIgqbQJ
	 TCATj3YHwsScCFIZLmNM9uSS0d2txy9X+7QXE5H5rdOWxLPAeBeZwNG/nhYHm/i72hqA1
	 OHg1cUJOhY0PmXYx0oBQ+1orfmeSN5b7ny3Pgwgx6uIU4yDakRBJnxeLBpCCB6REXZQKX
	 fOa5wAKYmtURYK1AWaClbG9eLkG2uddkzrCTPmDEXb9gG5xdWeVgmU75vXFiszMdINxRw
	 gZo/IvjBJ5FK8GEPhYouSeiEf8J3nzCHLa0zJ3oNM10/yVR1XTHX3jVECnG70iThmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v6Jejcmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EFE606A31A;
	Mon, 21 Dec 2026 16:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v6Jejcmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2895A1F000D9;
	Mon, 21 Dec 2026 16:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869264;
	bh=f2w6TTvK/k6ZDcAQQqS1aP1WjhqRkwu2phuhsmr0VYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v6JejcmpDsWYvLHY4LZ9cMchlmHns0GiQw2kDVHMMjRIraABeNgWvMl+ulHiC/qxV
	 GzmRvkgI1CfYrLWfnKbYvimTEJ8a4SjKBJzB2zJd8X8bmXy3xOA9AyhcDuu67Y2G6t
	 2RzAaVCs6IZvr6UsqkKvwuYLs+vM5qbzA24/0rek=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 328/359] vlan: Inherit rx_uses_md_dst in the MACsec offload ops
Date: Mon, 21 Dec 2026 16:53:48 +0100
Message-ID: <20261221155113.649902358@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

[ Upstream commit 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84 ]

For an offloaded MACsec device on top of a VLAN, handle_not_macsec()
reads rx_uses_md_dst from the VLAN's macsec_ops, which forward to the
real device but leave the flag unset. Frames the hardware did not
decrypt are then not skipped and reach the MACsec device through the
destination address, multicast and promiscuous fallback, although the
real device marks decrypted frames with a MACsec metadata dst.

Add a second set of VLAN ops with the flag set and use it when the real
device's ops have it set. The flag cannot be set for all VLANs:
octeontx2 also offloads MACsec on VLANs and does not use a metadata
dst, so its frames must keep using the fallback.

The issue was confirmed by reading the code. It was not triggered, as
that needs an mlx5 NIC with MACsec offload and a MACsec device on a
VLAN. The fix was compile-tested only, not runtime tested and not
tested on hardware.

Found by a static analysis tool.

Fixes: 475747a19316 ("macsec: Enable devices to advertise whether they update sk_buff md_dst during offloads")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Link: https://patch.msgid.link/20261210-kbug-l1985-v1-1-b68ee72a9b00@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/8021q/vlan_dev.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 979c2d4d19c28..b49fc1e674302 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -545,6 +545,9 @@ static const struct device_type vlan_type = {
 };
 
 static const struct net_device_ops vlan_netdev_ops;
+#if IS_ENABLED(CONFIG_MACSEC)
+static const struct macsec_ops macsec_offload_md_dst_ops;
+#endif
 
 static int vlan_dev_init(struct net_device *dev)
 {
@@ -572,6 +575,11 @@ static int vlan_dev_init(struct net_device *dev)
 	if (real_dev->vlan_features & NETIF_F_HW_MACSEC)
 		dev->hw_features |= NETIF_F_HW_MACSEC;
 
+#if IS_ENABLED(CONFIG_MACSEC)
+	if (real_dev->macsec_ops && real_dev->macsec_ops->rx_uses_md_dst)
+		dev->macsec_ops = &macsec_offload_md_dst_ops;
+#endif
+
 	dev->features |= dev->hw_features;
 	dev->lltx = true;
 	dev->fcoe_mtu = true;
@@ -1035,6 +1043,34 @@ static const struct macsec_ops macsec_offload_ops = {
 	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
 };
 
+static const struct macsec_ops macsec_offload_md_dst_ops = {
+	/* Device wide */
+	.mdo_dev_open = vlan_macsec_dev_open,
+	.mdo_dev_stop = vlan_macsec_dev_stop,
+	/* SecY */
+	.mdo_add_secy = vlan_macsec_add_secy,
+	.mdo_upd_secy = vlan_macsec_upd_secy,
+	.mdo_del_secy = vlan_macsec_del_secy,
+	/* Security channels */
+	.mdo_add_rxsc = vlan_macsec_add_rxsc,
+	.mdo_upd_rxsc = vlan_macsec_upd_rxsc,
+	.mdo_del_rxsc = vlan_macsec_del_rxsc,
+	/* Security associations */
+	.mdo_add_rxsa = vlan_macsec_add_rxsa,
+	.mdo_upd_rxsa = vlan_macsec_upd_rxsa,
+	.mdo_del_rxsa = vlan_macsec_del_rxsa,
+	.mdo_add_txsa = vlan_macsec_add_txsa,
+	.mdo_upd_txsa = vlan_macsec_upd_txsa,
+	.mdo_del_txsa = vlan_macsec_del_txsa,
+	/* Statistics */
+	.mdo_get_dev_stats = vlan_macsec_get_dev_stats,
+	.mdo_get_tx_sc_stats = vlan_macsec_get_tx_sc_stats,
+	.mdo_get_tx_sa_stats = vlan_macsec_get_tx_sa_stats,
+	.mdo_get_rx_sc_stats = vlan_macsec_get_rx_sc_stats,
+	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
+	.rx_uses_md_dst = true,
+};
+
 #endif
 
 static const struct ethtool_ops vlan_ethtool_ops = {
-- 
2.53.0



