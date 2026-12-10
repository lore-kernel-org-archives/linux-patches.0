Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916257;
	b=Cbgt1S6WOcIUnWEv5+1D8BQpX07lpVwZekJIewNUqlctZPUiHWTfj2faeuou1S96R0AY
	 pwnOe9yXkDIMiYRplBAlMnFItwX+o8Squfm7npm/netg6hB8OR0CwNLM73WDSi1ISF1sC
	 P4NLPGqBxKVQF84OgGH0ecAjPPdFK5pUU83Uy8p0RoOIFASLTuq3viAr6JE1uKhZERYvL
	 5oPVJDNYjT+Fz6efGROyO3CtJ55UziRTTVoo3LLIeTwNkOXac/pQMKlbZhTToB7kX8mW0
	 vW/s2hG8oc0HUwKch+8jx/emeClnQfGhg6dQOtCC/ihsLhfxU0yCwhThLdsLTb/cHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eW43dMeUr4gDZ3ByLdkNFZcH7SjGr9WWs9UV6FqDq54=;
	b=gl8DJyBfV6wPwOIyklEhfJDBQjHYVlDuRdnOpByjGd8Trr4ZPbDIe7H9yIbahq4C6ozM
	 ERUo+P/k4kllosWa/BC8tbR8ulE/UssYQwj1vOTIxJoa501MPDK1mrJXfScxhmxs9yRCF
	 TFTD4eMu6f8NPpbuahpBk1vvAAk0GOPMvzdkyPZ9ISrAz12ZHWNEQpMSEUmp6nNJ3rmsk
	 WcT/jPx9/OKJVtcpILq0Ak/xL4FBYBMEOIy7hq7HIAae12Uge1Gkz+adKKEMhJVwzXxsc
	 JknOE7EHf324WUPNObwbfMHgs4xSJRDLblhOWxa1xegfwnqYfP45NWfHJJZPJ+g5mUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKWF8kZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5007606A31D;
	Thu, 10 Dec 2026 15:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKWF8kZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EED51F00A06;
	Thu, 10 Dec 2026 15:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916257;
	bh=eW43dMeUr4gDZ3ByLdkNFZcH7SjGr9WWs9UV6FqDq54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bKWF8kZGQVxgixLFcUL06DRZHVJPggqjJN9lZO0w4lYximaUnd03JV5nxhEi+PnIK
	 1jDUO9DkLpwLdn9JNKID+ydLd1n0+Pf21HFNxh3NKe7A2PAf59VFMqIgcrb/htzf5l
	 58Vtu3ZskQ3I/tnhXkpWWB1Av+W47u/+4glp7ZdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 275/502] ASoC: rockchip_i2s: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:03 +0100
Message-ID: <20261210134030.480157852@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jude Gyimah <jude.gyimah87@gmail.com>

[ Upstream commit 1c57404bf9bad3e05d5686d91c208bf4e2b733d8 ]

rockchip_i2s calls __devm_regmap_init_mmio_clk, which
drivers/base/regmap/regmap-mmio.c provides under REGMAP_MMIO.

  rockchip_i2s.c:(.text+0x418): undefined reference to
    `__devm_regmap_init_mmio_clk'

The driver can be built into vmlinux while REGMAP_MMIO is a module, in
which case the symbol is not there at link time.

Select rather than depend on: REGMAP_MMIO has no prompt of its own and is
only ever enabled by a select, so a depends on would leave
SND_SOC_ROCKCHIP_I2S unselectable.

Reproduced on v7.3, x86_64, with CONFIG_SND_SOC_ROCKCHIP_I2S=y and
CONFIG_REGMAP_MMIO=m.

Found with kreach, a static check that compares what Kconfig allows
against the symbols the compiled objects actually reference.

Fixes: 4495c89fcf26 ("ASoC: add driver for Rockchip RK3xxx I2S controller")
Signed-off-by: Jude Gyimah <jude.gyimah87@gmail.com>
Link: https://patch.msgid.link/20261103132537.3717496-2-jude.gyimah87@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Placed select REGMAP_MMIO immediately below the I2S driver’s existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index f98a2fa85edd6..02177b893ad56 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -10,6 +10,7 @@ config SND_SOC_ROCKCHIP
 config SND_SOC_ROCKCHIP_I2S
 	tristate "Rockchip I2S Device Driver"
 	depends on HAVE_CLK && SND_SOC_ROCKCHIP
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	help
 	  Say Y or M if you want to add support for I2S driver for
-- 
2.53.0



