Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915528;
	b=NhkFG4zfcrXZbH/vK1M7O+DQFjV+mCrt1/xiLVDkC9BVL3gYv4FHFQYJqGEo+Yue09jA
	 Ec/PDILTKAOKTRvNYej0RfNMO/6j6fRPscHpaTJXvgdeJaemtSYjxCPbniUJdkT8fAjSx
	 KPUkqAUr0YpOHN/5NiKpUqjsWPTEt9SOGx5i3f//foLdmJj6IMQtRb5j3QwzmVmz+Rplg
	 BMb7b7FmMR8H+6lvruHLOUzNaLObnS8Hi7UsyTBgYagxsLtBbjMfb9Xf0nEv1xPwTIjH8
	 L5VYCj4QQOEm7GOV92Fy1XHj0yL6qVHiRPh9HrcpRK8H0DOZHUCl6ps9OnoJbqF9dLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=08ewGtNPQ5+CsTIQAa/vmYBNsyXsynVlM5DMiAVuBDM=;
	b=XKumQjsYo1eaWLCGB+DpNFsOSgdENl7sOjJybt5pvS96AK4YZS+6t7w0vm3UjsfpWoNJ
	 yVnaSkZGSFt90lKKbcl+X0WfCbDEZxDP9PLSnucXnSZj4pCiQM+cuR80ze4ocxBpY4aUn
	 2WZornikRJooybOQoDoJpo7Wai4vDz6CnYN2HaSNsVfe1efZx0B8dQdyZE5yKWr0mAFyD
	 hQowcX0n9nIeRMyTSjGl8VPRgX7gDSzQkqKzKkKjJQQy6+5zxadgRCBqa4jSS86+noowc
	 wCPWIjQOfK8AQPSVX1OZlH5dImIiIlxkXGYGm/5q7Othy4JEX0uH5p7MUjAPoIyrsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QPs2HTDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35453606A325;
	Thu, 10 Dec 2026 15:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QPs2HTDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8759D1F00936;
	Thu, 10 Dec 2026 15:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915528;
	bh=08ewGtNPQ5+CsTIQAa/vmYBNsyXsynVlM5DMiAVuBDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QPs2HTDiaW4EaOdz7RzZSAYbqia0ydFIdpf6S0dAUE/8D7UAe7UvdKPXaSQMthT6a
	 DYzK0tVBBtFfnD6AorYWoCA/83QXALFmbED2yk255VoFCRo8Ar3vPkWMmnBO+wVOjZ
	 gFJ16tkzNKxzYXrOQAYqoy/1wJ9xOEdl8EKO3bwk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 016/502] KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
Date: Thu, 10 Dec 2026 14:32:44 +0100
Message-ID: <20261210134023.551726217@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index a750ec8057cc9..346e6688109ae 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2053,6 +2053,7 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 
 static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
+	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
 	u64 tscl = rdtsc();
 	ktime_t delta;
@@ -2064,9 +2065,8 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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
@@ -2077,17 +2077,17 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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



