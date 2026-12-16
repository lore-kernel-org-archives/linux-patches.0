Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444893;
	b=OnulpspUl88A8W74aAf5l5Xw9wSMrXKEk5uzsg3WHfygcEKR2NlpjTG2//u/k2wHSZwg
	 1p0pjjd4JxWEifRcHeP55ux/zsWMuou6l/g+ERygmLDxZ9sI4E9WNh+fi5fK8XgGaHcd3
	 KPzNUNqDkZMlABBuoMKo2N5pn4zHyqJ76pBlzCQwXXfZveX5HmByiwi9zrz2/kqRnab3q
	 mdq7jtTBKkzEfikrNKr7LTKBIyNfBISLGuGYzLHaQqcaavmfivs6rH2YGSFGSyK4owInE
	 h++08dK3axPftnLk2DecBn8KudE6UNSlpaWymSZLV14c7MF+gxSWp/C9sloPNyxBrEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6e6CJCivn3tsTEOYMJoABsuEqHBlpf5i18KYaWMAmZ4=;
	b=hGtN35NkLOFr33yoqP7c/RPUU9EgA4v60XMP/xr8y9b174/yFfMejkANfWoiUPvfzc/Y
	 JVraWc4Gr3bfRgGqfMsqeSq8STsacEnzAEVUt+U3M5COnSb7NiTihiH2bDmjHlPJvV4uH
	 Y5ifa17NWyYoxzn1kCByQ7UrFZyzP6ox2b3KQAQjaIDKn8Y5ZuLcZbhQwm2+1mpwcKxt8
	 BX99aos3xDHSQunbiCcLBEokUKPXWX2uQ9PP7dea7t9rSq29jKsBjL/zTYU1lk6qpvHvk
	 7DG7taxtSkZqN9ZbrKQd0Qu39HuzZDboelTn0tr6Ytz0MUKQiAAabBH/RNPKTQp49Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V1ZNykFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF2606A32D;
	Wed, 16 Dec 2026 18:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V1ZNykFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8DB21F00936;
	Wed, 16 Dec 2026 18:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444893;
	bh=6e6CJCivn3tsTEOYMJoABsuEqHBlpf5i18KYaWMAmZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V1ZNykFFuPTcpINo1EatjdP05FLqUwyyYqj4a9kdQVNNchAEoXodKpTzGkpk/0RRc
	 efETHvhaoFwPRmfYeAU97d7LtmnqkMG4wsb6qNFeqcKp3C94IVwlobRh0SOsYZa4Ug
	 F5M2l8WS0D41v6/YB7KFdFFvH8sVy1yjjUJIUVg8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.1 268/540] memory: fsl_ifc: guard optional NAND IRQ cleanup
Date: Wed, 16 Dec 2026 15:48:45 +0100
Message-ID: <20261216145253.598544120@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Runyu Xiao <runyu.xiao@seu.edu.cn>

commit a94cfeb60dc1a9f1e73718d3ba2f9e70834a6b90 upstream.

The IFC device tree binding permits a controller to provide only the
common interrupt. In that configuration, irq_of_parse_and_map() returns
0 for the optional NAND IRQ and probe skips request_irq(), but both the
probe unwind and remove paths still call free_irq() unconditionally.

Guard the NAND IRQ cleanup with a check for a non-zero IRQ.

Fixes: 721c0705906e ("powerpc/mpc85xx: Update interrupt handling for IFC controller")
Fixes: 3e25f800afb8 ("memory: fsl_ifc: populate child devices without relying on simple-bus")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-1bbccb12-0e0d-40df-bddb-e6251bc0409b
Link: https://patch.msgid.link/20261009060155.1162262-1-runyu.xiao@seu.edu.cn
Co-developed-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memory/fsl_ifc.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/memory/fsl_ifc.c
+++ b/drivers/memory/fsl_ifc.c
@@ -89,7 +89,8 @@ static int fsl_ifc_ctrl_remove(struct pl
 	struct fsl_ifc_ctrl *ctrl = dev_get_drvdata(&dev->dev);
 
 	of_platform_depopulate(&dev->dev);
-	free_irq(ctrl->nand_irq, ctrl);
+	if (ctrl->nand_irq)
+		free_irq(ctrl->nand_irq, ctrl);
 	free_irq(ctrl->irq, ctrl);
 
 	irq_dispose_mapping(ctrl->nand_irq);
@@ -294,7 +295,8 @@ static int fsl_ifc_ctrl_probe(struct pla
 	return 0;
 
 err_free_nandirq:
-	free_irq(fsl_ifc_ctrl_dev->nand_irq, fsl_ifc_ctrl_dev);
+	if (fsl_ifc_ctrl_dev->nand_irq)
+		free_irq(fsl_ifc_ctrl_dev->nand_irq, fsl_ifc_ctrl_dev);
 err_free_irq:
 	free_irq(fsl_ifc_ctrl_dev->irq, fsl_ifc_ctrl_dev);
 err_unmap_nandirq:


