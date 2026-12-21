Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868976;
	b=pckE4fqM4rjbIlHOh7zzLlblmBFh7sOBQ7JrVA+4Ej8APNKyn1jILFFmqJVpDiVUkwe4
	 Z9YmGTomABJUWoZjINJ34Cpl6LD33b5/lFKGOlBm/SKNKBEHDgZE5Vy7tNewtm3TVl7M7
	 EGtO+b+AYcqfg/7VxfgZGHOGE+KuWRqacQzMGUmeFP4et0oxagYe73cbhz3GeDnMoc33C
	 woan50trD/o2Hr9ajFCTeshQrwB7kxQ7pu2iMixfEqgBLHnRDHQTm5C3SxUspi1tYVsXb
	 4y5CIj+o57t7duhByB7G3BQnV+Wrx/X3+dvQhmkZLwHKpcJXx0TCC2Z1ha3D1iDNnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OiQm3/ta6DPgcCuaJa8yr7tCfFXKqiS7+xE9xFpBptE=;
	b=IHZ6sEOcsFOuuwlJYUjTMRMUiFUQtgykOkDMZYrgqmk7C9jwH3WoIny2OXw8ZACZzm6H
	 WeR/akFbKlQ+ycNTGUklt8NFej7G+MUfebM3DJpqeOA2PzCJ/KxX4R06XTPckVQjVHqA5
	 ERu7hgohzuTiWYab3Aw/NkJixUNrUmOjTrvDf90hrRTdXgppZgXBzhjpTExin/mHDBdtw
	 5q/PJD4R1WZXNHLfJ5CsyIppFqePSYvJss7FPYO0Gvwm3YLEMSLz+tH+2lzdKz1Q6civk
	 k8Rz62//Y/rzvZg0CP8o8qRNx82yXS0J1JCdC7gqX3KfcoX6b5xbQP6h6/twgVfpmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LaZtqCaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F28606A31A;
	Mon, 21 Dec 2026 16:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LaZtqCaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF251F000D9;
	Mon, 21 Dec 2026 16:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868976;
	bh=OiQm3/ta6DPgcCuaJa8yr7tCfFXKqiS7+xE9xFpBptE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LaZtqCaj8a33x7EiSWdlK0gkBFv9tNMyAgb4Yo15SJUIrHyxhGzqRxdQsGwu7IC2x
	 kBnjB6eHN0lmD/YZwpej57gOp9NJU5C21SQEloDVfUWRlERR8VJ/Zg9kGoaO+7v6gN
	 oq/1NIiFhC87FMUG6PjHoJIvfKEUR7dcpPawFDd8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyeongmin Kim <hareh4ru@gmail.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 210/359] KVM: x86: Dont fall back to hrtimer when switching from hrtimer to hv timer
Date: Mon, 21 Dec 2026 16:51:50 +0100
Message-ID: <20261221155110.948404299@linuxfoundation.org>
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

commit b627ad50646383ca9305ca7b2e97bff6580ca448 upstream.

When switching KVM's local APIC timer from hrtimer *back* to the hypervisor
timer, never fall back to an hrtimer as the hrtimer is already running with
the desired/correct expiry.  KVM explicitly switches to the hv timer only
when scheduling in a vCPU that was blocking and was using the hv timer
prior to its task being scheduled out.  Because the hv timer runs only when
in the guest, KVM switches to the hrtimer before scheduling out the vCPU,
and so either the hrtimer (and vCPU's local APIC timer) has expired, or it
already is programmed correctly.

Attempting to reprogram the *running* hrtimer is especially problematic if
the timer expires while the vCPU is being scheduled back in, and the guest
is using the APIC timer in periodic mode.  If apic_timer_fn() races with
start_sw_timer() and specifically the handling of HRTIMER_RESTART, then KVM
can effectively corrupt hrtimer's tree. Because hrtimers processes timers
in sorted order, timers "behind" KVM's timer won't run until KVM's expiry
is reached.  If KVM's "bad" expiry is in the distant future, it can stall
hrtimers long enough to trigger the NMI watchdog and panic the host.

Duplicate the early check for a pending timer even though it's tempting to
add a helper, as there are multiple related cleanups that can and will be
done on top.

Fixes: a749e247f745 ("KVM: lapic: reorganize restart_apic_timer")
Cc: stable@vger.kernel.org
Reported-by: Kyeongmin Kim <hareh4ru@gmail.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2397,7 +2397,14 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic
 
 void kvm_lapic_switch_to_hv_timer(struct kvm_vcpu *vcpu)
 {
-	restart_apic_timer(vcpu->arch.apic);
+	struct kvm_lapic *apic = vcpu->arch.apic;
+
+	guard(preempt)();
+
+	if (!apic_lvtt_period(apic) && atomic_read(&apic->lapic_timer.pending))
+		return;
+
+	start_hv_timer(apic);
 }
 
 void kvm_lapic_switch_to_sw_timer(struct kvm_vcpu *vcpu)


