Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439423;
	b=Xb0nwz9hEEA0QdyyIUQlpgzkeFNN1PLVWCGJ2gIo78ETmjfmNC5hKQo5eaXUGrHqFZ7S
	 lfUYalQgSRTB3QQyCCOTyAMab9h8NoTafU+QswsGqfxArfXCO4z1y5KAue6YmITpqRCCu
	 ZqCfWl/o4qFKTy45URO71835kjV0MPuQGMRQiaOrnEPeBzQjK7FJEgwSDwY95BKtyZ0Cm
	 0UOo8RobQD1jcTTacKB5VBOeyU/wO87cknQVPvp6zcLPl4J6WxVgwESaA2R3LG76Q+uV3
	 /UIhtlqluMFtWZVzw5PMaLGSlKaYBsonJIPrgjaKmDehjAC/a9rQ1kL4ceDY4Wdk+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekds6W+AN2yjSR3w7bjSjxwCxwZ+CH1tto0Zaat1eQ4=;
	b=Hh7LO9L4XkR1FIqIPxBk9SUiTO+ERhixF3ttClCf8Djz+0O5CfZtOXSCXDdsPq5sSexW
	 f5gt1ruxCaBVf+FPffjYQ3KQweQRUwfNRp/WwHI3XIyoqWpQ8DSMUuMaM1dffdhh8tTIg
	 aLq6EDQHBi+FLA2FutL40aRd870GmrvccFXZ5c59VvAwMJsYGyB4bXwkj7CRosEfeVzDK
	 NXKxrjvUVluE/1Ew//E/xz1x/xaepmOP1Cq+mHcd8DlX/iuDFmQS+UeOSTvuBRzoTmjNM
	 qKYRJ5W3tgFTmgGEfvNZuNaFS9iELo7OY0ShC6VRfeMDyJORt/vF9RUG2kELZAzCB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QiFUVnoD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D434606A31D;
	Wed, 16 Dec 2026 16:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QiFUVnoD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5EB1F00936;
	Wed, 16 Dec 2026 16:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439423;
	bh=ekds6W+AN2yjSR3w7bjSjxwCxwZ+CH1tto0Zaat1eQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QiFUVnoDI3TajtYgsHDFzYc1EL4Q9COTHOEleBZNMVvKjuMAs0scilqGlYBhzrmOh
	 +PsafBaY91/HdKXHdTkhsh1z+5KzOA/bHYhiFeSTnJLneH7SR4tFWqhkLxGuKt8ob2
	 VI82Nq925tEoK5pKRraOkoeKtxkwn5F0BRg1URrA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.18 693/986] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Wed, 16 Dec 2026 15:49:12 +0100
Message-ID: <20261216145345.518909309@linuxfoundation.org>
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
 


