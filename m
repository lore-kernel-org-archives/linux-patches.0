Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914326;
	b=M9Xg6Ay0zNWNNs1cTfgfsulMmozjQmsN8aEtC6O8pEmOpmII5gES8jAf0ARNH5veoU8Z
	 tzT2EG1n58r6aJmCI1lIWiTniTX1xnohsp10/wCg5J0JJWIocv1PFPUlTeu9EU8DO9F6K
	 QQ+hUU6mrIEBRsD+fSNI02hgbdn54qFw0nlh3u0lRrlXQXDoj9H1+fbahLroKPCC9FdC1
	 Gw5QQlP7uRLS923v/IYqccZF4p7oSk6G5xFiWh9cDIxsr1lXCrg2rT+5fCyt0f9RlW6Ns
	 WmyMIszCDxq52eZQpAgTfJyMYDMpZqSmZfMSQMgQbXtOBGGCAFm5LGzBQN0+5hVAD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MboosKUSa+nXcJuVqbZlDBQyP/66bloXzNTZ0y5Uq/4=;
	b=SMp1V0jO0AU0hIhlMwdpGVCOUoXGZjzR+sGF/4YT5Ys+YsZC9LBUk0LNkA3tAs6lWK90
	 dlvqJj4F5XYMO3mb+AkS3WoGdT+k78CY11EdP5yNRNLmXCRkLLNV8yJtMGTbU/UrI50bF
	 fwT7dkJUFIuZPRJEjJOjsFa8kjHkadxAUL7tgwW2WV6dkGqauaLnwPuPYifHsg0ycz/A6
	 PauDLVpYbtf3Gp4OfuydB8vqQn5x0oKe2JwFL+t3TAkLdDZ2AtwLpAhRVIRzq4V2C/fto
	 75ui7M3L2zZ/MXOLKpb4dk0i3Xz68cHSzBhqoSTaL2I8mWxY0mpAlP5jUdD0KbDXBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xP8o7Ts4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56613606A32F;
	Thu, 10 Dec 2026 14:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xP8o7Ts4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC96A1F00A04;
	Thu, 10 Dec 2026 14:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914326;
	bh=MboosKUSa+nXcJuVqbZlDBQyP/66bloXzNTZ0y5Uq/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xP8o7Ts43xEiKEJ9xsrKGWpVIH5hBytylPSPzjih7e+M23tJp+lL2pFwNlvtShB8i
	 TjAW6v8hGta6hRI88hJZDxoG86/nAOiYw/mn9lgZNZsJfpy2P9T1O6+AJXYyx6WXs8
	 zMyAbIuDJmSSSlMnLVCAgWuMWDJ5nADLk1RDsBbg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.12 179/592] ASoC: nau8822: reprogram PLL after it has been disabled
Date: Thu, 10 Dec 2026 14:34:10 +0100
Message-ID: <20261210134037.032361610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -724,6 +724,8 @@ static int nau8822_set_pll(struct snd_so
 		dev_dbg(component->dev, "PLL disabled\n");
 		snd_soc_component_update_bits(component,
 			NAU8822_REG_POWER_MANAGEMENT_1, NAU8822_PLL_EN_MASK, NAU8822_PLL_OFF);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 


