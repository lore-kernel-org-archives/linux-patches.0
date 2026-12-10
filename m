Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917551;
	b=rfQ5cumufqk3UyeMt2UU5CHJ7/0Ub9lB7JHAcz1EfGjz9Y/HvQdrMVxpVILAWkaXQbQ7
	 zqxq6DBm5pw0V5Ms5vHlrlJGdJeAwsttLzkKuRlZnumcu9TM2MY1bAodI/dhAmFpSvR/2
	 wZENhJ22X7msej128f/MwvHGFn2xsvLUT0651xTrzyVQDi4WXdHOAVzectgWt2LdCP3+t
	 7eXZVu+HveIAh/jiZKYBOcwfO8fLG1MqXowTn74AVH3iVGfLoJv9v9YLQCQhqrvkO7Ggh
	 8yYEM0m2ZPdNfAuF99/NcyjrrehuKxCsz4aewLQdGbNi7ql0icx7wTlfe6wsGupDiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YBwtrGmUMEvy/ZMckBXnvHtlZBi8ZK/2Uotr849bL/E=;
	b=nLnS0Agc6eVcaSc+Gxm1yrRM29oEpqsRW8+G7n4wV3aebZx1cj9mlDOIxhpFkP9V8zUT
	 cHyvljhAeceRy2Dkm3oGsjHdOzD2K1JHXOXWBdLdFVE+hzCyM/Ugu8IfbQOZQfOQqgZsy
	 luVCbwxLGsqiRYK36jqFug3JOgMSGSkt/OaGkGL7ObfFuHsLN1PHc4XOE54QF4+b8yERY
	 +woNmsfhK5q+hAlOQUl89oEAs8oZHD85YbfjwU/11wWUzgvxy0aTQZrfFoKsrWnWTD2aa
	 hynmTsLcX6u5Yb7xTTM7lDvev+GNVB8iwH5yhh0kCOZ8qZlk772cHzBlUT4VHqyvbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X4+0E6N0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F846606A32D;
	Thu, 10 Dec 2026 15:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X4+0E6N0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948881F0092B;
	Thu, 10 Dec 2026 15:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917551;
	bh=YBwtrGmUMEvy/ZMckBXnvHtlZBi8ZK/2Uotr849bL/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X4+0E6N0lZEoqAYOqfMjRX6u/hKcuOquyuDI2HnRbSFlsPSJjoL7671x/aoZD5FrU
	 +IZYkw48hZPMmoWLl3pLGgsyuYTUzk7qQcVwSenBG5H/NMyXJnzAms8q6C0sVVz98o
	 B9wdZOOeNYghrX6GTU5IgnTyUEvizTQdYBF7K7Aw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 232/443] ASoC: rockchip_i2s: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:15 +0100
Message-ID: <20261210134026.304022684@linuxfoundation.org>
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
[ sashal: Added the Kconfig select REGMAP_MMIO line after an existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line that upstream lacks, so only the hunk context differs. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 42f76bc0fb02e..d33ca0105b484 100644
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



