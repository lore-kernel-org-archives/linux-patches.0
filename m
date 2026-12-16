Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441277;
	b=xZ+I/EOuDUjSoLEjQy38mXGbe5ai+b7Nr20TwK0gh1KtYLIbg2At3Jjkq5cf7ZVF+8gv
	 9pcmf8T41p6KGhGaZ9WDtG8vOtv87axAfRuwVH6ZeHMnH8AKZLwVgVX4mxrSP2DsULM+8
	 r453Wj0+YasCDphn1bH5BfTrcdY702VDbvtEBwVe7g7RtxuZuMUWq9U0EJaBgRofoeOBb
	 RnEKAjj+r61fUuMiPvHMrxH6wXukIjh7rXRqJAeh0FlDF5QAw1hZSzV4cIT8cNPKNtMJ8
	 2+zkY039bpwhhnBt3XN8npgAeywXLIzntPEWeqYnV+ANv2i7u09PTAM+lgO0vpSrEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Wt0B5qhBte/xbNvTT4XfzrZSwBDyCdYRtgtMmCHTsQ=;
	b=yK+963bL2RUf/zM/3eggNDXttLCFOTiHyKcm4b3xwGNcO/Y5xWwoTViBrI93MAeHSdmb
	 go7nwEcTMZ25G9QH4Qf1M9tzPQpYVV0331aIrQo4It3zXymafCELYD4u5zjLri7/Dtoi+
	 L1grtV9P4vYV67OP+k/UEf5ebngjz26BipWmjjc3+KsBWRBawuzQyS3WIra6pIHRFKx+y
	 NNXo034oGR9pd0Q0sG3M8pNd1zbULlqaLq4cxKw9b/k62thPlRfzwtDAwfW3v4SGLWmCf
	 TOJA50+aZjbLWx0Erj4vQxl7o301JvpiQVyVLkK6jz5v9f0TpqiBUObok6MIfwDVcmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOaOz4Ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4378606A31D;
	Wed, 16 Dec 2026 17:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOaOz4Ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2FC1F01562;
	Wed, 16 Dec 2026 17:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441277;
	bh=1Wt0B5qhBte/xbNvTT4XfzrZSwBDyCdYRtgtMmCHTsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XOaOz4EvGPLBcUhbWr/E7sZmjYfXvLANa6DAiC13dz3aBMrr7eq0A+xE4eyqK7Hzi
	 l0kLqqVlDP9TiuZI60sNaAIfcCNnO4GaYFF2lGhHOjDMIi0tbwDIKSu7JaOidDcPof
	 uX/cQOmxdTIpXSzDMiNQsr+JrzM0c83nbxO+z/fQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.12 367/747] memory: fsl_ifc: guard optional NAND IRQ cleanup
Date: Wed, 16 Dec 2026 15:47:17 +0100
Message-ID: <20261216145315.912428982@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


