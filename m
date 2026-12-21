Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870027;
	b=LOOBO6Ihh2Yh0dwaH7CyfsuvbKJPAvi7FaCv/j8rNAigRYCTvXbTaDjKlfcdxz4BMbXx
	 B0KqaqU5cOOJ7hWOftpJqYPeo8eqKagotc3ZYcDjt2NDvwn+vOXfUfBEkZZ3YqIo4c+Dc
	 Y39t1alw2DjmobuYBcTDc3v4myCcGgeJpqbTeXl/cs53juS7ZiZjGtNzO7R0UvKcNvb6P
	 ScwKpkpRkdFbOCwgPeWEnoFsPN9k6iafsAyCqRA/05A1x8zIzJMPK++rqryWwqL7cayJ7
	 d8cNYr8XiEn9FtaCpjQflLOglPcpO0KBiSomDrpVuPQt5VEC61fiEq35b6EevuAJ3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OIVxwlT+UGxzJEQ3vzd/kIeGUXVxXlFvBoMhXBfJhoI=;
	b=tPSfWPEFekbW9PD79WP/d+Wkuq5L+BighqO5u2uXHeHEGncKb0mgEEezoPYHWOKoIfJ2
	 r0G8vCaH3MlgWTNCscrgeN4CbBaTO23rrf/bfbD58bKRrs4V+vj7CruVRIzS0H096rw3z
	 36EYV1mKsXkO7rwIcE+GW9i8+UKBTa6l3KvEhh8szGHzgx2RmnIDTo5WO3yKwFdcP44pe
	 rbd9X/nJSBwJIGp4IBHInkMyaH+45CcZueFrVuqpxbmr7CbJeVYA2jxT0cwV8am4MBdi9
	 MR5sDg4Eg7S3Qsgngw8pGFDcALJatQ6q4pKeUMgMEcnnw0C+dIqXP1xVZqKY7CA5CUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yW+gRsEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76563606A31A;
	Mon, 21 Dec 2026 16:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yW+gRsEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7ED91F000D9;
	Mon, 21 Dec 2026 16:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870027;
	bh=OIVxwlT+UGxzJEQ3vzd/kIeGUXVxXlFvBoMhXBfJhoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yW+gRsELW+I+eAH7UHM9J3UTjvdvi3nxFCYdJmDCJaBT3LQj9vhRqiAAkk38qFeer
	 8s0KVQFtEwzgcLxgxYYETyyyWITI75rKKANZCWSze3Cw0nIm0sxpWKcm9dsb49Qsva
	 NJm/KcFUFZkCndKDPO7YE922gmJCkd622Nk6v2MA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 227/336] ASoC: fsl_sai: Enter cache-only mode before disabling clocks
Date: Mon, 21 Dec 2026 16:52:48 +0100
Message-ID: <20261221155108.652888584@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Shengjiu Wang <shengjiu.wang@nxp.com>

[ Upstream commit c187bb58a2ca5e15b9fa53c96d066958477224cf ]

Runtime suspend disables the SAI bus clock before putting the regmap
in cache-only mode. If the interrupt handler runs in that interval,
its volatile status read can reach the hardware with the clock off.

Switch the regmap to cache-only mode before disabling the clocks. The
regmap lock serializes the transition with in-flight register accesses,
and subsequent status reads fail without touching the hardware. The
interrupt handler already checks those read errors.

Fixes: 2277e7e36b4b ("ASoC: fsl_sai: Don't use devm_regmap_init_mmio_clk")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
Link: https://patch.msgid.link/20261210020957.2465166-1-shengjiu.wang@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_sai.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index 03107feb9ecaa..242a31fa53358 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -1807,6 +1807,9 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 {
 	struct fsl_sai *sai = dev_get_drvdata(dev);
 
+	/* Block register access before disabling the clocks. */
+	regcache_cache_only(sai->regmap, true);
+
 	if (sai->mclk_streams & BIT(SNDRV_PCM_STREAM_CAPTURE))
 		clk_disable_unprepare(sai->mclk_clk[sai->mclk_id[0]]);
 
@@ -1818,8 +1821,6 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 	if (sai->soc_data->flags & PMQOS_CPU_LATENCY)
 		cpu_latency_qos_remove_request(&sai->pm_qos_req);
 
-	regcache_cache_only(sai->regmap, true);
-
 	return 0;
 }
 
-- 
2.53.0



