Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444074;
	b=XZKlid6YPXP0MOv/s/JbQLpbksxyfsOoL5OBQAxf2NksqV64s1hHdml0chA/9jQmXsRN
	 Sbh3/r92nim7m5uPLcJebj6knKNQKTEEAPS5ZiPdQjVKg8tZXfk6pqCFN7g8k096G7TyS
	 d8590u1Fp6G+z+L4ks0/nCy/P3igQ+p8MRxAdiHyxYVoQ6lfPZZY26jDOxtpmjeHQ6nwk
	 4dXGYXASoeQ5/6RxeGUSACDr4GYGbZf1OSsxqWpFmMsWlFhjiNY5pzX3a8yfkLGML+x+D
	 rTBZO6udybeMcbDwvgFYlgYmv64yig4hy6/1O5CyIMVxW83XKsmwxPG3jBsBHuu/0Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDHtl1kII+V84yASFPUI8DgP8ZQ9l1sR8xveG/4qPDE=;
	b=5NlPba5jemhZzZ6KZb/dq1hd7Ld5WQiyCxV9JzwCSX9qaURaD1luchSqfT6x4F23Y1jv
	 +Equoi2jz9eoo1OzNljkC4KUzJnI++m7SznDXC3kJNvrl0JiY9rjXytC/bpwfMD+A2c6d
	 /nVUAbMtfhGoSpW+Ittf3aEziXAFZJwln/aBMdCFYz7Oups1wn6bH1wkVaVM3uod8pN9q
	 Z2rKal+iJxp2oaxlX5+0ouVTbRYMn5s/Qt52A3cCb6SOU6PcPkVKihmqB0KwD0e+Ts+Bj
	 c4U02Ia3FqvpL3bPdabR9L/rJJ1NdnnxtBO3Ffganzb+0spN55yq5Le9MnAJEYACk0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UPadJaqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AB4606A32E;
	Wed, 16 Dec 2026 18:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UPadJaqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186B11F00936;
	Wed, 16 Dec 2026 18:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444074;
	bh=mDHtl1kII+V84yASFPUI8DgP8ZQ9l1sR8xveG/4qPDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UPadJaqjW1yYDwEmN4U8VKxEndaSmMeOJ3JEbI3enMsZFXzB6KEqkjNm3fIdg8CcD
	 cpDHopFAhEzto1Hcyl+72BwMtJVMWfp92Idp10JuRtR9yyaYOMRbLeUyxywuCh6EsK
	 vc150oRRLhBn9xxEzMj63vhYow2mf84xOlLyUYxg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samarth Narang <samarth.colleges@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 574/631] mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped
Date: Wed, 16 Dec 2026 15:52:30 +0100
Message-ID: <20261216145309.469175667@linuxfoundation.org>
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

From: Samarth Narang <samarth.colleges@gmail.com>

commit 702e559583c042e660ca161ed6ce4fc7b668e826 upstream.

When sh_mmcif_end_cmd() is woken by a data error interrupt or a DMA
timeout, the DMA descriptor may still be active. However, the function
unmaps data->sg before clearing BUF_ACC_DMAREN/DMAWEN and calling
dmaengine_terminate_sync(), potentially releasing the mapping while the
controller is still accessing it.

Since data errors can be triggered by the card, a faulty or malicious
card may cause DMA accesses to continue after unmapping, potentially
affecting reused IOVA or SWIOTLB mappings or causing premature cache
maintenance on non-coherent systems.

Move the unmap after DMA termination so that the mapping remains valid
until the transfer has either completed normally or been terminated
synchronously.

Fixes: eae309836509 ("mmc: sh_mmcif: Terminate DMA transactions when detecting timeout or error")
Cc: stable@vger.kernel.org
Signed-off-by: Samarth Narang <samarth.colleges@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/sh_mmcif.c |   23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -1135,15 +1135,6 @@ static bool sh_mmcif_end_cmd(struct sh_m
 	time = wait_for_completion_interruptible_timeout(&host->dma_complete,
 							 host->timeout);
 
-	if (data->flags & MMC_DATA_READ)
-		dma_unmap_sg(host->chan_rx->device->dev,
-			     data->sg, data->sg_len,
-			     DMA_FROM_DEVICE);
-	else
-		dma_unmap_sg(host->chan_tx->device->dev,
-			     data->sg, data->sg_len,
-			     DMA_TO_DEVICE);
-
 	if (host->sd_error) {
 		dev_err(host->mmc->parent,
 			"Error IRQ while waiting for DMA completion!\n");
@@ -1170,6 +1161,20 @@ static bool sh_mmcif_end_cmd(struct sh_m
 			dmaengine_terminate_sync(host->chan_tx);
 	}
 
+	/*
+	 * An error IRQ or a timeout wakes us up while the DMA transfer may
+	 * still be running: only unmap once it has completed or been
+	 * terminated above.
+	 */
+	if (data->flags & MMC_DATA_READ)
+		dma_unmap_sg(host->chan_rx->device->dev,
+			     data->sg, data->sg_len,
+			     DMA_FROM_DEVICE);
+	else
+		dma_unmap_sg(host->chan_tx->device->dev,
+			     data->sg, data->sg_len,
+			     DMA_TO_DEVICE);
+
 	return false;
 }
 


