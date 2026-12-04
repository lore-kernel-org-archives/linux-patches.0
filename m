Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379954;
	b=zbpVMjDoODFTLrHpskVeicSWqTB/H7ABijEwA+pdcguaEG/Jd4fy1yOlkZzki2LPCT6A
	 T1WOVrCw4jPgppJ7SRjNubgdbB1qDyBh87SJnVST57N8+qI1UMY6WoPQfHjelvuQauC+R
	 1T0VAzkhuvZUi8gtQ4bNmw07CSlM78swX3s9MEbbBx5M8xicCD7SVC1hVoiRfietukI95
	 lnxYn4wAFkXMeWvSn5O8z5S0EK6/P94yC/x4hIjT4/xrioGuqt089Gx2z/B0Hfo/cJevH
	 lGYLKhjss6Y+7jtyEaGqdTlJea077e2me/xIrei1KQyQ+b3LlrJ4+xqBeiyO0MZJIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YjjIHNQuGHgjsn9Df7ZvWhYC2baPqZtPv/xO6+SbdyE=;
	b=ln7aHJ1Q2W8V/NjWxHkhe7AxUf/UVuk14WM5C34mCw8XY9LZ/gVB61sjjCIpxE92HjJo
	 VW7f5OYCDmLTD+Y3SQoZBuDrtUYZeNRH0C1tnopWJT6yHhKdkbTrG/IF0sWp2eQ09m2Q7
	 rOKIUYLwFQnii1n0J5Vmq5bNyio7dcNayF60pX4ckPq3mSAhffSCKMnL0ANPz0GB6j9zl
	 R0vtXBmr/UXSYE9/uxmdT3eNMd2eSDgPZyLFX5iwXhi169f8UNmluHxL1lKYTSfrLLiVT
	 MhGlG39nkG3YG0tgmCb6udLE+ThuwZr1CZOfXhfJUCZ1X2qa90xTA7CS36bnjz6btWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBfo+5eh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05D4606A322;
	Fri,  4 Dec 2026 10:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBfo+5eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592D41F000C2;
	Fri,  4 Dec 2026 10:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379953;
	bh=YjjIHNQuGHgjsn9Df7ZvWhYC2baPqZtPv/xO6+SbdyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gBfo+5ehFBM0H6xFZe4il6Hj6FstCSByIKlWQKmKYulA+KAKkJcWznFv+oJqHNywb
	 h4iZoSzsNx4wXEy4cvvfHnTEM4r7zGsobt8KDYSwT1MgF2+lJ/cWZG5ZGWSwxdYCnA
	 XwmG+SN3bHVk0YHcMi3prVUsyHYH0MJhH7EC06XA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 066/742] irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure
Date: Fri,  4 Dec 2026 18:58:50 +0900
Message-ID: <20261204100636.832351160@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

[ Upstream commit fd86d69c951765e24e89a162c53dfe33a8aba976 ]

A failure in the its_alloc_vcpu_sgis() loop leaves behind both the SGI
domains created for the vPEs below the failing index and the vPE irqs
allocated before the loop, since irq_domain_remove() frees neither. Each
leaked vPE takes its ITS state with it, a vpe_id and an LPI pending
table.

Free both from a second label before the existing unwind. With the
freed pointers now cleared, its_free_sgi_irqs() can skip a vPE with no
SGI domain and be reused there. The check has to precede the lookup:
irq_find_mapping(NULL, 0) falls back to irq_default_domain, and the
live irq it returns would then be freed.

Fixes: 6d31b6ff985d ("irqchip/gic-v4.1: Add VSGI allocation/teardown")
Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20260921072958.2918477-3-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v4.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v4.c b/drivers/irqchip/irq-gic-v4.c
index 754839e409f88..f707a3cb281aa 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -159,6 +159,8 @@ static int its_alloc_vcpu_sgis(struct its_vpe *vpe, int idx)
 	return -ENOMEM;
 }
 
+static void its_free_sgi_irqs(struct its_vm *vm);
+
 int its_alloc_vcpu_irqs(struct its_vm *vm)
 {
 	int vpe_base_irq, i;
@@ -189,11 +191,14 @@ int its_alloc_vcpu_irqs(struct its_vm *vm)
 		vm->vpes[i]->irq = vpe_base_irq + i;
 		ret = its_alloc_vcpu_sgis(vm->vpes[i], i);
 		if (ret)
-			goto err;
+			goto err_free_irqs;
 	}
 
 	return 0;
 
+err_free_irqs:
+	its_free_sgi_irqs(vm);
+	irq_domain_free_irqs(vpe_base_irq, vm->nr_vpes);
 err:
 	if (vm->domain) {
 		irq_domain_remove(vm->domain);
@@ -215,8 +220,13 @@ static void its_free_sgi_irqs(struct its_vm *vm)
 		return;
 
 	for (i = 0; i < vm->nr_vpes; i++) {
-		unsigned int irq = irq_find_mapping(vm->vpes[i]->sgi_domain, 0);
+		unsigned int irq;
+
+		/* irq_find_mapping() falls back to the default domain on NULL. */
+		if (!vm->vpes[i]->sgi_domain)
+			continue;
 
+		irq = irq_find_mapping(vm->vpes[i]->sgi_domain, 0);
 		if (WARN_ON(!irq))
 			continue;
 
-- 
2.53.0



