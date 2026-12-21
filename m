Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868986;
	b=cwF14GrA2D53HViU7UcK/VBCB0CwjtfHhQtYnEaBNuFDPpU0o2M0XVt4Jp+Kn7380UAr
	 LFb8kzXO4a8uMYOY5Z+f88/Xi0BVhExZt1aUbI9eESKXC8t9PspGKg96ECMujVA7PnLA6
	 dONs0xmUTIu9Sq1khxpZFTAegRKA+zqcKbxLbQNn/TwwGLgXOlkHrM12nzYn66JE01q9v
	 tCSebL5NwE08SEMqNEAvdWcl6ttfgGF3+fgRUTykKF3WWKSEXvww/9JFarM/oVGAe9+y+
	 bqY1J98FWKYqdqFMt1v4fGb+O5ubtFWqpUShgtmFeMVMEy3GPRzmB3xjMMxdQLp5L+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EG/iTsEL40f1awVrVOQLAyrJ8ktzN31ZokKH0ZC6VxU=;
	b=fNk23BTp5ftnhj5IEXQT7qabapuMkuSYnZXveZKamEfPqP4nX1ZYY4/CzHcpeogWvPB1
	 vzkj8zaVmJJC0kPOxKZqO1Jlm9cAbR4CnGsInLM1QEE6L8gHfBi6Pjc4ayVlLWRDUMk8/
	 AaaNpaDPx4eH0Tk2JJTR90EXe3WaB5hqWbjKAkJ7IOtSfNY5CcCBPd+3UYAGxtxilS1CU
	 d0ioYGIzaa6JQX+WpVSU51nSfmDa80gT3m3hdK7WuLJRCIHEpGxYM+f1HDaDQP+DHCTZ0
	 EImwuMNuRrIc68zOwlSDBu0KjBczTXFjTiozusdaUtflhARMNvn85TqxWAQVzGcI3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EshGYrk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD35606A31A;
	Mon, 21 Dec 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EshGYrk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5E51F000D9;
	Mon, 21 Dec 2026 16:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868986;
	bh=EG/iTsEL40f1awVrVOQLAyrJ8ktzN31ZokKH0ZC6VxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EshGYrk0t3VeLi1XMhipQOewb+uHvneI5RVgu15zXykwuhkafoVTtuzdE0ewWN69O
	 uQTn6chubvIWy/PFUrgc0CCph3ypiz3Wu+0AoTXSVSCqv7asiYMSFiXawZPgQUfQGI
	 KkfufVre7vT5MpPs4X4B/Nr8WqiAjX/IAtD61dxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 214/359] KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE
Date: Mon, 21 Dec 2026 16:51:54 +0100
Message-ID: <20261221155111.039154764@linuxfoundation.org>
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
@@ -2817,7 +2817,7 @@ void kvm_set_lapic_tscdeadline_msr(struc
 	if (!kvm_apic_present(vcpu) || !apic_lvtt_tscdeadline(apic))
 		return;
 
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	cancel_apic_timer(apic);
 	apic->lapic_timer.tscdeadline = data;
 	start_apic_timer(apic);
 }


