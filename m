Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441685;
	b=mLHWJH0MRkucjFqZG5DG0LrzJvFbcFnGMRvry1/S0J4MUMCX3MMlE6sEmuWJfDg1jMEx
	 pLS4wysOX3ZHImdua6GaciXbyg+Dub2SooQC1b0PsuIlXlJ3Hw0MVE0A4gAdAcmmvqwzw
	 hNOv8B+ugzUKkdyjZGFON0nHTIA4rJnFqlcCKjAmOf98oXfIzFRZoEPlc94mW2OM0TTx/
	 z1+cXAm9mun39xUi5d+/ifu6TgtqeD95XNTqmpMnDu7UNoEWrtxdaKJVDd6movsWV1PL0
	 7wP2KL6xHOEFatzwZjasEnKX52STAEM6iKyovuJjRaBGk7VIYt7KoC0+B9e8w1Cr6ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QJGzAdfpgjSPZZcUExV63t4iyo9kduQsEdONQ+REy8M=;
	b=kS1fi4KDx1ymjdlyYNeylbuCbJRipi4AR9rt14kr/jFFqYnjqYKzKduTNAznEW4bf0wA
	 PhgXiGVGI+hTMh15RNPo8HVAwdiE2T5IewDVeKm8+mKp7cvdNeq9I0PfDOf8FWJ9tE1U/
	 NOC76a/PnniPj3YfZXN51NWR4Vxa+6ED5PGDvDKSPnJeN+EnybkNF9CJMAN80dHsy947D
	 h5pXZNFMOHUoJLPc8nuoG/Y6sJIKnyY0bDCE0uyK2XWyC/IBcwsgQA+bshO/+f3xNzph6
	 mXrpfWLsYZx7YjaSlMM1ELbP1RGZMrWGNrTz2RCGO0GWIGnHpbvxW7HCEZrsHdtZqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+yhtul0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC53606A31D;
	Wed, 16 Dec 2026 17:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+yhtul0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB151F00936;
	Wed, 16 Dec 2026 17:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441685;
	bh=QJGzAdfpgjSPZZcUExV63t4iyo9kduQsEdONQ+REy8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d+yhtul0rtOiGSGYLshdLxziW/FBTpUa0W0KKP6r7HsXbRFTpwt25JvJYG1B0vkmm
	 jVVsmownXmxHVzBZVIzHd2IgCAp76Qso1AuDpTsxZDryeVW4t/u6r45yDIz/+zoJiR
	 +sbVZFYON+ac9AEc8BSsg4tWBrKQ925wsHi94Kjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 474/747] ASoC: wsa881x: Move custom workaround to gpiolib-of
Date: Wed, 16 Dec 2026 15:49:04 +0100
Message-ID: <20261216145318.835388096@linuxfoundation.org>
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

From: Linus Walleij <linusw@kernel.org>

[ Upstream commit bfa336cee3324f991e93e9e570e8b827273df97e ]

The WSA881x codec driver has a local workaround for old device
trees that have the "powerdown" GPIO flagged as active high,
despite it is active low.

This quirk can be replaced by a single quirk entry in
gpiolib-of.c

Drop all polarity inversion code and drop the surplus
gpiod_direction_output() call in probe() since we now set up
the line correctly when getting the GPIO.

Also drop the inclusion of the unused <linux/gpio.h>.

Signed-off-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20260427-asoc-wsa881x-v2-1-9ef965f94624@kernel.org
Signed-off-by: Mark Brown <broonie@kernel.org>

Some device trees describe the active-low WSA881x powerdown GPIO as
active high. Correct the polarity for sdw10217201000 in gpiolib so
the codec sees the proper logical state.

Keep the codec's nonexclusive GPIO request and explicit output setup.
A second user of a shared line gets the existing descriptor without
initialization. The codec's polarity fallback also covers older
sdw10217211000 device trees outside the scope of this quirk.

Stable-dep-of: 4d6d0a4639a3 ("gpio: tc358762: fix reset gpio handling")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib-of.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index d074ec4d8add4..a1d5767f2d1e8 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -231,6 +231,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
 		 * treats it as "active low".
 		 */
 		{ "ti,tsc2005",		"reset-gpios",	false },
+#endif
+#if IS_ENABLED(CONFIG_SND_SOC_WSA881X)
+		/*
+		 * WSA881 powerdown is always active low, but some device trees
+		 * missed this when first contributed. It also has a very strange
+		 * compatible.
+		 */
+		{ "sdw10217201000",	"powerdown-gpios", false },
 #endif
 	};
 	unsigned int i;
-- 
2.53.0



