Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381957;
	b=EYbqvweFpBB8y22YgwptZOHq95rn0a90SykKv9AWD/+2gRB2XRDnxFNBTqnWftR8amIm
	 I4cDb82pnkdvUMcmg4C7iC+/5KSEt1hy68X6vL3Ck4ZnVFF4yWXPw3LJ4jrnU5c1e4xax
	 Hda4I+ubZ1RDNnW7C7QhFJ1DUwS6Gd2FAqErrfwlmlv2bAvgMMlZ9wzZueg5TD9PDaazG
	 rqX2nbhaYlH818eTQchfm0oiYyEdAAPKkn9QZmHNa28f3wIr9aWOYYXwOdRcMEbWTZNQg
	 1/D+MTobYsxkKD4Lnue+2vhSxHMbD+xf5B8jtkGurFDYlfB4nEBmij4Ja+5KLYVe+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhzrO53fKbw0CL+OfOHfvZpsRPTv7u6ylgn6Qu+qpMo=;
	b=O/T4KrDk6zNedxlGKrkjGFtIQQPNDlXslV4nRAryWlqBBGs/J4Sq0H/Vk1E3TD978J84
	 q+a7SxXusTdwXNS70CR1SBT+MWhwLLKub66L894G4YTQf0DLqeU6W8/ogNkvYOUhaPIKo
	 UgULxqtlCti4nGD6H0TQFalpse+H/EBjIBp9iGHvLrELK0NWnqaH02v0WGpv0MGkNPJYN
	 rle3pHFbVe7E36Et+3TH3YpXe+wmWoXcEsq9UILZDhxAI3SuZ3S5tpNiBU6ehD0TJwiA7
	 EuHj6n49+qppruc07eAHoST84jhNs616ybCSHE6IcfQuemfQ0seTWbyE+C4WKMjlROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keKs64Z8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C667606A32C;
	Fri,  4 Dec 2026 10:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keKs64Z8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C931F000CE;
	Fri,  4 Dec 2026 10:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381957;
	bh=nhzrO53fKbw0CL+OfOHfvZpsRPTv7u6ylgn6Qu+qpMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=keKs64Z8Cy7gkbJY0qMoOixGcXan10pJI0hK7fBUTmJ//k2IeQEBqEHEcI5olGkQt
	 RpsC6LJYnP2oh6cvIfQrqN02RILETrrGj0MONTAkmpPfAEYj7JLNsX3Nvi1BI5DhXt
	 v8XoOouKDxz734RXNqmF8oi03CWGJYP8ss4Lulnw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 247/703] ASoC: fsl_easrc: fix context ownership on repeated hw_params
Date: Fri,  4 Dec 2026 19:02:26 +0900
Message-ID: <20261204100634.370370338@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

[ Upstream commit f50dfefe6d4dd8cf5e826353de21228b9f073e68 ]

hw_params() can be called again without hw_free() in between.
fsl_easrc_hw_params() then requests a second context while the stream
still owns the first one, which is never released. After close, that
easrc->pair[] entry points to freed memory and is dereferenced by
fsl_easrc_runtime_resume() on the next open.

The EASRC slots depend on the number of channels, so release the owned
context before requesting a new one, and make
fsl_easrc_release_context() ignore a context it does not own.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://patch.msgid.link/20261116093751.138455-5-stefan.ghetu@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_easrc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index fc0364fdaf897..93ae23191f35f 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1353,6 +1353,10 @@ static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 
 	spin_lock_irqsave(&easrc->lock, lock_flags);
 
+	/* Nothing to release if the context is not owned by @ctx */
+	if (easrc->pair[ctx->index] != ctx)
+		return;
+
 	fsl_easrc_release_slot(easrc, ctx->index);
 
 	easrc->channel_avail += ctx->channels;
@@ -1508,6 +1512,12 @@ static int fsl_easrc_hw_params(struct snd_pcm_substream *substream,
 	snd_pcm_format_t format = params_format(params);
 	int ret;
 
+	/* hw_params() may be called again without hw_free() in between */
+	if (ctx_priv->ctx_streams & BIT(substream->stream)) {
+		ctx_priv->ctx_streams &= ~BIT(substream->stream);
+		fsl_easrc_release_context(ctx);
+	}
+
 	ret = fsl_easrc_request_context(channels, ctx);
 	if (ret) {
 		dev_err(dev, "failed to request context\n");
-- 
2.53.0



