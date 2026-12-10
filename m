Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910240;
	b=oGp2zyGI6Gj/HVZb/VJwPbh0rEXTjilRi4qjnwx+uCTi0XofRoDRc9cCNP5rAgnY91ZH
	 kW7cnZY/r+L62YUvvdwwLqDIchHxILdbLs2O/m+5lCB1bkl+OD+G292g5Vm0t1uowO8Bj
	 yrg8PPu5hKD/qCAy+H1ZCalc+36kN92BmoFeuPBtEbEL8OO/B7VVvd68lW9aNT5N9mwY9
	 KyNHsuXf0IvdsMVLlEzjhqcifHcL+Txu3gwWkROTn3BplE9es/+FX4TPvJQjVIs1F5grp
	 yjlwHrIPnxe3OhIZvb3iU2VldD4ZZ5gjqVaoW6v9JCYWucKMN5veWKnNSy1i1FTa4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=82y1pMli1CoBPG1CSDGpPQsQ0wHQt9OqH2EIVZH7tLY=;
	b=JyiVnXGnA4KD1PfEcTOHjvFxb/McE2S6RXppff0V+SuBmMo13dH0p0yocuFCKuDGTcnt
	 /9FuVsmMQOQykVt2VSI9A9DCIIQTQvgLVanGboWkfhEoj6SQeodr2JYNa+PNexglTRRb/
	 /qEtXovjl4TVnYcOKaXMEXc2BpxOaBTCvrBtEh7cwoDovthdapj6UzwtctD7v7Xvn8Thw
	 Ux5pO/jRlyo4KTvTpvHCqWyps7Kp7JDJQ1u3q1AgmVkYMI12crhs/trLGqIt7IW7cb2Zs
	 tq3l0dcZfxE1gChGT0M8OW1Ad6+EpAhEeuJCvs9iJjdcyIb5b6PThh0iMHPbmoedouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PA6sqB1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A236606A31A;
	Thu, 10 Dec 2026 13:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PA6sqB1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98CD1F0092B;
	Thu, 10 Dec 2026 13:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910240;
	bh=82y1pMli1CoBPG1CSDGpPQsQ0wHQt9OqH2EIVZH7tLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PA6sqB1/dmaNA1fzeCgJ/QXwSvLcb8f+041ODkn3P8cwGoHX5OL+Rx5sYY1UPWdeD
	 8A6x9/YdvwcOKhsrroljf2s1A1r9ZjojugGTkFk0Ue6LVVN6Jj/3jo20iewSmWJ10r
	 RQqZc8SRkmSvyCcScgy+ckuGOiAevdbGzpXIionY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 043/509] KVM: arm64: vgic: Linearise AP list pruning process
Date: Thu, 10 Dec 2026 14:33:10 +0100
Message-ID: <20261210134024.425787215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 504fa43c028d491fd772eb9c264d56bd68a75460 upstream.

The algorithm used to prune IRQs sitting in the AP list has a quadratic
complexity, as any concurrent change in the list results in a restart of
the processing. The locking is also rather complicated, as we have to
take the locks for both source and target vcpus, plus the per-irq lock.

While this has served us well so far, people are finding new and amusing
ways to abuse the locking and perform a DoS on the host. Not fun.

Instead, switch to a linear approach where potentially moved IRQs are
taken off the AP list and then dispatched onto their new targets. This
simplifies the locking (only one vcpu lock at any given time), and only
the interrupts that have been changed during that process are evaluated
again. This allows the pruning process to converge much quicker.

Signed-off-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Oliver Upton <oupton@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic.c | 157 ++++++++++++++++++-------------------
 1 file changed, 78 insertions(+), 79 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 7061b4ab206c9..e2f2c6bd13390 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -739,6 +739,29 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 	return ret;
 }
 
