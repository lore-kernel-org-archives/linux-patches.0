Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869860;
	b=20z/pf3D2AQNhGukvQ2YHMVATInl/BwqKu39nmcueFfRPLwaf0oTDmgmf0aTvk4w82FN
	 y1gGZmAMMZG9MeSM5nSD6A6A6KdpRr2vQmwNjIPDwaI5YXajAGBlhBzU1RQXRsZB0O8AR
	 P1weyzapriBHS4Y8AoxDWoLJz0i8oU3f1sHco9Pr29i5lx+bsZl27pkWMc88QuJIK4n2Y
	 /t4/wcRKSBmr+WYXlvvHZD1Fa/WUT0ZWL8E7NVwPo1hU2W514CgwLJQgnKTE3N//CdDZt
	 Z+vijpT0GwEOi4qOrsdEN06s6vaXUX4iU3/Bk7yW5lZ2hUJpIFhL+EhJ4zSBrssRJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/3Gk67M146ioGyzzM72+yZzF6Sn5AKojmy5HtMoPQ4A=;
	b=30QtID+MIBhsT7WST/1ouqPmWscHlJNvfT79T4tMTJ6Jz0WV18QHC4ihpYzniTfmOYAm
	 VXD/Q0ns0S4yfb5ICm+H/Sidg12Rn2fpHcfytr4zKQ4fGPbA84f7m3R/1dRlXqllJx4ww
	 SBJ8uq2MdiJq44S02d0xZkzIUzU9OICVNIjRcCMDz6W9tKZAtvXGI/mWS+/+mkvGEJV4m
	 5TajMfuD1ozFybK1t1flRMSeKBKXGf9hQPoj+09Dr3LZd+DE5kb8Iwr5SossYa9YJ9YVR
	 NdIMDPqgZxWiOBlnBLq5GkVa96No/LmvqyCyBwqiZA9C8IwIqOYIbPOUaSHE5nuMIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c0FdJ8lU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B23C606A338;
	Mon, 21 Dec 2026 16:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c0FdJ8lU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F35B1F000DB;
	Mon, 21 Dec 2026 16:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869859;
	bh=/3Gk67M146ioGyzzM72+yZzF6Sn5AKojmy5HtMoPQ4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0FdJ8lUNzHycsrVrAWgCmCFFas0Uzi9sAE1zTI0oaXzRJeuvueoUSjsXuSqt7Ty/
	 eT6xZA7ySy2tuz53wx+va+eBatlnpNhLC8VdQDG/ob70F/GJiQXLmFXe1kIUhvKekc
	 26l1bwfCjNG45wuqpi8TjdDXhT8LzZ+M60336iy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko Bot <sashiko-bot@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 204/336] KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer IRQ
Date: Mon, 21 Dec 2026 16:52:25 +0100
Message-ID: <20261221155108.113516502@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

commit 1bc9e7a264017c2ee24513581afa69cdeabeb717 upstream.

Don't zero expired_tscdeadline in the common API to reset the APIC timer if
the timer itself was NOT pending.  If the timer wasn't pending, then either
there is no IRQ in-flight and expired_tscdeadline is already zero, or there
is a timer IRQ in the PIR, IRR, or ISR that hasn't been delivered to the
guest, and so KVM needs to preserve expired_tscdeadline to avoid delivering
a timer IRQ before its correct deadline.

Alternatively, KVM could scrape the PIR, IRR, *and* ISR to check if an IRQ
is in-flight, but incorrectly leaving expired_tscdeadline is relatively
benign, *and* only has any impact whatsoever if there ultimately is an IRQ
in-flight to trigger __kvm_wait_lapic_expire().  If expired_tscdeadline
is incorrectly left set *and* there is a colliding non-timer IRQ, KVM will
busy wait (bounded by the host-controlled timer_advance_ns) and perturb the
advancement tuning, but otherwise keeping expired_tscdeadline is benign.
On the other hand, incorrectly clearing can result in KVM violating
architectural guarantees.

Fixes: c876175f4bb8 ("KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC")
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-7-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |   32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1905,7 +1905,7 @@ static void limit_periodic_timer_frequen
 
 static void cancel_hv_timer(struct kvm_lapic *apic);
 
-static void cancel_apic_timer(struct kvm_lapic *apic)
+static bool cancel_apic_timer(struct kvm_lapic *apic)
 {
 	/*
 	 * Cancel the hypervisor timer *before* canceling the hrimter, as KVM
@@ -1918,23 +1918,37 @@ static void cancel_apic_timer(struct kvm
 		cancel_hv_timer(apic);
 	preempt_enable();
 	hrtimer_cancel(&apic->lapic_timer.timer);
+
+	if (!atomic_read(&apic->lapic_timer.pending))
+		return false;
+
 	atomic_set(&apic->lapic_timer.pending, 0);
+	return true;
 }
 
-static void __kvm_lapic_reset_timer(struct kvm_lapic *apic)
+static void __kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 {
 	struct kvm_timer *ktimer = &apic->lapic_timer;
 
-	cancel_apic_timer(apic);
+	/*
+	 * Preserve expired_tscdeadline if the timer itself was NOT pending and
+	 * KVM isn't reloading all APIC state.  If a pending timer IRQ has been
+	 * moved from the timer to the PIR, IRR, or ISR, but hasn't been fully
+	 * delivered to the guest, then the expiration time is still needed by
+	 * kvm_wait_lapic_expire().  If the timer itself was pending, then that
+	 * pending IRQ has been canceled (and apic_timer_fn() already clobbered
+	 * expired_tscdeadline if there was an in-flight timer IRQ elsewhere).
+	 */
+	if (cancel_apic_timer(apic) || is_full_reload)
+		ktimer->expired_tscdeadline = 0;
 
 	ktimer->period = 0;
 	ktimer->target_expiration = 0;
-	ktimer->expired_tscdeadline = 0;
 }
 
-static void kvm_lapic_reset_timer(struct kvm_lapic *apic)
+static void kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 {
-	__kvm_lapic_reset_timer(apic);
+	__kvm_lapic_reset_timer(apic, is_full_reload);
 	apic->lapic_timer.tscdeadline = 0;
 }
 
@@ -1963,7 +1977,7 @@ static void apic_update_lvtt(struct kvm_
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
 				APIC_LVT_TIMER_TSCDEADLINE)) {
-			kvm_lapic_reset_timer(apic);
+			kvm_lapic_reset_timer(apic, false);
 			kvm_lapic_set_reg(apic, APIC_TMICT, 0);
 		}
 		apic->lapic_timer.timer_mode = timer_mode;
@@ -3045,7 +3059,7 @@ void kvm_lapic_reset(struct kvm_vcpu *vc
 	if (!apic)
 		return;
 
-	kvm_lapic_reset_timer(apic);
+	kvm_lapic_reset_timer(apic, true);
 
 	/* The xAPIC ID is set at RESET even if the APIC was already enabled. */
 	if (!init_event)
@@ -3387,7 +3401,7 @@ int kvm_apic_set_state(struct kvm_vcpu *
 		return r;
 	}
 
-	__kvm_lapic_reset_timer(apic);
+	__kvm_lapic_reset_timer(apic, true);
 
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));
 


