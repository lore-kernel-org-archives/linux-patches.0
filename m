Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914772;
	b=QcnIR2YiPzgi30ja3xPGwdh+qi/5iqD+Vf65BRX6Wf8sG4sMYKsnq2n423vWFExnaTHE
	 RtA+3LCt2LQpHCgxaQeVRjcyuIAay2sdnz18j1GCxkKruUyL+TaeIGtKUnhP6nx3w2mbu
	 /CFQfeH0ScNVgZacvsjTgfJRFuCDGdvkGOwxJU4GaegsfHrSw5zQDWYUHOaIwhRyQKpKB
	 oMN16cNqtgx+ISPaJNWIHG/wwGpMms99lulE9QeDSM6rZ2lI3P246ygq2411bEF8N7xt2
	 +419GNbz4ef8WrSqDPE8H1BC452btYFTpZBGAK0AmEFw+bCeDhrJZyrr3kvOROWRQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NWn4s6mk8YsAII+V52fJv/5wsM3CLLt0TppSxQtsV/w=;
	b=ml5thWpJ+TnyQhzBcSiq03Gj5psRiDDCsgVSx7YMuBqnnm0QGBJpP9Ur6+PInByQNDaD
	 Ep7lDlO5JJ0XaZBw2rWfqLO31qgsPfwWX/ckJEuZ6nnEYYJheCJizzuxCznj57uirsc3A
	 WWiXVeXAAdDxo+KxcBQmP7jpT4BCkXKOk3NqUsX0vyk5rM7g8Cz5Vy6HqcuCX4fX7ESmn
	 zz4ctU4/rObEzR5dJPRRCrCXwqAc4pauHNhXF+25dMxuGKfq/VjKHqmYkC/hSEMNpQGvD
	 P6vnOvE689+jQuzCN/b9QMu7PlpoHLtHW7XBIIis6k0aJhHdYeT3KLEtqQnOu1A7wlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XltgbGKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D34606A31A;
	Thu, 10 Dec 2026 14:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XltgbGKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD321F00A06;
	Thu, 10 Dec 2026 14:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914772;
	bh=NWn4s6mk8YsAII+V52fJv/5wsM3CLLt0TppSxQtsV/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XltgbGKLQLPXabaAS/OuXgXyzIscua3oSGxQNz0MpruaBlrrgZgQUfKrcZpj6qHSz
	 s7Y/DzkYr2oWgueuZ9XEGCALsfpQnVNx+WFjSZll2xPCcSpHb1XmJl8EXv8SbuBlXJ
	 9OsEVQKLqnh0W8146x/7s1pKsvx4O6EknZzNPlrs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 350/592] ASoC: rockchip_spdif: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:37:01 +0100
Message-ID: <20261210134041.251480327@linuxfoundation.org>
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
[ sashal: Dropped the select SND_PCM_IEC958 context line, which this tree lacks, so only select REGMAP_MMIO is added after the tristate line. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/Kconfig b/sound/soc/rockchip/Kconfig
index d0f081179d5bf..fe39be71f22a0 100644
--- a/sound/soc/rockchip/Kconfig
+++ b/sound/soc/rockchip/Kconfig
@@ -35,6 +35,7 @@ config SND_SOC_ROCKCHIP_PDM
 
 config SND_SOC_ROCKCHIP_SPDIF
 	tristate "Rockchip SPDIF Device Driver"
+	select REGMAP_MMIO
 	select SND_SOC_GENERIC_DMAENGINE_PCM
 	help
 	  Say Y or M if you want to add support for SPDIF driver for
-- 
2.53.0



