Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911720;
	b=LhPH647KOFjV8XYOzfQx7QoKNmWm/H6xFGNA5XRpp7OwPnMct84KHDjpYIsY76rNv+c8
	 xdZQjkkmK1+UrlIq4bq86nsu2B+ku2YBxCjHxJKs5D0JEPQXAQwHzsAWKJ3nnBUC6PCvO
	 lk96Th+uPoej7VLx7KcCWt/GYeWqpE/cMyb1dm/dGv4pEJUbPLphS9ZDG3R+Yf6REjdJD
	 HQ5gGkT5DjFwXGYgNk5CYTuCR+AH2NcMyg3HXfwFI2NOauAtxPiF5OZaYJ4APPAa918Zk
	 N28BtFXv8sSZwSycacsRuoDLV3fM3xqiwz0zW/GG04w6RoP4SIQgEkCdeKo54pTl6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YzBvUeAn+8RwMuD4T4B0fZ22SHZxv55HOjcu1zmvQzc=;
	b=C2SwdNq4WZSyzFiXCvNj2P7V74YzZVlVWKS9P7XIudArqz9zdN9hOs/VMVWKbb+iwTvc
	 eq1WbISdFmDTOBPfKkdfnYTSVWuylYO0+dLjB7cD5F4+HdztDeq6grYWglqhpdrU5oR/m
	 wWPXwOtrmWoD5l5WBLmJzJp4j58zudch7Lx2Z0swGfEmvcbht3xOCfx9qweX0tRdZA4I1
	 dUBGL7/557O6JStCS45RCobXle9RX9NQwjNJbKGIdEV4CUucJ7BavOQajbb8QmGv/oT6b
	 WHVhCfhzkpFs41CNjADDYWqvWoJiJTKRmH4N4lpJvrwoffixBepFrY/GmRgucozwlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=czKUMFSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2934606A32D;
	Thu, 10 Dec 2026 14:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=czKUMFSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096651F0092B;
	Thu, 10 Dec 2026 14:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911719;
	bh=YzBvUeAn+8RwMuD4T4B0fZ22SHZxv55HOjcu1zmvQzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=czKUMFSjPZi9doLek8om0tRNSL7ANAjgODp8lENpx1CzpN2cT7nFmAghFpF+XAJ62
	 FcDjdvb4ebG9UrThvuBgLNRMiRdpX84GZPHMTeF6+trd4+lNJmUZSm5hjU4XNVeHk8
	 564RxcPFrToEx66ckep7IWCJqSnNJQIkjE2RbWJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Jim Mattson <jmattson@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 020/588] x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isnt in-use
Date: Thu, 10 Dec 2026 14:31:32 +0100
Message-ID: <20261210134032.524159700@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ Upstream commit 28743b52a883547367ca1a8de86ecbc30fd9a660 ]

When updating a guest FPU's XFD, manually clear affected XSTATE_BV[i] state
if the FPU isn't in-use, otherwise a subsequent load of the guest's FPU
may trigger an #NM due to XSTATE_BV[i] being stale with respect to the XFD
value loaded in hardware.

  Oops: unexpected #NM exception: 0000 [#1] SMP
  CPU: 63 UID: 1000 PID: 1139 Comm: guest_xfd_nm Tainted: G        W
  Tainted: [W]=WARN
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 0.0.0 02/06/2015
  RIP: 0010:restore_fpregs_from_fpstate+0x36/0xa0
  Call Trace:
   <TASK>
   fpu_swap_kvm_fpstate+0x64/0x130
   kvm_arch_vcpu_ioctl_run+0x334/0x21e0 [kvm]
   kvm_vcpu_ioctl+0x2c7/0x960 [kvm]
   __x64_sys_ioctl+0x90/0xd0
   do_syscall_64+0x9c/0x4d0
   entry_SYSCALL_64_after_hwframe+0x4b/0x53
   </TASK>

Arguably, failure to ensure the FPU is loaded is a KVM bug, but addressing
that issue is non-trivial due to quirks in KVM's uABI.  KVM saves/restores
INIT and SIPI events via MP_STATE (where valid states are RUNNING, HALTED,
SHUTDOWN, WFS, etc.) instead of saving/restoring the raw INIT/SIPI events.
To avoid losing pending INIT/SIPI events, KVM processes pending INIT/SIPIs
when userspace is getting MP_STATE, i.e. outside of the KVM_RUN flow and
thus outside of kvm_arch_vcpu_ioctl_run()'s kvm_{load,put}_guest_fpu() pair.

