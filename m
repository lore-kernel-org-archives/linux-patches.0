Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386172;
	b=gZNTiThRaA4QBcu/Q8mUm3w12J0ptR7yvn4CSVgsbwz43rsSmwrQeF+GXBjd5cug8sMn
	 O1HSLyhXIbJuOZ3xuK4M4MSsUg3/a7jgXXlCTJifKYVQKZqAdGGUi5vis8OCxBPELSgTW
	 W7lyEn9EDZlAse3pMvjZcH24/agNna1qs7/xZg9zlufncog4pktEdwCz6FDjb0tkpHPVD
	 wpnNUXQqooL63qUrY9JgmgzH5ljS5vN3wvT1OCi80vdMQzwBJ/o7IN6PsuYWIHM1SbMmu
	 R8VRxXEOnZ1q+TyAX7rvv9cBo0bs8ZNIt9oYG2GXS/MwTz3pYeeiPivn9cNT8rw9RLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoUvDYCoFxUFDw4pQ73y+GyKfSOf0BYmQembNXYBlX4=;
	b=diFFaq+gmnmqVSvB37ZNvdOOvex+pcrMHBlwhLx/am1jUZb4mzQ2cORCFOfpzwnrJ9Iy
	 9myZfYRs/qR7w8RqnZPel2WTy+zACeF/3j2iwqau8+tolKM7Cb4NNIqF+gJwa+rLmhWDK
	 u0U/QUmXMf2rkNUZKazmnEVj91zt9F4eFJP3m+xVdV/jZGw/kSJhyqBx4YhJgLirPYOHj
	 v+vTj6cM6FhmeLya6Bdp4GMaCKQ4lYHpJ69qspqgORuKSrU0JNH52tY+kxfsMMhg7BrZK
	 28MShJkVVQA0HDt3+udBy1iMRNXXmdMzwJYv2Vwf5ThEFpYcMkEv9JAN6j6ePioKO6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCFO6vMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C40606A32D;
	Fri,  4 Dec 2026 12:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCFO6vMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6121F000C2;
	Fri,  4 Dec 2026 12:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386172;
	bh=AoUvDYCoFxUFDw4pQ73y+GyKfSOf0BYmQembNXYBlX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JCFO6vMNAHQ/TQ0EMZv/YYYdQD1pcB6TlQNqZO+lthsgHU0vI6QwH9bMC77KZqkpI
	 ltrzwFlLSxGS+aznGqVUs8HFuG2i5Yk5U5l+kR+v8xYIVCR592juiH/YXwoWvTHWeB
	 Av0Kc/dUncaWpeQzy+oDYhlVllOIQTvEM8bEgEeE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0850/1167] irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
Date: Fri,  4 Dec 2026 19:04:37 +0900
Message-ID: <20261204100724.262015288@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 94d56a03b1757..2597f1404d0cb 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -146,10 +146,14 @@ static int its_alloc_vcpu_sgis(struct its_vpe *vpe, int idx)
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
@@ -190,10 +194,14 @@ int its_alloc_vcpu_irqs(struct its_vm *vm)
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
@@ -214,6 +222,8 @@ static void its_free_sgi_irqs(struct its_vm *vm)
 		irq_domain_free_irqs(irq, 16);
 		irq_domain_remove(vm->vpes[i]->sgi_domain);
 		irq_domain_free_fwnode(vm->vpes[i]->fwnode);
+		vm->vpes[i]->sgi_domain = NULL;
+		vm->vpes[i]->fwnode = NULL;
 	}
 }
 
@@ -223,6 +233,8 @@ void its_free_vcpu_irqs(struct its_vm *vm)
 	irq_domain_free_irqs(vm->vpes[0]->irq, vm->nr_vpes);
 	irq_domain_remove(vm->domain);
 	irq_domain_free_fwnode(vm->fwnode);
+	vm->domain = NULL;
+	vm->fwnode = NULL;
 }
 
 static int its_send_vpe_cmd(struct its_vpe *vpe, struct its_cmd_info *info)
-- 
2.53.0



