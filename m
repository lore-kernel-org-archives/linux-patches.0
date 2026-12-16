Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441954;
	b=MEBR9IrBdsTxUHSclird8/CS5e8pcHzAwo7X8zx2DdQiPfaKd57WMpvRiOENbxV3oxmB
	 DRBQQRQIATL6mV3Nd5p8L8RpJmCUkr3wOz/0tIoHWKJXG1WAEK5KSgYrHmf6YxH/LrSYw
	 1xS8f8QJGx7LUkDnt7WGiXz3z4fir4jQXBBCxK37w76W4E9zzL/XzI2vBC1CN/8G6fnQl
	 kJHp+HCsNXlisIqCYtfJG1M9Ey2gP84VXzJqlOaR1IzOaHMWP2pr/hIUxk6hlg6lYpdUa
	 LBKDSodPtl0dWYigr5VDBFytNPH7JG1pXI+6FERL2wGchE20dlZh4EH0qdZzvoDgQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a/9PJuOwdXwqP3QEDFiumHRLT/qCmkz8vhPn62/oYn0=;
	b=0FzfojBJ2I7e1L6b12MonLtBafHpPUXF17O2ONoQGPOGE026LnTj01WDdjp7IoVAkHTl
	 QKw3hy+R4h2YHiZ/fQnEpDoKAwJ1smroX3FHhdxqxSPlqK970Bn0b7XRRtYQGifpTeHRv
	 bF/PhT96mFUCPqmHW3a/REhFCwuHunGBq87x+BVkVHKx6FQeJ+bEc+gp+jF9qR0aAaE23
	 892+YAsFYBlIs3WiXum9cdOItbLcT4oPtsSwhTotXZeQqabAeZ9Zq2pM2NvpDMlnKzcRF
	 M/1c8ul9ENLKi+vYQsDPm6DlZxgJ53rCus0VDfufMoRlgu3iMRvDbN1yqfNv7f8CXVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FxGsZN9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92238606A31D;
	Wed, 16 Dec 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FxGsZN9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E575F1F00936;
	Wed, 16 Dec 2026 17:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441954;
	bh=a/9PJuOwdXwqP3QEDFiumHRLT/qCmkz8vhPn62/oYn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxGsZN9QNYlpz3f/apQuwdqKiphaAUYaDM5DhlTUUkaXqsjDTFxgqniEL7tqaqIzC
	 m5Le5CPQmNgTdOOWg2FniBl3tXvwatrGwoeT2X3/rgS79Jv/b0vj02nYWcQmh2EBho
	 KbL8s/6tXy3+GQj2Mc2iSl/JLJz34oHoLn1mRzxI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.12 608/747] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Wed, 16 Dec 2026 15:51:18 +0100
Message-ID: <20261216145321.987971267@linuxfoundation.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit 177918ccb90a468fd9b0890b507990278851a03c upstream.

DMA teardown terminates transfers and releases the channels but leaves
the coherent message buffers allocated. A subsequent initialization
overwrites their addresses, and removal loses them permanently.

Free the buffers after terminating DMA. Clear channels released during
initialization failure so teardown cannot free the same resources again.

This issue was found by our static analysis tool under development.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232815.537957-3-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/slimbus/qcom-ngd-ctrl.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -701,9 +701,12 @@ static int qcom_slim_ngd_init_rx_msgq(st
 	return 0;
 
 rx_post_err:
+	dmaengine_terminate_sync(ctrl->dma_rx_channel);
 	dma_free_coherent(dev, size, ctrl->rx_base, ctrl->rx_phys_base);
+	ctrl->rx_base = NULL;
 rel_rx:
 	dma_release_channel(ctrl->dma_rx_channel);
+	ctrl->dma_rx_channel = NULL;
 	return ret;
 }
 
@@ -738,6 +741,7 @@ static int qcom_slim_ngd_init_tx_msgq(st
 	return 0;
 rel_tx:
 	dma_release_channel(ctrl->dma_tx_channel);
+	ctrl->dma_tx_channel = NULL;
 	return ret;
 }
 
@@ -1133,11 +1137,19 @@ static int qcom_slim_ngd_exit_dma(struct
 {
 	if (ctrl->dma_rx_channel) {
 		dmaengine_terminate_sync(ctrl->dma_rx_channel);
+		dma_free_coherent(ctrl->dev,
+				  QCOM_SLIM_NGD_DESC_NUM * SLIM_MSGQ_BUF_LEN,
+				  ctrl->rx_base, ctrl->rx_phys_base);
+		ctrl->rx_base = NULL;
 		dma_release_channel(ctrl->dma_rx_channel);
 	}
 
 	if (ctrl->dma_tx_channel) {
 		dmaengine_terminate_sync(ctrl->dma_tx_channel);
+		dma_free_coherent(ctrl->dev,
+				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
+				  ctrl->tx_base, ctrl->tx_phys_base);
+		ctrl->tx_base = NULL;
 		dma_release_channel(ctrl->dma_tx_channel);
 	}
 


