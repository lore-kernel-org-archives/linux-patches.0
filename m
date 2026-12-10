Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911529;
	b=2hrAm3tP29qzGpISbOkup+rPHv3bm9+2BFITwm7gBYHoBcjhI82iak110ANjG9Rj3WIr
	 FosDv2bIK7u374SYxUY5Xqqt1/1Z3Sc/ZT5ZX1Xkn0kjP0jyZuwUadp0po5cL1vNNYada
	 xE8/yse9xm8PpxKkKHcU1Mg6rzfzZaQshBPw00MJ0ucWOeTIyPxLjC4YOS0/iMOShA195
	 7JFmIhYwQTbuWQ82wcCu9wJQvnhrQtuABJYdE5skZGpE/G5AbUnHiIq2/eHD9h3CVZ9YK
	 nPQvqtgAoaAAfj7RyGm3K87bfBO54fDs610OJTx9MHojS9tzzTql2Ob7VSKGZFgYBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVci4KpS0qdtAw4ZTQ+EV2zoiYeNYJOZ4Cr4lE8y94s=;
	b=AqTaRA7D7HMM/HG6os6DI0xiTIMYXtaF737IiUz0Qy/6cRF6IrEll5N+TqW0mDWhlklW
	 W8IjrMKaB+645SiOWOnTsWVziC8gtdeZqkb0U4DHpUGmz71HhUqrVBaHdVHvEGzlpe+rO
	 jngPdXOX/UwsvHp5tCA0Y389l3dcqK5h2QJc7zzjrmT37FUxoWTngdf1zwkEQBtbYSVs4
	 8f0C0vTNorJPpc8btQjEzuTKjeGTxI8PghGs8PXq1MYmvo+8f/MCK9GmD9NDzEV8lqXMd
	 gIyCv39U0qgfGU3rS56oE1hCzGKnbONixzQLMh+xL84XQTi3zb+5af9Hs4IclBqpcEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VHPfEPEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC15606A687;
	Thu, 10 Dec 2026 14:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VHPfEPEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177AF1F00A12;
	Thu, 10 Dec 2026 14:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911529;
	bh=pVci4KpS0qdtAw4ZTQ+EV2zoiYeNYJOZ4Cr4lE8y94s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VHPfEPEZixHIPp0Uq8BZs2bVSKfOyCivKYrcj7feiPHBqTjFlkNx9LNcn+nl63duT
	 WdRbUxK/Cei6XuOBhUat2vRCmBbizjGbNFaGKl3+arnOCR/n+BQ2mO7wk5cqxImdfP
	 8Cuvx6zaFLVQoaWGykIbmcSEkt6qJLk7wXc3gCwM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elad Nachman <enachman@marvell.com>,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 7.3 499/509] usb: host: ehci-orion: fix the probe without DT
Date: Thu, 10 Dec 2026 14:40:46 +0100
Message-ID: <20261210134036.583420152@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 9ec58903a6edd763948653d1b04d3515804fccbe upstream.

The Orion5x, MV78xx0 and Dove board files register the controllers as
platform devices called "orion-ehci" (arch/arm/plat-orion/common.c),
which are bound by name. of_device_get_match_data() returns NULL for
them, and ehci_orion_drv_probe() dereferences it to get the DMA mask.

Use the 32 bit mask, as before, if there is no match data.

Fixes: c63fe1cc7093 ("usb: host: Add ac5 to EHCI Orion")
Cc: Elad Nachman <enachman@marvell.com>
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261027-llm-usb-v1-10-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/ehci-orion.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/usb/host/ehci-orion.c
+++ b/drivers/usb/host/ehci-orion.c
@@ -218,7 +218,7 @@ static int ehci_orion_drv_probe(struct p
 	int irq, err;
 	enum orion_ehci_phy_ver phy_version;
 	struct orion_ehci_hcd *priv;
-	u64 *dma_mask_ptr;
+	const u64 *dma_mask_ptr;
 
 	if (usb_disabled())
 		return -ENODEV;
@@ -236,7 +236,9 @@ static int ehci_orion_drv_probe(struct p
 	 * set. Since shared usb code relies on it, set it here for
 	 * now. Once we have dma capability bindings this can go away.
 	 */
-	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
+	dma_mask_ptr = of_device_get_match_data(&pdev->dev);
+	if (!dma_mask_ptr)
+		dma_mask_ptr = &dma_mask_orion;
 	err = dma_coerce_mask_and_coherent(&pdev->dev, *dma_mask_ptr);
 	if (err)
 		goto err;


