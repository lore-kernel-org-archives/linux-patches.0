Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869855;
	b=O28kePlN7/rr8bdUMA1vpuGc5si+VdoPdE7K1NL2DhqrWfozy7aI2DgK/9VLnzg0Z4GF
	 7RbWwXm3mMmAh42J6AtkFlHc9PkGSKu/ChLCr3ll9BAwH/JFNKAW4JIw1A4tKyhNH4kDm
	 AlWmUq3/y6qOu96WHuhwp93jAkgCw2MtZ9oDXX9KesRjNPEWqUY/n7SUcI7xMFaMuUa/m
	 XvsOTOJywoErnUjulCZy8HwWRXuRVNfVn24fOcJDZ9V9g154ERepG0+FLagu7RzGwFuQO
	 fRgr1YN46NQaaefbmzqsRYABqeiRSoJXfz3KYBejmd6kXJ1zqEqdnePwC7JelVF+emA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bG1emI5OluM8+GD1wqGHVIwtrkpNT3FGivJxRwy+MCo=;
	b=aicGmQPQ2tAo8PQ8N10hK+Vw/kYqL4k8aZ02PAnEgpGTlqc/zqiGZ509wadalAaA3iEm
	 sXlBsMw3Bya8rPpR4dnrmtTs9NNkXD2F248ch/v7fVf2sCEuqb2an1XmtHwxsETYpLfCL
	 3AeGWnJlbAP+EvxBrYeqoX3tsDv8dmT/ik7sjsqihAlu3lRemQ78BNpGnqTI+uzV2ltV/
	 oKpSE3Fw4JdNZC2QnXrL9dkd5TNpupoWUVOaGo6Sh/0gnJe3rWnliKfAT08kpWBibvC4T
	 8gkseBuvrIRMdOUQNbg7Eo+FNmeewvsDZ+bJSIjYzcAiVSVNOU7QJvvdwlpNE8rm7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M7xe0bos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9BF606A31A;
	Mon, 21 Dec 2026 16:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M7xe0bos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D85F1F000D9;
	Mon, 21 Dec 2026 16:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869855;
	bh=bG1emI5OluM8+GD1wqGHVIwtrkpNT3FGivJxRwy+MCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M7xe0bost3rxkKEfxn6iDrvVEdkMXTkPsro4dsoba1jtngVlqcDsoRPEJyLcsci0W
	 2FT794Q0XgxSsq4+mHEbGJHf/5BDpm1kEOllVyjunSYAI6/NtdqVrJY6TJ9OZ2+1j3
	 m9BHVu6uW46XqpACwkIh2S8Zdcbew7LYDSpOUqwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 202/336] KVM: x86: Cancel the hypervisor timer before the local APICs hrtimer
Date: Mon, 21 Dec 2026 16:52:23 +0100
Message-ID: <20261221155108.066929967@linuxfoundation.org>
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
@@ -1907,11 +1907,17 @@ static void cancel_hv_timer(struct kvm_l
 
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
 


