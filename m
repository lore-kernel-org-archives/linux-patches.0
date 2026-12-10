Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914733;
	b=OwUBrjQTi/DjPCqkvpH5kgJ4ATCUcbubRuKwEARG1jbyPdlSzUe3rEKEfFzwVvt7SXun
	 gwmCNIRAxT9xKrdidw1lTIuLLalrvnkrDHym0Z3YxBqveCdmEmLmqxJYOncKxi3dr6HYH
	 uAcf5zMKgtbWJuYIEe1o3Ofp9owpUHB5+LFYORyYN78KRtVk9dMUjTBawpJTmrwdzokGP
	 sZh5Pd8YIM8AKBjmzI6U4qCXvyYR7LyGb/jc/mtWWWfxOZ0l8noisocwMx6WVcRClbk9i
	 CW5U/uE7P4LMhqrHPnrvopNa/x2MVRyiJzC0RW/LRIBHMaro3joFLY/kIPObJ0HaR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSrknDNTUIXd5F++F40okYMfRi0hNNRemznvYLWKgAU=;
	b=D0s2A3mxp051GCJq/3uXdWr3UdYVuvEWZlwoMwYshvMoBUXprWWPL6JszdK1VGQf/qez
	 S+C7agyHWkPijd8BWtkYSf5St4r0BXgqv3t6cS01H52m/zUjhA5djOPrfZePgiFG6mIhM
	 JLVpp3gCp5KPBeUS49Bluu+9nXhfJBa1+/rI9MN14zMn5rZgLal7WsCaY+bceXBas1xEg
	 p2X8cMuqoEGAhhpfKGd+B5f6zzyrIXuNDUmxPOwHNxS5Y6+XV62SKpnTOw9jDB+blDwLW
	 AooKKAMfRDmhHjLfmEQrHhOA49ahEcm6g1jy0dnQ/Y9HT/vA7NvUL8fLdV33p5qrxeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rL0UtNlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F1B60A261B;
	Thu, 10 Dec 2026 14:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rL0UtNlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD89B1F00A11;
	Thu, 10 Dec 2026 14:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914733;
	bh=qSrknDNTUIXd5F++F40okYMfRi0hNNRemznvYLWKgAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rL0UtNlf2nK+mB3b8XOiMYOcCuiIKBijg4LB2N9eF/4JBNxiUHIMlL5ArgB8rQJsz
	 6S/cn9XRv4+BjVkRn1rRSJO2E3vAYFUAP4Ug8eEbwJNQA3N2ghwmK2pod+SeU3Kxu2
	 LwMqRy15CTe8D6UXXU9NkWCVT3Va2bPA3NadUdVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 373/592] ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler
Date: Thu, 10 Dec 2026 14:37:24 +0100
Message-ID: <20261210134041.801293085@linuxfoundation.org>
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

From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

[ Upstream commit 41e06aaef9c000c1bb52d8a6f73ae66c9bd36d83 ]

The ACP external IRQ handler is registered before sdw_amd_probe() assigns
adata->sdw, so a stray interrupt in the probe window could reach the
adata->sdw->pdev[i] dereference with adata->sdw still NULL.

The same window exists on the teardown side: after sdw_amd_exit() frees
the context but before adata->sdw is cleared by the caller.

Add NULL checks for adata->sdw in acp63_irq_handler() before dereferencing
->pdev[0] and ->pdev[1], and in handle_acp70_sdw_wake_event() for the same
reason.  The interrupt-status register write that acknowledges the IRQ is
kept outside the guard so the hardware bit is always cleared regardless of
whether the SoundWire context is live.

Fixes: e1cb350610ce ("ASoC: amd: ps: handle SoundWire interrupts in acp pci driver")
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Link: https://patch.msgid.link/20261107175339.3547918-2-Vijendar.Mukunda@amd.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Omitted the ACP70 wake-event hunk because handle_acp70_sdw_wake_event() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/amd/ps/pci-ps.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/ps/pci-ps.c b/sound/soc/amd/ps/pci-ps.c
index 8875989d63651..831ea69c1808b 100644
--- a/sound/soc/amd/ps/pci-ps.c
+++ b/sound/soc/amd/ps/pci-ps.c
@@ -147,18 +147,22 @@ static irqreturn_t acp63_irq_handler(int irq, void *dev_id)
 	ext_intr_stat = readl(adata->acp63_base + ACP_EXTERNAL_INTR_STAT);
 	if (ext_intr_stat & ACP_SDW0_STAT) {
 		writel(ACP_SDW0_STAT, adata->acp63_base + ACP_EXTERNAL_INTR_STAT);
-		amd_manager = dev_get_drvdata(&adata->sdw->pdev[0]->dev);
-		if (amd_manager)
-			schedule_work(&amd_manager->amd_sdw_irq_thread);
+		if (adata->sdw) {
+			amd_manager = dev_get_drvdata(&adata->sdw->pdev[0]->dev);
+			if (amd_manager)
+				schedule_work(&amd_manager->amd_sdw_irq_thread);
+		}
 		irq_flag = 1;
 	}
 
 	ext_intr_stat1 = readl(adata->acp63_base + ACP_EXTERNAL_INTR_STAT1);
 	if (ext_intr_stat1 & ACP_SDW1_STAT) {
 		writel(ACP_SDW1_STAT, adata->acp63_base + ACP_EXTERNAL_INTR_STAT1);
-		amd_manager = dev_get_drvdata(&adata->sdw->pdev[1]->dev);
-		if (amd_manager)
-			schedule_work(&amd_manager->amd_sdw_irq_thread);
+		if (adata->sdw) {
+			amd_manager = dev_get_drvdata(&adata->sdw->pdev[1]->dev);
+			if (amd_manager)
+				schedule_work(&amd_manager->amd_sdw_irq_thread);
+		}
 		irq_flag = 1;
 	}
 
-- 
2.53.0



