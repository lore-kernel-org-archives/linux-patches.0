Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435898;
	b=WVRybic/n8vpFoVi+B96QjNzJh1ewoYULMNyJqaK8t78ulLG0BlUKIyYidR9f+Fhy5LQ
	 t0pQf6rbSgxB9hZLrRiD1vhFHpImT01IzksUtxKOgNqznyGcAHXTt0mTChe2PoN8fBlH4
	 alyNyCMY8JkvHGR9/iO2kuMVJsSiCSyno2g566ULA91ZJB2E1pNNozgoJ1Ve/WfD7PlEP
	 JLBIuCShMObTUdLF9qzQzg+F2jJes4OiMUoVTTp1f928WrfNDWIucxPkUpjr4dyclHX0T
	 Dqcwj3ogF8nrS0JPjv1db8sXE0AfZwK6r2hL3JsAcwNO4x2eB9q0CBj1k6jnVXfn4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B/h/p6ADAugQJ/w+En/vrdoJo6yBSLzRYeFbsxK3Ihc=;
	b=VLFtAFS7d48BHVPPFgtMU8LiQOEUEOVowpRgEbeBbzc0FNh13TZTTXVBbugRt8ZltsWh
	 e58HcVAT4cGYFlz1iOpWSkYV73zKeRSngiXlhJfA0YtBvhbMu9tkU9D5kCd0pYsPXOMlT
	 H2BTCoPl/vVcBl7dNyCBxfqbmrGsSokm8VuH7kO/CM4A3AUR+ZWRh04QI12wCghyk8t71
	 qVDtdva8ickoIfijDrZ381pXzaxb+EPb7wDBFi0n7+SMkz3w2WRXYscuC0d+8mbuCk6yl
	 3K5C9/01CYr2Ay0VhD29AMvKUEhydK3GO4m9dY55OCSVgnE9AMZ8M5uaxkEu5+ZVyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOHuY4mk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC20606A31D;
	Wed, 16 Dec 2026 15:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOHuY4mk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C6F1F00936;
	Wed, 16 Dec 2026 15:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435898;
	bh=B/h/p6ADAugQJ/w+En/vrdoJo6yBSLzRYeFbsxK3Ihc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GOHuY4mkEW0fHCvYGHfUPpMJeUtQkMGAZKdPQqoij2/i1VMenWLw/rNEtN/6ndaIp
	 FAiZ3rostJqJUK2SL82MyJXlZJDaqbUQWQQgPyC/XQG0ewdXdVJXRtccwt/2FbU061
	 oEFTHarQArimNCKOR/7Y6GVok/biGNle6adfWSik=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0825/1124] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Wed, 16 Dec 2026 15:49:26 +0100
Message-ID: <20261216145403.499228897@linuxfoundation.org>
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
 


