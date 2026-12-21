Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869116;
	b=od6HcQq0jAWPojQIPmFtvdlnyHCJ5tuPbN0t64fI6a29DR5IrQ1B8bSXKc6LvLHBJq2i
	 eETIWoi5sX2Lqo5sN1XfTSlkPH2e4Ag6MfBJKSuf/kXATYySmE2YuqM2YyeOo4IXASUcg
	 RKrWiLIxl80N4RqnJrBCBAevLPQMobpgfJps+5iozamyKMel35GA6hJC34iqwav7mU+gU
	 T+Ab15ZddmCV5gwBp1zu0FcWclHe/SL0Q4aa1APS8lwx1BHHW8RtagqTVUXPZJ8F+uHh7
	 tsHRG+KSwThu1n5ng2Mmcwoo1LpUwyRHWpVgsRgfEfrKBEHrBuInNQIj0IICAWe8ooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fkrm0Js1TZ9iejtMC1dbEttXdhlxz9VmmXk6JD6DcGA=;
	b=U4OERn1lowIVWNBllfoQgrocShP2trxN0wZ05VtoU52OtQLfyv4aZNkaC4umYEGhfeTr
	 zT+sT06xpbiKECvkVoC/IdwHfm/SmYPr1brYTUEw5qL0l/W4dBy97hX314dpqmPoRqpqN
	 Ad/SVu1wm94VkRKm9qLE0+YBM5CN8ttsqylRxerjjvKONUGhxfXtA+0WsFxhbr+MWgCu8
	 nm8XHAZvdJJqpOYKxC/+KaLCbjrlvf+mQtOv4EgEg0yAo1YR4+I8k1mmDj1RqCdrySBKa
	 HpRcifE4f4VOGlsZRd/ewSqVtqMdSx2g/5TC0T3oX2R0MgvHI5OLhjct9COZVrm4AhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhjiuDcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A986F606A336;
	Mon, 21 Dec 2026 16:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhjiuDcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC52F1F000D9;
	Mon, 21 Dec 2026 16:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869116;
	bh=fkrm0Js1TZ9iejtMC1dbEttXdhlxz9VmmXk6JD6DcGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhjiuDcLz3YObHM+EQQ4nlgxADSz2jCeLtIH3n6v5DDikN2Azvif+GX1V9ZPlKgzy
	 19xvzEZSDaZQv4yQGlVFNF75HgoNiNxfmjxh0ZvC/xuVyrcmwftRjQN6znX23f0zBP
	 Aub4YuchjGS6Rt9BYocpsX8e5zhsLDwwBE8WLa0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 223/359] KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
Date: Mon, 21 Dec 2026 16:52:03 +0100
Message-ID: <20261221155111.240589055@linuxfoundation.org>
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

From: Dan Carpenter <dan@pereq.eu>

commit 5dad65aaafc66ecba797d09b6cbd05f48998b2ed upstream.

A VMM can offer FEAT_TCR2 to a guest but hide FEAT_S1PIE or FEAT_S1POE,
for example to keep the VM migratable.

But the complication is that the guest can still write to the PIE, POE
and E0POE bits in TCR2_EL1, and when those bits are set the CPU uses
the permission registers.  So the guest runs with the permissions that
another VM left in PIR_EL1, PIRE0_EL1 and POR_EL1, or with the VMM's
POR_EL0.  By checking which accesses fault, the guest can work out
another VM's permission settings.  This is a kind of small information
leak.

Currently, KVM doesn't save or load PIR_EL1, PIRE0_EL1, POR_EL1 and
POR_EL0 for a guest where S1PIE or S1POE is hidden.  After this patch,
KVM switches these registers whenever the CPU has the feature, even for
a guest that doesn't have it: PIR_EL1, PIRE0_EL1 and POR_EL1 when the
vcpu is loaded and put, and POR_EL0, which the VMM uses, on every guest
entry and exit.  For a guest that doesn't have the feature, KVM loads 0
instead of the guest's value.  A permission of 0 allows no access, so if
the guest sets PIE, POE or E0POE anyway, the accesses all fault and the
information leak is gone.

Fixes: 58627b722ee2 ("KVM: arm64: Make PIR{,E0}_EL1 UNDEF if S1PIE is not advertised to the guest")
Fixes: b86c9bea6349 ("KVM: arm64: Save/restore POE registers")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261202-nv-tcr2-v4_send-v4-2-6baf9cfdae8e@pereq.eu
[maz: slightly simplify the effective register value handling]
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |   37 +++++++++++++++++++----------
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c         |   12 +++++----
 2 files changed, 32 insertions(+), 17 deletions(-)

