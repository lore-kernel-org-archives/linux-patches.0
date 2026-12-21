Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869865;
	b=kaTehR7+aPVxNg4Z5FL5/DuXWpULHzuFmIJaKY9DCUxbLxdB4GIoT/19oaBMTmgoH0GG
	 Ls1VRKoB91m7e/FiJUFqoaw+HXhEDdelU5/WVGoA2+XFea/IAi9gULqevNzJTzhIfnDbE
	 j+J81zK3Q6aBPEYh8+tV5+WU2d/BPEdoWwu+rXxGKTl8S/B2f4NzuWBOF6DNYxaHo+5Mh
	 FaGKxQlPI5oSmciFQYkOk4b4xWnuE2MptlrG0cx458knYdRUGidSKD1SQ+99pUSUeulA+
	 i0XLKh1TUCatvSX6HxF2xjKWbFjVSnR6bPRnYTlgaTn2GAurTb3lGOQefGTgSqp9/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zUiWzNNI8e4G9hwlYcL20vl+ZWRT1HLFQJiumkYxzO4=;
	b=DU+V1puoUoK+Rm8OpVl/eLWfaUIVYmgYyn9oU1UO3CojWzQ0UDtxYaUgPL7cKcJR53/9
	 xKo+/1zkC8VQSPpgMEuV5vx1Y45p7HPaFzL+CYMwBqSmN7qDe/kKPOgOnj9sDkhvTLp74
	 FF+7zWw4Y8n4zoRgUXVMFhvPGtYQfpQnnm5GSF+8vja0fCG6f6XfhZNi58Y98z5DvoOE0
	 VZHCM9F4Vp9dIsRG8idEgR9uJdImM1A7EVIXn4dHmuvVnQudh6DT5JP1+j4RtqXdKyfhh
	 8PpKYdLkWRWty0kif5KCqmo15F0C4XAdbdVg8hk5Hh0wBocFeSYVjZjhbCUNAdp+oJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mH/ehytt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE15606A31A;
	Mon, 21 Dec 2026 16:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mH/ehytt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8FD1F000D9;
	Mon, 21 Dec 2026 16:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869864;
	bh=zUiWzNNI8e4G9hwlYcL20vl+ZWRT1HLFQJiumkYxzO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mH/ehyttmTFP/qLc2MKzggdChdBRKPZ3c3G/5jzp/2hr100FWJxid8E3m8yyxMehy
	 PCL0I2FnJEPTMrg9tvV7QgMRzO/q2y7CjFYApmoNgOc14MWVx6McK9QC05eTm+Hh8P
	 mIndOz6T974y40Y32nqeWcrGnt1pgBn2vfZusUC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 206/336] KVM: x86: Cancel the HV timer when updating the divide count
Date: Mon, 21 Dec 2026 16:52:27 +0100
Message-ID: <20261221155108.161687495@linuxfoundation.org>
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

commit ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6 upstream.

When updating the divide count in response to a TDCR write, cancel the
backing host timer regardless of whether the APIC timer is using the HV
timer or an hrtimer.  KVM needs to ensure the hrtimer is canceled before
"restarting" the timer, otherwise KVM could clobber hrtimer's rbtree if
the hrtimer expires while it's being (re)programmed on a different pCPU.

If the new target expiration would cause start_hv_timer() to fail, e.g. due
to a too-large deadline, and the vCPU is preempted and migrated multiple
times between updating the expiration and reprogramming the timer, it's
possible for KVM to modify the hrtimer after its been already been armed,
resulting in KVM corrupting the rbtree.

  pCPU0                                | pCPU1
  -------------------------------------+-------------------------------------
  hv_timer_in_use = true
  kvm_lapic_reg_write(APIC_TDCR)       |
    hrtimer_cancel() # no-op           |
    update_target_expiration()         |
    <preempted, migrated to pCPU1>     |
                                       | kvm_arch_vcpu_load()
                                       |   kvm_lapic_restart_hv_timer()
                                       |     start_hv_timer() # returns -ERANGE
                                       |     start_sw_timer()
                                       |       cancel_hv_timer()
                                       |       hrtimer_start()
                                       | <preempted, migrated to pCPU0>
                                       |
                                       | __run_hrtimer()
                                       |   <unlocks hrtimer base>
                                       |   apic_timer_fn()
  restart_apic_timer()                 |
    start_hv_timer() # -ERANGE, again  |
    start_sw_timer()                   |
      start_sw_period()                |
        hrtimer_start()                |
          <enqueues in pCPU1's rbtree> |
                                       |     hrtimer_set_expires()
                                       |     <corrupts pCPU1's rbtree>

For obvious reasons, use cancel_apic_timer() to ensure the hrtimer isn't
rearmed due to falling back from the HV timer.

Fixes: c301b909e4b9 ("KVM: LAPIC: Apply change to TDCR right away to the timer")
Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-9-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2627,7 +2627,7 @@ static int kvm_lapic_reg_write(struct kv
 		update_divide_count(apic);
 		if (apic->divide_count != old_divisor &&
 				apic->lapic_timer.period) {
-			hrtimer_cancel(&apic->lapic_timer.timer);
+			cancel_apic_timer(apic);
 			update_target_expiration(apic, old_divisor);
 			restart_apic_timer(apic);
 		}


