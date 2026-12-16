Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435859;
	b=WFldx28A0FSQP4CzkHdCBUPLbAPD/FPDDEuSp/jNRG27UrZQFhNfmWnP1sNxW4v3tlnV
	 M0k+eG4oonmD0Nz7mZq3kpffh3BIsi/BKASMtK8PkNJR6kQ8vYOF31qkDscGKHxXKAtAJ
	 gknKVxEbaNbb348w/pXJNCm3HuuI8OAbLL185E1XwELONCd07Tlak3s2Uvr6EI7PhyoNF
	 OU5hiBV09N8ROOEDyBKMaHY+sUefaukw+bPjIZxgP2pDRz1XCSAGQ7DoyqOcWDXuDJNAV
	 pvDnR2JBZjo9d7Uw6yNpK5TIxcoQRZehNkNUuOOzn0qrPYK5OKnun2ID61EmdVUc7XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIpH7MH5RCgcUpQXNKBDtrIIbrYEgLWFaQL7mdJQBD4=;
	b=t/qstlWipR5IHaPn+QOARUYIyRRVfdtzPcVFvRqo48uwu4r2PWygbsY/clizfriSNgzY
	 nkpKBMgTxU7aV1/r3bRflTL3LTjlVK8ig65fKd+ur6LwvyLeGMAinvvD0mMDdSJYZ0wop
	 KYqAL5zm3ZltkC52CHeDoPCde0iLA0LYowh7FTV8VodFtQfqHzKyTszhlc7z/ecsEoPnl
	 uxbFKnadmBzKf1lcCNUxoCjapCQaQ268ApyZe8amlkl0Rip8JRJ6IqIgeg+x29p2o1hMk
	 jEqvHjFlipLQXVnAQnFcY2C6EnArjKtQISnVNo34KbklqO5XWtgIxwxGQzt1iO4porQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wKWu2ckx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2921F606A320;
	Wed, 16 Dec 2026 15:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wKWu2ckx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9711F00936;
	Wed, 16 Dec 2026 15:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435859;
	bh=AIpH7MH5RCgcUpQXNKBDtrIIbrYEgLWFaQL7mdJQBD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wKWu2ckxb50tV80mNv1KvXJLFDrq9s2ttZ0p/Wr9ObrSkuNPNueqcLDOcNLPKxl40
	 wrDjD/oUr1TAaw5EXqzJP+vOfnXutx4NCSVoEARJ+qqeCh8Jl49mHkFJnxXEEhHfYy
	 EmOecJ91N1zAZ7v97zlpaLaGqmBcdZkhrJx5TtuI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Subject: [PATCH 7.3 0848/1124] EDAC/versalnet: Fix device_register() error handling in init_one_mc()
Date: Wed, 16 Dec 2026 15:49:49 +0100
Message-ID: <20261216145404.081199611@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

commit d34d54bb9bbe57c648f68819dd520995618eb196 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/edac/versalnet_edac.c |   36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -70,8 +70,6 @@
 #define XDDR5_BUS_WIDTH_32		1
 #define XDDR5_BUS_WIDTH_16		2
 
-#define MC_NAME_LEN			32
-
 /**
  * struct ecc_error_info - ECC error log information.
  * @burstpos:		Burst position.
@@ -777,7 +775,6 @@ static int init_one_mc(struct mc_priv *p
 	u32 num_chans, rank, dwidth, config;
 	struct edac_mc_layer layers[2];
 	struct mem_ctl_info *mci;
-	char name[MC_NAME_LEN];
 	struct device *dev;
 	enum dev_type dt;
 	int rc;
@@ -817,28 +814,31 @@ static int init_one_mc(struct mc_priv *p
 	if (!dev)
 		return rc;
 
+	dev->release = versal_edac_release;
+	device_initialize(dev);
+
+	rc = dev_set_name(dev, "versal-net-ddrmc5-edac-%d", i);
+	if (rc)
+		goto err_put_dev;
+
+	rc = device_add(dev);
+	if (rc)
+		goto err_put_dev;
+
 	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
-		goto err_dev_free;
+		rc = -ENOMEM;
+		goto err_dev_del;
 	}
 
-	sprintf(name, "versal-net-ddrmc5-edac-%d", i);
-
-	dev->init_name = name;
-	dev->release = versal_edac_release;
-
-	rc = device_register(dev);
-	if (rc)
-		goto err_mc_free;
-
 	mci->pdev = dev;
 	mc_init(mci, dev);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed to register MC%d with EDAC core\n", i);
-		goto err_unreg;
+		goto err_mc_free;
 	}
 
 	priv->mci[i] = mci;
@@ -848,12 +848,12 @@ static int init_one_mc(struct mc_priv *p
 
 	return 0;
 
-err_unreg:
-	device_unregister(mci->pdev);
 err_mc_free:
 	edac_mc_free(mci);
-err_dev_free:
-	kfree(dev);
+err_dev_del:
+	device_del(dev);
+err_put_dev:
+	put_device(dev);
 
 	return rc;
 }


