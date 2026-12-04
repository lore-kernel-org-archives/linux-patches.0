Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380296;
	b=kedD7l77cYF4gYfsDpfGdo0ZV4Ktf9ua0WZIfqPESwmIAT2MBzHim7LjQUck7CzzSq5P
	 pmVzVp9LicZxyKGKFAZs/TRPmCtyuaL42peytKgCp9wwJZjNq7oJDF5JfWAR2y9FhAcat
	 l2oxd91tuN8QiXI5Qwws6nZmvl53m/cSqdRkc7PxNyv4Sht2lNVHXJLVR9Abpd51R/2KT
	 pVri6jPIJq28sf1ZIQLzrfhfMjbWhVVLpMqX7r6qhlZPNSYl9CUo8a/M5ROB95RiempaP
	 EDonbP+WdGEgGXzXticFOarB8Ybr4t3VNrEnxrm2vLe10m9LXPGnab5cZJDMXtreRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sMXBDXzfCHQs/CxRXXHXpygkfdQf5pUIzHPCwyzFGGM=;
	b=nvVPHPzXgu4gnDvOIT4lNJ8caugHYA8APocU2irg5RJwLiihlcfBX16ifxEPMjQL6a5U
	 SQvDsqUie8x1GLl7G1FzKX01xe1jwa6vJINIIinEsepxR4PsSpNVSnWyfb16tinEwjy+s
	 srQDjORJk+S2dwoyS7EhpXbFjIZSMOYipJAgVxRanE+0f6G+0LApycwucT7Yz69L4Qhjn
	 fSLXWY7bc8SxJgeFPPvBAx0vgdYbCkA1QiUUzgwI25U7kS6qsCszS5bjivfLnU0NK1OQ8
	 rw+AdD3EJFkLmms8pLdlSRbyGjoPmqhKIwPfD9Bz91EIW7iHEGf2HEFZxVRQowgdb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1agSlJQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAD9606A339;
	Fri,  4 Dec 2026 10:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1agSlJQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C561F00897;
	Fri,  4 Dec 2026 10:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380296;
	bh=sMXBDXzfCHQs/CxRXXHXpygkfdQf5pUIzHPCwyzFGGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1agSlJQCaiiGVBETepPvfs6WTSNIGXOprTCDtPvHrcYKsGxJDJyEyQlUMxt3ikvzH
	 jDzhhorlyiEpQngQyGTS7NnvhkuvcrJN7ac4aSRN0x+g9MjMumKiYRSXfDkyE92atO
	 YjvdVf9ozQLr441zn7bKmsvy0b/rQAYRS2Scl5uM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 211/742] ASoC: fsl_easrc: fix context ownership on repeated hw_params
Date: Fri,  4 Dec 2026 19:01:15 +0900
Message-ID: <20261204100640.684985527@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index d30cc3e902156..40b3142ce93aa 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1347,6 +1347,10 @@ static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 
 	guard(spinlock_irqsave)(&easrc->lock);
 
+	/* Nothing to release if the context is not owned by @ctx */
+	if (easrc->pair[ctx->index] != ctx)
+		return;
+
 	fsl_easrc_release_slot(easrc, ctx->index);
 
 	easrc->channel_avail += ctx->channels;
@@ -1500,6 +1504,12 @@ static int fsl_easrc_hw_params(struct snd_pcm_substream *substream,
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



