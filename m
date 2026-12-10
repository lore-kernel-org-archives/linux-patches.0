Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911596;
	b=I5yrxlGgdzyJ37ROXpoJnBLBqIV+RzdVe4TjaLNMxzUUI648tIeWqVl5OotA0C5vzIjO
	 2163DujOCzWU6F8WPpqNITenm4TzehKBMjsV7V4hvggN8ZzdzzTx/Qznn9jzU+4/lRbku
	 k2MwywyLnlHxpJRmC3GF2tbDomoniyUq1Thcf9KQ6MjDLMMsc6MR9Yv+Pw+b0uiUV9w0G
	 7+NPFv44jCnDUVi4cHr89HE6040bbtLjctaM1Xgb9FKbCj7hQ87xkvOwFFufEmU3OvOi7
	 Gz0+NtOyhMtbI6Og9NAT7EFj1krod9EZWU1ZaV9Zdav3hFso2VY4KavU2QBruf5qrzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pZY8e5AP7df+9g7Y+JJw05QzjunykF5RUPkdxBeKh2w=;
	b=SKl0ISZ1KLiZnqjpMrW0nx9NKAkNZPeIcZNHerA9n92MyvFVBikerS5uc87G6wVcYQ6r
	 F/wKWkqygKBrrA8vaByc6ZLeqtwAop6ttWJSHzxiPu14t2AiQ+/9NSIO6qctCvpSjh4Ee
	 WsAJSjAsLppWU16YMnfGFREf0maNLtYfd9mCR9y03sZ14BXu2JZiHsLPN8CsenPz19jAM
	 GlIWE4suZRTjh9zKTj85Pp2RdYfG28CvHzSTdsCwuocqC9eVq51cVzwix22Hjfj6h8sas
	 0JmYpJ3rlooXQj36FUn9ZRekvDgx8I5eFBVAD5OWcQlzwZ1ZSBz1BlkcVdPFUbvYOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IdZWQlVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCD7606A334;
	Thu, 10 Dec 2026 14:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IdZWQlVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B001D1F00936;
	Thu, 10 Dec 2026 14:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911596;
	bh=pZY8e5AP7df+9g7Y+JJw05QzjunykF5RUPkdxBeKh2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IdZWQlVTEEG/ONDFEigk0lhxBsr1G25qqAfOX70R2ZjaPoW/ZC2yj5LCal3H3arcD
	 wQHuThUTgqER5MqIu3DkWCVFSD77zuOSiK8IwdzVHbnRxrgZA8OS9NtDqc9r57D+9n
	 PffQ/tW/XwWOCQqredoFqiFZQWTyS9oB2Z3WBpys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 006/588] KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
Date: Thu, 10 Dec 2026 14:31:18 +0100
Message-ID: <20261210134032.148062542@linuxfoundation.org>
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
index e6e747507fd3e..70b493dc55829 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2207,6 +2207,7 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 
 static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
+	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
 	u64 tscl = rdtsc();
 	ktime_t delta;
@@ -2218,9 +2219,8 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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
@@ -2231,17 +2231,17 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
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



