Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914742;
	b=BCz9y55hTlWNi7juPbZtgN0CYQQ68eiTn/TCxoi76MbK8CkAvoHidqR5VP1EMpg0kNar
	 pTidy2hP60k56WBGkat01OQCPZBuK/WoWdXad9BiD2WvB/VF91/n2Ak0G3Akoi+kMgMIH
	 oMtgbMAN5tOxrXu52X9tDdZE4EznFhnV11vBUgMA/lHgVdPkFRdAkf+dkQgk7lOkNYuPv
	 XHsnk6ItuaL4v3pSRRePuCr78CmYXDb3CBdY3mtyvScNX2H9M37oV2ygtsFKTKJ8k8/p9
	 ud7bI970/64Iah5dTe1fAfxKUpHl7s7TXSCiG3LjDcZlLbfXxkoqYPhMqxEhTh0TN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvL+c/Pp/83XVsK2wEcobGAn3R6wyVHeNui2M//vZH4=;
	b=JRBbX8ssCoTT/H+ZxO4kxZ4jEZ8o4bFUFsq5eZFWIu0t45HTGqovwk3PXUcfh8Snr86G
	 IP7k665eSx9bwneIhOurzohS6mA9PKiFxcief9BuHKnzX7hq9RS2nfW8IyiyC4Eyl6iyL
	 hYpZeVG2ABDa6sSZ+5bmblE+b2y312Q5fO9q+Jp0F3GkuGeGLaSInpU4DhwHRVKKFBi4t
	 GBG3zRANzAipibBXUbK7n2WdQkHu29qXrAwS0HosZCJD74ZrypIb+UGMTxXtL9JoI1jud
	 G3LeUS3CqaNab6QlP/gAF7vfD0hwmkCDPABtggtzdeKCvLOUmLSjzZDv6Gtaun8sS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EO/guJT1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2169E60A262E;
	Thu, 10 Dec 2026 14:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EO/guJT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE981F00A11;
	Thu, 10 Dec 2026 14:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914741;
	bh=AvL+c/Pp/83XVsK2wEcobGAn3R6wyVHeNui2M//vZH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EO/guJT1eUU+/9YccvvJfR/E5ZnIoWmZ3vo/XInJZidGj1csSgFhBSJ7/Aw8A+X04
	 +8RHWwsmP5y66HzhnXVJju/Yf3VTkQHEvvnHO5Jl8CjMYg+tcE6EYOEG4ZQmTq/+Xc
	 P8RYJ+Xz92X92AEgqvjuYzClV5rhh42Hjga7gk28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 349/592] ASoC: rockchip_pdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:00 +0100
Message-ID: <20261210134041.228265472@linuxfoundation.org>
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

[ Upstream commit 420c7918a61b97b8cd99e402e7e5a857edb097ee ]

rockchip_pdm calls __devm_regmap_init_mmio_clk, which
drivers/base/regmap/regmap-mmio.c provides under REGMAP_MMIO.

  rockchip_pdm.c:(.text+0xef4): undefined reference to
    `__devm_regmap_init_mmio_clk'

The driver can be built into vmlinux while REGMAP_MMIO is a module, in
which case the symbol is not there at link time.

Select rather than depend on: REGMAP_MMIO has no prompt of its own and is
only ever enabled by a select, so a depends on would leave
SND_SOC_ROCKCHIP_PDM unselectable.

Reproduced on v7.3, x86_64, with CONFIG_SND_SOC_ROCKCHIP_PDM=y and
CONFIG_REGMAP_MMIO=m.

Found with kreach, a static check that compares what Kconfig allows
against the symbols the compiled objects actually reference.

Fixes: fc05a5b22253 ("ASoC: rockchip: add support for pdm controller")
Signed-off-by: Jude Gyimah <jude.gyimah87@gmail.com>
Link: https://patch.msgid.link/20261103132537.3717496-4-jude.gyimah87@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 7fea1557fed54..d0f081179d5bf 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -25,6 +25,7 @@ config SND_SOC_ROCKCHIP_I2S_TDM
 
 config SND_SOC_ROCKCHIP_PDM
 	tristate "Rockchip PDM Controller Driver"
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	select RATIONAL
 	help
-- 
2.53.0



