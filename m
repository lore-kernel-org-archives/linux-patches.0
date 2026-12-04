Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383272;
	b=e4jV4WUO2GWtnA0mnChEVszb+9orO18QsJfDWTDyC3Xf+wKj+L7UoaUbjMt5Ae/dWvQA
	 V5zh1paxU+z/DzQkJtCt+BPmXujMRGNk6sPZuDt4ZAGW1En6arAQlU/OQSIa/XDCYbHAA
	 uRIzwJZhaMqcAVR2Ftb9SOqt8o+H5NO+yeU/sDhLu/UBpoc1Q2esybvUUwXaZg/ttd1kR
	 4cm8tq1FEJzBViTMm9kRIttwZ1aMetbxXNlCOO92WaHbSXhxbVzn2eFCmcSC7g5ZBOGra
	 5Gh0Q3E6wXlYWAH32lOKUA2yWF8VSzQmy1JoPej2uLhhnETfmJGTjjyUvK5lRXey/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yjtmIISu+qxFVBs4Qos8OhZxmv24ZpOeeTiSYySPpkk=;
	b=nEovDYUb86w/C1qJn/QoCr4bzKd3r9A1PNkHUCQPZAyW/bWojzTVoVWCVy7Vk97GArto
	 uSJYY4n21SvvuV4pDG9kWw65N5f95YqNvonxgjzcrlkw6PVvJ5X3ncR/RKW8ebAEJKAra
	 3Zx0os26RjTRpFEze8yWcA2WOlnAWlUkmqZ8xEVfL8Vco8gRh353r40V9aQjSwL9Nio72
	 0wFrHYw0ajXSWXcXUqZtwtUTaO/ys+cRN36mj2t1yjA1xt1UPzLTo6nf7mnVcjCXNfdWO
	 9vtwTBC4wXuxaIRIodvfiN6AVetnja/e8Nzve2RPV9B20psF5eW00i4lka64A4TNLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aP3wwbve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C454606A322;
	Fri,  4 Dec 2026 11:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aP3wwbve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70AD1F000CE;
	Fri,  4 Dec 2026 11:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383272;
	bh=yjtmIISu+qxFVBs4Qos8OhZxmv24ZpOeeTiSYySPpkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aP3wwbveLttL+sdHp8dH/7HxBj5jEnAPUseTjD6S1+gMwasHapsm1zGRXGW7Lt19t
	 +HPdP3ClEn1enPDFEjHbuvy7yirmpbkr9AeX8r8iRfyIMqIbXQtNSf2eIF3kLFLnm1
	 rV0LonozG3VsenveG2WPlHPiI7bJe2YhWouMiNGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Colton Lewis <coltonlewis@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 156/555] irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs
Date: Fri,  4 Dec 2026 19:03:19 +0900
Message-ID: <20261204100614.194460483@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Colton Lewis <coltonlewis@google.com>

[ Upstream commit 7100185bdc1162eb2eca1dd20a036314e27f1561 ]

By default, init_desc() assigns the shared irq_desc_lock_class lockdep
key to desc->lock for every struct irq_desc. Device drivers that
register an IRQ affinity notifier establish a lock dependency chain of
&irq_desc_lock_class --> &pool->lock --> &p->pi_lock --> &rq->__lock
when irq_set_affinity_locked() calls schedule_work() while holding
desc->lock.

On GICv4 systems, scheduling out a KVM vCPU calls kvm_sched_out() ->
kvm_arch_vcpu_put() -> vgic_v3_put() -> vgic_v4_put() ->
its_make_vpe_non_resident() -> irq_set_vcpu_affinity() while holding the
scheduler runqueue lock (&rq->__lock). Acquiring the vPE doorbell IRQ's
desc->lock establishes &rq->__lock --> &irq_desc_lock_class, triggering
a lockdep circular locking splat:

  WARNING: possible circular locking dependency detected
  ------------------------------------------------------
  VCPU-0/109705 is trying to acquire lock:
  ffff0001e41e4cc8 (&irq_desc_lock_class){-.-.}-{2:2}, at: __irq_get_desc_lock+0x5c/0xb0

  but task is already holding lock:
  ffff00dad15fd260 (&rq->__lock){-.-.}-{2:2}, at: __schedule+0x23c/0x1850

  which lock already depends on the new lock.

  Chain exists of:
    &irq_desc_lock_class --> &p->pi_lock --> &rq->__lock

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&rq->__lock);
                                 lock(&p->pi_lock);
                                 lock(&rq->__lock);
    lock(&irq_desc_lock_class);

GICv4 vPE doorbell IRQs are internal to KVM and GICv4, set
IRQ_NO_BALANCING, and never register an affinity notifier or queue work
under desc->lock. However, under forced IRQ threading (threadirqs or
CONFIG_PREEMPT_RT), request_irq() creates an IRQ thread for the doorbell
handler, causing irq_set_affinity() -> irq_set_thread_affinity() in
vgic_v4_load() to call wake_up_process() under desc->lock and establish
a real desc->lock --> &p->pi_lock --> &rq->__lock dependency on the vPE
doorbell IRQ itself.

Mark vPE doorbell IRQs with irq_set_nothread() so they are never
force-threaded, and assign them a dedicated lockdep class in
its_alloc_vcpu_irqs() via irq_set_lockdep_class().

Fixes: 8e01d9a396e6 ("KVM: arm64: vgic-v4: Move the GICv4 residency flow to be driven by vcpu_load/put")
Signed-off-by: Colton Lewis <coltonlewis@google.com>
Link: https://patch.msgid.link/20261027180610.2840837-1-coltonlewis@google.com
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v4.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v4.c b/drivers/irqchip/irq-gic-v4.c
index 1f6edd6e94e92..4f1f2d6eda00a 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -163,6 +163,8 @@ static void its_free_sgi_irqs(struct its_vm *vm);
 
 int its_alloc_vcpu_irqs(struct its_vm *vm)
 {
+	static struct lock_class_key vpe_irq_lock_class;
+	static struct lock_class_key vpe_irq_request_class;
 	int vpe_base_irq, i;
 
 	vm->fwnode = irq_domain_alloc_named_id_fwnode("GICv4-vpe",
@@ -189,6 +191,9 @@ int its_alloc_vcpu_irqs(struct its_vm *vm)
 	for (i = 0; i < vm->nr_vpes; i++) {
 		int ret;
 		vm->vpes[i]->irq = vpe_base_irq + i;
+		irq_set_lockdep_class(vm->vpes[i]->irq, &vpe_irq_lock_class,
+				      &vpe_irq_request_class);
+		irq_set_nothread(vm->vpes[i]->irq);
 		ret = its_alloc_vcpu_sgis(vm->vpes[i], i);
 		if (ret)
 			goto err_free_irqs;
-- 
2.53.0