Combined with KVM's emulation of VMX's VM-Exit MSR load/store lists (when
the vCPU is running nested), KVM will inadvertently trigger an emulated XFD
write when emulating an INIT VM-Exit outside of KVM_RUN:

  kvm_arch_vcpu_ioctl_get_mpstate()
    -> kvm_apic_accept_events()
      -> vmx_check_nested_events()
        -> nested_vmx_vmexit(vcpu, EXIT_REASON_INIT_SIGNAL, 0, 0)
          -> load_vmcs12_host_state()
            -> nested_vmx_load_msr(vcpu, vmcs12->vm_exit_msr_load_addr, vmcs12->vm_exit_msr_load_count)
              -> kvm_set_msr(vcpu, MSR_IA32_XFD, 0x40000)
                -> kvm_set_msr_common()
                  -> fpu_update_guest_xfd(&vcpu->arch.guest_fpu, 0x40000)

Unconditionally doing kvm_{load,put}_guest_fpu() around INIT emulation when
handling KVM_GET_MP_STATE would fix this specific variant, but the nVMX MSR
load/store lists are problematic in general and can be reached by even more
subtle methods outside of KVM_RUN.  E.g. if userspace disables VMX entirely
by stuffing MSR_IA32_FEAT_CTL via KVM_SET_MSRS or KVM_SET_ONE_REG while L2
is active, then KVM will force the vCPU out of L2 via a (non-architectural)
nested VM-Exit.  For now, fix the immediate, urgent issue, and temporarily
defer a more complete fix for the KVM mess.

Deliberately handle the !in_use case separately in anticipation of fixing
another, similar bug for the in_use=true case.  If the guest FPU isn't in
use, i.e. isn't associated with the current task (or *any* task), then
locking the FPU regs and checking TIF_NEED_FPU_LOAD is meaningless and
unnecessary, and trying to juggle TIF_NEED_FPU_LOAD vs. in_use in the same
flow makes the entire mess inscrutable.

Similarly, duplicate the fpstate->xfd update as well (although this one is
unfortunately more likely to be permanent).  If the FPU is in-use, then XFD
needs to be updated *after* locking the FPU, otherwise trying to load FPU
state saved with the old XFD using new XFD will #NM if the old state
contains valid data for any newly-disabled features.

Fixes: b45f72177594 ("x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state whenever XFD[i]=1")
Reported-by: Stefan Teodorescu <fane@google.com>
Suggested-by: Stefan Teodorescu <fane@google.com>
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Chris Mason <mason@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: David Woodhouse <dwmw2@infradead.org>
Cc: Jim Mattson <jmattson@google.com>
Acked-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119001506.64568-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/fpu/core.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 023f0f8da527b..c098cb1d9215b 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -325,13 +325,24 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 		return;
 	}
 
-	fpregs_lock();
-
 	/*
 	 * KVM's guest ABI is that setting XFD[i]=1 *can* immediately revert the
 	 * save state to its initial configuration.  Likewise, KVM_GET_XSAVE does
 	 * the same as XSAVE and returns XSTATE_BV[i]=0 whenever XFD[i]=1.
 	 *
+	 * If the guest's FPU state isn't in-use, i.e. if the host FPU state is
+	 * active, then the guest FPU isn't associated with the current task and
+	 * *can't* be resident in hardware.  Update the in-memory guest fpstate
+	 * and clear all disabled components to prevent an #NM on XRSTOR if/when
+	 * the guest FPU is next loaded into hardware.
+	 */
+	if (!fpstate->in_use) {
+		fpstate->xfd = xfd;
+		fpstate->regs.xsave.header.xfeatures &= ~xfd;
+		return;
+	}
+
+	/*
 	 * If the guest's FPU state is in hardware, just update XFD: the XSAVE
 	 * in fpu_swap_kvm_fpstate will clear XSTATE_BV[i] whenever XFD[i]=1.
 	 *
@@ -339,13 +350,13 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 	 * disabled components in XSTATE_BV now, or a subsequent XRSTOR will
 	 * attempt to load disabled components and generate #NM _in the host_.
 	 */
+	fpregs_lock();
+	fpstate->xfd = xfd;
+
 	if (xfd && test_thread_flag(TIF_NEED_FPU_LOAD))
 		fpstate->regs.xsave.header.xfeatures &= ~xfd;
 
-	fpstate->xfd = xfd;
-	if (fpstate->in_use)
-		xfd_update_state(fpstate);
-
+	xfd_update_state(fpstate);
 	fpregs_unlock();
 }
 EXPORT_SYMBOL_GPL(fpu_update_guest_xfd);
-- 
2.53.0



