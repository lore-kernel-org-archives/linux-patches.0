Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434774;
	b=OEloKUVI+/TEE/FSz0gLu0Uvqr/dzXNHXcDw9jfo0nEoItz9RqiDP0Z0G5X+nQwWf83s
	 I9AaHrrsG/+EMCrw/oB3v5swHKM+uZEAhEh1oysEClgKe7AU6iHrSD6CaHCjcRtlOmeF9
	 6aRS4jx40caosK5dteGeGpbNG9F6ZIO1oHmTeDj/82knHc7UnBQowvjbat2DTUF3qKeVo
	 d1P/uA+fBpu6PFsCVYZSIiNrnvdERRUBRZS3szURCAaWgnBtvxb4XU6ojfoRu+Aizvimo
	 xoduWPz94TsAhNHFQMBw+dZZTkNrUTI66Qo3w97KJRVKx6j5rbl4biIHhsdR1dWFU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fnc3CWLjqsbi9Giz+NKlOjCGFZLDILrK1KseRFXalBc=;
	b=ly1aKjotpq6/Ln+C+zs8u63UyLMumG+HOkfOMxRQb2pnHbTJ+gJEm9/CTZdcmX04Y3+1
	 o4qLOl8iZkk07f06TgGjGvAs93Z1gurq5uVC+8cH+nfmhK20OPXyorYBTjFwfiEoAOFzp
	 CLo13yJ8q1MMa4LUBhNdJ8Gmzyg5x2O96QX0o84du4hTnmGQbSYCDAYW357V/7AgBKIzA
	 WxBtt8o3kVyRH0der4BV9tq6Jx2B2NCrLgHe+CnCJ1R8+cHgtMO/TTVSZswi+OGLlqovM
	 YuqB2l4266HZYv1kP+Do5Zy5NV4UX21BIGnh6jgF5ZRX/qSYUHSs8OpHV9JL84+Yq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OK0e41jK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920A7606A31D;
	Wed, 16 Dec 2026 15:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OK0e41jK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A3E1F00936;
	Wed, 16 Dec 2026 15:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434774;
	bh=Fnc3CWLjqsbi9Giz+NKlOjCGFZLDILrK1KseRFXalBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OK0e41jKKTjR/cOZmfOfR96xYCp+R0bFexyvMDoqY7oozmbj8g/X6J0PBeQFA/sMr
	 eWa73VRhzRxJdXVW/sMgGmysLcCUrcZboVbsGl4k7shK7nBCuJkv/XaOEgTjR3zNLk
	 /MXwwnuJKw8D6REpqdx7RH1tj1n5zxzsHnnHBoAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 7.3 0465/1124] memory: fsl_ifc: guard optional NAND IRQ cleanup
Date: Wed, 16 Dec 2026 15:43:26 +0100
Message-ID: <20261216145354.108676782@linuxfoundation.org>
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


