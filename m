Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868978;
	b=tCVVu3N1YS0YJ3Zg+5GIMbJV6qqcyX1t9rBG9IIrdVtO9O4ptCH+63gy0QRjmrzOEP7u
	 SBlVMCu4XThtd/135NtYkXlFjT8x+tQxyG2PKZ2HM1FghfjVXLXN/px2+s9HD4AyySVrK
	 HWJHlf50OaYST8Y2mRD9NcrRNak/kDNzVR3pQ7LHdVw6aWSr4Y6RhlEPX1VCobUz7prSo
	 nY2h04XHW2xaI5BXgCMZCPhThdKQ3nSfnqgpDIJA5HGlUOHjq0pgJ48PEFvwn9s5bjOuU
	 XNZJi+HsrqAQIuvCf46ieXWpN0b15ejq+KrMlwcAmAcqKypKVa33rCwPCSbuA/tDjHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rzlKb/vukoppytNCuZS4nSa/uDw/F2vEjjlczWT8Skk=;
	b=R1BCrEArZBdiVPPWCHW8Oszz/OykibZWX/HxILUaxl9znzEOntSkgzgJaAd++uzOxK4K
	 HZiMm7hg8A5BqIf+CXRBt6oGJKktzD8/aakbQYBpjpLPdA4IIkRFAZs6yZjWB5V78iPLp
	 JmtPRebgth2/8RfbyybLRQt5DZWRSaK169iJPHAYqU4ljvPrNhAJzBZ9waY9LSGzJBeY8
	 bDjkIOirC/YJhbfNzigUt9hiuaO6v4YKVFWiGe8XDvPv+5r9bn7AOF+Mw57PhRUrKuPUG
	 DlFUy9OMMNGcS51adufNE0wnfotFxC+CefvriIaRGFVJ+GvXRlMURNeyDcBR9m/S4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kYxSxDd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF03606A333;
	Mon, 21 Dec 2026 16:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kYxSxDd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363C21F000D9;
	Mon, 21 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868978;
	bh=rzlKb/vukoppytNCuZS4nSa/uDw/F2vEjjlczWT8Skk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kYxSxDd1FUB+1lnf/+OouVEYqz+2ATbGyo7Z9gVOkfppWwCcQpXhwNuaJRr6wxEMO
	 ck6cUNEpLTUM0S4Ht7pPFngH+wG3x5c32FPrqIqqOq7fYf3ceMOlgofGJ0fxU2IFkz
	 JGoffr2mcF3RnARJozvvqxIWHvICMWNyC65TnqsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 211/359] KVM: x86: Compute the LVTT mask on-demand
Date: Mon, 21 Dec 2026 16:51:51 +0100
Message-ID: <20261221155110.971002579@linuxfoundation.org>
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

commit 534811e91ece8f5a7b75d59e9a48a96426c45b6a upstream.

Compute the mask of legal bits for the LVTT (APIC Timer) on-demand instead
of generating and caching the mask in response to guest CPUID changes.  If
userspace sets CPUID multiple times, first with TSC_DEADLINE enabled and
then without CPUID.0x1 at all, then KVM will incorrectly leave bit 18 set
in the LVTT mask.

Note!  Dropping bit 18 when TSC_DEADLINE isn't supported is subtly required
for architectural correctness on both Intel and AMD, as the timer mode is
controlled *only* by bit 17 when TSC_DEADLINE isn't supported.  Per the SDM:

  If CPUID.01H:ECX.TSC_DEADLINE[24] = 0, the mode is determined by bit 17
  of the register.

and the APM:

  The timer can operate in two modes, periodic and one-shot, under the
  control of bit 17 (Timer Mode) in APIC Timer Local Vector Table Register.

Fixes: a3e06bbe8445 ("KVM: emulate lapic tsc deadline timer for guest")
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/cpuid.c |    8 +-------
 arch/x86/kvm/lapic.c |   10 ++++++++--
 arch/x86/kvm/lapic.h |    1 -
 3 files changed, 9 insertions(+), 10 deletions(-)

--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -430,14 +430,8 @@ void kvm_vcpu_after_set_cpuid(struct kvm
 	guest_cpu_cap_change(vcpu, X86_FEATURE_GBPAGES, allow_gbpages);
 
 	best = kvm_find_cpuid_entry(vcpu, 1);
-	if (best && apic) {
-		if (cpuid_entry_has(best, X86_FEATURE_TSC_DEADLINE_TIMER))
-			apic->lapic_timer.timer_mode_mask = 3 << 17;
-		else
-			apic->lapic_timer.timer_mode_mask = 1 << 17;
-
+	if (best && apic)
 		kvm_apic_set_version(vcpu);
-	}
 
 	vcpu->arch.guest_supported_xcr0 = cpuid_get_supported_xcr0(vcpu);
 	vcpu->arch.guest_supported_xss = cpuid_get_supported_xss(vcpu);
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -647,6 +647,12 @@ void kvm_apic_after_set_mcg_cap(struct k
 	kvm_apic_set_version(vcpu);
 }
 
+static __always_inline unsigned int kvm_apic_get_lvtt_mode_mask(struct kvm_lapic *apic)
+{
+	return BIT(17) |
+	       (guest_cpu_cap_has(apic->vcpu, X86_FEATURE_TSC_DEADLINE_TIMER) ? BIT(18) : 0);
+}
+
 static const unsigned int apic_lvt_mask[KVM_APIC_MAX_NR_LVT_ENTRIES] = {
 	[LVT_TIMER] = LVT_MASK,      /* timer mode mask added at runtime */
 	[LVT_THERMAL_MONITOR] = LVT_MASK | APIC_MODE_MASK,
@@ -1925,7 +1931,7 @@ static void kvm_lapic_reset_timer(struct
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
 
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
@@ -2559,7 +2565,7 @@ static int kvm_lapic_reg_write(struct kv
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[LVT_TIMER] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -84,7 +84,6 @@ struct kvm_timer {
 	s64 period; 				/* unit: ns */
 	ktime_t target_expiration;
 	u32 timer_mode;
-	u32 timer_mode_mask;
 	u64 tscdeadline;
 	u64 expired_tscdeadline;
 	u32 timer_advance_ns;