--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -16,8 +16,6 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 
-static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt);
-
 static inline struct kvm_vcpu *ctxt_to_vcpu(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu = ctxt->__hyp_running_vcpu;
@@ -59,7 +57,7 @@ static inline void __sysreg_save_common_
 	*ctxt_mdscr_el1(ctxt)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
+	if (system_supports_poe())
 		ctxt_sys_reg(ctxt, POR_EL0)	= read_sysreg_s(SYS_POR_EL0);
 }
 
@@ -109,6 +107,21 @@ static inline bool ctxt_has_s1poe(struct
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * A guest can turn on TCR2_EL1.PIE, POE or E0POE even when the feature is
+ * hidden from it.  Give it permissions of 0, which allow no access, instead
+ * of whatever another context left in the registers.
+ */
+static inline u64 ctxt_effective_s1pie_reg_val(struct kvm_cpu_context *ctxt, enum vcpu_sysreg reg)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1pie(ctxt) ? 0 : ctxt_sys_reg(ctxt, reg);
+}
+
+static inline u64 ctxt_effective_s1poe_reg_val(struct kvm_cpu_context *ctxt, enum vcpu_sysreg reg)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1poe(ctxt) ? 0 : ctxt_sys_reg(ctxt, reg);
+}
+
 static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
@@ -141,12 +154,12 @@ static inline void __sysreg_save_el1_sta
 	if (ctxt_has_tcrx(ctxt)) {
 		ctxt_sys_reg(ctxt, TCR2_EL1)	= read_sysreg_el1(SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
 			ctxt_sys_reg(ctxt, PIR_EL1)	= read_sysreg_el1(SYS_PIR);
 			ctxt_sys_reg(ctxt, PIRE0_EL1)	= read_sysreg_el1(SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
+		if (system_supports_poe())
 			ctxt_sys_reg(ctxt, POR_EL1)	= read_sysreg_el1(SYS_POR);
 	}
 	ctxt_sys_reg(ctxt, ESR_EL1)	= read_sysreg_el1(SYS_ESR);
@@ -202,8 +215,8 @@ static inline void __sysreg_restore_comm
 	write_sysreg(*ctxt_mdscr_el1(ctxt),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
-		write_sysreg_s(ctxt_sys_reg(ctxt, POR_EL0),	SYS_POR_EL0);
+	if (system_supports_poe())
+		write_sysreg_s(ctxt_effective_s1poe_reg_val(ctxt, POR_EL0), SYS_POR_EL0);
 }
 
 static inline void __sysreg_restore_user_state(struct kvm_cpu_context *ctxt)
@@ -240,13 +253,13 @@ static inline void __sysreg_restore_el1_
 	if (ctxt_has_tcrx(ctxt)) {
 		write_sysreg_el1(ctxt_sys_reg(ctxt, TCR2_EL1),	SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIR_EL1),	SYS_PIR);
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIRE0_EL1),	SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIR_EL1), SYS_PIR);
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIRE0_EL1), SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
-			write_sysreg_el1(ctxt_sys_reg(ctxt, POR_EL1),	SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_effective_s1poe_reg_val(ctxt, POR_EL1), SYS_POR);
 	}
 	write_sysreg_el1(ctxt_sys_reg(ctxt, ESR_EL1),	SYS_ESR);
 	write_sysreg_el1(ctxt_sys_reg(ctxt, AFSR0_EL1),	SYS_AFSR0);
--- a/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
+++ b/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
@@ -133,15 +133,17 @@ static void __sysreg_restore_vel2_state(
 	}
 
 	if (ctxt_has_tcrx(&vcpu->arch.ctxt)) {
+		struct kvm_cpu_context *ctxt = &vcpu->arch.ctxt;
+
 		write_sysreg_el1(__vcpu_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
 
-		if (ctxt_has_s1pie(&vcpu->arch.ctxt)) {
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIR_EL2), SYS_PIR);
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIRE0_EL2), SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIR_EL2), SYS_PIR);
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIRE0_EL2), SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(&vcpu->arch.ctxt))
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, POR_EL2), SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_effective_s1poe_reg_val(ctxt, POR_EL2), SYS_POR);
 	}
 
 	write_sysreg_el1(__vcpu_sys_reg(vcpu, ESR_EL2),		SYS_ESR);


