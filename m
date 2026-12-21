Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869887;
	b=VNS7KDmBeGAtbSZ26lEf5cnhthUhZD+i2nhRfX8yn+BrXQ2NC/9jI6EEGF2b1GcuIP88
	 bHI8o0IU6nHXOooxOiEYG69+jXB5x6IOXVwTAk0mOHA8jZWq+tkMYgCZMKDuUJTBpaj7Y
	 PU+QZ9NGyIHovyhBdNNRN8NxjrlWfQNZFXhgbQ55mp9G4uuWrqNyi4D372XwWwxSdsoTH
	 cPVf/xYYUegKXPISTzSjALUnCGbX4u3SFdKuuWsUhJ48qBCXvJze9tluFax8E/Vq27a/a
	 qi0FH5ztgFNow88lD02vMga1pTzmDuzS/p0LFb08nle/nD/1K1sRqMZvrfEyMNgh9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMAMsATm5L0MTVW8Vr3VvfEWsnMQ8X4xQEnHa2YzKMs=;
	b=gxGfp25PxU9vkTWZVqqv8qEGBCs/qy0Gf691py1s4YTEK1fcDjs8hB4P/YDwEKVEGu3B
	 q9jBAYBBhjUVjWSH9EoJRz3Hifl4/ba4K4ARAn3HQSplGvMPNhFwKzuxn5Qmdz3By6DCU
	 fIAa010djxKwiFg+Wyv/ZzQGqUu9wUZNYjI0Gvg/uCYay6G902ENUTnWRw65FlzaH7iDR
	 9+cEIaLc6GmOMQXE1ryp1DdDaIH/dLgDsCPE7vGTK9r9bRvCWDuttnFieJe0iqBoDsXKE
	 DVRF9QatU+SihagYKE0Dyv/5gZICvSMawGObmpp/YJ0z5XELoe5EpruMqHJ3PPm4wUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WV9wmXUj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5992E606A333;
	Mon, 21 Dec 2026 16:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WV9wmXUj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9C11F000D9;
	Mon, 21 Dec 2026 16:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869887;
	bh=yMAMsATm5L0MTVW8Vr3VvfEWsnMQ8X4xQEnHa2YzKMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WV9wmXUjwamG7B9wak+SOkJSN0b4SfJreJtxfR9kt425kYnu+X+b06xdodVdRsqK7
	 BZQJYx2AdT6wPvtvn2L1izPAIm6K7uueadU4zB63zImOu8p/IAiR4I2YI4oOK/o8Mh
	 f/UYfVBidGbB1A7JxVplYhhrkaoY4kp8D/hFW3qA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 214/336] KVM: arm64: nv: Fix AT emulation for TCR2_EL1
Date: Mon, 21 Dec 2026 16:52:35 +0100
Message-ID: <20261221155108.350665345@linuxfoundation.org>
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

From: Dan Carpenter <dan@pereq.eu>

commit f888858a9b6a1409ee56ee2fc5c9aaa7023f7755 upstream.

Arm provides an AT instruction that translates a virtual address the way
the MMU would and returns the result.  We emulate this instruction by
setting up the state and calling the actual AT instruction.  There is a
bug in how the TCR2_EL1 permission bits are handled.

The TCR2_EL1 register has bits which turn on permission indirection (PIE)
and permission overlays (POE).  When these bits are set, the AT
instruction reads the permissions stored in permission registers PIR_EL1,
PIRE0_EL1, POR_EL1 and POR_EL0.  If you have the right features and
permissions then the return value from the AT instruction has bit that is
0 if the access is allowed or 1 if it would fault.

The bug is that the current code assumes that if the VM doesn't have
the feature then the host doesn't have it either, and isn't necessarily
true.  The host can have the features but disable them for a guest.  The
way the current code is written, if the VM doesn't have the features then
KVM doesn't bother to load the TCR2_EL1 or the permission registers, but
uses whatever was left there previously.

The impact of this information leak is very small.  It's hard to imagine
how knowing someone else's permission bits is useful to an attacker.
Claude suggests that potentially two guests could set up a secret
back channel where they communicate by flipping their permissions on and
off.  :)

Fix this by clearing the PIE and POE bits in effective_tcr2() when the
VM doesn't have those features, and load the result into TCR2_EL1
whenever the CPU has TCR2, not only when the VM has it.

When the AT runs on the guest hypervisor's own registers, in
__kvm_at_s1e2() and __kvm_at_s1e01_fast(), use the new load_guest_tcr2()
function to load the guest's TCR2_EL2 for the AT and restore the
original value afterwards.  If the VM doesn't have the PIE and POE
features, those bits of TCR2_EL2 are RES0 because
kvm_vcpu_apply_reg_masks() clears them.

There is a closely related bug in __kvm_at_s1e01_fast().  Here the issue
is that KVM is performing an AT command for a guest hypervisor but the
POR_EL0 isn't loaded, so we use the VMM's.  This bug is triggered when
the guest hypervisor runs with HCR_EL2.{E2H,TGE} = {1,1}.  Fix this by
loading the guest's POR_EL0 before the AT and restoring the VMM's value
afterwards.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Fixes: 23e7a34c8397 ("KVM: arm64: Add AT fast-path support for S1PIE")
Fixes: 846c993df982 ("KVM: arm64: Add POE save/restore for AT emulation fast-path")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261202-nv-tcr2-v4_send-v4-1-6baf9cfdae8e@pereq.eu
[maz: regig the save/restore slightly]
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/at.c |   59 ++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 53 insertions(+), 6 deletions(-)

