Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443826;
	b=Z/8rEAXMmvZfovwGnGlQwezOmpHecGqc6ZJ15GchU/KnINh0ht43NB/15XGRCFWpOJcV
	 2do/5IZvDCEGaXBsCkHwGMqwixkI9wedgT/rnNwi+JPMABMyEEjsiMU22dDIxWBmHzcjm
	 nSz9N7a7hZkQoQWaMVFNBM7s/bxolPP2m4sXFNDcok65Kq9p8sEic4A2SmTDfdcu51dik
	 F8hiZ65s0ZaUX6o6ZT4a0bbDiYhlVd7UQgbNxuSSQ3aQJ0Y/HtFCVLjqDrkz1wCkG+DCm
	 O6mrHIg3VPviFG8eSnW3waAsXbWDMZs/E9IpLFbXMjQuAUrbnkMvsmgjW6usFHbbdog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hrp5eqHhaUDAd7lIsTOinBbRWJRzudgLeTaUzmVF9eg=;
	b=GZYr7WxrtOhIfOtW2GfVmN5SpbtuMBwiPn33jTl1uBQHbQiEfKcTCXuHmk4eSCbBOzFo
	 bB3Xs39lKN6GPgfTFHw/jZEM8/cRbwf9pEQTbEBZl6YTM8sMPxlcLsg3E/rVZnOpqEX3E
	 if0nmFj97KexUlPoDfnCyV49MN56JGGbwbFpRZ5gMulOnyCVwuVPSxmlUvJZ/ewUMNzRk
	 59no4kun0qtDqDhqih2fYqK3w4YjcZS7c9MmWbDZBMEpVzvzVZocDVb7QhNtkWqXrA1SR
	 tS6s8lH+Scp5tLoKuNIjQYdpKhQ/Z34aUW0vEklHLq7oZ9hmaLW7fhX+kvcg5oiPSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZXEwe4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADD7606A33A;
	Wed, 16 Dec 2026 17:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZXEwe4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688811F01562;
	Wed, 16 Dec 2026 17:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443825;
	bh=Hrp5eqHhaUDAd7lIsTOinBbRWJRzudgLeTaUzmVF9eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DZXEwe4H18/duV+J3FtaOvcINoygYYAKMvrONQQ7bi8bjo252f8FwAsnfKs5/D1Uw
	 iEa/pWstQglHc77EbOmCN42hVKSgnInwfrO/DGAooRIl72wBWoFB0CXLlUDQF8hDtq
	 lK6mucc6sLYN2nLMPjXKlouCbH170iIfJbuEpxHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.6 523/631] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Wed, 16 Dec 2026 15:51:39 +0100
Message-ID: <20261216145308.108314928@linuxfoundation.org>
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
@@ -702,9 +702,12 @@ static int qcom_slim_ngd_init_rx_msgq(st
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
 
@@ -739,6 +742,7 @@ static int qcom_slim_ngd_init_tx_msgq(st
 	return 0;
 rel_tx:
 	dma_release_channel(ctrl->dma_tx_channel);
+	ctrl->dma_tx_channel = NULL;
 	return ret;
 }
 
@@ -1132,11 +1136,19 @@ static int qcom_slim_ngd_exit_dma(struct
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
 


