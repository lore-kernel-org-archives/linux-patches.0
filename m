Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911118;
	b=uxY+dI4ALTA/RdnWltWqI0INOXZesPTJm9b5K8m5TsuiTJ31qWRaU6EzpVHjzs4In+LA
	 00ef47eh8fE0rqGeGEaHrdyYPQZp1YsSrTbnTAUa/YX+kjITVMEZ88QuwDvwtUOr1cvRG
	 onG5fB7tWYAOt3KAsbSVY6MOnN61fsI2oUTbJNDhgVER4TAVkz3ZJ3oTzg2kSGEoIJ5jO
	 wMHP9qSPfmzAahQnNgqwFhJlLbhRE1IwD3iJTY3FASj0blmw6iP2hNG6HlyiGqz9FIZo3
	 5HCe79UtieuInreu+5RxhQ7tokdHncNDy5t9P2CwI2jTuTMxB6tq717sGQ2Bvyr5G4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EiNkRnVzwljMIrjA0AGDYLPtsUNuByIsaaS0DjKtTeY=;
	b=dC+L3FxEaF1kXjaMj73NBi0N9G7cjeinpF+PWxl/mXKd8W79mm2DZ9PLvLxNbCxdr7YO
	 KTr9oxI5xd1SLBMfiHUfU0YmFOU2G/sAolcLI1Qf6JJ1RHJ4cgg25BCgmm9Po1KDan1hK
	 VPrI7UUocmpykq/hcIYKGFxmVS0raJKs4nqAdsQj2ViqqvLnTrhJeqRwpVhspCnENhoiB
	 4ztfwtt9Nr7oyz5nAJaxBtjnnNHfjJMZcEyl71uHk1X+XgjHW/IoPRjsoEhZASi9A0s6/
	 xDrnqEsoq9bWNrJYiit7WwZ4EoUCAGOHNUiynWUDVYCto658mMNSJsJoOIBSNfmc/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LMTpvt/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246E2606A32D;
	Thu, 10 Dec 2026 13:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LMTpvt/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539961F00936;
	Thu, 10 Dec 2026 13:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911118;
	bh=EiNkRnVzwljMIrjA0AGDYLPtsUNuByIsaaS0DjKtTeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LMTpvt/KDD+C86P7ioXfA5bZCU1Ggco9EPKiZeLgNnBUFzHZZq8u7puIXe8crd0NM
	 P1WVWSPknvhmaDtvFCzQR7dIcXrEwcV+GCwp8z31TYHnIZdJ138B4bKZ0elt/G+/dp
	 wcHt5jP9IlwloHt+659dWsOnRj2yVkpDZ+U/4tcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Wajdeczko <michal.wajdeczko@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Riana Tauro <riana.tauro@intel.com>,
	Aravind Iddamsetty <aravind.iddamsetty@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 326/509] drm/xe/survivability: Report sysfs failure in one place
Date: Thu, 10 Dec 2026 14:37:53 +0100
Message-ID: <20261210134031.990963456@linuxfoundation.org>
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

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

[ Upstream commit 33cc29e3dc0e6530a1eb0a318ff7a414c0c21068 ]

If we fail to create any of the survivability sysfs files, actual
error is reported by the caller. Move that reporting to sysfs helper.

Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Aravind Iddamsetty <aravind.iddamsetty@intel.com>
Cc: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20260814171801.13347-22-michal.wajdeczko@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Stable-dep-of: 90cdfd6f1f64 ("drm/xe/vsec: VSEC requires soc-remapper")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_survivability_mode.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_survivability_mode.c b/drivers/gpu/drm/xe/xe_survivability_mode.c
index 4c506027fa94c..732d784772548 100644
--- a/drivers/gpu/drm/xe/xe_survivability_mode.c
+++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
@@ -17,6 +17,7 @@
 #include "xe_mmio.h"
 #include "xe_nvm.h"
 #include "xe_pcode_api.h"
+#include "xe_printk.h"
 #include "xe_vsec.h"
 
 /**
@@ -294,24 +295,26 @@ static int create_survivability_sysfs(struct pci_dev *pdev)
 	int ret;
 
 	ret = device_create_file(dev, &dev_attr_survivability_mode);
-	if (ret) {
-		dev_warn(dev, "Failed to create survivability sysfs files\n");
-		return ret;
-	}
+	if (ret)
+		goto failed;
 
 	ret = devm_add_action_or_reset(xe->drm.dev,
 				       xe_survivability_mode_fini, xe);
 	if (ret)
-		return ret;
+		goto failed;
 
 	/* Survivability info is not required if enabled via configfs */
 	if (!xe_configfs_get_survivability_mode(pdev)) {
 		ret = devm_device_add_group(dev, &survivability_info_group);
 		if (ret)
-			return ret;
+			goto failed;
 	}
 
 	return 0;
+
+failed:
+	xe_err(xe, "Failed to create survivability sysfs files: %pe\n", ERR_PTR(ret));
+	return ret;
 }
 
 static int enable_boot_survivability_mode(struct pci_dev *pdev)
@@ -417,9 +420,7 @@ void xe_survivability_mode_runtime_enable(struct xe_device *xe)
 	}
 
 	populate_survivability_info(xe);
-
-	if (create_survivability_sysfs(pdev))
-		dev_err(&pdev->dev, "Failed to create survivability sysfs\n");
+	create_survivability_sysfs(pdev);
 
 	survivability->type = XE_SURVIVABILITY_TYPE_RUNTIME;
 	dev_err(&pdev->dev, "Runtime Survivability mode enabled\n");
-- 
2.53.0



