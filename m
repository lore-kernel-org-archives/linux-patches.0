Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386261;
	b=JRC8ZKoLEXsj9rpf6XP8cDa0BYnexS2LgZQ4u6gJaQwf4BWcAd62Yip2y0cFUwg0dgVl
	 RvbbEFUmqH0qeQovCzXSSXgoCy27pe/NZVx0zEDcZ8pTF8EEmxp2rpnvpv5eCIMrr+eSi
	 Jl1z8iA5obquOLwVrOCyhVQ6pWvJrAZVPWTtXbzF6Fk7u//SVriZzABc1ZoS/G6D4Msq9
	 mlPTEZMqnUcF0gPhDtDm4S83Q2cMZjCF1Y649rFweKsqA7+ukgfXDa4I3vLs4XncbwrED
	 0D5RGhSQnVG1/O9jRzTF15S1HV4WeEsagT33Cfk3vdFEGe1y50QGyTjtLTjqwy+nhrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jAdQ4dbw+NlQ8ZpFU6o6oqshvAigK+oE/6aAY27wo4Q=;
	b=XOGtjQzMqmZiGbN6D75nG6mXoAA+LzOqZhK43wvqtSzjGLLimf4kZhN+Sk5OieF564Yt
	 Ly9ll9tV09juXxzKeVpKmAaUbMyLJz4wA+b/ooOKARQrvWpp/OlBZfFFxlvK0BlrdCXpC
	 CALuVu2eWwB6H0G5v4CcgkbX8m5Kx/a4Mgmu7BtPreH0El7oUvSo+/4dGZAFqMRjcai2x
	 kjWOMisCD9IsUMaQqV6gbZy6rAPYMBKag518VjCxeoK23nisJvRdO/+MK+WX0Xjh9EwkD
	 Cf56PHnI2jCTh3qdpopu6v3HVsqtkPqssb2fKDqEKiEv3lD8eF1HiMz2P+TKoAuks7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q0B9yUE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132CC606A322;
	Fri,  4 Dec 2026 12:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q0B9yUE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EBB1F00931;
	Fri,  4 Dec 2026 12:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386260;
	bh=jAdQ4dbw+NlQ8ZpFU6o6oqshvAigK+oE/6aAY27wo4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q0B9yUE8l7G5AfdyOV/rpOWm7GIvuzOkNPDJ82BGOvAzNNdKEWno4tGzvFdFl7n8n
	 kpp5IE85vgZ3PG64Uhv/hDSicI8TbmLIftMYYITVW1SHl7BOtQU22PSNAdqQioN2kz
	 y9AaYev19Z7NvhzHd2c9EjmplmS0HP5quDED79yc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Colton Lewis <coltonlewis@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0853/1167] irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs
Date: Fri,  4 Dec 2026 19:04:40 +0900
Message-ID: <20261204100724.335747380@linuxfoundation.org>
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
index b6821e734579f..b52f1b6160c16 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -162,6 +162,8 @@ static void its_free_sgi_irqs(struct its_vm *vm);
 
 int its_alloc_vcpu_irqs(struct its_vm *vm)
 {
+	static struct lock_class_key vpe_irq_lock_class;
+	static struct lock_class_key vpe_irq_request_class;
 	int vpe_base_irq, i;
 
 	vm->fwnode = irq_domain_alloc_named_id_fwnode("GICv4-vpe",
@@ -188,6 +190,9 @@ int its_alloc_vcpu_irqs(struct its_vm *vm)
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



