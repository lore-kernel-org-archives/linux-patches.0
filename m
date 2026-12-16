Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433679;
	b=HK5NlhzaMA3Q9rnohqknc6SXgGvgVi+hduhKqjWK0Bw2SY75iHOvm2ezzKEjB/XrwReM
	 7hy5SJjeBTq5acpebvHlhyk6JFQujaTipv0uq7WtczfXpmO7ulBEbAZQXryHEgunyM/7N
	 zfpnJHlDRVAXrteEuXrhGKz+FY8Q1rD8Vu40GmC9kkkXU3UejDB2B6xgXXbKZ7z8qchVW
	 vIPDSfrbfUUkoi+A32lh9ohl16OIdPmAm4fk0B8NuN+wZxNPoQwTCqLMibabFC0kKx2Kx
	 9PxUTOnUdZX0UHuAoa55M4MygZCEQWuvKHYIynlfXrwydTVK13PYEP9G78WH2zrBkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CaUlhKm4bTG6jXus02hs33F9EKMED1eurO8ejy84XEo=;
	b=T5hv6Zyr8EEqhcAeDa20xIdgfD3NSzqIbcCZs5y2l5PUC7FQmXBvLtPFBhFB0EI733iX
	 iCnxplD7l+GuKGBP4g0r8js7EUWV4EJHnqCcJl/dcktnaGOoe59DOlOJu0qtSpt6llSJI
	 EeKSMOcOUQlmuUVIPgk1yuJCv2iptvd6Y2ebILQXOND5jmh2RCG4AJ/PM3qtS2/DjMOt7
	 IHnG6xVUuTZezesr9JbcKG44zzVKsl6/q1RDKJqm5RWikV5iadbnldTI6IHCDVc0tqluM
	 pSES55id85jXtlE4wg7VgMC0FV7t0ykohevz7z5Mq2oZVQOkLUWJZ/DRuyN4i7bdL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Kkj+d9C/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21882606A322;
	Wed, 16 Dec 2026 15:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kkj+d9C/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277461F01577;
	Wed, 16 Dec 2026 15:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433678;
	bh=CaUlhKm4bTG6jXus02hs33F9EKMED1eurO8ejy84XEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kkj+d9C/eYeViKAcmQldhMaCbmynUN2FDZ16rfwqdpLEmijApOimSHHJWoSPVR7bC
	 Tg0x/3zOC70bHyycc6x5gONQMykSvRMF0iT/HQYEECboKznor58ssSkLgfNJgiX4sX
	 ljAJPBGVUZYUjP1rL2KZmSRVJOA+lawhb96+yjn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Darren Stevens <darren@stevens-zone.net>,
	Christian Zigotzky <chzigotzky@xenosoft.de>,
	Christian Zigotzky A-EON Open Source <info@xenosoft.de>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0241/1124] powerpc/pasemi: Defer Nemo IRQ initialization
Date: Wed, 16 Dec 2026 15:39:42 +0100
Message-ID: <20261216145348.528419864@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Zigotzky A-EON Open Source <info@xenosoft.de>

[ Upstream commit 0a7ad2e55ff0de8c13dbe25aa87cecb0243b245e ]

Since pas_pci_init() is now called later during boot, the i8259
initialization in pas_init_IRQ() happens too early and accesses
registers that are not yet mapped, preventing the board from booting.

Move the Nemo-specific i8259 initialization to pas_add_bridge(),
after the ISA bridge has been discovered.

Suggested-by: Darren Stevens <darren@stevens-zone.net>
Tested-by: Christian Zigotzky <chzigotzky@xenosoft.de>
Signed-off-by: Christian Zigotzky A-EON Open Source <info@xenosoft.de>
Fixes: c144bc719234 ("powerpc/pasemi: Move PHB discovery")
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261024075519.18877-1-chzigotzky@xenosoft.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/powerpc/platforms/pasemi/pasemi.h |  6 ++++++
 arch/powerpc/platforms/pasemi/pci.c    |  5 +++++
 arch/powerpc/platforms/pasemi/setup.c  | 12 ++++--------
 3 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/pasemi/pasemi.h b/arch/powerpc/platforms/pasemi/pasemi.h
index 6f6743b8e48d1..01bcfa258625b 100644
--- a/arch/powerpc/platforms/pasemi/pasemi.h
+++ b/arch/powerpc/platforms/pasemi/pasemi.h
@@ -7,6 +7,12 @@ extern void pas_pci_init(void);
 struct pci_dev;
 extern void pas_pci_dma_dev_setup(struct pci_dev *dev);
 
+#ifdef CONFIG_PPC_PASEMI_NEMO
+void __init nemo_init_IRQ(void);
+#else
+static inline void __init nemo_init_IRQ(void) { }
+#endif
+
 void __iomem *__init pasemi_pci_getcfgaddr(struct pci_dev *dev, int offset);
 
 extern void __init pasemi_map_registers(void);
diff --git a/arch/powerpc/platforms/pasemi/pci.c b/arch/powerpc/platforms/pasemi/pci.c
index 2df9552746529..fb53782da7ecd 100644
--- a/arch/powerpc/platforms/pasemi/pci.c
+++ b/arch/powerpc/platforms/pasemi/pci.c
@@ -265,6 +265,11 @@ static int __init pas_add_bridge(struct device_node *dev)
 	 */
 	isa_bridge_find_early(hose);
 
+	/*
+	 * ISA bridge is now active, add the i8259 cascade (if needed)
+	 */
+	nemo_init_IRQ();
+
 	return 0;
 }
 
diff --git a/arch/powerpc/platforms/pasemi/setup.c b/arch/powerpc/platforms/pasemi/setup.c
index 45792ecd5dfd7..7a961f2a228f8 100644
--- a/arch/powerpc/platforms/pasemi/setup.c
+++ b/arch/powerpc/platforms/pasemi/setup.c
@@ -216,10 +216,12 @@ static void sb600_8259_cascade(struct irq_desc *desc)
 	chip->irq_eoi(&desc->irq_data);
 }
 
-static void __init nemo_init_IRQ(struct mpic *mpic)
+void __init nemo_init_IRQ(void)
 {
 	struct device_node *np;
 	int gpio_virq;
+	struct mpic *mpic;
+
 	/* Connect the SB600's legacy i8259 controller */
 	np = of_find_node_by_path("/pxp@0,e0000000");
 	i8259_init(np, 0);
@@ -230,14 +232,10 @@ static void __init nemo_init_IRQ(struct mpic *mpic)
 	irq_set_chained_handler(gpio_virq, sb600_8259_cascade);
 	mpic_unmask_irq(irq_get_irq_data(gpio_virq));
 
+	mpic = irq_get_chip_data(gpio_virq);
 	irq_set_default_domain(mpic->irqhost);
 }
 
-#else
-
-static inline void nemo_init_IRQ(struct mpic *mpic)
-{
-}
 #endif
 
 static __init void pas_init_IRQ(void)
@@ -300,8 +298,6 @@ static __init void pas_init_IRQ(void)
 		mpic_unmask_irq(irq_get_irq_data(nmi_virq));
 	}
 
-	nemo_init_IRQ(mpic);
-
 	of_node_put(mpic_node);
 	of_node_put(root);
 }
-- 
2.53.0



