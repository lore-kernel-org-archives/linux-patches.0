Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443182;
	b=on7plUb68WyMbhUY0o5qXnDIdjfpNGDwl8O/HStPvW5BRkRoKkfJwQYDXw4XgJ88prPL
	 xh/hum2EMA6yiA2R6CElDnc/Ce51soyGLLeW86Un/IhGVWKAfHz4zWBtcObvfNVH+2OmC
	 td3fdjjvu2LrwG2ya9Z+0OxKp3WQRMe+Th9ulftOuU2b5vNBG0ZCXNWy5Q9Jw12mlEsLY
	 hkjvnRZXxlLzyGKmERcTHDRG0NEN3t3g5h10uH/EBjmx3F6BTAwp5z8/eNRsLYfUbDfVA
	 TO3FXYCFoTnnyJjVYkuPphSA6yRD6XeMDgJFwA8Xls/bMCarYTrpdLYYjPTL8FgLnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqCzBrICK9zE7zbtSP98KpaF6E8zhQobwfS1aWNbjXU=;
	b=n81Cnw1u5xc1TpRuXLAdqasENFwmmbIcgCUdJzWNC8dzmr7P7YedsR6BqGqSUr+fX8eF
	 xxJqn4PQQPaRMsDh9DHtwKcn0IL+W7W1Q74TzuqXdaol0yiWwRl1RGjlWno+hea4NnSyP
	 uy9FgkrPLeHu6jOd50ZxP5Rh7dl/l6awK1L2gM+0H1CLm2U4wx8LFjde4Lreo/7kMXgTk
	 LWOaQ5ETLQdBo/RtYnNZFxmmNvSygdPIw6uRYLdzEgGNGI0dratiRPiKSzMdTz2wXZ1sj
	 NQzfm4FN6IkFMEC836+5XWmXU+1GfgwabGkXL5mIfmyjBIaX7jJuOwddKcvf3xqlrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ktAP03Xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDCD606A31D;
	Wed, 16 Dec 2026 17:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ktAP03Xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D240D1F01562;
	Wed, 16 Dec 2026 17:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443182;
	bh=gqCzBrICK9zE7zbtSP98KpaF6E8zhQobwfS1aWNbjXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ktAP03XmALi2Cb85mVhP/awphMA6MoJ9/HZ54CbQK7nSJB7L03anNg3ZICrtWKrVV
	 7Yi2UGalr5p5QeXGCIE6bwKaUE4/mNw2d1QYb2EHR3mvxV66o1QS3kXrfaUUvokHOS
	 GA2ZB7vlonHCA2ugJTHLw+SGRHShkxEiXCZR5zpg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.6 296/631] memory: fsl_ifc: guard optional NAND IRQ cleanup
Date: Wed, 16 Dec 2026 15:47:52 +0100
Message-ID: <20261216145301.941172259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


