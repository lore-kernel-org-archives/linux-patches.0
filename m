Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917555;
	b=2ZlG4OmerzTopldJoFQkX9kWzmLTe1UQFm7qXTo1wL2kgtBe39LD9X6dx9fTQXlr/mwP
	 VgWia32yXZ3S+944+lQIJ3ZeAxkGCpdV9gWMWnZ7Z6677aGgquuxJJH3zQKjtXSViHXUY
	 /Ow7Lsd5MyF5H2E+DvYX7luc9qoM7S6M0/eNhmnP2ynsA60YUcVdWkZR6MUaSJ7T2tVuX
	 tyfEUS4XjaDvZF2AYkAG3DKLAzatvjmLYiIcqQ6vlUc2LUjeyHXAh1EZWRBgdV6WWI0+b
	 OToIG2RtjKwayALxfQcVIPfRG6QQc+Hc30j35BfS/024ZO1eKrWkcU4Pb69JxKxfvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=je9vEjWCcGDieZnlGaL87zYO67kX4+uO/nQgC38vKNs=;
	b=R7dtuz39CpoFSM8bDIJ7M7QpzcDOLgsUngNBqoD8hA7s8ydyZZ5eDR8k+Ju6qEYCEXca
	 YQY72GkTK1dpAuFq74do1AI2t0FyPL3YkcrUYEPM+zjzRjvOwxN/usO7kjijb1e/NK4cs
	 bPioczd0KZz9kG0Uk//sjrG1SpfV1aWFalXhuBfHAWGjCRDj8B6IvLo89thw7Q333uqiF
	 e34rCk2TCd6aDvd3VYapTAFw1CusCowOm2yMfOv3l8YnN+zDIxqG1wfgMFT0WBUvPLepZ
	 6UZuHYU/xNvwawTZlkpzW7ogH8W/TvcTz11SzUCmh9FUeBE8FodI0ajkAA3nhcN0wrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8Kau3CK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2192F606A32F;
	Thu, 10 Dec 2026 15:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8Kau3CK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2A021F00A04;
	Thu, 10 Dec 2026 15:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917554;
	bh=je9vEjWCcGDieZnlGaL87zYO67kX4+uO/nQgC38vKNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8Kau3CKqDXr7kgQ/0gt7YfSOcue+BpysJB+q5QOv68Z6iRMh5FcTT8c5CqDZu2pX
	 WUieKkLR4HO4H3DU2ssuftvCz7If9Qr4Y6JT+ZcB+c18GtMWIrW9Z9b8pphDy5Aw0I
	 iLKa+emcuTRiE16S5F/40JkKiM993GH2QbcMG5xY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 233/443] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:16 +0100
Message-ID: <20261210134026.329584280@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Jude Gyimah <jude.gyimah87@gmail.com>

[ Upstream commit b8284f2b73f8de157be52b48d9968645f4ad6f7c ]

rockchip_i2s_tdm calls __devm_regmap_init_mmio_clk, which
drivers/base/regmap/regmap-mmio.c provides under REGMAP_MMIO.

  rockchip_i2s_tdm.c:1304:(.text+0x14b1b6): undefined reference to
    `__devm_regmap_init_mmio_clk'

The driver can be built into vmlinux while REGMAP_MMIO is a module, in
which case the symbol is not there at link time.

Select rather than depend on: REGMAP_MMIO has no prompt of its own and is
only ever enabled by a select, so a depends on would leave
SND_SOC_ROCKCHIP_I2S_TDM unselectable.

Reproduced on v7.3, x86_64, with CONFIG_SND_SOC_ROCKCHIP_I2S_TDM=y and
CONFIG_REGMAP_MMIO=m.

Found with kreach, a static check that compares what Kconfig allows
against the symbols the compiled objects actually reference.

Fixes: 081068fd6414 ("ASoC: rockchip: add support for i2s-tdm controller")
Signed-off-by: Jude Gyimah <jude.gyimah87@gmail.com>
Link: https://patch.msgid.link/20261103132537.3717496-3-jude.gyimah87@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Context-only conflict: kept the existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line in the Kconfig block and added select REGMAP_MMIO right after it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index d33ca0105b484..920b3b1f84f8d 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -20,6 +20,7 @@ config SND_SOC_ROCKCHIP_I2S
 config SND_SOC_ROCKCHIP_I2S_TDM
 	tristate "Rockchip I2S/TDM Device Driver"
 	depends on HAVE_CLK && SND_SOC_ROCKCHIP
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	help
 	  Say Y or M if you want to add support for the I2S/TDM driver for
-- 
2.53.0



