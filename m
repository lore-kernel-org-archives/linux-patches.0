Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445436;
	b=nQYHPZrHsCxVF9ELVpGKVPLKjvrm+4BsAcn5Npv2pjoes7uwlpnerLWBiosy611cHUqI
	 Pi1vW/ggBQXggcoxGVBcg+N/keNFZPiJM9DGTP8eXM64bfljnWiPDZS2csUMREarignPV
	 byLKuvf/3CGZpyZuMMq2znpGbe3kPkQdE+V2fZXpF01+CqbZJE2yfq3Iwy2cZpEm9QHAg
	 nfmCGCggknWIKG3nLhd/RZCMNSE/s/B5E1B/89KwlcPEBFG7W08Mr8rvLhE7/eteuDuT3
	 zSPUBkbLsdbJg12+wl3W94An9mvKa44z7nK/Q+D9tP2Fw0DUnnLcLc/SNWYlJMKeAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4zn7JkYpjjo8KFkiCYDVNUKVfSIPvVdEnnyRwvBuGNk=;
	b=Pj+c60qm9us9yP8QbpyuSrwu4rod37KypVzo3MnY7t74cJlpTSzVs6l57mW864ShkcIJ
	 AQuztlYUVwFVtlT/pukPMfasgSBW5AMkJrJiXO/+V/4UhXCesnPPzIKRl6Q5okL/Lcqzb
	 uFPs0WEeekHEBi7vIFp+8Bbc99Wyw/CAhAzH5GaozShDmSQ1EuJb1+3xwKvj/ov8voiF+
	 Q7pIoXx82V/4OZrSCv1/5yD4wQcCcu7B/nJ3g0HYgI82ScSLZ/YpkeCIpBC56irCUZQvl
	 A+5wfiGVAFkAF5Br24HEWVl3CJ6efdUVhyZgc7VRUXt+t+AoOwi0N9tLhK1aapsvfWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EuxJzIEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B10606A320;
	Wed, 16 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EuxJzIEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B9A1F01566;
	Wed, 16 Dec 2026 18:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445436;
	bh=4zn7JkYpjjo8KFkiCYDVNUKVfSIPvVdEnnyRwvBuGNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EuxJzIEFR37t4woR/RaIGVAKJVhybQRHLj5bJs4QADTKZlo7SqDD2xzlKwF1VMrIk
	 WtAcIsquR+8QWO+87pUH/9ojgp+QGfxw4KvgJ2CaL/iFtlH4Y4vqgZgg1n6rXmvaF/
	 elSRBn4Uodplc4fkhgvtE9MW3B7/E3qMgSRWat3M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.1 461/540] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Wed, 16 Dec 2026 15:51:58 +0100
Message-ID: <20261216145259.012241294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 
@@ -1063,11 +1067,19 @@ static int qcom_slim_ngd_exit_dma(struct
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
 


