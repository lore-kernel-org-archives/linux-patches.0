Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438605;
	b=f32tuR3akLpoM32ysYrwXhvuPggRBztaE0JxDXRQckNwNMgEcWd75Be0/tW6iNyzq2iL
	 Fdar4divgxscScsuLNu6lH+9r66iFLlukzuy15eA8RbYXk5kOc3vwb7NkZYNT+mgpmZpo
	 n3MU0M/eK+ZdsIrT0KMvZKx588duQE9bM4DbZhkqVzHa9KfBlq7QRDLRjOs+5WgbuPH2t
	 Q+FHAhFYf5FlTqSgairqIM2C7ejFxw9Piq/0Zm3HaWD03bmpFtJnX2zBQwtyoW0jSDF0d
	 dBZxUaatuJ3VmO1JXs87sPxJvxw+D29g3epRlNgP/gLUJBKquH592llAqpS6uWdlSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EF2lndT2LstYZJiaWoyjFMY/gIoBNg8RDgVhfQfGLaY=;
	b=VSYJEQSZHPG0MIr9BF/+lKg18IU/4EIzm3A+aNXCAfUv/pbcdSRrnFo7zz8zldUzlAfi
	 Pmi4N2BsZ5ThESn0m2Ut/UZFv3yfWU0HSR5b5dCeHxVj/Cb+6ojgYWho69MHik+q6I6Sn
	 yxZWDK1vR3o/D6OkCqDW6wL4q/1zzdtsz/bLOnPR/9QHhCgZ9jsE4rinX1C2wAiwPdbv7
	 dl5ji9GO5ixHwZSTqz/7q4X9wY1ZBhO70WLmT5dS+nenrMk4e91Szwcii/vmcU2C+mc6j
	 AcKVyqte9xhgakU70jG/k6/QGRkky2dmMDcqDJMVI3aeuO5lx7emXf7LCiF5LkXBdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9QL0PJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C925F606A321;
	Wed, 16 Dec 2026 16:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9QL0PJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF461F00936;
	Wed, 16 Dec 2026 16:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438605;
	bh=EF2lndT2LstYZJiaWoyjFMY/gIoBNg8RDgVhfQfGLaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o9QL0PJshzBEu6jBcMc+uLyLD+T1lhlBfdZilU65z/hKROdZrxWAkOX64crGr31r5
	 6F7MEU/hGsE/DExyaTKj0+Lo59zFQElCGWRTfnmR2XjoeQK1LPHkzF3KJoSQCXUdLc
	 f3cB7cGVif0ThwylQfS1CvgqOHwv0rFPg/k4Nj9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.18 403/986] memory: fsl_ifc: guard optional NAND IRQ cleanup
Date: Wed, 16 Dec 2026 15:44:22 +0100
Message-ID: <20261216145338.829060064@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -89,7 +89,8 @@ static void fsl_ifc_ctrl_remove(struct p
 	struct fsl_ifc_ctrl *ctrl = dev_get_drvdata(&dev->dev);
 
 	of_platform_depopulate(&dev->dev);
-	free_irq(ctrl->nand_irq, ctrl);
+	if (ctrl->nand_irq)
+		free_irq(ctrl->nand_irq, ctrl);
 	free_irq(ctrl->irq, ctrl);
 
 	irq_dispose_mapping(ctrl->nand_irq);
@@ -292,7 +293,8 @@ static int fsl_ifc_ctrl_probe(struct pla
 	return 0;
 
 err_free_nandirq:
-	free_irq(fsl_ifc_ctrl_dev->nand_irq, fsl_ifc_ctrl_dev);
+	if (fsl_ifc_ctrl_dev->nand_irq)
+		free_irq(fsl_ifc_ctrl_dev->nand_irq, fsl_ifc_ctrl_dev);
 err_free_irq:
 	free_irq(fsl_ifc_ctrl_dev->irq, fsl_ifc_ctrl_dev);
 err_unmap_nandirq:


