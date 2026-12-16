Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445033;
	b=Zev8pEc34MDdddcqCH5LVG3CrYoeSawEV4XMVUZ3ZBobwYJXmQljhi/EbYwgDy/0FC5S
	 tYmYHi2aGx7on36BrmwjGjO05nQocvwuuL8hhUk2spSm05tCHRgQWwNRJJXXsSZqIs6mK
	 MB7F6adGriyMJKtp4c9eN2ldY++VPmcgvuQySXJgJB4Hnx0CPdR0QE1xLKTT+A6Z8kPm6
	 urZZfYQnGpcippu+yBzTFJUN4eHUVIhLSO9bvY0FqXC3h8N9uwsjL7BWruAP7C08KZteN
	 hHS5YmGTBK3IVC+oYFTiPu0po2RKXetjpngUagIrtgqHkpHV7XdBFq6Zd+cIZcLlLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fpuaZilc8vkA55a7EVAXmi2OnWiZX57rVoLUAUpwtT4=;
	b=g1gyluflnL4zHPV7AoFQamfwfnnYnVLJc/mkHCk44XVmWlR0++dhMKz7PrpjOv3Rtczw
	 URDGM+8U9UvDWpwlikJk+al+tZiPEl6hwacEhVdB5F/iYn4ZW6BQp3cGeLTne41wBpjq9
	 s8b9y8a7F45vSrd/SAIechN/blK1hPwQBVsNMMykWn0NQzsF+nUvyXlQbNr3A0MS44RQ6
	 pvlHkRLRvD7OJKEYV8YTtrDcoK2HCYj17CtWSuSiTM9+cTPkpP+53VVwoGuUI3tWso8Mk
	 t1Ce1CJP/T4zapd/hiupJrk5OUNu+1/lyisszXFpQWoSZaALjtJYHQktsNQlqE+KAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OsI8qtaP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17375606A327;
	Wed, 16 Dec 2026 18:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OsI8qtaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4A81F01562;
	Wed, 16 Dec 2026 18:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445032;
	bh=fpuaZilc8vkA55a7EVAXmi2OnWiZX57rVoLUAUpwtT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OsI8qtaPP6oph3RXGRZfAdlCfWfDFrTZP6KlbjvgPTaNH8GVOb6dRQRPbDjWzft8Z
	 Se5gkS/US8ej5b2NixFudzzeAOM3j6vPDyYGhHw1qt2oG9zcfw+gh3TKfDCoZwWW//
	 AuVp75ckZc/QZLTMy5LhtlJ4go81alBDTeiUHy/M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 318/540] KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
Date: Wed, 16 Dec 2026 15:49:35 +0100
Message-ID: <20261216145255.047992314@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit a091fe60c2d3943b058132a64682a509d55bd325 ]

Stash apic->lapic_timer in a local "ktimer" variable in
advance_periodic_target_expiration() to eliminate a few unaligned wraps,
and to make the code easier to read overall.

No functional change intended.

Link: https://patch.msgid.link/20251113205114.1647493-5-seanjc@google.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Stable-dep-of: 0b135caf3230 ("KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/lapic.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index bfac2a1ea0667..ad98e4f725e68 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1886,6 +1886,7 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 
 static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
+	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
 	u64 tscl = rdtsc();
 	ktime_t delta;
@@ -1897,9 +1898,8 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 	 * over time as differences in the periods accumulate, e.g. due to
 	 * differences in the underlying clocks or numerical approximation errors.
 	 */
-	apic->lapic_timer.target_expiration =
-		ktime_add_ns(apic->lapic_timer.target_expiration,
-				apic->lapic_timer.period);
+	ktimer->target_expiration = ktime_add_ns(ktimer->target_expiration,
+						 ktimer->period);
 
 	/*
 	 * If the new expiration is in the past, e.g. because userspace stopped
@@ -1910,17 +1910,17 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 	 * past will do nothing more than waste host cycles, and can even lead
 	 * to a hard lockup in extreme cases.
 	 */
-	if (ktime_before(apic->lapic_timer.target_expiration, now))
-		apic->lapic_timer.target_expiration = now;
+	if (ktime_before(ktimer->target_expiration, now))
+		ktimer->target_expiration = now;
 
 	/*
 	 * Note, ensuring the expiration isn't in the past also prevents delta
 	 * from going negative, which could cause the TSC deadline to become
 	 * excessively large due to it an unsigned value.
 	 */
-	delta = ktime_sub(apic->lapic_timer.target_expiration, now);
-	apic->lapic_timer.tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
-		nsec_to_cycles(apic->vcpu, delta);
+	delta = ktime_sub(ktimer->target_expiration, now);
+	ktimer->tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
+			      nsec_to_cycles(apic->vcpu, delta);
 }
 
 static void start_sw_period(struct kvm_lapic *apic)
-- 
2.53.0



