Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910352;
	b=iQM58sLSSrjiP80w6bEd3DU1FM4wDx6/0KCVcp7WGZ5NimKEEZ9HhS7ZZ1ZttOdP5uo+
	 nILjCFT3KoJjzlS4FqdHiVQ80BUY548vjTLS6RoBtQ5S7Hf88x+0Uiu0VjSs/5pVI+Nsh
	 5vWhl8w53dWhGxNnVtKJlZ/B35ac5xqhnlEQLFsOL9v5VMZbv4vbsPeZCkO3AzP4eTvGO
	 cuAMT31GbuENbURXlH3KwRVY0OAoeGKlx+6BKLte/Lqt6wEPmd74ClRImTawSWUMMQbf/
	 v61SiZG1J7RYggtkkLcKhoZLso2XW8gRQpmw1EzK8UkPJJhhI8Tzy9cp6FZrmgIz5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bc8LiGPKdngUXWcJI/Fvq/y1UTYPT2vYU1C3EqY3Xqs=;
	b=A9XfPHiKnD4R+27A3dwQThCV5tibkDrAM5Lh+0v8FxQmhR9fvr1aOqYl8NJr6mWICKdf
	 FHu3gPcE/ntJX1llGMsPTMxxF/iGFkeGfHxq29K7X/f9q+bplru0RWAB36ucXB71y0P0f
	 3Iu9FtaQ9WyOpbS44p+oSTJ6O3HDuyaXAM4xPxFTtYBkAFnsjM8RSRn0Kbe7lCauJqN46
	 LXZZ5xn2LjVkjoK/cUhCvyRNtE0w68O18ZWNejwYXiAhOJq0chrYiPcZn5yuKq1tf8Pqo
	 ul+Co9w8TNP4PDU5k6RTRA9fa6ewnJ9C+ELqfY/QBBqGg2R2qPtzrdCA/FAebbqzGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6RC5PXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACFD606A329;
	Thu, 10 Dec 2026 13:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6RC5PXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8E81F0092B;
	Thu, 10 Dec 2026 13:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910352;
	bh=Bc8LiGPKdngUXWcJI/Fvq/y1UTYPT2vYU1C3EqY3Xqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c6RC5PXQDWvlrcknpDZj2jWHn2ZR2sheseX9ZPNn56aalsCMelZ3llIki1JxcGGKe
	 BPOfwnp5HD1iHH9m4Ds4f+rUmCWHvivOYHBhota7sqb4MxxO+GSx4Msj892AMEqtKy
	 69QmqEmo3+SpuFrB/ohqm8DjfACZ38v//jtXTYzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 083/509] net: stmmac: dwmac-socfpga: disable split header on Agilex 5
Date: Thu, 10 Dec 2026 14:33:50 +0100
Message-ID: <20261210134025.559202810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: James Clark <jjc@jclark.com>

commit aad22dd62f2ee666ed8f750a56f94d982240c9ef upstream.

On Agilex 5, received IPv4 fragments are corrupted when RX checksum
offload is on.

This was observed as corrupted downloads on a Terasic DE25-Nano over
a PPPoE connection with TCP MSS not clamped. It can be reproduced by
running ping -s 2000 to another host on the LAN: ping reports every
reply as corrupted.

Agilex 5 has an XGMAC core, and stmmac turns split header on whenever
RX checksum offload is on.

Set STMMAC_FLAG_SPH_DISABLE for Agilex 5. Other glue drivers set this
flag already. The same failure with fragmented ping is described in
commit 47f753c1108e ("net: stmmac: disable Split Header (SPH) for Intel
platforms"), which noted that according to the DesignWare Ethernet
QoS (not XGMAC) datasheet, split header is not supported for IPv4
fragments.

With the flag set, fragments are received intact.

Fixes: 93d46ea3e984 ("net: stmmac: socfpga: Agilex5 EMAC platform configuration")
Cc: stable@vger.kernel.org
Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261126031300.211248-1-jjc@jclark.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -575,6 +575,9 @@ static void socfpga_agilex5_setup_plat_d
 	/* Enable TSO */
 	plat_dat->flags |= STMMAC_FLAG_TSO_EN;
 
+	/* Disable split header */
+	plat_dat->flags |= STMMAC_FLAG_SPH_DISABLE;
+
 	/* Enable TBS */
 	switch (plat_dat->tx_queues_to_use) {
 	case 8:


