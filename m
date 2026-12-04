Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380563;
	b=d0PkUd4RudQroz1JIVu6BQStVjZbwuivu0YGwYVX26Dyz8D8JKidUgR/ckcDI6R4iMJK
	 1ckfT++yQSu1ECCiEM/AuycdBaMLmuw71vYiWnEF6HW8X6VvsfVx6RHhjFOeK/ULcPoNH
	 3wypGm7dSzrX3HkhGZEKFK90ZIDI7ikK0FpEhGWtdBWTdmOfpjCHUF55QQQcd8UJQF9yq
	 HIyxpeTCmzpHjA1wfFaPsWBwKEe4soF0CHEtUqdyoBkfS20KtejX56SeCcXgS5nEHo8pI
	 RJPyIywK4czkj0p8u54fbQWKEZHIp9iiRys4vy8qA8NbZf+rExeKulRKDTX4F5HdaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6x4M6s1i/Hix8Cc2iYVg6Ot42mh6Bb+LpCX1pNkHF0s=;
	b=b2yHfLY5yUOC+Xw1LQChIjKqWMIMoSaEEiE7TjgLbdjFOCT4bMqkB+ZGBY1b5GgCz8cV
	 se/AaE41BJEzPXvMM8AveAC/iTf1s8P3opa9ysPYk+YwQWMBHKKNbKDdxqlnEeXWA8dmp
	 zKVfDm6nAjZ49Y7g4FmeA0FZjnnV9PmKfjMuAJZYR0/qMlGa1ZroBCcJbcAEnojyB9hGO
	 S6UqTngPW7eJxTjmVV0rsK1DFcZUUfNT9hz3BYaxthoRwlSvo3T/Mf/ez++c9hlIJ52mW
	 bMhgxeirM9uipIoh4GwQ4sKH5G2arKcs6n7mnBpCtC3bRsXtbjHDIQ+l+QJ1dpBS+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5SolUEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83368606A682;
	Fri,  4 Dec 2026 10:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5SolUEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFABC1F000CE;
	Fri,  4 Dec 2026 10:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380563;
	bh=6x4M6s1i/Hix8Cc2iYVg6Ot42mh6Bb+LpCX1pNkHF0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5SolUEhL3tq2ngyOk+ToZdkr1Se+iFUAzFkjPrqvakj4JaI/URXbCOkv3g71SqLJ
	 /dJlaY+8KC7XuvyNGcTy2HtdxBV4Xc67AS0zGCeoTFqv+t7a3TFPfJt6jrJk7SwVWY
	 iF8NispAEoSNW5HDvJ4BLGS/gfE8fGHlacfJTlPI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 328/742] iommu/vsi: Dont leak a runtime PM reference in the TLB flush
Date: Fri,  4 Dec 2026 19:03:12 +0900
Message-ID: <20261204100643.768875672@linuxfoundation.org>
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

[ Upstream commit 4ec193a567bf7f09a7a4b3eae4087ab1571f304e ]

pm_runtime_get() takes a usage reference even when it fails, e.g. with
-EINPROGRESS while a resume runs, and vsi_iommu_flush_tlb() then skips
the put. The IOMMU then never suspends again.

Flush only an active IOMMU and flush the TLB when the IOMMU is enabled,
which covers resume.

Fixes: 917ace84b770 ("iommu: Add verisilicon IOMMU driver")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iommu/vsi-iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index 1b447c0693936..866d5c27cb3c8 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -369,7 +369,8 @@ static void vsi_iommu_flush_tlb(struct iommu_domain *domain)
 	struct vsi_iommu *iommu;
 
 	list_for_each_entry(iommu, &vsi_domain->iommus, node) {
-		if (pm_runtime_get(iommu->dev) < 0)
+		/* A suspended IOMMU is flushed when it resumes */
+		if (pm_runtime_get_if_active(iommu->dev) <= 0)
 			continue;
 
 		spin_lock(&iommu->lock);
@@ -545,6 +546,8 @@ static void vsi_iommu_enable(struct vsi_iommu *iommu, struct iommu_domain *domai
 	writel(VSI_MMU_OUT_OF_BOUND, iommu->regs + VSI_MMU_CONFIG1_BASE);
 	writel(VSI_MMU_BIT_ENABLE, iommu->regs + VSI_MMU_AHB_EXCEPTION_BASE);
 	writel(VSI_MMU_BIT_ENABLE, iommu->regs + VSI_MMU_AHB_CONTROL_BASE);
+	writel(VSI_MMU_BIT_FLUSH, iommu->regs + VSI_MMU_FLUSH_BASE);
+	writel(0, iommu->regs + VSI_MMU_FLUSH_BASE);
 	iommu->enable = true;
 }
 
@@ -564,8 +567,6 @@ static int vsi_iommu_attach_device(struct iommu_domain *domain,
 	spin_lock(&iommu->lock);
 
 	vsi_iommu_enable(iommu, domain);
-	writel(VSI_MMU_BIT_FLUSH, iommu->regs + VSI_MMU_FLUSH_BASE);
-	writel(0, iommu->regs + VSI_MMU_FLUSH_BASE);
 
 	list_del_init(&iommu->node);
 	list_add_tail(&iommu->node, &vsi_domain->iommus);
-- 
2.53.0



