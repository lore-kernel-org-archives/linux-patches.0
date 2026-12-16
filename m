Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441090;
	b=L/lJgvG21wpN9ql8S3QSMeKGWWMZBJ4aqAlodzjuigcO8siDfO+36BYuxghWjxzZyver
	 I1lgzA0PnCC75F9DpASLcLAj4MsMCkgd9hr+qRFAGCJYXJlvMY/bmGIb/sROf46P8Whyk
	 VhRoajNHu3VrkxzGwts89YMZKxyrc5OppIxkl2tZZnwg6/CQzjzu65+jRMVuorjGtbaXf
	 h26j+62ze+/iNmutYJc2KzxHaFQsh9UitmNeFg8qiYYbJnrvZAo8B8MOhAD7VW7p6vUAW
	 u/hUgx25WllRH532YkxYtn6YyAr/AmpcAwCarCzb2IVcQWy92cX8xp7gUFM3SykVTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fPoIr5i4OhAAc1Z1M4gGYYA9IazAyf7eN1JKXT53GU=;
	b=MTRxDRSQtsdfJOMoRb0ESvdFdbeoz1Mm2ase1aZOh3JRH5DjkHYV4i+6frMmRV5BeUCF
	 VKh/iJBJY7VSrJWDZg+K3vF7/E/WkHl7j4cV9kR0hH4PRVNAuwLRwpB1xCwUDoJsqc1Z6
	 rpvu1CRffY5beRofE2+za+cNdRPXfB+I7LLxMgpLN8l9ze2+LTFsI02cps+AzvB2MwpLj
	 apqoYJS4qEDHyeoUOkCWj79doRjv0bgWDRt8j9b3HpF/jGj2jA8PnCMxT4i/duJSyis0H
	 Xd4Q0MUWJ0Z3rgT5m3vltDGMVbBMoCl2oS6Jmr2YNxC/IR9p0EvlVGAp8zjtqN5lxIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XO00kKC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69371606A320;
	Wed, 16 Dec 2026 17:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XO00kKC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC7E1F00936;
	Wed, 16 Dec 2026 17:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441090;
	bh=3fPoIr5i4OhAAc1Z1M4gGYYA9IazAyf7eN1JKXT53GU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XO00kKC5kjZs2u94IRffdqaMesg8DFIhEX4MNHmVC77fBQCpFAr/zbKn4dcr6YUZZ
	 rC7Pvu3UYX7b4SKVhUiWyk5KHKmR0hSe9/ehyOpYonw4GFfyYyXN88ant+SogS67e5
	 yoXmncPLdZDpJtKIV7s0Iz8V+rfl2qi/sacVRx7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gaurav Suman <gauravsuman007@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 299/747] ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec
Date: Wed, 16 Dec 2026 15:46:09 +0100
Message-ID: <20261216145314.005391238@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 01f8d1296b183..fefcc8d68799e 100644
--- a/sound/soc/codecs/wcd934x.c
+++ b/sound/soc/codecs/wcd934x.c
@@ -3063,6 +3063,12 @@ static int wcd934x_comp_probe(struct snd_soc_component *component)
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



