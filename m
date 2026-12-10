Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916493;
	b=NBLr3mc7OKrhVPHkYW0W5iq7S+iwPnu6fLFu6K9iDX3MbHt1ypUQ4YpWme/fbo0f3FX6
	 S+sevhxhUIVBrMO2L17bRoEmHeyo7ICXKPyPtxyF6ld1nWyjZz2KPmUpgoHMZT0OD2NsC
	 La2xmU2fu5E2q7LPyq0/WrORHUvtYKT3EiwAHsvj7p3lAgPpJkrX673PLCcjmx0Vyjk8L
	 W6A22oUeh3vndm3h8RNk5m8j0fMz9gDbJvbmFZB7oYddgalJEx6cgCLx3g1355Tnd9cnC
	 qL5kodShbwrM0x9LIzs68kKgGK1nxudhT0uvZwSJhDnFeZ3zt8TNpfSES4iymTYNXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bMg4nlzOabfuE4AJ4EA2nBcbDTnnlct7917JX6q83d4=;
	b=lrE98Pxaps6TL99o6gfuC2b/ZXs7kUS0vXCmhHFgDdFt7V+/Qvtl9dHK89nDPtaOsrfv
	 ek+UJvjguJ4WV8WO7+yssaqmhU4wjdh64+YuRpFDZCGmYECmHeqLXGuDiraaZgZt+fec+
	 u/Id//txbc4zOP3iHdDbOTMyVc/Q4xMYwDgXWqTZ2+uZYkELXvEPZuSUGT7KJSzap1ERt
	 jullxIggLcV/W2G4x7cRvBU5hxdPSug27Sv+FiwxsHqc6xAD5JS9eWuUDMJZVV2UZ4OkD
	 kmtop1FFbTzOVq3U+BIuvtmCON4L3JwXq5v6PBGI5RxLRMNJilxIwoUkXa3K5sEKJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thFpa0+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA50E606A325;
	Thu, 10 Dec 2026 15:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thFpa0+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2061F00A1A;
	Thu, 10 Dec 2026 15:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916493;
	bh=bMg4nlzOabfuE4AJ4EA2nBcbDTnnlct7917JX6q83d4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=thFpa0+auBincWSemZr0MTYzxW8aOBq+BhdhM0n9/cupIC/JS6GZUDtYIRIjh4VP3
	 EDAH5mYMhy/0bi29Fge7uDuDG/85okzeiKR/8xMqf4/8szgmqZmDeDRkQ7RS/tFG5/
	 wXksNzZEFRfYBAMcRb8QGSXGKTV6hAA5PIx8VlTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 356/502] ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params
Date: Thu, 10 Dec 2026 14:38:24 +0100
Message-ID: <20261210134032.607550633@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

[ Upstream commit 0d02516a94b47637acaad8e7a83c3a810402e70a ]

fsl_asrc_dma_hw_params() requests new DMA channels on every call and
overwrites the previous ones, which are leaked when hw_params() is
called again without hw_free(). Its Back-End error path also releases a
channel without clearing the pointer, so the following hw_free()
releases it a second time.

Release the channels of a previous call first, and clear the pointer in
the error path.

Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform drivers")
Fixes: 36124fb19f1a ("ASoC: fsl_asrc_dma: Fix dma_chan leak when config DMA channel failed")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://patch.msgid.link/20261116093751.138455-4-stefan.ghetu@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc_dma.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
index 7c6f12816deda..53378cf634e03 100644
--- a/sound/soc/fsl/fsl_asrc_dma.c
+++ b/sound/soc/fsl/fsl_asrc_dma.c
@@ -124,6 +124,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
 	return 0;
 }
 
+static int fsl_asrc_dma_hw_free(struct snd_soc_component *component,
+				struct snd_pcm_substream *substream);
+
 static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 				  struct snd_pcm_substream *substream,
 				  struct snd_pcm_hw_params *params)
@@ -177,6 +180,9 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 	dma_params_fe->addr = asrc->paddr + asrc->get_fifo_addr(!dir, index);
 	dma_params_fe->maxburst = dma_params_be->maxburst;
 
+	/* hw_params() may be called again without hw_free() in between */
+	fsl_asrc_dma_hw_free(component, substream);
+
 	pair->dma_chan[!dir] = asrc->get_dma_channel(pair, !dir);
 	if (!pair->dma_chan[!dir]) {
 		dev_err(dev, "failed to request DMA channel\n");
@@ -324,6 +330,7 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 		dev_err(dev, "failed to config DMA channel for Back-End\n");
 		if (pair->req_dma_chan)
 			dma_release_channel(pair->dma_chan[dir]);
+		pair->dma_chan[dir] = NULL;
 		return ret;
 	}
 
-- 
2.53.0



