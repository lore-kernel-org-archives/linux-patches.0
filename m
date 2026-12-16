Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445041;
	b=imulPVPGls+BuA+LrsMVyJii4g2LeR2YNNs5YFMGMVnle3IMyBVLSXxgIg3KnRNkqPDW
	 tXB4DUjOczV2/UG1MfnJxfu9O9+H+GQHCl8h/eHtYDDc8+Zq7LowD/QsciwnydD+Mkbvy
	 aGpStosJhl/qX31KIpt4tgQXVVQ+OI+Q9m4vr9A3dLdMBTZu1CrGPM+kfrxST1ZKH0NN3
	 3z8s+uIGALyim1OINrYC+6Sn4/6JHvwRhprzC0LzH2IyvyKE+RItP/wk1GJ+MTDexEG4s
	 dzTFMte65+k1Bb1l3G9pqQwA/WAYgyEq1vi2SvDIxHQFyk9XmylbOmM/4alBBF7NpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=flHXU8kT8bIHxep944qKSo5Q657vSRuVMjBo4DQKfcY=;
	b=Ejcp77nWZuf0mnONt2dbJm1bsAkejGEk+eLwHOFg9NQc6fgBDpkw3/Emux6PXcx95RwT
	 tOjBJZ4slzc4Yuov4buxftJRwYu/MsQ3PwU5psNAWrnEDlrwdJavaWYx1ptBsVxZjrzjq
	 vEVWs8xj6oSEz/kaBI78scmBu72sxtJ7Iqn+AwdDKA3Y6SrSi8xuzSd44aYlGwFpznWVB
	 Hd5nwDDUx/3sW/ItqNDDSdBQA10EZZdgKD4+8Wup27fSXGu//CYHobjqr/VLUWtvxc5P6
	 VIooRlD677kAeof0LP7v/i+9CoExZqcmN+NKQd/657KacLdVpqxnLmfMGnWsddc7SSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdy6ddAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8840606A331;
	Wed, 16 Dec 2026 18:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdy6ddAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226101F01568;
	Wed, 16 Dec 2026 18:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445041;
	bh=flHXU8kT8bIHxep944qKSo5Q657vSRuVMjBo4DQKfcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vdy6ddAtr57U5IaKbL2svvwU1qMywW/pHAcHZL+WUnUQQiLXsQ4KBcsi3Fuf/QVm9
	 FLnJutGQKuobVvze7M7/e3NsAQlQdXSBbzzXHvpNVeywXEt52ipxvN/2HvUSEHSrK6
	 zyEtJVxXTO5njey8t9k9u54d8gO4OeURkm1jmw7w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 320/540] KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
Date: Wed, 16 Dec 2026 15:49:37 +0100
Message-ID: <20261216145255.136409744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c876175f4bb87e3e19c6ecdf9b67beb895fe8bda ]

Reset all of the local APIC timer's metadata that's tied to the current
state of the timer on INIT (and RESET) and KVM_SET_LAPIC, *except* for the
TSC deadline when doing KVM_SET_LAPIC, as kvm_timer.tscdeadline subtly
holds/tracks the value of MSR_IA32_TSC_DEADLINE and isn't computed by
__start_apic_timer().  In particular, leaving the target expiration as-is
allows a misbehaving guest to induce a divide error by overflowing a u64.

