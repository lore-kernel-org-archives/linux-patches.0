Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914711;
	b=B3FIhvaA8QuiOlTyCbFRaU+L18eTKsNgUylRAuKdw7w/iEb8U2LWleyIew/QzNbT1G8M
	 mI9CrxzH0bCOVqRX/Ml/KivBEszYJ9sU2wnGBofenMenRg/WkzVhF64YrHfDCchw2ewq9
	 IHbuEGjZ6AMDfluLsR1TmtcuOBApNzT9LOXBspzh4os8A40mAFIbrgnHChrhRV8Qt9R0F
	 myHzbXw6/uX3xnpQ91P+t2OxhnrmUXl+MMMB9Be2lcPT/e1TwvW93+CY3OYRDES+7UQ3S
	 gfSSNYZwM+nCVmwioXlYkHm8QaPiXxCwD3Zo+0FacHrBOjThkyILNEcD2rP/euRWPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INuzaFLFq1pbzm26T/LhsFyXosE4kDIAYjvIN7vXPpo=;
	b=4F+rMrWSk/l8VueAG1F3DMqCkPHbYvkVVxHYXcbaJG36wenLCFV2Y7qgnYf8L2Ad8LyT
	 34grvDQqz052csxF+i7cJble0QNa44iQMzBVVZgmjg4zFffU6/9NRA/D5JCYYsynwaiYp
	 7c+KQeCXWHNnDifyed9aEdoC8K0xG1hViHRifaxMrxVTG6zVLsFXJka7r1PDcXw5ltQsc
	 mjcQBJ0ZcFrwqbgt51l/0Za7rZa+hxC5OwmfrD9Ehofq4zGJu42G4smqcOUPJNvSZucad
	 H7MgUeHrpPiY7M/eM7UH2EyRzje/7KkZubCIlTndAoVY2tT7fCCr0tAgWHj7CvWVm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeUYD7AS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457AD606A6B2;
	Thu, 10 Dec 2026 14:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeUYD7AS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EBEF1F00A22;
	Thu, 10 Dec 2026 14:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914710;
	bh=INuzaFLFq1pbzm26T/LhsFyXosE4kDIAYjvIN7vXPpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZeUYD7ASVSagfxY9MAUpWiOmEWqejIZdbVfS17tsV+5rkXVVnE24ITC515480Rc9R
	 ESGfP+yV9WgxEZ1GCW0NNlitzjlRiQNy8DaqHQiBUxAIKFZZOCCaI8evkbjQXxV6mp
	 PCEM4T1p3REN9zvSJxC39613pbL41cii8373ksLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 348/592] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:36:59 +0100
Message-ID: <20261210134041.205337206@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 1eb7252f547ce..7fea1557fed54 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -14,6 +14,7 @@ config SND_SOC_ROCKCHIP_I2S
 
 config SND_SOC_ROCKCHIP_I2S_TDM
 	tristate "Rockchip I2S/TDM Device Driver"
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	help
 	  Say Y or M if you want to add support for the I2S/TDM driver for
-- 
2.53.0



