Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869317;
	b=S1xENxIRJXRpfImdoPP6tXhS2vC0IadCME3OIbWd07u8YkVKeh4FPRg52ipy6hg43FzD
	 KDetHDYl2Fv61Jo+jYCy5zj00601mIlQLFtHNzV+gM13IgM1RVi4H9h9NINaWBrArJdYq
	 uMI+wwvnz4p6S8um2KxiGmwIyqrSUWBC22PQSQKKBzCwhgBWyXBEhFpYOgsk11LNql8uu
	 3vYZlSpQN4iLRixGAeqjnDGl0+Xb/Oni4o3QV0o9Ddh+VJmsMFrJt8Wxxj++Pu7PIQ0Vv
	 sEQmKdAaqEAsBcMC40MNdjVbPPS3VNbXRGGXsT39nzfMfQD2Ox327C4TRPa3W1wtnrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/jBh39I+wjZJDCgiKIV/tSXZ4FukRNwLQyChl6/8+S8=;
	b=kJO6AdiQWWjlRvKiQAby/tvPY4XmDvoBaLAAQRphdTHiwmUTeXnlbVid1R8j8IHjq9l2
	 vrJTKM3Um5CV4c8VEHtAbLseKQ0IQSyqUheMEbfEyUZZ4sTAI/Rm7eB6ah9Yg/PMe/ZcA
	 dg8tDL9B8wwGIuroCaqRlshkTLh2Wp4PEjFo+v+1v5tznQbdHvWfATLmSzi6jlI8/tGdQ
	 N64Jgnc4JTsG9in/NDQhVrQgB72oEASKB2E5m9ps67E0cqb7n6az46l3X27K9gaG6JyIh
	 DHYu93gvIWdVX6NwHiKQy0I7SkDTYp0n4IQpr+YK2ml8Z60PPC3DHLbhFXr/TTZB4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQip+YVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E44606A31A;
	Mon, 21 Dec 2026 16:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQip+YVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A39B1F000D9;
	Mon, 21 Dec 2026 16:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869317;
	bh=/jBh39I+wjZJDCgiKIV/tSXZ4FukRNwLQyChl6/8+S8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQip+YVvGfGJg7N1+kho7cCkLMpMJp+L4o9x51AqwmLzGx0FQK3IailTsvxQC3mHU
	 JfbQEc94cop3vY2xENHtirKUHoDEFMoFuO4nvwrpeYXFrNWfEdEpsSHKRbgIyXPrv4
	 hl0mPRs584hQDlxsHpCxuTe/sgG+uJDlkW4X/fkg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 347/359] ARM: 9530/1: amba: Fix race condition during DMA configure at IOMMU probe time
Date: Mon, 21 Dec 2026 16:54:07 +0100
Message-ID: <20261221155114.077798265@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit eacb8a14086e8f0bfd818954ccc876e1058344ca ]

amba_dma_configure() can be called from the IOMMU layer via
iommu_init_device() with iommu_probe_device_lock dropped, while the
driver core is concurrently binding a driver to the same device.
In that case dev->driver may change between the moment @drv is
computed at the function entry and the moment dev->driver is checked
again before dereferencing @drv:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000000b8
  ...
  pc : amba_dma_configure+0x3c/0x74
  lr : amba_dma_configure+0x2c/0x74
  ...
  Call trace:
   amba_dma_configure+0x3c/0x74 (P)
   __iommu_probe_device+0x408/0x4bc
   probe_iommu_group+0x3c/0x64
   bus_for_each_dev+0x7c/0xe0
   iommu_device_register+0xd4/0x248
   arm_smmu_device_probe+0xc08/0xea8
   platform_probe+0x5c/0x9c
   ...

This has been observed on the Thundercomm RUBIK Pi 3 board, where the
deferred probe of the GPU SMMU raced with the probe of the CoreSight
AMBA devices.

Fix this the same way as it has been done for the platform bus in
commit 95deee37a123 ("platform: Fix race condition during DMA configure
at IOMMU probe time"): read dev->driver only once with READ_ONCE() and
use that local copy both for the NULL check and for accessing the
driver_managed_dma flag.

Fixes: bcb81ac6ae3c ("iommu: Get DT/ACPI parsing into the proper probe path")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/amba/bus.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
index d721d64a98580..bf0bc4f70134a 100644
--- a/drivers/amba/bus.c
+++ b/drivers/amba/bus.c
@@ -324,7 +324,7 @@ static void amba_shutdown(struct device *dev)
 
 static int amba_dma_configure(struct device *dev)
 {
-	struct amba_driver *drv = to_amba_driver(dev->driver);
+	struct device_driver *drv = READ_ONCE(dev->driver);
 	enum dev_dma_attr attr;
 	int ret = 0;
 
@@ -335,8 +335,8 @@ static int amba_dma_configure(struct device *dev)
 		ret = acpi_dma_configure(dev, attr);
 	}
 
-	/* @drv may not be valid when we're called from the IOMMU layer */
-	if (!ret && dev->driver && !drv->driver_managed_dma) {
+	/* @dev->driver may not be valid when we're called from the IOMMU layer */
+	if (!ret && drv && !to_amba_driver(drv)->driver_managed_dma) {
 		ret = iommu_device_use_default_domain(dev);
 		if (ret)
 			arch_teardown_dma_ops(dev);
-- 
2.53.0



