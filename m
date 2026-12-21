Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869531;
	b=YNJnQQWoDeQt6w1XKfJwWQiwuhY0bH+Jvd2jBorXjXghNxWYoD9iTclc5KFaS+y6CzNA
	 wwLDOnIE9G6gCny6dmWouvDfJioiqgHeh92+KI+KfTBnmEKyvi7yLShbkWwKu1V3BS77y
	 znm/tIBSsSFBr4+T5b6XeRPjQ645HDncYSGSjRRBW0bJZD9K3GqrSLGL2AYS5Fc+BIno5
	 mjX3cl7FzFCgfYorJk9sezLMi9DZNCwEUJRBgN38Yp357KSjcgWSGNxFxMq+Qj6IDtvdJ
	 EuI/fdOg+tAegb5LtX8nTkBbTdZNnUHJUFf1b5RbN56uVE06t3eFU5viXUuN3pebNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/QGICWxcelOFxCEKkZZAInt/erxeD0yKDNiyqN7/YQ=;
	b=ag43ZZ0s/I8nijKFMn0GR8UqblRKIMkvHbLgFH9Abgz6EbKwOqc/sx2mNzfO1EO6kNRz
	 Dumrw+FTy1T7/5noQq3ChKwn/Ij9LBX/6JLtQdZ//B4b0bCcrx/Xxb9OrRKuFvj1xdIf5
	 NpwGe55JCyyAoDO9g0z8J1aw8uNbKQwzpKAm+ufhC1cl/smyva36SXs0avKOPV2j1ozM+
	 tmMVNSsO6UcrFZFMcMeoWuqBhTd8mE1jW/dqrhSB3A4Uu/29EMK0XFrKKqWkaIoMSNH5P
	 Gonasj9toh0EB078Y5cJu6+KmKcj6udIdOYOam/6XGdUs1NN9gfu8YuWhnzkDONNDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t54QA3oi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3372606A336;
	Mon, 21 Dec 2026 16:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t54QA3oi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607101F000DB;
	Mon, 21 Dec 2026 16:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869530;
	bh=e/QGICWxcelOFxCEKkZZAInt/erxeD0yKDNiyqN7/YQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t54QA3oiZI7JnxXQUa0VwGMgJ5zk8L0MH19BIEgRsBfeEKePxVT3MNa6iiSBHQaKW
	 MNrd1M6mey8VhBrRD6v29e+VShpK7CoPWm7BI7CKD2E8RevvcLogVmkJdK5JT4kIes
	 F3N4NyumL9tfCJtcMy4v3d9ZGOlwMqj97NVgTCGQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 071/336] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Mon, 21 Dec 2026 16:50:12 +0100
Message-ID: <20261221155104.975725566@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -1199,40 +1199,40 @@ static int mtk_i2c_do_transfer(struct mt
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


