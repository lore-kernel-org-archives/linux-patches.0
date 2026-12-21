Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868991;
	b=lMqWbUor5WNz3+1BAm39yx4QvAh8pfE/hLB0LophRgIX/9P3LDSdVtddh9pvgPM9dJPA
	 miVc5lirmS29eHlQsyHDeV12QSHnypgmVlf/xWom4VYS4ySUbgBcCRqYA0ydYGhvQZZGA
	 2Wnoy8weqUK5Zw2yrLqWIub7X7NtK/U5oc6kHv7DlWu+4Sa4N4wNOlHXlsyfdz9fz1ckH
	 IreEQitwIkhRgY2KAV7RhTS70N6s5HZWtqtCtdV6KUPKJT1Y1WUiFcvnSR+jr/P8AlxqM
	 MF5jykigMpzFYn773oeVnft6+LWZP6DJl7gUimhqXbhgN6laARdijuSCfBIwjtbptKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0e/Iir+I4wEyqBTFbFnzFzE20xFyY+92NH4PtdJXKk=;
	b=MzEeULpszONlPoNfgEf+0j+0crrWdGX1hpOzoyY3TQwrprGeIBGYy4PVi+grCbS7lDpw
	 s/va4ON/NwneksyLUawhr/1HHOWV4P4Mj/UjlMSY4u1FhY7+4SBzm/VVTm0fmt4CtUyD1
	 VdXJeeWgHTu8twPIEK7cfomp9oB2xpet9b2oUqcDuruky2nKC7qkStH5Ea7GuPnKUxTYM
	 2Bh4kS75Ja3kpC6Ep+Su2CkQv87CdkIiAFn4pbiaDTFHGny5zm2fu4ukK7Gasw3Vl8QHl
	 0vtgznLYq8/3FYzNCnbbNCC4QNYMF7Fp/C62TZbbg9JpeGyDiQfuJ39jRqvijTwnlPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eBheoVYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3A5606A33D;
	Mon, 21 Dec 2026 16:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eBheoVYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A5B1F000DA;
	Mon, 21 Dec 2026 16:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868991;
	bh=l0e/Iir+I4wEyqBTFbFnzFzE20xFyY+92NH4PtdJXKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBheoVYjHoNKxnnFiqZAeNcyBUQUNT+Xt7ZcunFwdG3yyWNhjxsvKhXLifSB5agpJ
	 11y+5RsvMypUuJq4Kv/opsby2VD9xXYO9CW4pMQgzDxixCSiM/gaKnMOMDojm5wbwy
	 hdeke4k79Eu6/CgVsE4iASbpd6ZogcqxEE7W+wlo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 216/359] KVM: x86: Fully reset APIC timer when disarming/postponing deadline/expiration
Date: Mon, 21 Dec 2026 16:51:56 +0100
Message-ID: <20261221155111.083083061@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

commit f5619e3f3af376b4eb1fc4b1f63875b9508620bb upstream.

Fully reset the APIC timer metadata when disarming or postponing the
deadline/expiration in response to a write to TMICT or the TSC Deadline MSR,
as there is zero reason to risk bleeding state from the old instance into
the new instance.  E.g. expired_tscdeadline could be set by a racing
apic_timer_expired() and tscdeadline could be leftover when in one-shot or
periodic mode.

Purge all of the state after canceling the timer to harden against goofs,
and to make it easier to understand that the metadata is _supposed_ to be
computed every time the timer is armed.

Deliberately keep cancel_apic_timer() so that it can be used when updating
the divide count, as writes to the TDCR need to cancel the backing timer so
that it can be safely reprogrammed, but should not clear pending timer IRQs.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-8-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |   24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1901,7 +1901,7 @@ static void limit_periodic_timer_frequen
 
 static void cancel_hv_timer(struct kvm_lapic *apic);
 
-static bool cancel_apic_timer(struct kvm_lapic *apic)
+static void cancel_apic_timer(struct kvm_lapic *apic)
 {
 	/*
 	 * Cancel the hypervisor timer *before* canceling the hrimter, as KVM
@@ -1914,30 +1914,28 @@ static bool cancel_apic_timer(struct kvm
 		cancel_hv_timer(apic);
 	preempt_enable();
 	hrtimer_cancel(&apic->lapic_timer.timer);
-
-	if (!atomic_read(&apic->lapic_timer.pending))
-		return false;
-
-	atomic_set(&apic->lapic_timer.pending, 0);
-	return true;
 }
 
 static void __kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 {
 	struct kvm_timer *ktimer = &apic->lapic_timer;
 
+	cancel_apic_timer(apic);
+
 	/*
-	 * Preserve expired_tscdeadline if the timer itself was NOT pending and
+	 * Preserve expired_tscdeadline if the timer itself is NOT pending and
 	 * KVM isn't reloading all APIC state.  If a pending timer IRQ has been
 	 * moved from the timer to the PIR, IRR, or ISR, but hasn't been fully
 	 * delivered to the guest, then the expiration time is still needed by
-	 * kvm_wait_lapic_expire().  If the timer itself was pending, then that
-	 * pending IRQ has been canceled (and apic_timer_fn() already clobbered
+	 * kvm_wait_lapic_expire().  If the timer itself is pending, then that
+	 * pending IRQ is being dropped (and apic_timer_fn() already clobbered
 	 * expired_tscdeadline if there was an in-flight timer IRQ elsewhere).
 	 */
-	if (cancel_apic_timer(apic) || is_full_reload)
+	if (atomic_read(&ktimer->pending) || is_full_reload)
 		ktimer->expired_tscdeadline = 0;
 
+	atomic_set(&ktimer->pending, 0);
+
 	ktimer->period = 0;
 	ktimer->target_expiration = 0;
 }
@@ -2613,7 +2611,7 @@ static int kvm_lapic_reg_write(struct kv
 		if (apic_lvtt_tscdeadline(apic))
 			break;
 
-		cancel_apic_timer(apic);
+		kvm_lapic_reset_timer(apic, false);
 		kvm_lapic_set_reg(apic, APIC_TMICT, val);
 		start_apic_timer(apic);
 		break;
@@ -2831,7 +2829,7 @@ void kvm_set_lapic_tscdeadline_msr(struc
 	if (!kvm_apic_present(vcpu) || !apic_lvtt_tscdeadline(apic))
 		return;
 
-	cancel_apic_timer(apic);
+	kvm_lapic_reset_timer(apic, false);
 	apic->lapic_timer.tscdeadline = data;
 	start_apic_timer(apic);
 }


