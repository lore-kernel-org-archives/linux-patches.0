Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911833;
	b=P+89+yrqmBnmJ5o8K36C7ObzQydGcXUSgVYGEdyAI0v/qByvTXsqhyqdKayxaJh2YgWL
	 3XQu+bI8L2CIuRcfPd5SslnaU8wUQ/8DV5EXzqmx1cBPqcJaFKjef++wmHnX2pdMhbVsX
	 4J1VB1viO24/AOVWiNfC5C9EHjF48jTZprdMG8kK2MWhZM1h4QsQErQoMQqQ2IfXfNY9l
	 SVzUWosJ+3k23cJxKOUsXlwEtziwIzDCf2o3BXkhbsIwnybj/UsqtfNE7koYlcCysoG8K
	 zbHWe5QgaTaQQ4zRPbz2yf4jTBFn2+nqLNvuYFzhmwTZKKmknZyrfiuQLEa3no6UhiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lPXOnxkEwhv7VPVpQu/yzCSUCuCVBgvnW2X7U0139cw=;
	b=OacZh3sTOz8qb8FzUafXoG13pNmY7G06yei86s4asVpAoc7Lzb2OJbvjHxgo/rD68Pwf
	 bdMTBMqvSERFDuQ2ib1AUkqVOZhmb7QDis9lUo+vOeDs/5xN1PHQXh68d4bZYDgqrC/eq
	 WW0FgXe26/Bthl5xIcWrgRBa03nt9w9NXIi81w1JvhS+rmSpp0MezIr0y0+RneYesy4kP
	 Uw7qwnE1zC6X5nSXfSP1uvMuwAEHBIdIVOGh3hgMmFbr1Piz9jaS1T9ACPnkcfPfcFC9r
	 Hp8uGIHKxnVVHtSRk11Xw46zNFlQFpCqdojH1tc32CubTkHKagofYoLt/YFKf8Qmc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxgZ7FfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C277606A31D;
	Thu, 10 Dec 2026 14:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vxgZ7FfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AA91F0092B;
	Thu, 10 Dec 2026 14:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911833;
	bh=lPXOnxkEwhv7VPVpQu/yzCSUCuCVBgvnW2X7U0139cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vxgZ7FfWbeQA9JE5pAokvrLrZl/+JXZEWGD3e+nUd7ibsRbVgpHNNvshUZZy8cZte
	 kzrI1S3/XyXisWPngBV8QCC5Vv/al2NR6Mz2vn4RuV9C3z5I2V3eiK0E4TnrXNd+Rc
	 fFKI7J4TbegnYuAxAGa2CVTNT0cqy9fwdpD5fgLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 097/588] net: stmmac: dwmac-socfpga: disable split header on Agilex 5
Date: Thu, 10 Dec 2026 14:32:49 +0100
Message-ID: <20261210134034.571999222@linuxfoundation.org>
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
@@ -573,6 +573,9 @@ static void socfpga_agilex5_setup_plat_d
 
 	plat_dat->core_type = DWMAC_CORE_XGMAC;
 
+	/* Disable split header */
+	plat_dat->flags |= STMMAC_FLAG_SPH_DISABLE;
+
 	/* Enable TBS */
 	switch (plat_dat->tx_queues_to_use) {
 	case 8:


