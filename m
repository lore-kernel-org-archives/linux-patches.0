Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917558;
	b=mhXTFx5cf8eHD7iPJWpYpdD0aZ2IOzyQNJN+fJlmxEzawFI0FhK24Q+Gh/kxGiTDEwJL
	 Q70jcjfAxgjOrfqjNIiQ5UtuwcuLjbd353CeaT0++i+hoychsDrMoFUkE1Bc0J3+LwW7I
	 v0kmZ2bOYQRSvcIqpDGtu88OOpk906CVpg42WcvGyh5V0mroda1SHenSQMU2GCkXXFzwk
	 eMIVXkjdyKhdgV/CFEJGB+pjjKDemX9RZPqnGWo+6jdbs2yYm1GPfRBf9VrK/c/S1x42d
	 e8Dwkfc+lfZzCgr/8gdUq7F/M998ZCy+MgQk04ZsBRcstsdOACeBO143t+YbYnLq3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+lY3g4z9cb+MHnYkVDEQOTrZvNqC2k6ZIUTTqE06j3k=;
	b=Cwo1nt4HL4x916/WJPOh4emxq+Arj9eqHD8nzqGHN654lbkURigB19q2mzrDXxWWWmdL
	 GtbJid3Fl26EaYQ092Hg/1/UqKLF2sFBIWB1YyGhmqdkMDxUlHC6WQ6C9yQBBh2i5gazt
	 W6Y0lmDim3uxERliCnQgHq4f5jFSFejTMAMkJCeMayFEnt6JZ0OOR0Jy9xXkecaQeiyNS
	 tx39xbYOB7rQw5ripk7cnPV9zfS0nKpUgf8/PlMUKhIEjT0ulWjrFJmVT+ok1NnoGstGz
	 Zh0KUSq9Ech/hVDCQIcts60c2q8sO+Ybxwjp9YAydsJRL65AUFbACZysLn1GPFsg15Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B0cRqRnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D3A606A32E;
	Thu, 10 Dec 2026 15:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B0cRqRnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AD31F0092B;
	Thu, 10 Dec 2026 15:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917558;
	bh=+lY3g4z9cb+MHnYkVDEQOTrZvNqC2k6ZIUTTqE06j3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B0cRqRnAAiX6zY+fpGA4BwSWGTodDpHc6oNV/zSWXidxye0EXxiL3hQD2XeK5p/BO
	 5l9GS7IJQoZhs5Wmgpb/6RW/H+Y/dlB/LBPf10o1ZPNL0wWlDqGgig68qo+qaRVItQ
	 JXwGsxWBa1QdM9TYe45OxcjZBqmlJwkGkrAO/B2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 234/443] ASoC: rockchip_pdm: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:17 +0100
Message-ID: <20261210134026.355740895@linuxfoundation.org>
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
[ sashal: Context-only conflict: kept the existing depends on HAVE_CLK && SND_SOC_ROCKCHIP line in the PDM Kconfig block and added select REGMAP_MMIO after it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index 920b3b1f84f8d..7fc4984908c4b 100644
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



