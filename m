Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916145;
	b=obbpLM8Xm/Vfd1sTwDoEJaN6glFGmNFTfpXUAKVBuDgbrzT95UUt3owKBwOEI1eq7JSV
	 TUpNMMcpW2CJt4VGpIq8/x2+tos/OVb9xNZMvFIxLV72ON9p7KtSpv6Wjy60rxV8LMccb
	 KVeNIu7lcbFthZ4dHonWPIQ/ogCMyXz/7CcJ/0DT1DHyfRaozEoIxRFAIZOH1RKr44u9R
	 2FUMfKB3h8YvK5jfVnRjo0yPTsnZyflNTlEX7Nf1tXmNg0BuAuPK+lqywf+vrfN7ibWYM
	 3LQ0ToNYiA6oO3dmxtTatpQLaghTAOUeLKQvG6UnJmg9SK0bYGEJ7iC2ayTXJs6+YNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yu/mg3Hvg2VRLHzkG74ass2ktyX1ajXYKytsMenX+XQ=;
	b=2thInUmHJuYXDhG3bKVzBH2+EK2me74pjflxIZxoopDP9JBX1n+tDtLCAi0FtywvJJnD
	 02reu6mJ/wceJYlEJn+Ak2O8HsjUQBLw8rfNcTfmOA1OtH1GmIHu8/xsUcYesKPniqp4X
	 iaQWQPJXNh+J3xkJmJV3xGhKmR2PfR3yi6juxJVd9fogfaKlMF5eTy6wEu2rck2T+x20a
	 uuIR1XLslWFhUjukcxWP1xOAtcPGB8gntTf2Wbf8Vfj3ECrlntTEJeRZDWVkjFvO5Hz3C
	 du9ACLHuQdIF6791qr+/ghZ87bUTWe80B1joyQ4U49S5KJyUi35GjLqbp1/Xmi2HEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KZq5svR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B395D606A31A;
	Thu, 10 Dec 2026 15:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KZq5svR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C69B1F00A04;
	Thu, 10 Dec 2026 15:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916145;
	bh=Yu/mg3Hvg2VRLHzkG74ass2ktyX1ajXYKytsMenX+XQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KZq5svR3rcl4xgsxxlvi2wgQNCGZdg6nrK0auXUHAVid3QxVOUWfsEpDsvk4YF2yj
	 gH3JDgdTrcV8ehvx4bF+UQi65qPtM9z4x4HxPbG3Du15O5s216YsAZSzpczuoB8Fup
	 TFqysDxVHSAFcNYsVUuGzt+IBFH+YF9uv4EwIAok=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 277/502] ASoC: rockchip_pdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:05 +0100
Message-ID: <20261210134030.530056252@linuxfoundation.org>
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
[ sashal: Placed select REGMAP_MMIO immediately after the PDM driver’s existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 845d20b884540..d3ebb6d849d4a 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -32,6 +32,7 @@ config SND_SOC_ROCKCHIP_I2S_TDM
 config SND_SOC_ROCKCHIP_PDM
 	tristate "Rockchip PDM Controller Driver"
 	depends on HAVE_CLK && SND_SOC_ROCKCHIP
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	select RATIONAL
 	help
-- 
2.53.0



