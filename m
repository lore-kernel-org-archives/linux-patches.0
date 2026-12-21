Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868983;
	b=qIPd16eH8PEGM5YXicFbLQaDN5U5AkXDpo1mIa8n6VTB2dwqXamrK1dczTGuGsBvx3ed
	 2W7lBVCI1Tg6V0OgmndfW2h+MORUF72c29crUbgyU9f0GVeqhOKzSl+SPua45CKnST3u+
	 sS4XNkCwSebAY+2eYZZTdvYb42dTGrD5stETj1RLPs/Xl0w6TshHaMR0e6lH8P2rYVsGU
	 UGyTfSLlJkb5QTsDC6M6WuOrK9bOvyfLr02LIeLiBbVGsp/7l9ZAokA3Llq8tRwlh1I7z
	 B2vLNa/HNGAASdpyzTZLd1hqIocZX/XKGqMi5g+W0SL+CGUsAhj/nDM0RDoqeEedMyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+SntRLyv65ta3rDNrzzyOAMC+rsx1MBuKtwh5QTqLU=;
	b=IjUAg4E9nR6vlFvKY8AmheHixcfyGvdOxTa7LopwnPkrFDSsMmWnWqExNcPj+7qnIBWG
	 fj6D9pT2YkjSjdiIX5M6UxoB1yVzCEv4E8ip8obTeU6vrAIFyw++1ovoZKrBnLA6FQsNT
	 OGWnnXFRhXSNAHjN+Uuf53JIV4I1ffAdOjARvpcdbey2szHd40kt3O5AA4J3LFNXbkVfA
	 dUqLO856v2bmszcizGKafZQZph7St4Yd6/KXb7TV1w+zbR/NOLVoBHSY9zTsVXNAr69ed
	 iXAV27nHOCe8REYMRuU2J114UJpxe1fl6w3HuWCDSLOFgVsxom9Cgt/eqNcMzP1NM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCaFDtkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C879A606A31A;
	Mon, 21 Dec 2026 16:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCaFDtkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369111F000D9;
	Mon, 21 Dec 2026 16:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868983;
	bh=L+SntRLyv65ta3rDNrzzyOAMC+rsx1MBuKtwh5QTqLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lCaFDtknIllIb6iLzHxDxX94SG/e6V+KbZ0ocFn1q0BTYD+Fe+KLJEwFL3CQ7HBXT
	 k6/80sSBZwc2gxWDVkVwhfPmQGANDaTcv9dDq4sJaxVxc7p+b6U3FO46y/rpaRB3fN
	 +kFs00PivAOHQDT0ybIpVmBAx1vyh//gu3FY9UK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 213/359] KVM: x86: Cancel the hypervisor timer before the local APICs hrtimer
Date: Mon, 21 Dec 2026 16:51:53 +0100
Message-ID: <20261221155111.015827781@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit d36a259b1e10ad7ef656a6e1c91d1d0447927832 upstream.

When canceling the local APIC timer, cancel the hypervisor timer (VMX
Preemption Timer) before canceling the hrtimer, as it's possible for KVM
to fall back to the hrtimer if the vCPU is preempted and migrated to a
different pCPU, and reprogramming the hypervisor timer fails.  E.g. if KVM
is configured to post local APIC timers and APICv is activated while the
vCPU is scheduled out, then KVM will fallback to the hrtimer and leave said
timer running after it's supposed to be canceled.

Leaving the hrtimer running is mostly harmless, but can lead to a WARN if
the timer was canceled because the LVTT was switched from TSC deadline to
periodic mode (KVM sees a virtual interrupt for a periodic timer without a
valid period):

  WARNING: arch/x86/kvm/lapic.c:3148 at apic_timer_fn+0xe4/0x120 [kvm]

Fixes: 94be4b85d895 ("KVM: LAPIC: Also cancel preemption timer when disarm LAPIC timer")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[sean: massage changelog+comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-5-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1903,11 +1903,17 @@ static void cancel_hv_timer(struct kvm_l
 
 static void cancel_apic_timer(struct kvm_lapic *apic)
 {
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	/*
+	 * Cancel the hypervisor timer *before* canceling the hrimter, as KVM
+	 * can fall back to the hrtimer if the hypervisor timer is in-use and
+	 * the vCPU task is preempted+migrated (KVM must re-arm the hypervisor
+	 * timer if the vCPU is migrated to a different pCPU).
+	 */
 	preempt_disable();
 	if (apic->lapic_timer.hv_timer_in_use)
 		cancel_hv_timer(apic);
 	preempt_enable();
+	hrtimer_cancel(&apic->lapic_timer.timer);
 	atomic_set(&apic->lapic_timer.pending, 0);
 }
 


