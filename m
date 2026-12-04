Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388855;
	b=qbxoY4nB4OjblxGYAidQYaO3M1bSdsYVRfR0IEVTlQSE7xcTndBX7z+62JXBqsVbaNKf
	 qvIuE4zenXNI/+PCKoGwoHDLa0TixlT8tlfhCRPTKXU/Q7xnJuAWCR6iPMzXkrO3Lki/M
	 drGn2Xhf2Y9or94oC/KO+8wSc6w2gatTTaDEabhfkXGHB7qXDTvKuxb5HOAKlB1HbBBKH
	 hWYAhKZEohz9MoX5jcc/hauJovoXlINn9gRTzQu5qCeE3+Fo4wiTZSfO8C8zBAc7FjAZy
	 3GK7dMsDL3SXGlXowFrTGotRs7YaOmyQimxOncTiswCsrEq5UL+a8vTu1u4c+tCfgbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0NPt15263VFj15kfp+7qNjRzk1xitKDfTjS1zCYj8k=;
	b=yV2P2g9geZMegvwGFsUDn4ZgIqga8tztQOfxfPLv6N2hcI0Gz2F4f2z9l6mrt+qaKQmx
	 b2cGEESfAjDklhc91J83ugXqak2O35HxSc++iFL8QLGkOj52+JM+6IHjVVrhbpAhU+cBf
	 Ckzji86Osb6KDwvM7D2oUcP3ahz3RNY51w/uOzkDdiPnrMG8K3kjAHnxyMjZRsHJamE77
	 5KGJxjqzG6nHsnjN6CpdToKmZGWXkYvwxKQR+r/0rL6ukEzPpTr+bF+V85Vj+04Bz+PiK
	 M8IXJ1SmluHWCr7+5tXoUZJbsb/0rnFl0n3RYnuiliT5CbVUYLmzqZZ2R7BdhExAgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fDOslFw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD22606A32F;
	Fri,  4 Dec 2026 12:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fDOslFw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93AF1F000C2;
	Fri,  4 Dec 2026 12:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388855;
	bh=/0NPt15263VFj15kfp+7qNjRzk1xitKDfTjS1zCYj8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fDOslFw8wttluJ7BTpHp+58J3zkRZ5jEbf95rUWRgbzxBRmAtGqRzgAKs/UXuPQZP
	 UmZIHnAF0VriS8pdq7SYDn9OmFm9AvPUTw2U23ihlQCruAINQBY7RX7rWIElhORS13
	 3x4B7g9oa3HkoLy5qGCorQ+iboS3AcYAUSDV90qA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0777/1059] irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
Date: Fri,  4 Dec 2026 19:05:08 +0900
Message-ID: <20261204100704.142409143@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

[ Upstream commit 861bebd1fac5f5a25c11e40aec3c3291542045d1 ]

The GICv4 allocation and teardown paths free their irq domains and
fwnodes but leave the pointers set, and the allocation error paths test
those pointers before removing them. struct its_vm and struct its_vpe
are embedded in KVM's per-VM and per-vCPU state, so nothing re-zeroes
them between two attempts, and an error path taken after an earlier one
already freed the domain calls irq_domain_remove() on freed memory.

Reaching this takes two allocation failures, one to leave the stale
pointer behind and one to send the next attempt down the error path.

Fixes: 7de5c0af9c7c ("irqchip/gic-v4: Add per-VM VPE domain creation")
Fixes: 6d31b6ff985d ("irqchip/gic-v4.1: Add VSGI allocation/teardown")
Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20260921072958.2918477-2-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v4.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v4.c b/drivers/irqchip/irq-gic-v4.c
index a6277dea4c7a7..4baa0e3dd59ca 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -148,10 +148,14 @@ static int its_alloc_vcpu_sgis(struct its_vpe *vpe, int idx)
 	return 0;
 
 err:
-	if (vpe->sgi_domain)
+	if (vpe->sgi_domain) {
 		irq_domain_remove(vpe->sgi_domain);
-	if (vpe->fwnode)
+		vpe->sgi_domain = NULL;
+	}
+	if (vpe->fwnode) {
 		irq_domain_free_fwnode(vpe->fwnode);
+		vpe->fwnode = NULL;
+	}
 	kfree(name);
 	return -ENOMEM;
 }
@@ -193,10 +197,14 @@ int its_alloc_vcpu_irqs(struct its_vm *vm)
 	return 0;
 
 err:
-	if (vm->domain)
+	if (vm->domain) {
 		irq_domain_remove(vm->domain);
-	if (vm->fwnode)
+		vm->domain = NULL;
+	}
+	if (vm->fwnode) {
 		irq_domain_free_fwnode(vm->fwnode);
+		vm->fwnode = NULL;
+	}
 
 	return -ENOMEM;
 }
@@ -217,6 +225,8 @@ static void its_free_sgi_irqs(struct its_vm *vm)
 		irq_domain_free_irqs(irq, 16);
 		irq_domain_remove(vm->vpes[i]->sgi_domain);
 		irq_domain_free_fwnode(vm->vpes[i]->fwnode);
+		vm->vpes[i]->sgi_domain = NULL;
+		vm->vpes[i]->fwnode = NULL;
 	}
 }
 
@@ -226,6 +236,8 @@ void its_free_vcpu_irqs(struct its_vm *vm)
 	irq_domain_free_irqs(vm->vpes[0]->irq, vm->nr_vpes);
 	irq_domain_remove(vm->domain);
 	irq_domain_free_fwnode(vm->fwnode);
+	vm->domain = NULL;
+	vm->fwnode = NULL;
 }
 
 static int its_send_vpe_cmd(struct its_vpe *vpe, struct its_cmd_info *info)
-- 
2.53.0



