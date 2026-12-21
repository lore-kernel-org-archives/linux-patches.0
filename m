Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868739;
	b=r4tujoaxr8SYjLLzrBsC0L+huu7cElm9ajvhpha0OnxWii4mHeeQ7pB+wlS7uAMxTCmq
	 FwqpcGb/WVNX9VyzBhroKPtzszugCkpEkSUV2mLohueIaOon8lWaodQhpLOl+6ds15JL5
	 Iwzl4rKLOXkw0PDPgHLSMvX8sEHi3tocNhUXH0ZnQjZH/iHQl8AtkDS7Q1ecIhyUrQ1o3
	 1sH0GKXTUhXnavOlf3BRPkgAESaqduxymbRvjTH7+eYsJI89fD7/eyS4RLez9PCnEGoan
	 VyUC7zLbRUUXlRL5Vqet46Yat48+I35EqSCgGmmQS0LJlnntcyPvqpol3QH/aG4gGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAYjr47FftOQ2yikm4lRtl/giz4y+b82WTGV6iRh7rk=;
	b=Hf/vQiZ+Wf/Wu5UaPiJ+hX/0KiT7l9EdfimoFekAjsFHnw52UWZpFT+25MoWxOvCpbZs
	 t7rtF/1LRO27ipfEYIKFYeIbv3md4hqTAx/O9ISA0J3Yv5GMX2Mwys3iSYMDeheznMI7p
	 9N0rstlGF4GK5YUKisRBjqjafjGXXjxtwwoMDZGOsWS0zpiZZ4UCYydxnDR+bXyk6+2zj
	 mMflfERBJN9XytArlDSPm+pkzHytsXEDqlRvuQqemtxocuUu/OICGd/UBbCVSLhbSsKAQ
	 /c06vaBLVVMRjeWYM8ErEOOOQ9Fcxex9j5kBUVEd/kc4mfEz4wUxUr9TtjiNP1YNvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BST+pUKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76B8606A31A;
	Mon, 21 Dec 2026 15:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BST+pUKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DC71F000D9;
	Mon, 21 Dec 2026 15:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868738;
	bh=IAYjr47FftOQ2yikm4lRtl/giz4y+b82WTGV6iRh7rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BST+pUKq5Pq8fAfcL8gl5pNY4Omg22W02MjAuFmEIkfY50hLxDeJmeDcxlDK2utsZ
	 esPSvs3An3+gDmCEZ2gEy3GhoTdMri3aQHrF8MH7WjDHrJqZktX0j5Cw9UP0O+r01O
	 2HQNJsQ3WWZOe0y+cKKnVyByAhE/iwwVjtkc81so=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 115/359] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Mon, 21 Dec 2026 16:50:15 +0100
Message-ID: <20261221155108.740649003@linuxfoundation.org>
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

From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

commit a73c61c59bf9aa18dcc43b637fdad7f4b4b813e0 upstream.

In mtk_i2c_do_transfer(), dma_unmap_single() and
i2c_put_dma_safe_msg_buf() are called before checking for transfer
timeouts or ACK errors and before mtk_i2c_init_hw() resets the I2C and
APDMA engines. On a stalled or NACKed transfer, the live APDMA engine
remains pointed at an unmapped and kfree()'d bounce buffer until
mtk_i2c_init_hw() runs; in addition, passing xferred = true
unconditionally overwrites caller read buffers on failed transfers.

Check for timeout and ACK errors and reset the hardware via
mtk_i2c_init_hw() before unmapping DMA and releasing the bounce buffers,
and pass !ret for the xferred argument of i2c_put_dma_safe_msg_buf().

Fixes: ce38815d39ea ("I2C: mediatek: Add driver for MediaTek I2C controller")
Fixes: fc66b39fe36a ("i2c: mediatek: Use DMA safe buffers for i2c transactions")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: <stable@vger.kernel.org> # v4.2+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261212004418.25588-4-gianfranco.mariotti94@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-mt65xx.c |   36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1201,40 +1201,40 @@ static int mtk_i2c_do_transfer(struct mt
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (ret == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
-	}
-
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,


