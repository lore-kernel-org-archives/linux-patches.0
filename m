Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380568;
	b=RER7PLx/9ynaqe8I9QhHDOS1TZP5YPMQcZip304AVffukltDEGdC7z4ZW5dVEZGR3uLB
	 NSS4S6FepZRhFaJLfg1ooccGBXm4DEqDDE+h46evF0mKSZxVtvHec6bdyYv3OlqytKOXe
	 nosR+5/yd1kvC5Dur56PfCLbPyXT2wrOTHEzw6UPRptGS7ReC0XGityzWCEOsDyNv99iB
	 dlwvFrOOgGKdPfUZ/gcmGjVwOETFHWps40JEGzxLx02M5v9NRggOzEPGy5KWZcQJbdWBo
	 JcnpekQmHOa6IhuwDf+dpAiOSUwnfbfxEfOXK19RtAN2RykyFRmEgorgVET8tKpr3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6vSwXGpyCcojN4VlzlYnA9P3Eqi6uMhWEFW5VnhxB7o=;
	b=wz5tqJqEM/v1dYjccR3F3YdHd3h636hB2yjrczRGSiv/j/V5F/4BPqp+491toYprPawq
	 JejWryQeUSetWfs/9KeN73AD1I0nL6JVn6kDBYIEz5u4OV9MLpxvbhUF2YnHP7QgljCQA
	 itpFd3SGGuWpu7YW8qq33yJV9T21hIygwStC+uvNyqe2IBwNLY4cF64tbs0Vxhxux5Yz0
	 BLujX3UhmZy/4+jwTE2x5F8lICSX1ATOw5E2LqaSW/Ul+wLWIb5S4Zoz4ZLzKtA4fDQsQ
	 zm+q08KTuKlOHvAjbCB7wifyU3dlzH/zTDJAUZGUgYiFJS0SfR09dYQOv0VjeKeV3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1j95RfG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FDA606A680;
	Fri,  4 Dec 2026 10:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1j95RfG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4221F0092C;
	Fri,  4 Dec 2026 10:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380567;
	bh=6vSwXGpyCcojN4VlzlYnA9P3Eqi6uMhWEFW5VnhxB7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1j95RfG19EucwGRKd7KqM7QcMHoFAJOaE3ej023NNR3P5435mUdx2tdpT96LUnXKc
	 3y5gxktQM7O1YV7yG1OWNeElLUegiW2PYUVLoR0EPho/WuWocrMSm4OPtMY5pWHp2g
	 RAcogphTH8sCCC6RDF/0CUBo7cFLl8TYzA2pPqBc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 330/742] iommu/vsi: Unprepare the clocks when getting the IRQ fails
Date: Fri,  4 Dec 2026 19:03:14 +0900
Message-ID: <20261204100643.818295245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

[ Upstream commit 807bf13083be85673963f57cb9375626e0b06f13 ]

vsi_iommu_probe() returns without clk_bulk_unprepare() when
platform_get_irq() fails.

Fixes: 917ace84b770 ("iommu: Add verisilicon IOMMU driver")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iommu/vsi-iommu.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index 60b1450a5f587..483a3ec7b5d33 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -694,8 +694,10 @@ static int vsi_iommu_probe(struct platform_device *pdev)
 		return err;
 
 	iommu->irq = platform_get_irq(pdev, 0);
-	if (iommu->irq < 0)
-		return iommu->irq;
+	if (iommu->irq < 0) {
+		err = iommu->irq;
+		goto err_unprepare_clocks;
+	}
 
 	err = devm_request_irq(iommu->dev, iommu->irq, vsi_iommu_irq,
 			       IRQF_SHARED, dev_name(dev), iommu);
-- 
2.53.0



