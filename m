Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910530;
	b=1UQ92eyCFPXTHOAFfN1Ko2Csj2nnLhN3HkVQjalQ9S2kcUNqkMmIWqdJFrEN7JBNcQUH
	 GkPWOZMeDJpkhuY7x0c49lIauZ27g2VveCeRBIUcGHXCSCr+2y8mV2R/9g5RxeteEDsAu
	 YFmBE10spLep3ZeULxCi+ApeoMQLCKU9cEm2KcZwacEI9ZLlnLHdNyGa9yURLIAKJypj9
	 goRA6ckQHtDmazEAv9A4tVogZssULsrrHymEk7aboGiUkqXOMbzK3KVDpaj7EcmhIdRLQ
	 HZwCFKZtxtOwJV6u/YlqWPuKHMXnU752bnQnVgZVJlWNcxnJbmyltdfIF+ZNgbp6Qrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tONGCJG0W84A175UmadvJpsg1EnmGfPZ6v1ClQl6BdI=;
	b=5SJ3ePeq8jTQRGCkJ5Qi/Tm5TRMB+qwop7zGzLm6nXLIOfC4ZOBkVbvSaWmjdJAa0hHe
	 cyNKyU42H/zlzq5n5Z1fM2Z7FabwebyUFILcwUpJsIzPd6dPy4ZchMAQGpKrZTeksjIoJ
	 +qKsbb25TfefhOobQ3ew+Ic+qbea//62j7IbbFG7J1twipkxfhv+4zhyq1DlzqLCvRKon
	 rL3op/fso4f+ii9p/j2JgyMWgXoCVEZwaoxJ6pW8cAHZfNcZ2J7xAIA4V/tEha3/GhDvq
	 14skO1gX60pd1Ix/R8Stc2g9nim1zfKXBD3JTIp0r49EIwQ4r1OvGmJKzha2KP4Rnvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jQ28NkJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C25606A329;
	Thu, 10 Dec 2026 13:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jQ28NkJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7804E1F0092B;
	Thu, 10 Dec 2026 13:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910530;
	bh=tONGCJG0W84A175UmadvJpsg1EnmGfPZ6v1ClQl6BdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jQ28NkJ8qCnpfTSCraQpOuwIbxd9mDJm44pgIp+sr7NGZIpz8cuhY3NtQMBzDdUTk
	 oc2crrQnDrZdvsx+c3o158j304VtGyf3Ej6dybvtqujb67GiHyEAhoiAIBGPfVTcw8
	 XMs3hA1NHf6vSUup47/sJ6iKhgRNbek50abQCI0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 7.3 144/509] ASoC: nau8822: reprogram PLL after it has been disabled
Date: Thu, 10 Dec 2026 14:34:51 +0100
Message-ID: <20261210134027.185785439@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Matheus Barbosa <matheus.barbosa@toradex.com>

commit 390cdd61a94732e60f69b435306898baa17f156e upstream.

A playback started within the DAPM power-down delay fails with
"aplay: pcm_write:2191: write error: Input/output error" when the codec
is clock provider and its clock comes from the PLL.

Setting the sysclk to 0 on stream shutdown disables the PLL but keeps
the cached PLL frequencies, so on the next stream nau8822_set_pll()
returns early and never enables the PLL again. Within the delay, DAPM
still considers the "PLL" supply widget powered and does not set PLL_EN
either.

A playback started after the delay (5 seconds by default) works because
DAPM has powered down the "PLL" supply widget, and powering it up again
for the next stream sets PLL_EN. The PLL registers still hold valid
values, so the early return is harmless in that case.

Clear the cached frequencies when disabling the PLL.

Fixes: 3ae190edc5f6 ("ASoC: nau8822: Don't reconfigure PLL to the same values")
Cc: stable@vger.kernel.org
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
Link: https://patch.msgid.link/20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/codecs/nau8822.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -727,6 +727,8 @@ static int nau8822_set_pll(struct snd_so
 		dev_dbg(component->dev, "PLL disabled\n");
 		snd_soc_component_update_bits(component,
 			NAU8822_REG_POWER_MANAGEMENT_1, NAU8822_PLL_EN_MASK, NAU8822_PLL_OFF);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 