+/*
+ * This helper checks the target *and* does the laundry, nuking the irq off
+ * the ap_list when necessary, and doing the refcount drop on LPIs. -ENOENT
+ * is returned when LPI release is warranted.
+ */
+static struct kvm_vcpu *vgic_predict_target(struct kvm *kvm, struct vgic_irq *irq)
+{
+	struct kvm_vcpu *target;
+
+	lockdep_assert_held(&irq->irq_lock);
+
+	target = vgic_target_oracle(irq);
+	if (!target) {
+		list_del(&irq->ap_list);
+		irq->vcpu = NULL;
+
+		if (vgic_put_irq_norelease(kvm, irq))
+			target = ERR_PTR(-ENOENT);
+	}
+
+	return target;
+}
+
 /**
  * vgic_prune_ap_list - Remove non-relevant interrupts from the list
  *
@@ -750,109 +773,83 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 static void vgic_prune_ap_list(struct kvm_vcpu *vcpu)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	DECLARE_BITMAP(pend_map, VGIC_V3_MAX_CPUS) = {};
+	DECLARE_BITMAP(kick_map, VGIC_V3_MAX_CPUS) = {};
+	struct kvm_vcpu *irq_target;
 	struct vgic_irq *irq, *tmp;
 	bool deleted_lpis = false;
+	LIST_HEAD(culling_list);
+	int i;
 
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
-retry:
 	raw_spin_lock(&vgic_cpu->ap_list_lock);
 
 	list_for_each_entry_safe(irq, tmp, &vgic_cpu->ap_list_head, ap_list) {
-		struct kvm_vcpu *target_vcpu, *vcpuA, *vcpuB;
-		bool target_vcpu_needs_kick = false;
-
-		raw_spin_lock(&irq->irq_lock);
-
+		guard(raw_spinlock)(&irq->irq_lock);
 		BUG_ON(vcpu != irq->vcpu);
 
-		target_vcpu = vgic_target_oracle(irq);
-
-		if (!target_vcpu) {
-			/*
-			 * We don't need to process this interrupt any
-			 * further, move it off the list.
-			 */
-			list_del(&irq->ap_list);
-			irq->vcpu = NULL;
-			raw_spin_unlock(&irq->irq_lock);
-
-			/*
-			 * This vgic_put_irq call matches the
-			 * vgic_get_irq_ref in vgic_queue_irq_unlock,
-			 * where we added the LPI to the ap_list. As
-			 * we remove the irq from the list, we drop
-			 * also drop the refcount.
-			 */
-			deleted_lpis |= vgic_put_irq_norelease(vcpu->kvm, irq);
-			continue;
-		}
-
-		if (target_vcpu == vcpu) {
-			/* We're on the right CPU */
-			raw_spin_unlock(&irq->irq_lock);
+		/*
+		 * We skip the processing of an irq in a few cases:
+		 * - the irq is on the correct target: nothing to do.
+		 * - the target is NULL: vgic_predict_target() will have
+		 *   culled the irq from the ap_list.
+		 * - we get an error back: the LPI has been deleted.
+		 */
+		irq_target = vgic_predict_target(vcpu->kvm, irq);
+		if (irq_target == vcpu || IS_ERR_OR_NULL(irq_target)) {
+			deleted_lpis |= IS_ERR(irq_target);
 			continue;
 		}
 
 		/*
-		 * This interrupt looks like it has to be migrated,
-		 * make sure it is kept alive while locks are dropped.
+		 * Snapshot the vcpus to visit (more may be added later),
+		 * and move the IRQ onto the culling list.
 		 */
-		vgic_get_irq_ref(irq);
-
-		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vgic_cpu->ap_list_lock);
+		__set_bit(irq_target->vcpu_id, pend_map);
+		list_move_tail(&irq->ap_list, &culling_list);
+	}
 
-		/*
-		 * Ensure locking order by always locking the smallest
-		 * ID first.
-		 */
-		if (vcpu->vcpu_id < target_vcpu->vcpu_id) {
-			vcpuA = vcpu;
-			vcpuB = target_vcpu;
-		} else {
-			vcpuA = target_vcpu;
-			vcpuB = vcpu;
-		}
+	raw_spin_unlock(&vgic_cpu->ap_list_lock);
 
