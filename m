Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445036;
	b=B0M2rPsG0XcXe6upKsyN8snOUY/sQmQIM73715mj+zrVr0HaoA0gLZKmiFxms4Y+U38Y
	 sOAu6GB3Uud0HsEH33mBthg3+i9+kYLebbqbKS/YLoUxDAmwOC42CmMsTZO6jDtFLV+uz
	 0ZxORQ02rIqxmu4C8GNewB9UyrQzkeNYTyOULyXYz5E0bWHDyu749rZVyL4FymHYdqD9f
	 o9pxBYGkX+YZ6P9NP8Zs7cjvnFb6joLX2AWUaajMZm1CHjznXNFT0KSCQpfQSVmt6P6WZ
	 0KxLNgljOtvC7Nt0nKebdyJjyvVlnqlb4gkGFMJIDIrucU2uJZDyZXDN6XRi2TLHTig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCPs5Gze4YdtfTvEAcKIWyLN2K1FIEk3XmOZI5Uz4/k=;
	b=WhbbyMcDP7Lu9Np7si1li70xcjnZKUiAlb6qQ0SwqGqpRPMy+EG8l36M1WOGeUfbev7c
	 Wu5Nm7ZcRa38Fp64tl5AwtvWHlCsSmT01YXs6SI/WLQW/TFfRblSlzdYqbWjPsI1nWFQB
	 FLyYc0aPURNerFl63haZDdV5bIUHUvSwgjAU7omz6whJnRpxBuEFB3IoGWvYX3+HOkz3M
	 sWw/13lloRDLXsdfzhmBmEfDp57xnZpP+7OGb5XBojsLzLAREliWGw6NgDgYOQQ6L3EVq
	 RdroHnW+gppPrVX5gK5wYp4hcAxt5054jskmFddVUgKMxne1+f7PFq3ULyXm9CPRMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vuZlLSsL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16F0606A337;
	Wed, 16 Dec 2026 18:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vuZlLSsL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491E81F01562;
	Wed, 16 Dec 2026 18:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445035;
	bh=PCPs5Gze4YdtfTvEAcKIWyLN2K1FIEk3XmOZI5Uz4/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vuZlLSsLK31GfUq6GhxNhUvNdiHTCYCIaqyYDDJe6uCraccNk9XGw5H0RcJt15DKw
	 MhdV0khGa+ACIRo8M7XcwRakuVN3JaHZ5sRV8bpZBPygWD0IV/nqPPrsbW0KGRDLqK
	 hac8n09fp1s4TtzgoR0myhryTkFERHdUXZ5Ws1BA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 319/540] KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
Date: Wed, 16 Dec 2026 15:49:36 +0100
Message-ID: <20261216145255.089884611@linuxfoundation.org>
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

[ Upstream commit 0b135caf3230bc4030c32bb7da5b8d4af64c379c ]

Disable the VMX Preemption Timer, by configuring the deadline to be '0',
if converting from a one-shot/periodic expiry to a deadline would wrap the
TSC, i.e. would result in a deadline that's far in the past, even though
the expiry is firmly in the future.  Architecturally, delivering the APIC
timer IRQ way too early is obviously wrong, but the bigger problem is what
can happen if the APIC timer is in periodic mode.

If the guest sets its TSC to a large value, but not _too_ large, puts it
APIC timer into periodic mode, and then programs the maximal period, then
KVM will compute a TSC deadline that is far "earlier" than the current TSC,
but with plenty of headroom for guest TSC to continue counting without the
TSC itself wrapping.  Even though the VMX side of things detects that the
timer has already expired, KVM leaves the hypervisor timer armed so that it
can compute the new deadline/expiry from the VM-Exit handler.  On the VMX
side of things, KVM handles the "deadline in the past" by forcing the VMX
Preemption Timer to '0', which generates an immediate VM-Exit.

All of that would be "fine", except that KVM handles VMX Preemption Timer
exits in its fastpath, will recompute the same in-the-past deadline, and
constantly re-enter the guest with a timer value of '0'.  Architecturally,
the SDM states that such behavior can trigger a VM-Exit *without* fetching
any instructions in the guest.

  It is possible for the VMX-preemption timer to expire during VM entry
  (e.g., if the value in the VMX-preemption timer-value field is zero). If
  this happens (and if the VM entry was not to the wait-for-SIPI state), a
  VM exit occurs with its normal priority after any event injection and
  before execution of any instruction following VM entry.

