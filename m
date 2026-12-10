Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916148;
	b=lKISduYl3IZAOKseolD/wSYdGHwFvur+uDXmIprTtTzV+quGtK3Z9qr+Ja3gtbFPmhtP
	 LctRGu1U3YCSKGLYGvrEUhmSqWAgVjAvVy4DFt/jx1UjbPDcvM6A/59jfVCiFAoKhIsaO
	 L1oeNjLbN/qMCTg9h3//njh1nnRcIt6g/+qJrog9hV6MBD4TrMHobqwo+krQLt231N5zT
	 F3bTrdh7sfvqxWR+OORsiE066jU7N5kjOS1l1ilEKPHd0hScSdY+1wnbgU1FpF6WFjDqr
	 OowI8sJWa+z7NiwO1c+LDfnXi1ZF/MToOkXP4EakTZGP9rl4zV93JG8/b8Noqm7BNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CiWIk2xxNI2dbWQeOBYScfKUcAFcusVtiOjgu0uKGAA=;
	b=aPjYUTMXc/BotCHWswUmBGvM+Z4fMUMbBob4lH4aAjNl3n4FvtFuGFru8Rt5nUXxjxX8
	 heW9M4YTMcUPFir9cG2LegCINd5+so+RlsJxJaFZyg+Fkd7Zd0d4ZDbXiHgi4/XfJKn7m
	 kJXsm33FlYxQIUv+XbnRUtYwqMiPaveVoLGvq27DoEYXgawqeLtB/Em+Gp3yT9r3mWD37
	 LDhE54RPTJXbbF1oKDXsVzR8RedRWrHJCHwQoo1B2BLXmfSfLwp3esaAfH5U1+o+xXKxR
	 ozIVV2yrPIV/hQFqki4XmKWST132UPg9aqFVVmpLdc7X9Z1zjfYdtbHi3DrUouVsZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w1/Ju5kY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D4B606A31D;
	Thu, 10 Dec 2026 15:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1/Ju5kY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDCB1F0092B;
	Thu, 10 Dec 2026 15:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916148;
	bh=CiWIk2xxNI2dbWQeOBYScfKUcAFcusVtiOjgu0uKGAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w1/Ju5kY5tRS6kZHrb2/Ls8fBKD+Sw6q5GnVsBgu/+Fvzu1sVCnqzj4fp5rdYJhKk
	 gEMW0EV/FmQKhNRAyaw1HCCMEk78xUbEl5m7L9QX4jUehU8R/H5dtr1labmnoOgObd
	 R0tFysSCeu55nA0FUtx454aqhFxdHkSPmtQkyOHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 278/502] ASoC: rockchip_spdif: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:06 +0100
Message-ID: <20261210134030.555024522@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jude Gyimah <jude.gyimah87@gmail.com>

[ Upstream commit 67a7e2073909e948c3cbd86c28d17e86c2958dd6 ]

rockchip_spdif calls __devm_regmap_init_mmio_clk, which
drivers/base/regmap/regmap-mmio.c provides under REGMAP_MMIO.

  rockchip_spdif.c:(.text+0xf67): undefined reference to
    `__devm_regmap_init_mmio_clk'

The driver can be built into vmlinux while REGMAP_MMIO is a module, in
which case the symbol is not there at link time.

Select rather than depend on: REGMAP_MMIO has no prompt of its own and is
only ever enabled by a select, so a depends on would leave
SND_SOC_ROCKCHIP_SPDIF unselectable.

Reproduced on v7.3, x86_64, with CONFIG_SND_SOC_ROCKCHIP_SPDIF=y and
CONFIG_REGMAP_MMIO=m.

Found with kreach, a static check that compares what Kconfig allows
against the symbols the compiled objects actually reference.

Fixes: f874b80e1571 ("ASoC: rockchip: Add rockchip SPDIF transceiver driver")
Signed-off-by: Jude Gyimah <jude.gyimah87@gmail.com>
Link: https://patch.msgid.link/20261103132537.3717496-6-jude.gyimah87@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Placed select REGMAP_MMIO below the existing HAVE_CLK && SND_SOC_ROCKCHIP dependency because the SPDIF entry lacks the upstream select SND_PCM_IEC958 line. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index d3ebb6d849d4a..5b995d82b4485 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -43,6 +43,7 @@ config SND_SOC_ROCKCHIP_PDM
 config SND_SOC_ROCKCHIP_SPDIF
 	tristate "Rockchip SPDIF Device Driver"
 	depends on HAVE_CLK && SND_SOC_ROCKCHIP
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	help
 	  Say Y or M if you want to add support for SPDIF driver for
-- 
2.53.0



