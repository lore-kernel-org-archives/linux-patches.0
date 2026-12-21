Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868981;
	b=dEPuhgFG0uK3jL1ljGlV9gjas4e9ECO2YuDRl7AsyiShCMMBaiMpExLjMkN0W7+XQZ3g
	 ygSeBTR3dR3XtxTfkBQv5t4hQIqUaJ0yk6ykD7SibW3GyTlX6TMuqlXrtfGD2K2o7ad8R
	 ASbyrtKdyypfAT3i2CTXanSU/7xdt+/bXH0Wydw8fNpyBHPuZg4gkLPrnhxIiQPI+vbrH
	 O8mZ4UJtnyn0YufIF5NYxb+fXlTOoML8Jb5qerstiuAMz67hhOlIaxhA3dqFH5NI0xjoP
	 25TGKREdvl8CKA1SFlapYwZ5a2YcKXH9aarQseUNp+CRgQ4ZJ1Y67q9klZnp5o+9ZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VjDWoX4XoGjKGrVufVFBmywxVLcP38dUBVwYw+/slV4=;
	b=UuNykw9AAr+JDl7WJtAEJhcV6POxOewXS0XIrh0/CQXCfXG//JWQUg/R4aa1cL/j/Ee8
	 VIYJvUg4iY8p2QZZd3vmj7iHQFXHIgW7Et7ZA64N4gt37Xk3a3tIpYI0q4xYiVWTYp7dU
	 Xi6BTPzBZZVih/tHCumsWCWCQ935I53EoSdpPnpj/yR+zaNAanLwSfc/GApeI4QsZ7oW4
	 uTG16bZr7vU2fNE8e3XzXGgyXKGw/P8VfgIPHeT5A4wA2L5tfqVZY5FEKuU1D1vappXma
	 k6ZoKivlZLQ/PFklLXyqHREDv9YFKnhSCVTTWsWZTJkM/2EhSAE3+H7aIxCmrTmwK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EqtkKcu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53597606A31A;
	Mon, 21 Dec 2026 16:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EqtkKcu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B546E1F000D9;
	Mon, 21 Dec 2026 16:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868981;
	bh=VjDWoX4XoGjKGrVufVFBmywxVLcP38dUBVwYw+/slV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EqtkKcu+itZCKb2wIefLsx8bcFs0ic3dfkxstfBJHncervOyrdvOkIHKrpfnQdIUC
	 UQb/qaSv4DSeHUsSH0txgPXtXO7RD+WA9P0liDGZg4eay0BAH2z3ftp6s0cqLCb8zf
	 9pYg+ioZ54ukMLLmhvKM9GgdVOD1DmwzCpNycY6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 212/359] KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode
Date: Mon, 21 Dec 2026 16:51:52 +0100
Message-ID: <20261221155110.993195570@linuxfoundation.org>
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

commit 3392dfdf8658defd9b24e3e02930dbd8a5828b0c upstream.

When updating the local APIC timer mode, check that the requested mode is
actually supported instead of relying on the mode mask to prevent putting
the timer into a reserved mode.  If the guest supports deadline mode, KVM
expands the mode mask to two bits, i.e. allows modes 2 and 3, but only mode
2 (TSC Deadline) is supported.

Letting the guest put the APIC timer into a reserved mode opens up multiple
bugs, as much of the APIC timer code is conditioned on the timer being in
an exact mode(s).  E.g. __start_apic_timer() will start the timer without
ever (re)setting tscdeadline or target_expiration, which can lead to a #DE
in the host if the guest mucks with its TSC and divide count to induce a
divide with too-large inputs.

Force one-shot instead of simply ignoring the mode, so that KVM doesn't
introduce an effective timer mode change across save/restore.  E.g. if the
vCPU was using periodic or deadline prior to save, and is restored into a
new structure that has never set its LVTT, then the mode will default to
one-shot and the vCPU will observe a spurious mode change.  Intel's SDM
doesn't say what happens if the guest attempts to set a reserved mode, so
from an architectural correctness perspective, anything goes.

Use an allow-list instead of a deny-list for extra defense-in-depth, and
to avoid having to defined APIC_LVT_TIMER_RESERVED.

Opportunistically WARN in start_sw_timer() if the should-be-impossible mode
is encountered.

Fixes: a3e06bbe8445 ("KVM: emulate lapic tsc deadline timer for guest")
Cc: stable@vger.kernel.org
Cc: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |   19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1933,6 +1933,23 @@ static void apic_update_lvtt(struct kvm_
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
 			 kvm_apic_get_lvtt_mode_mask(apic);
 
+	switch (timer_mode) {
+	case APIC_LVT_TIMER_ONESHOT:
+	case APIC_LVT_TIMER_PERIODIC:
+	case APIC_LVT_TIMER_TSCDEADLINE:
+		break;
+	default:
+		/*
+		 * Force the default mode (one-shot, because it's '0') if the
+		 * requested mode is reserved.  Architecturally, the result is
+		 * undefined, but forcing one-shot matches what would happen if
+		 * the vCPU were saved and restored into a new vCPU structure,
+		 * i.e. helps avoid spurious mode changes across save/restore.
+		 */
+		timer_mode = APIC_LVT_TIMER_ONESHOT;
+		break;
+	}
+
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
 				APIC_LVT_TIMER_TSCDEADLINE)) {
@@ -2364,6 +2381,8 @@ static void start_sw_timer(struct kvm_la
 		start_sw_period(apic);
 	else if (apic_lvtt_tscdeadline(apic))
 		start_sw_tscdeadline(apic);
+	else
+		WARN_ON_ONCE(1);
 	trace_kvm_hv_timer_state(apic->vcpu->vcpu_id, false);
 }
 


