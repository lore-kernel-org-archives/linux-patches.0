Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438234;
	b=usDp8GOmL+WlqrzfOZg75BW5hoaJ2ROOlxWbRFoOfjMYE2WEUEJw2h3dC0bYgwdBQov6
	 OrV7El05I9VBM9o99IdAUaaQbscjhCwUCkEbPGpjeF+7KjoQMKGLzgCc8KJbtOzGxS0Ys
	 C4sMolzRihgiTOXypfk2T/p/5jtAcx+H5HDwPqXnYK0BP1oTQOegMimxVOuAbHOzaqA+v
	 /BU2q8k+QUAjB3WIInCwShfvguW1Hp6565nMjXU5agcMIQq3mCS674ng7ILfvS6a73J61
	 P75yyxOo1swr5KDc/rlf1rjnilC1lRGMDIugGWxTYtrK8dEDrUWgcdbstDC6MFNSmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVZsymW8PYjRILGD3S4oHzGNmt0AuJOWfKjJMxiILjw=;
	b=lWlXFjs5nNC3ahX5owTIBWZjnJx/TAB6lGicc55tRWbOojH3tjgaDWe9dlpfpU31O5DY
	 H8EX5EJT4WmnJSyH07QPYLp79rAfl2+RBh1Alw7+RezSQMnTsgu1A1n0NsUE/NKkfb+A/
	 LFh3lCrgsScdTBRszchGvWkM/+tE0AtlXAocfYlTdd8RxfXx9OlCf3PN/rnr6pPSW6bXX
	 nwRSyxB64+c9FN2G1v0KEwhVsMHj1PmL/rL/gp2JhXUUCL5h3Uszp2V++3FhBWJGkWXdF
	 q59kbh+5aAvP+1uFbi4CCcIlJziiD5mXCRZa+994y+qrAs0ASyKI+3mJpv+g0DXb5xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZmvOzGdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6574D606A31D;
	Wed, 16 Dec 2026 16:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZmvOzGdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825CC1F00936;
	Wed, 16 Dec 2026 16:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438234;
	bh=iVZsymW8PYjRILGD3S4oHzGNmt0AuJOWfKjJMxiILjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZmvOzGdt0Qpi2TiUpGL0za3XIihDq3og/pqEMfhzAFykNuWznY6jPdZModGL5tShS
	 IjZO8UKlaxKDLOvSIERBM6FCEDBRiFBbYGXhSyfS40QxiQZHZtZRwsU/mbPOcKikrU
	 w+Octtra0EZ1y5nDp6ZtE91dQsNlZnsM+CLo6K5k=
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
Subject: [PATCH 6.18 232/986] powerpc/pasemi: Defer Nemo IRQ initialization
Date: Wed, 16 Dec 2026 15:41:31 +0100
Message-ID: <20261216145334.994774347@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 60f990a336c47..56c5c2f6cb270 100644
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
index d03b41336901a..c410e29414eee 100644
--- a/arch/powerpc/platforms/pasemi/setup.c
+++ b/arch/powerpc/platforms/pasemi/setup.c
@@ -214,10 +214,12 @@ static void sb600_8259_cascade(struct irq_desc *desc)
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
@@ -228,14 +230,10 @@ static void __init nemo_init_IRQ(struct mpic *mpic)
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
@@ -298,8 +296,6 @@ static __init void pas_init_IRQ(void)
 		mpic_unmask_irq(irq_get_irq_data(nmi_virq));
 	}
 
-	nemo_init_IRQ(mpic);
-
 	of_node_put(mpic_node);
 	of_node_put(root);
 }
-- 
2.53.0



