Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433830;
	b=wtD8FnkHFhAB6gH8pXoa82HgB0qfoq11it6TzebaI9dN6vHyskh6o1LM7xCjSq0gGMxN
	 CVT4Hib7OGNLFyuyCgQJ1R8DWMViXIvfebtFJjxau4LsMwaqWVaWpZrTSeiQw2cpzDg82
	 9DHxI9ifZoCn1V8tl0xVfZP4ykDj7E7OiLNYkHgifNV0Ryq96e+d/kjTJWpiSU8joHHbh
	 Cf69VZpxxfvQI9mYg/LZW+8HTQkZZnOPNwfnnwsLnSs+86BWBxasuxO0Ja7yaBQtN4b+b
	 ClMyrSE6bOoRCNHDn/PomrYO6Ww8RrtqyY5vQzs4YtavKRms7g8/QY/gKSV1xjaNDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=za6op4gzBzqFEYfeoUu7gybtWKnEyA6ZtL5SXA5rC4Q=;
	b=kqCSn3c2HwEWy5vPu0Eqe7P5vB0uHoxHVkmDBzgqZpAgmYwckQYwanhgH9HBMlwruRV5
	 gB6+WJJbm/KgVByBwUG2Mg22WXYX3qc2jj1uE5zx4yVjAZh912Dtvt4w3pd7N7Zw3U6M6
	 ETdbbRVrc/DQaNeEWos0JdwZWk+lNTxsFaLVh7HhdGYdVUEvw+6qc8d18KKKb+SoUDSxZ
	 2GrtBfTUR29tgThIJrlF4sdfLpbx103wqJ048B0dObKRcd0H984/1FY5tMveiDFT3fUpH
	 dI4PNLgnF7SdsjdgxlgrK533DgPUjJUXSNS4LS5A2C/dbjGdtsfoKzBG11pKex+KdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TTUzReAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECAB606A31D;
	Wed, 16 Dec 2026 15:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TTUzReAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5141F00936;
	Wed, 16 Dec 2026 15:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433830;
	bh=za6op4gzBzqFEYfeoUu7gybtWKnEyA6ZtL5SXA5rC4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TTUzReAPg77Xq/Sk7brfy+yqP+dAk4C73Araf1ohsvnSypIZRkbWTNEr1+J2JFW8O
	 jhXqnmjx7REBJgK0VkBDVVOhFPPx+rUcQklEaGGcufVOg6qN7qiZhZ+xQFH+Eu3tdf
	 +fnedKXBHi+DbIkYYkFMamhKeCLdrrX02SEQLD3U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gaurav Suman <gauravsuman007@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0336/1124] ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec
Date: Wed, 16 Dec 2026 15:41:17 +0100
Message-ID: <20261216145350.856799390@linuxfoundation.org>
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

From: Gaurav Suman <gauravsuman007@gmail.com>

[ Upstream commit 34430741db6b166f5bce6363c93ca6825758db63 ]

On an LG G8x (SM8150, WCD9340 over SLIMbus) the microphones record
digital silence on roughly half of all boots. Register dumps look
correct because they are served from the regmap cache, but the
writes never reached the hardware: the WCD934x digital core ignores
register writes while its MCLK/sysclk is off.

wcd934x_comp_init() runs with MCLK off unless the SoundWire master
happened to probe first and enabled the clock through
wcd934x_swrm_clock(); __wcd934x_cdc_mclk_enable(false) then leaves it
running because the SWR clock bit is set. Probe ordering is not
deterministic, which matches the random good and bad boots.

Enable MCLK before wcd934x_comp_init() and leave it enabled, which is
what the good boots already do. With this change 8 of 8 boots had a
working microphone (before: about 3 in 5 silent).

Enabling MCLK only around wcd934x_comp_init() (and disabling it
again afterwards, as wcd934x_enable_efuse_sensing() does) was not
enough: 2 of 4 boots were silent again, so later writes made while
the clock is off are lost as well. An alternative would be to mark
the cache dirty and resync whenever MCLK goes from off to on; this
patch takes the simpler route at the cost of keeping MCLK running.

The fault was found, the change written and the boot tests run with the
help of an AI coding assistant (Claude Opus 5.5, Anthropic); I reviewed
the change and the test results.

Signed-off-by: Gaurav Suman <gauravsuman007@gmail.com>
Fixes: a61f3b4f476e ("ASoC: wcd934x: add support to wcd9340/wcd9341 codec")
Link: https://patch.msgid.link/20261109-wcd934x-mclk-v1-1-ab86342e7ead@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/wcd934x.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c
index caca5cc251004..120d46cd54283 100644
--- a/sound/soc/codecs/wcd934x.c
+++ b/sound/soc/codecs/wcd934x.c
@@ -2995,6 +2995,12 @@ static int wcd934x_comp_probe(struct snd_soc_component *component)
 	/* Default HPH Mode to Class-H Low HiFi */
 	wcd->hph_mode = CLS_H_LOHIFI;
 
+	/*
+	 * The digital core drops register writes while MCLK is off, but the
+	 * regmap cache still records them. Keep MCLK running so the init
+	 * sequence below and later mixer/DAPM writes actually reach the codec.
+	 */
+	__wcd934x_cdc_mclk_enable(wcd, true);
 	wcd934x_comp_init(component);
 
 	for (i = 0; i < NUM_CODEC_DAIS; i++)
-- 
2.53.0



