Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911928;
	b=Dzk1KeuHM31ZPvfAR0rjMGIrBpboVjptuNhIEPkjKQS7q08BMD8jufbfhZMt55Z23TPc
	 SzB9MeKe/sgjPknIKmMk5KPVu3rkf5Wm3IDU4bV07W4SmKwuG3/LHQKSWSkUCYWa5jT6z
	 R+6EHNREzcdeJRGib739Qwmdft2VWXP33bUEF5PWn0UZ+ZjrztwQep+OQ3TfpJOi4N8WK
	 Q/5wd+S5zSKmIN9gJ1CoG2Q1bHzA5sxHo5oRj548PlCHlUYHhcwOln1tUfodO5VHNLPVz
	 ICn4Ys1iGmasMpdQgpNsW89X3QkW955Xd5kZnRPX3bugzcAdO9ALVF9qeVVACX8KgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5DskyKZiFrOMCr80NfiDHvb1kUozjh71Sk0VdPJUt4=;
	b=gwTPp9nhYFXvfH6fcjHXn4yks81OTi9Y/iuDcRtwukCl6x8Log+alrQbRdaVJf4wfyeg
	 xVTRx+5wWxy3GrURP/t/a6nRyM9xJc3MM6x4umBFCW49BGbEVb3qPGZq6dueJQAsul3T2
	 vYPS3mp7eC3FGEtG7hj0bvv2R8bhadLMh0Ec9ojyOWiPSMRN+pQOvk/iw8QrCYNngAc60
	 pJUxZbe49DXuvFV3bhHSm5IGYeuqTkX0R/n6ccyoP1qEwuhraaSXgK0WBSV88UFs7Rm1j
	 rFXQDZupTmy0/YfbhgAgP3zOwVRsred+aJGeF2zZ8e7hn6PGKnj8cuOaR9ZNiyOEkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T7wq/H7C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B158606A327;
	Thu, 10 Dec 2026 14:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T7wq/H7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7831F00936;
	Thu, 10 Dec 2026 14:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911928;
	bh=x5DskyKZiFrOMCr80NfiDHvb1kUozjh71Sk0VdPJUt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7wq/H7CxWOFoakQ6MT56nr7hpUKI46joO/RU4/SH5xQfzEaZVWXlhDIT1GLzAs38
	 yYq8EV9w+L1KiR7WPTR2MKW+lRYJwN/9zV0wb9MtWoO6oHceDs+WtvhAcbgHKB57Uf
	 aLwulEBrP4oqApLALf1f0eTctfBUOM62cSa73m4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.18 132/588] ASoC: nau8822: reprogram PLL after it has been disabled
Date: Thu, 10 Dec 2026 14:33:24 +0100
Message-ID: <20261210134035.469345680@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -729,6 +729,8 @@ static int nau8822_set_pll(struct snd_so
 		dev_dbg(component->dev, "PLL disabled\n");
 		snd_soc_component_update_bits(component,
 			NAU8822_REG_POWER_MANAGEMENT_1, NAU8822_PLL_EN_MASK, NAU8822_PLL_OFF);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 


