Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916142;
	b=2A2NnwlvnP+Ybcl6a+FAS9L6Mv0h8TRnJAYaBVPFGXogig6k8bl1dTfcIWd1I0kndk0X
	 wyeVEGgNQaSB+O3QdBNyjmCIk+lJRKJmR0Dt2zAfxEmFfGkoBOChuFtun08yHvx+zd0wt
	 dKAvv13p2AfC7awo+blRKhPKdU7fc0z3NWm9eoRef0Vy6mT5QeKyEQV+H7rGB/+4HfeBk
	 309rkrw5r7UF/hhq6hee1IGSfRdn4uLVS4QsP6trXjFsDRg37kMSA4KNIFfAjMCe30tGo
	 KWKc/SOJeOEZfw3SrRSabHTeY0VhYgCX0vBUh2NJytvdFQsLlWKK39Sog6rMALCrqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FmhsOklEIHpVvVCZsrhi8rkPL8S8He63rnU9jfKOYpo=;
	b=j5wI3S1gwXpou7cjiX0q0aWHfzypDDqvwlf7+qyEbyw/Wbm7Vd2WrFpe+xoeaO9KYUT4
	 cN5DDZiFX4bsESsbHWDmfkM+OOhetYM3zZszVumPFW3SaVArQx3ELVhU70WOjcSDOdz0j
	 yeF0cGnuTLc6rN0UEqFt4NADJWB0ObRjzhufrNmDeEtBOGEJDtnRBXJfrSCCszYx/aBeR
	 MpboUgFWx+rLDQgw6N+mBKTE5FupxRcmOj7l2ezXc610DlLW8ZXXvzqp4ETLgI8Xf72jz
	 BhKmvfaNzt9VTHLBmXkr4WTC2cqFIculX7Fx6YRgkulTFOjYu/4IseRc7SVQsINu/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=opEMGGDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB44C606A31A;
	Thu, 10 Dec 2026 15:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=opEMGGDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46061F00936;
	Thu, 10 Dec 2026 15:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916142;
	bh=FmhsOklEIHpVvVCZsrhi8rkPL8S8He63rnU9jfKOYpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=opEMGGDkj0NYXvwbIOP8ck56r9ZmuV6B3McOzEf/kun6zeiTUpQUwgjfI+Uy6If00
	 4VZfp7kSWLS3GDk/XsHeEsYU+lflAep7AE7UB8KZLoJZNTaLoaK/nQ9PY8DzdyIwy0
	 ueNA/xr0EgT2oAvVab/5Hxn1AgbO9ZGxfrt4HXTU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 276/502] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:04 +0100
Message-ID: <20261210134030.504693379@linuxfoundation.org>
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
[ sashal: Placed select REGMAP_MMIO immediately after the driver's existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 02177b893ad56..845d20b884540 100644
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