-		raw_spin_lock(&vcpuA->arch.vgic_cpu.ap_list_lock);
-		raw_spin_lock_nested(&vcpuB->arch.vgic_cpu.ap_list_lock,
-				      SINGLE_DEPTH_NESTING);
-		raw_spin_lock(&irq->irq_lock);
+retry:
+	BUG_ON(bitmap_empty(pend_map, VGIC_V3_MAX_CPUS) != list_empty(&culling_list));
 
-		/*
-		 * If the interrupt is still ours and its affinity has
-		 * been preserved, move it around. Otherwise, it means
-		 * things have changed while the interrupt was unlocked
-		 * (it may even have been taken off the list with its
-		 * affinity left untouched), and we need to replay this.
-		 *
-		 * In all cases, we cannot trust the list not to have
-		 * changed, so we restart from the beginning.
-		 */
-		if (irq->vcpu == vcpu && target_vcpu == vgic_target_oracle(irq)) {
-			struct vgic_cpu *new_cpu = &target_vcpu->arch.vgic_cpu;
+	for_each_set_bit(i, pend_map, VGIC_V3_MAX_CPUS) {
+		struct kvm_vcpu *target = kvm_get_vcpu_by_id(vcpu->kvm, i);
 
-			list_del(&irq->ap_list);
-			irq->vcpu = target_vcpu;
-			list_add_tail(&irq->ap_list, &new_cpu->ap_list_head);
-			target_vcpu_needs_kick = true;
-		}
+		guard(raw_spinlock)(&target->arch.vgic_cpu.ap_list_lock);
 
-		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vcpuB->arch.vgic_cpu.ap_list_lock);
-		raw_spin_unlock(&vcpuA->arch.vgic_cpu.ap_list_lock);
+		list_for_each_entry_safe(irq, tmp, &culling_list, ap_list) {
+			guard(raw_spinlock)(&irq->irq_lock);
 
-		deleted_lpis |= vgic_put_irq_norelease(vcpu->kvm, irq);
+			/*
+			 * Check again, now that we hold all the locks.  If
+			 * the irq has been moved again, leave it for later.
+			 */
+			irq_target = vgic_predict_target(vcpu->kvm, irq);
+			if (IS_ERR_OR_NULL(irq_target)) {
+				deleted_lpis |= IS_ERR(irq_target);
+				continue;
+			}
+			/* Catch a potential affinity change */
+			if (irq_target != target) {
+				__set_bit(irq_target->vcpu_id, pend_map);
+				continue;
+			}
 
-		if (target_vcpu_needs_kick) {
-			kvm_make_request(KVM_REQ_IRQ_PENDING, target_vcpu);
-			kvm_vcpu_kick(target_vcpu);
+			irq->vcpu = target;
+			list_move_tail(&irq->ap_list, &target->arch.vgic_cpu.ap_list_head);
+			__set_bit(target->vcpu_id, kick_map);
 		}
 
-		goto retry;
+		__clear_bit(i, pend_map);
 	}
 
+	/* Leftovers? Same player shoot again! */
+	if (unlikely(!list_empty(&culling_list)))
+		goto retry;
+
 	/*
 	 * Fix the last_lr_irq refcount which was obtained while
 	 * populating the LRs. This can also result in the LPI being
@@ -864,10 +861,12 @@ static void vgic_prune_ap_list(struct kvm_vcpu *vcpu)
 		*host_data_ptr(last_lr_irq) = NULL;
 	}
 
-	raw_spin_unlock(&vgic_cpu->ap_list_lock);
-
 	if (unlikely(deleted_lpis))
 		vgic_release_deleted_lpis(vcpu->kvm);
+
+	for_each_set_bit(i, kick_map, VGIC_V3_MAX_CPUS)
+		kvm_make_request_and_kick(KVM_REQ_IRQ_PENDING,
+					  kvm_get_vcpu_by_id(vcpu->kvm, i));
 }
 
 static void vgic_fold_state(struct kvm_vcpu *vcpu)
-- 
2.53.0