--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -90,11 +90,18 @@ static enum trans_regime compute_transla
 static u64 effective_tcr2(struct kvm_vcpu *vcpu, enum trans_regime regime)
 {
 	if (regime == TR_EL10) {
+		u64 val;
+
 		if (vcpu_has_nv(vcpu) &&
 		    !(__vcpu_sys_reg(vcpu, HCRX_EL2) & HCRX_EL2_TCR2En))
 			return 0;
 
-		return vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		val = vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		if (!kvm_has_s1pie(vcpu->kvm))
+			val &= ~TCR2_EL1_PIE;
+		if (!kvm_has_s1poe(vcpu->kvm))
+			val &= ~(TCR2_EL1_POE | TCR2_EL1_E0POE);
+		return val;
 	}
 
 	return vcpu_read_sys_reg(vcpu, TCR2_EL2);
@@ -1250,6 +1257,23 @@ compute_par:
 }
 
 /*
+ * Load the guest's TCR2_EL2 and return the original TCR2 so we can restore
+ * it after running the AT command.
+ */
+static u64 load_guest_tcr2(struct kvm_vcpu *vcpu)
+{
+	u64 orig = read_sysreg_el1(SYS_TCR2);
+
+	/*
+	 * TCR2 features are not always exposed to the guests.  If they
+	 * aren't exposed then the bits are RES0.
+	 */
+	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
+
+	return orig;
+}
+
+/*
  * Return the PAR_EL1 value as the result of a valid translation.
  *
  * If the translation is unsuccessful, the value may only contain
@@ -1260,9 +1284,9 @@ compute_par:
  */
 static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 {
+	bool fail, mmu_cs, tcr2_cs, por_el0_cs;
 	struct mmu_config config;
 	struct kvm_s2_mmu *mmu;
-	bool fail, mmu_cs;
 	u64 par;
 
 	par = SYS_PAR_EL1_F;
@@ -1284,8 +1308,18 @@ static u64 __kvm_at_s1e01_fast(struct kv
 	 */
 	mmu_cs = (vcpu_has_nv(vcpu) &&
 		  !(vcpu_el2_e2h_is_set(vcpu) && vcpu_el2_tge_is_set(vcpu)));
-	if (!mmu_cs)
+	if (!mmu_cs) {
+		tcr2_cs = vcpu_has_nv(vcpu) && cpus_have_final_cap(ARM64_HAS_TCR2);
+		if (tcr2_cs)
+			config.tcr2 = load_guest_tcr2(vcpu);
+		por_el0_cs = vcpu_has_nv(vcpu) && kvm_has_s1poe(vcpu->kvm);
+		if (por_el0_cs) {
+			config.por_el0 = read_sysreg_s(SYS_POR_EL0);
+			write_sysreg_s(vcpu_read_sys_reg(vcpu, POR_EL0), SYS_POR_EL0);
+		}
+
 		goto skip_mmu_switch;
+	}
 
 	/*
 	 * Obtaining the S2 MMU for a L2 is horribly racy, and we may not
@@ -1302,8 +1336,9 @@ static u64 __kvm_at_s1e01_fast(struct kv
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TTBR1_EL1),	SYS_TTBR1);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR_EL1),	SYS_TCR);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, MAIR_EL1),	SYS_MAIR);
+	if (cpus_have_final_cap(ARM64_HAS_TCR2))
+		write_sysreg_el1(effective_tcr2(vcpu, TR_EL10), SYS_TCR2);
 	if (kvm_has_tcr2(vcpu->kvm)) {
-		write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL1), SYS_TCR2);
 		if (kvm_has_s1pie(vcpu->kvm)) {
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIR_EL1), SYS_PIR);
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIRE0_EL1), SYS_PIRE0);
@@ -1352,8 +1387,14 @@ skip_mmu_switch:
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
-	if (mmu_cs)
+	if (mmu_cs) {
 		__mmu_config_restore(&config);
+	} else {
+		if (tcr2_cs)
+			write_sysreg_el1(config.tcr2, SYS_TCR2);
+		if (por_el0_cs)
+			write_sysreg_s(config.por_el0, SYS_POR_EL0);
+	}
 
 	return par;
 }
@@ -1403,7 +1444,7 @@ void __kvm_at_s1e2(struct kvm_vcpu *vcpu
 	 * switching context behind everybody's back, disable interrupts...
 	 */
 	scoped_guard(write_lock_irqsave, &vcpu->kvm->mmu_lock) {
-		u64 val, hcr;
+		u64 val, hcr, orig_tcr2;
 		bool fail;
 
 		val = hcr = read_sysreg(hcr_el2);
@@ -1413,6 +1454,9 @@ void __kvm_at_s1e2(struct kvm_vcpu *vcpu
 		if (!vcpu_el2_e2h_is_set(vcpu))
 			val |= HCR_NV | HCR_NV1;
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			orig_tcr2 = load_guest_tcr2(vcpu);
+
 		write_sysreg_hcr(val);
 		isb();
 
@@ -1438,6 +1482,9 @@ void __kvm_at_s1e2(struct kvm_vcpu *vcpu
 		if (!fail)
 			par = read_sysreg_par();
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			write_sysreg_el1(orig_tcr2, SYS_TCR2);
+
 		write_sysreg_hcr(hcr);
 		isb();
 	}