Empirically, on bare metal, if the timer expires "during" VM-Entry, the CPU
may or may not recognize IRQs (it's not clear exactly what conditions lead
to IRQs being recognized or not).  In the worst case scenario, the host can
experience hard lockups if the tight entry<=>exit loop never opens a window
for host IRQs to be recognized.

The problem is especially noticeable when running as a KVM guest, as KVM
*never* opens a window for host (L1) IRQs, even with non-zero (but small)
VMX Preemption Timer values, as KVM-as-L0 starts the timer fairly early in
the nested VM-Enter flow and so the timer always expires before the nested
VM-Enter gets to the point where it checks for L1 IRQs.

Opportunistically read TSC and ktime in close succession when computing the
target expiration and the TSC deadline, to minimize the divergence between
the two (though in practice, reading the values even a few hundred cycles
apart is a complete non-issue.

Fixes: 26efe2fd92e5 ("KVM: VMX: Handle preemption timer fastpath")
Fixes: 8003c9ae204e ("KVM: LAPIC: add APIC Timer periodic/oneshot mode VMX preemption timer support")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: David Woodhouse <dwmw2@infradead.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261028183358.1798566-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/lapic.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index ad98e4f725e68..5bd19eb86dfbf 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1810,6 +1810,26 @@ static inline u64 tmict_to_ns(struct kvm_lapic *apic, u32 tmict)
 	return (u64)tmict * APIC_BUS_CYCLE_NS * (u64)apic->divide_count;
 }
 
+static u64 ns_to_tsc_deadline(struct kvm_lapic *apic, s64 delta)
+{
+	u64 tsc_now = rdtsc();
+	u64 deadline;
+
+	/*
+	 * Disable the hypervisor timer, which is deadline-based, if converting
+	 * the one-shot/periodic expiry to a TSC deadline wraps the TSC, i.e.
+	 * results in a deadline far in the past, even though the expiry itself
+	 * is in the future.  Alternatively, KVM could track the deadline as a
+	 * 128 bit value, but in practice the deadline will only wrap if the
+	 * guest is doing weird things with TSC (which is writable via MSR).
+	 */
+	if (check_add_overflow(kvm_read_l1_tsc(apic->vcpu, tsc_now),
+			       nsec_to_cycles(apic->vcpu, delta), &deadline))
+		return 0;
+
+	return deadline;
+}
+
 static void update_target_expiration(struct kvm_lapic *apic, uint32_t old_divisor)
 {
 	ktime_t now, remaining;
@@ -1828,19 +1848,14 @@ static void update_target_expiration(struct kvm_lapic *apic, uint32_t old_diviso
 	ns_remaining_new = mul_u64_u32_div(ns_remaining_old,
 	                                   apic->divide_count, old_divisor);
 
-	apic->lapic_timer.tscdeadline +=
-		nsec_to_cycles(apic->vcpu, ns_remaining_new) -
-		nsec_to_cycles(apic->vcpu, ns_remaining_old);
 	apic->lapic_timer.target_expiration = ktime_add_ns(now, ns_remaining_new);
+	apic->lapic_timer.tscdeadline = ns_to_tsc_deadline(apic, ns_remaining_new);
 }
 
 static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 {
-	ktime_t now;
-	u64 tscl = rdtsc();
 	s64 deadline;
 
-	now = ktime_get();
 	apic->lapic_timer.period =
 			tmict_to_ns(apic, kvm_lapic_get_reg(apic, APIC_TMICT));
 
@@ -1877,10 +1892,8 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 		}
 	}
 
-	apic->lapic_timer.tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
-		nsec_to_cycles(apic->vcpu, deadline);
-	apic->lapic_timer.target_expiration = ktime_add_ns(now, deadline);
-
+	apic->lapic_timer.target_expiration = ktime_add_ns(ktime_get(), deadline);
+	apic->lapic_timer.tscdeadline = ns_to_tsc_deadline(apic, deadline);
 	return true;
 }
 
@@ -1888,7 +1901,6 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
 	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
-	u64 tscl = rdtsc();
 	ktime_t delta;
 
 	/*
@@ -1919,8 +1931,7 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 	 * excessively large due to it an unsigned value.
 	 */
 	delta = ktime_sub(ktimer->target_expiration, now);
-	ktimer->tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
-			      nsec_to_cycles(apic->vcpu, delta);
+	ktimer->tscdeadline = ns_to_tsc_deadline(apic, ktime_to_ns(delta));
 }
 
 static void start_sw_period(struct kvm_lapic *apic)
-- 
2.53.0



