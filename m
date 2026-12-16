Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435037;
	b=KmrVDzfkVNlV2OesqJYK5RetM1NNMLAveBhTeWLScqSNZ9o17+OvgoLuw420v94xVxD6
	 QTKCkkZGldTxVovQ8+h6D5D75lQc3fmtGEFdIzHsxSc00/H9D02XihGI/z+VoBO2BctOY
	 lWxeMJg5TuHrUaI/6upbWtcX97GIVy8nkZJ8/tohw2c1K8PDxl+5gUWrJab1tUAGjus48
	 Img4oq6On1oJCr/TRX4B+9+JrquVrUfz/IELUPQlRNGfSYib3/bE0geMWJM+87vi5eZ25
	 E4J5ClO5ECQXQXOSMSyf21UeoYo5lsnqdU1UcvaS5QauT4ZzaOrpdpyjVHR+/ZukYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kMyF6yiMXY49ElQmBoXcJPruq3CwZb9dboP0r7obuiM=;
	b=FYyHesh4A2Bfo6eLmwrrN7+tVlTj8BxCknUdJPAqrLinCGD+zseXb4YvLO66ydnvo2bk
	 Fi4ux2aBZCwb07B2lj0pTGBgE/am053uXTq1R0a1E6pn8SUd5RhZK5JqJOOQt+EQ+ZCuB
	 iKXK1Xs618gH/yq11Vb/kE4i+ku2llWktrE//E0W8Kk5Xp4zq/RBw3mcQiKhJqeIUHRFN
	 V5Q2+IZmuJu6ix9iDZyZqNpiwEGnmv0ohGS6a2MiauT1xNtFLGTob46yJGLhD9Tv9bH6s
	 DbaIfVvpgT5A1+3+dSzSbPdswk2cYqk83EOunSihcrE165EESxmWVQO7Lg+tlmMWeNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Qo2vFu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38049606A32D;
	Wed, 16 Dec 2026 15:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Qo2vFu3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582E41F0156C;
	Wed, 16 Dec 2026 15:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435036;
	bh=kMyF6yiMXY49ElQmBoXcJPruq3CwZb9dboP0r7obuiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Qo2vFu3IbzI1ZwDaFkMSKb2mvvtVdB7XoqN9BYQsJ4mW2OV6cvJ7Hw2Blxwhjy/I
	 Q96tZQTi33u7Jx6puLCs1a3hCuuftwQV7YuirmP33gkWpqAvzKUXqbywL9/UIKsv/d
	 ES7QhXP4pjcKThncs9Mczq2a9AIuyF/bOz6DXkyE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Joerg Roedel <joerg.roedel@amd.com>
Subject: [PATCH 7.3 0557/1124] iommu/vsi: Unlink the IOMMU from its old domain under that domains lock
Date: Wed, 16 Dec 2026 15:44:58 +0100
Message-ID: <20261216145356.485756601@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

commit ecceb7dba63cb63ca920f87bb43afaaf3a56c618 upstream.

Attaching a paging domain moves iommu->node to the new domain's list
holding only the new domain's lock. A concurrent map or unmap on the old
domain walks the old list in vsi_iommu_flush_tlb() and can follow the
moved node into the new list.

Unlink the IOMMU under the old domain's lock first.

Fixes: 917ace84b770 ("iommu: Add verisilicon IOMMU driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-206639@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iommu/vsi-iommu.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -575,12 +575,13 @@ static int vsi_iommu_attach_device(struc
 	if (ret < 0)
 		return ret;
 
+	vsi_iommu_list_del(iommu);
+
 	spin_lock_irqsave(&vsi_domain->lock, flags);
 	spin_lock(&iommu->lock);
 
 	vsi_iommu_enable(iommu, domain);
 
-	list_del_init(&iommu->node);
 	list_add_tail(&iommu->node, &vsi_domain->iommus);
 
 	iommu->domain = domain;


