Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869850;
	b=PX+jtW3v3xiwMffVrOdmyHDTADYJFuW8JqZp7O/u5Zi7FEftEnhTZ00/ekTk1X6YhOos
	 OqwoDEya6xtxBkHVvLHLAH6YS9N6OJYUqNwLGIo/bb04TsUxIecoe7dbJGuZiLqlZKtF7
	 YM6/oxt6Nns46JH2XM+QWqGvc3WsyZ8LrHv8E87S19oQTJx6CrA8Brw26xBWvXv+YCAlt
	 D1TR0O1VLo1kCNnNpVBure8sH29LRZC+IocWhvIFK0VTUG8zXjdGbBPf1keGUOaBsHZLk
	 PZNxu+k5q+PSUuCn9GaZxx3AcThZB/DJjUGyfdrqUSZrTEK5sZoHW+6ek+kgoz4PSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qbvFRuz6e/2VJ1uMktsXUCoLzmHDoL261ScVz7G51kY=;
	b=kIS8oGkaCJvMhAZy+XlDccX+QdgTJYW8VjQyR/MXdPPG1ntvk3wqSPkmE6D9m3GZParJ
	 eSv9qwUlfHTyMVd3ZdUgVXa4848RgU0f/e14nH+M72QpCVsmy8XgTbHJH/qtap6x4Y4bi
	 4SoDYv7MVBHiVgjj1SfIfa3iHmMiHpHgVkSrxh8taEjNxnDcIUWViQnERG97ocEr1Mejw
	 ygywFoE6ZdSf0FmVEz2zxVcyGd7YF8+LgG9ZEnEtFyq29ckvP4rlRKB5poHTpL9WPeCcb
	 PZeOphLEbp0aM7IT9a/88QftOCfLMIywrdlGsQ7H3cPMAT7cq942DOTktaIcXd/Cn2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1kIxoNQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A01E606A68D;
	Mon, 21 Dec 2026 16:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1kIxoNQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4DA1F000D9;
	Mon, 21 Dec 2026 16:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869849;
	bh=qbvFRuz6e/2VJ1uMktsXUCoLzmHDoL261ScVz7G51kY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1kIxoNQHaX7RXVuDpZ1cRb1WyYuUur+yf0N7sV59N+f8SnXYO9bJ+RLNh8GkqQlmG
	 GRJAT9842GRk3d9MzXWqSRmAWJr1sip3tiARxsh0UmYEB9Qyc/zt2lNitEDcBhYo3g
	 aCrbohmjfnTB/N/qRjoey12jRQm6NVIK5gvze0is=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 201/336] KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode
Date: Mon, 21 Dec 2026 16:52:22 +0100
Message-ID: <20261221155108.043518087@linuxfoundation.org>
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
@@ -1937,6 +1937,23 @@ static void apic_update_lvtt(struct kvm_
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
@@ -2368,6 +2385,8 @@ static void start_sw_timer(struct kvm_la
 		start_sw_period(apic);
 	else if (apic_lvtt_tscdeadline(apic))
 		start_sw_tscdeadline(apic);
+	else
+		WARN_ON_ONCE(1);
 	trace_kvm_hv_timer_state(apic->vcpu->vcpu_id, false);
 }
 


