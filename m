Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913847;
	b=0YAm2NhpeijPMXqO6Q07cQuPlDpCbiCgSSXpxoM3+d2FnkUYr3LvwmuURTAL/m0+WYWn
	 I3wZRu0rehKoK+xjqZ3E75PenTj+OPA5WAVq8QjjdUfTXaPj0IDH1YSLm5nR306KChRmu
	 0mZapKKQu1UPglpV5KQC0yEIF6H2sXyo6RbzHUEVONmEiVGQFjJuMRblWJtT+ejjeZqA5
	 UUfvZzap66Zf5TakqArim/V5GdoZU+pREe8SvXuPOeA70nHruxbT90iz16QOnxzn0NFQG
	 1NKSffHDVwJx8oIogAgVOVa4c3qeqEZBiQfps6u6Zcyejyt2jvyvqvhfJFGj2qaZ6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0FMsxH4XhGgEEdkZbwNN730ruWg2+QcsDhmIt07aZyI=;
	b=A5zEjt7XG4QuYoanj3F1FZlWKsC6YXciT0Hp8lMXE6yMzigFpFW3zmC+z1Al1bF2naKk
	 DVtE6eli6OyyOJaApWA3IYMCKXbcfYAiXXdzdMnH4jrwCOj908nrfazszKnZTHw+cTbAF
	 cqOZ6gZK//hBwOhu6R349cy4R4H0wisY6Ql75XMcLk9CFerplZmS4QP/2tXr6ZkcBT/Ak
	 HE8SXNgjAaHlLsAN2BoFksyu24ZJcHNtbARWvkTROOUiOVdD9WwvqaQ+nG15zw8hZReaI
	 31Vc9xdEE9oJQ+Xs+B4qdDpEjN5A0pBl/LNjBtOHkiVT1TN/RwPsYyCGv4SyKGfdMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YbLzJBl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E31606A31A;
	Thu, 10 Dec 2026 14:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YbLzJBl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8DD1F0092B;
	Thu, 10 Dec 2026 14:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913847;
	bh=0FMsxH4XhGgEEdkZbwNN730ruWg2+QcsDhmIt07aZyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YbLzJBl8rL+8Gc0/nc7lSXu25c3DlIPP2bIXnTjJuROepYZrFPruBE54+Ktn7bQOv
	 4ltTRDPleS9q4h0w4gYOUkvxZfWH7b5SBFELMaxl+/YgA+44SU60NN8Kv6WUU7/ux/
	 dokyPdGXIA2RQdbcufirhU0OEhVrACJyx+z4pQ6M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 018/592] KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
Date: Thu, 10 Dec 2026 14:31:29 +0100
Message-ID: <20261210134032.757541969@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit a091fe60c2d3943b058132a64682a509d55bd325 ]

Stash apic->lapic_timer in a local "ktimer" variable in
advance_periodic_target_expiration() to eliminate a few unaligned wraps,
and to make the code easier to read overall.

No functional change intended.

Link: https://patch.msgid.link/20251113205114.1647493-5-seanjc@google.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/lapic.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 6e6d00b3c042b..dedae7a9260fa 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2067,6 +2067,7 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 
 static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
+	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
 	u64 tscl = rdtsc();
 	ktime_t delta;
@@ -2078,9 +2079,8 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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
@@ -2091,17 +2091,17 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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