After INIT (or RESET), the divide count register is '0', which translates
to an actual divisor of '2'.  The other divisors are 1, 4, 8, 16, 32, 64,
and 128, so the guest can scale the target_expiration from 2x-64x after
every INIT (or cut it in half, but that's uninteresting).  After enough
multiplications, things go kablooie.  E.g. setting the target_expiration
to -1u (TMICT is a 32-bit value) and then scaling by 64x via a divisor
of 128 generates a #DE after 6 rounds of INIT:

  Oops: divide error: 0000 [#1] SMP
  CPU: 0 UID: 1000 PID: 604 Comm: div_error Not tainted 7.3.0-rc7-e86da2bfcc430-sink-all #7307 PREEMPTLAZY
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 0.0.0 02/06/2015
  RIP: 0010:kvm_lapic_reg_write+0x364/0x7d0 [kvm]
   <TASK>
   kvm_set_msr_common+0x649/0x1540 [kvm]
   vmx_set_msr+0xdb5/0x13a0 [kvm_intel]
   __kvm_set_msr+0xc4/0x2a0 [kvm]
   kvm_set_msr_ignored_check+0x1d/0x140 [kvm]
   __kvm_emulate_wrmsr+0x36/0x170 [kvm]
   vt_handle_exit+0x1e/0x50 [kvm_intel]
   kvm_arch_vcpu_ioctl_run+0x972/0x21c0 [kvm]
   kvm_vcpu_ioctl+0x2c7/0x960 [kvm]
   __x64_sys_ioctl+0x90/0xd0
   do_syscall_64+0x9c/0x4d0
   entry_SYSCALL_64_after_hwframe+0x4b/0x53
  RIP: 0033:0x421d1b
   </TASK>
  Modules linked in: kvm_intel kvm irqbypass

Opportunistically purge the target_expiration and expired_tscdeadline when
the timer mode changes to/from deadline mode, even though that path should
be fine (it doesn't interact with the divide count).

Fixes: c301b909e4b9 ("KVM: LAPIC: Apply change to TDCR right away to the timer")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: David Woodhouse <dwmw2@infradead.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261028183358.1798566-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/lapic.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 5bd19eb86dfbf..14dd011bb53d2 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1596,6 +1596,23 @@ static void cancel_apic_timer(struct kvm_lapic *apic)
 	atomic_set(&apic->lapic_timer.pending, 0);
 }
 
+static void __kvm_lapic_reset_timer(struct kvm_lapic *apic)
+{
+	struct kvm_timer *ktimer = &apic->lapic_timer;
+
+	cancel_apic_timer(apic);
+
+	ktimer->period = 0;
+	ktimer->target_expiration = 0;
+	ktimer->expired_tscdeadline = 0;
+}
+
+static void kvm_lapic_reset_timer(struct kvm_lapic *apic)
+{
+	__kvm_lapic_reset_timer(apic);
+	apic->lapic_timer.tscdeadline = 0;
+}
+
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
@@ -1604,10 +1621,8 @@ static void apic_update_lvtt(struct kvm_lapic *apic)
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
 				APIC_LVT_TIMER_TSCDEADLINE)) {
-			cancel_apic_timer(apic);
+			kvm_lapic_reset_timer(apic);
 			kvm_lapic_set_reg(apic, APIC_TMICT, 0);
-			apic->lapic_timer.period = 0;
-			apic->lapic_timer.tscdeadline = 0;
 		}
 		apic->lapic_timer.timer_mode = timer_mode;
 		limit_periodic_timer_frequency(apic);
@@ -2551,8 +2566,7 @@ void kvm_lapic_reset(struct kvm_vcpu *vcpu, bool init_event)
 	if (!apic)
 		return;
 
-	/* Stop the timer in case it's a reset to an active apic */
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	kvm_lapic_reset_timer(apic);
 
 	/* The xAPIC ID is set at RESET even if the APIC was already enabled. */
 	if (!init_event)
@@ -2589,7 +2603,6 @@ void kvm_lapic_reset(struct kvm_vcpu *vcpu, bool init_event)
 	}
 	kvm_apic_update_apicv(vcpu);
 	update_divide_count(apic);
-	atomic_set(&apic->lapic_timer.pending, 0);
 
 	vcpu->arch.pv_eoi.msr_val = 0;
 	apic_update_ppr(apic);
@@ -2868,6 +2881,9 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 		kvm_recalculate_apic_map(vcpu->kvm);
 		return r;
 	}
+
+	__kvm_lapic_reset_timer(apic);
+
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));
 
 	if (!apic_x2apic_mode(apic))
@@ -2878,8 +2894,6 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 	kvm_apic_set_version(vcpu);
 
 	apic_update_ppr(apic);
-	cancel_apic_timer(apic);
-	apic->lapic_timer.expired_tscdeadline = 0;
 	apic_update_lvtt(apic);
 	apic_manage_nmi_watchdog(apic, kvm_lapic_get_reg(apic, APIC_LVT0));
 	update_divide_count(apic);
-- 
2.53.0



