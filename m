Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869857;
	b=BiRME31uJSgjryKstwoMX/VIKg05rLlhGmLz4R5j/xItSIllZYxLwHwh33/ypAdzXcd6
	 MlnIgK6AAnoPh2V+mMoG5pdbHFmDOBWKYRj+3ITIZzQK/dcDTJMXhK6HPFC9XAU5dgQ/u
	 sNiW1gb6m71qowwFAhJ8xJEu/RumJ0WNAYTHyiIKKDI5ZQhcZnAuUTYj0Y8KCCvLIBkH2
	 3yNPaes2eM0u4ulP31ut814Ro8A5aJreIBc1PI52w8N7K5eBSEKcWWCDSJFTd84AES5UW
	 pZ39gYyqDbxLtQMlrh7Q/7/pskHgLZMbfXF51jnClYdrhCD5lHc5E0QXornmiD9KcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UfYchnaNWc5RgrSdMs5UGVLdeDtLK1XouqVW/WI1ido=;
	b=otoHEElqkGazPS1J/mhyfRtxEe6B/RKZm1CFFjWudVugReZR50rQQoMlG4ixisx6uGbz
	 ds8D+tIdEt4K0APxqGhRgF/oSzlgOkDD5C5kUTsTvWADLJvWiosAot/PjAg4p3pIYrDma
	 zqHz+k8Dr6dcLaIQHJZDrTU3IQfgi/4ZLoqobsgcrPcWCs+rLkblPYsJKttSC41TBsflu
	 Ctg2qkvv8v5pIFpcsXMroAfOJd5AeJCsqgi9Hf6CUf7O4lJzJ7MG6uzslf+0Zaj/r6Lti
	 RoZmrqk8w6bzA97f0xwOV7vE9S5YYyWfmwDI9xTqzpCsxxtv/1UWKGioTrNetLA2PQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFie3ynt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D324606A333;
	Mon, 21 Dec 2026 16:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFie3ynt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D9C1F000D9;
	Mon, 21 Dec 2026 16:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869857;
	bh=UfYchnaNWc5RgrSdMs5UGVLdeDtLK1XouqVW/WI1ido=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFie3yntLhVorYYQCeOXNcthklZ78GVLuDWTqsOni+2JRJHhZy2T1owNKHOwPN6ya
	 jdeR/y/qDZoySXI33rZ6Miu+wP0+ZF2FSDG1G0MnLmnhiPGU6QMaoqHQkwUhuNYiEi
	 Am3wQP+Q5mS+UJibVq0TY5dMSZaiSEBubeCy6dlU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 203/336] KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE
Date: Mon, 21 Dec 2026 16:52:24 +0100
Message-ID: <20261221155108.090556219@linuxfoundation.org>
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

commit e097350cc32c719e38e8357ae17538cc321d174a upstream.

Cancel the hypervisor timer (if it's active), not just the hrtimer (again,
if it's active) on writes to the TSC Deadline.  I.e. give deadline mode the
same treatment that commit e898da784aed ("KVM: LAPIC: Write 0 to TMICT
should also cancel vmx-preemption timer") gave to one-shot and periodic.

Except for preemption+migration edge cases, the bug is benign because KVM
will ultimately cancel the hypervisor timer anyways, as start_hv_timer()
will bail on tscdeadline==0, and start_sw_timer() cancels the hypervisor
timer if necessary.  However, if the vCPU is preempted and migrated to a
different pCPU, and using the hypervisor timer because impossible in the
meanwhile (e.g. because APICv was activated with posted timers), then it's
possible for kvm_lapic_restart_hv_timer() to fall back to the hrtimer and
incorrectly leave it running.

Explicitly cancel the timer so that the logic around arming and disarming
the APIC timer is as consistent as possible for all modes, and to fix the
edge case around task migration.

Note, at first glance, it _looks_ like using cancel_apic_timer() adds a
potentially unwanted change in behavior with respect to pending timer IRQs.
In reality, it's a similar mess of confusion: __start_apic_timer() purges
all pending IRQs too.

Regarding purging pending timer IRQs, it's not strictly necessary, and is
arguably flat out wrong.  The SDM explicitly states that disarming the
timer does NOT prevent in-flight IRQs from being delivered:

  If software disarms the timer or postpones the deadline, race conditions
  may result in delivery of a timer interrupt associated with the original
  deadline. If the deadline has been postponed, software can identify such
  interrupts by reading the time-stamp counter and comparing its value to
  the new deadline.

However, while dropping IRQs is rarely a good thing and somewhat dubious in
this case, there is value in doing so when switching between modes, which
is where the code in cancel_apic_timer() came from, thanks to commit
619f51da0979 ("KVM: LAPIC: Drop pending LAPIC timer injection when canceling
the timer").  When disarming or postponing the timer without changing modes,
preserving an in-flight IRQ is relatively safe.  E.g. expired_tscdeadline is
still valid even if the new desired deadline has changed.  But for the case
where the mode itself is changing, preserving an in-flight IRQ could confuse
KVM itself as to why an APIC timer IRQ is pending/firing.

Fixes: ce7a058a2117 ("KVM: x86: support using the vmx preemption timer for tsc deadline timer")
Cc: stable@vger.kernel.org
Cc: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-6-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2818,7 +2818,7 @@ void kvm_set_lapic_tscdeadline_msr(struc
 	if (!kvm_apic_present(vcpu) || !apic_lvtt_tscdeadline(apic))
 		return;
 
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	cancel_apic_timer(apic);
 	apic->lapic_timer.tscdeadline = data;
 	start_apic_timer(apic);
 }


