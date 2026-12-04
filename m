Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389073;
	b=R57CvYPd/htGh/3C03GCadb2mycd19/0Mh6eUXsvcuMpnSxbQrzkU3gASbjYixsJDUr0
	 OBtwWY9Nc+zvDoD2JzErzdlKSbpQXoE+hC6fJXZl31pen2b0Q8nuqMAi/6WLf6ET/ZOdB
	 aZ1El65ozTLbIErtJfnLQrOg3GkQdC7uSH/2dnrF8biok0Zl3vfPR5rg08bbRnGisgyTg
	 FJyI7xzLOCe1VT7zkgGqAQw+WqIwVcTHaxXn4cY0s/62peUysmFJmwk/c+Pfyj9+rokkf
	 fFTReroP/ZQlL09OkSutI00qFOR7r8zH+dsEO8vV7ffRkrFr05U7PW/6UWJzL/tAbHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0QzFlDYmhT+njxY39nw/hiz6y5ZmuH2kJ1HYwVg4MkQ=;
	b=KD52c706sjddrXshUr0FHKwE5E48rgITbaXUdhGJRO+G8Y5R/bB9BrhX+/lpH8CHXoYY
	 upV5AE8w6FyqvLhG2AQviVB5wvrm9Y+VFGjNxVVjl3RNwkQKQjRQTa0hQILe44fr50ywX
	 H59z7uEXx9iXWJfcHbPVImwnwNAkSnkB0a79nwYl+H22R9m9xyuAUX0mK5tIE2tB66i74
	 1rNzByTo+D6GPHKfhpv4nlq9844L+790R6g1E6cxaZa4DGRcBR+an6uPkRcf2tyjzdQr8
	 ojxQsQBtxvUS982aFYW0ZszFCOu1NGuxoOdtnUnkEpi8dlolXduwELeIn4I1uQ6qXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCXeuu5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F14606A688;
	Fri,  4 Dec 2026 12:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCXeuu5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6A01F00935;
	Fri,  4 Dec 2026 12:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389072;
	bh=0QzFlDYmhT+njxY39nw/hiz6y5ZmuH2kJ1HYwVg4MkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zCXeuu5ht0nzKOdfD7Ilxnkeg+hOABVSJTVdCM8OtRoA5qiYdXqdP0y4o69UaVtRD
	 tnqP9QpLjp+Fbn3L30Q8D+twxol2i6AxvVc5hVc2+iOg0B9iCUIreTfrcsidqDoW38
	 yfH/EsrKKh6qwbi8KS5iySz8R0MUOgH8s4ejzQMg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0857/1059] ASoC: fsl_easrc: fix context ownership on repeated hw_params
Date: Fri,  4 Dec 2026 19:06:28 +0900
Message-ID: <20261204100706.225607613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 4c3b462512461..afdf0a5e65a98 100644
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



