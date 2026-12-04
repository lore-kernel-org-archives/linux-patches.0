Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381680;
	b=C39mY2l7exxzD2dNXvS/39mqz0oxQqHK3wHAKjmUuJAacv7zJkCxa7pKS7jYqGpDnVC/
	 hAJCmL7B9TkWEyNucDHM2RD8duEphcoRLW3wkIkF++F3ro6qoB0BRH8K4xIYBo+a8Hmvj
	 Ip8fwZ1FPWQHbvkRhUNAoH86ivBnL4tmafTapCGuNDFzyHQ8RO4jNhXLcl3wwJ/j5A3cw
	 cayxaeVkhI0LNRxTz6C3PHqzrYcCwnURftOd+dHreHRUEEVJpc1UaRddF+6FPuIY7SMs9
	 eTihvTu7JBxVTBYFGOoX+QPyItuZ8JSY5mf8Wz8lHfmq02GvELaoNV06JqJydUqf25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jj4nvSk47dXIN5ykqzSEEXEBdhI0tl4tgeECB8o/8mA=;
	b=TfHAvTdDUCo3F2mR5ZPzfj8g2uE5DH3Qgb4bNH50ayZmhJsrB/5st4FnHQjDKwme9L4z
	 ChunTOYZqh/jmJJuHoBTd6gpkc1e/6L1I7sggDxP7agFFm0FmaVQ0Qodmoh7v9xzzsPJs
	 9mP6ltF+6j76UwNhaWRerFuq86+ckSJ4jVVj6vcsgvcBrp7rpcYNfN3e9MmL+F9cCYTm6
	 aH+DiU0E/t6EIFS7a2RIAEpZB/NLER3OoVRLxSyM4tBwhQIbVMsrUUBdwm1je5QDTI648
	 gaF212/tPMPrrnGk5Yo+xUtIYEdX3nLOGYtGhZbGQjs1bEa9gAsgd5RMsNiwKinWgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cwmXQvIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46C4606A337;
	Fri,  4 Dec 2026 10:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cwmXQvIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3003B1F00897;
	Fri,  4 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381680;
	bh=jj4nvSk47dXIN5ykqzSEEXEBdhI0tl4tgeECB8o/8mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cwmXQvIvghGzaDTlOiHrWekO/ijRzWOu1PqIGjbGVHg5rGpq/8sTnzrDlQPggcSVe
	 yFaG1jzY743T8hwLSmuLEqOVy9RnxipBy57XNMCmbT/QDrj0w+PLgTGDE13zlCzmbY
	 nYyr3H/eVinABR29Ey5lwwrYSSbUQTCsglIyMghM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 127/703] irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure
Date: Fri,  4 Dec 2026 19:00:26 +0900
Message-ID: <20261204100631.176508545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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



