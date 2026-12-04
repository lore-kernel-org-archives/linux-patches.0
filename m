Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380565;
	b=O5dgdppkY7iYZOKRbNXWHjAknHyplZ/4YdxHpp50vHfdmxiZt5ur/YiW0738CXmgGjbP
	 Zxk9ZDubowLDrXA+8QzrZxOIhPCU2Ue6p7Sivi0fmDmyHgegBjN55RU/5dhnV89r/r9WF
	 S3JBQriU3TzLPnpHNQ6BrdrYC+nadgt5iJfKRLBps+Y8F1rsJcl+z9sXltl1tbZGRxaov
	 qtjMG8ItR7ebGRM/VXLL8Z5dmmLYr+Ltf0QX7j/OSMonnP1KDNBjWyjXspBN+Q9agy0Vk
	 4sGh3CSUQ9nqPV4f/BEvLo99ZCrJJhnKWgmnuD58QuK1hKxZkVj3vPVk7ysyKtHF/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4h4x9scr9lnUKMrL27f7XW1KRgL0VKYwgS0Ng3bM34=;
	b=TPNo9GcDLpezFYuMZOgrYLoemSMbUr29YiT+xnQwknS5CLZEaJjtuzU9Klbd9NEZRdU5
	 ucZDTssRJHFKvzduqIuuuQBVbhjyjB/Dy5oTt4jefMiKbiq2c6EbJv4QDcctRC34hBH8n
	 VUoMCwlIFz8sz4Kc3zRHHOyZ4uctdpbafTdBA2uK18S4FsY6q9mrxbBQsKw4SwL5P2FqW
	 qX86/Mac6LME5i/XAFTTtqVR7pg/3Vb/YFub0ccH4zl3AlT+MDfgdVBwPRNPuMK4yWHB1
	 N6JbOVBsFuIpNYci+NUcHPqWFySaE8WE9TDoqnAIEXEoUEAZBQOusBSCWBX3l0ESz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pIqKwPf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9373606A330;
	Fri,  4 Dec 2026 10:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pIqKwPf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428A01F00897;
	Fri,  4 Dec 2026 10:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380565;
	bh=T4h4x9scr9lnUKMrL27f7XW1KRgL0VKYwgS0Ng3bM34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pIqKwPf/AL84jiBp2odZM25NZMLcGThY8s50/DK6fRtqmmij5dPUu8rzZQocOrc5p
	 ShjLln6GFut83Qfc6BPkRjV+FQanrfn/U86x7XmV5Pir5YWY2msnWaQlM2YZENNacQ
	 6qm4+MxiTaP8r7K8+NCRkUq9a7h9BpcIAzSowKLA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 329/742] iommu/vsi: Dont resume the IOMMU in its interrupt handler
Date: Fri,  4 Dec 2026 19:03:13 +0900
Message-ID: <20261204100643.793495429@linuxfoundation.org>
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

[ Upstream commit 923278dea97476c58ace9f5b7d8429a185ce439a ]

The interrupt handler calls pm_runtime_resume_and_get(), which can
sleep, in hard IRQ context. Handle the interrupt only if the IOMMU is
active.

Fixes: 917ace84b770 ("iommu: Add verisilicon IOMMU driver")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iommu/vsi-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index 866d5c27cb3c8..60b1450a5f587 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -196,7 +196,7 @@ static irqreturn_t vsi_iommu_irq(int irq, void *dev_id)
 	dma_addr_t iova;
 	u32 status;
 
-	if (pm_runtime_resume_and_get(iommu->dev) < 0)
+	if (pm_runtime_get_if_active(iommu->dev) <= 0)
 		return IRQ_NONE;
 
 	spin_lock_irqsave(&iommu->lock, flags);
-- 
2.53.0



