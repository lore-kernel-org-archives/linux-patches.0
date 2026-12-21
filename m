Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869600;
	b=Iz0LIwPLPUwXsgjRC15SrrxDrSG0xHrqQj8RMhHUGG5bLINdmPvV/BWSX2mJtdGNHE0u
	 bo7vB/TMHEMa8E5kUEYfWSoUtQIufXbZmazxaXjwbEzDzC0ZlY6aTJyKwbJpCsUr4tE1z
	 IJ+A9kzghq1Cr2M9CbYpOp4FDnFKZ27DMFQ1mHiy3rErNa4v2MyB8Q/VPgQAPRoeSA+x3
	 4W+LdfkVXaVXK4+jtI6iTjDmCKquHK+7WfcXFFJvsttXydbMLOZJI0M4viuH7OybNCxXf
	 cnkH6MFrxUGEmnqFGKGSUwJGKIiOcdHPDvXGoIUdGdJKOGAtUL766EEA5uRLc4D4gtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QHov0tKp4Nr7Tc4D7yREWqdVA1qwGXt+nz4U7imlCF8=;
	b=5SNxyJZizFlFGo1MTVoj2NbkZf0HHXu6fe1TSJO7Y6KdGOvFgpwTRnkTE/WInI+LwHvA
	 kfIw7QIpDYI+zlZBIL5xp6H1G8QUJB/bdDIVctfptkRm8qTIBHdU19OnXJoDoydvA2H0k
	 LkbQ6vYDKE5Fp6Cv+NNlWr8GM3RicKxk+GdweXKdG6AV8SbSnwEvnNvpkwdq1FVLvtgm2
	 E3tVYuikNjxAugbncct84ulkkp0mYVAw4B+8sI3FScRbUGeGc5JrutgxDmtJvml/zpP+k
	 xsu0fyYXsj59aZBsp9HKSNaRGkBcaaLmQ4KSKBakXBrZzFrIz49wzZe2bS0swREQQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYHWF6aX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0B8606A333;
	Mon, 21 Dec 2026 16:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYHWF6aX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD0B1F000D9;
	Mon, 21 Dec 2026 16:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869600;
	bh=QHov0tKp4Nr7Tc4D7yREWqdVA1qwGXt+nz4U7imlCF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TYHWF6aXB1Dv++vNxhKCrVRgtKJBO4xExZiMV+ERYfV8thIcK/wEcUCJcaiiKsEp5
	 k6nrnLS7VqxhWa0dMjf9bh2J8SxPD5x6qYA1WuMqaGxLYn+fwgvIVvqnElmIOTxMjK
	 WXqBBDTB1CVIVCoOsyAp2EH4/J55qcVyXBFlKRFY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 101/336] EDAC/versalnet: Fix device_register() error handling in init_one_mc()
Date: Mon, 21 Dec 2026 16:50:42 +0100
Message-ID: <20261221155105.682397138@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

[ Upstream commit d34d54bb9bbe57c648f68819dd520995618eb196 ]

When device_register() fails, it must be followed by put_device() rather than
kfree(), because device_register() calls device_initialize() which sets up the
device refcount. The matching release function versal_edac_release() handles
the actual kfree().

To simplify error handling and avoid complex unwinding, split device_register()
into device_initialize() and device_add().  Initialize the device early so
put_device() can be used in all error paths.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118142213.100581-2-shubhrajyoti.datta@amd.com
[ sashal: Applied the changes to the existing loop in init_versalnet() because init_one_mc() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/edac/versalnet_edac.c | 47 ++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 9c886bf06a098..6013a2d276a65 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -767,7 +767,6 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 	u32 num_chans, rank, dwidth, config;
 	struct edac_mc_layer layers[2];
 	struct mem_ctl_info *mci;
-	char name[32];
 	struct device *dev;
 	enum dev_type dt;
 	int rc, i;
@@ -804,37 +803,51 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
 		layers[1].is_virt_csrow = false;
 
 		rc = -ENOMEM;
-		mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers,
-				    sizeof(struct mc_priv));
-		if (!mci) {
-			edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
+		dev = kzalloc(sizeof(*dev), GFP_KERNEL);
+		if (!dev)
 			goto err_alloc;
-		}
-
-		priv->mci[i] = mci;
-		priv->dwidth = dt;
 
-		dev = kzalloc(sizeof(*dev), GFP_KERNEL);
 		dev->release = versal_edac_release;
-		sprintf(name, "versal-net-ddrmc5-edac-%d", i);
-		dev->init_name = name;
-		rc = device_register(dev);
+		device_initialize(dev);
+
+		rc = dev_set_name(dev, "versal-net-ddrmc5-edac-%d", i);
 		if (rc)
-			goto err_alloc;
+			goto err_put_dev;
 
-		mci->pdev = dev;
+		rc = device_add(dev);
+		if (rc)
+			goto err_put_dev;
 
-		platform_set_drvdata(pdev, priv);
+		mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers,
+				    sizeof(struct mc_priv));
+		if (!mci) {
+			edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
+			rc = -ENOMEM;
+			goto err_dev_del;
+		}
 
+		mci->pdev = dev;
 		mc_init(mci, dev);
+
 		rc = edac_mc_add_mc(mci);
 		if (rc) {
 			edac_printk(KERN_ERR, EDAC_MC, "Failed to register MC%d with EDAC core\n", i);
-			goto err_alloc;
+			goto err_mc_free;
 		}
+
+		priv->mci[i] = mci;
+		priv->dwidth = dt;
+
+		platform_set_drvdata(pdev, priv);
 	}
 	return 0;
 
+err_mc_free:
+	edac_mc_free(mci);
+err_dev_del:
+	device_del(dev);
+err_put_dev:
+	put_device(dev);
 err_alloc:
 	while (i--) {
 		mci = priv->mci[i];
-- 
2.53.0



