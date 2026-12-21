Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869845;
	b=qeNEdlumtIg8Ul2d0/1k23MUm50naxs724xJObOTHG313DEG+yxRctVntKQowE+EPSD6
	 wYS2NaG+RiBUQ99gdDaibi701trngAcd79/G5YjC1FNO/7EmAst/jFDQd7oASXXmWuMam
	 ucY8rXtnOMTcOvrje+yPEG8m14+gKTX2Z2HwzjI2iptFCl99hhdqD362L6TbJJZbhr5cC
	 Bf5Aei+8RMRFPCGOd3ga3CPqLX5iwYRF1+Z7lISKfhdPpCHaJ7WmTKLHuVWt5Lat5d1G0
	 xvvG4BSMwtuLcegEAwZ2h7Dymrr+Mo4y6owoYMZo8w99yJAriQNJ1swsNzK0PKNHExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSSjqWq/rIBYbnpQYOa1zVthwilvNuu1q/72WquTpBM=;
	b=E+saOuZlGUoiUsbHDKRVI5Pab9XyyYmrcunanV+EcPMUZQEkKRPtkkVNbAbupQV8eUPn
	 D/TWuNrH98eFbnQY+IEx3EtSKq0v5vMqmySnQqwkJjCFxnAiCaEiWIu6XtEK/w2MSE7Bx
	 E16D1xtlSFBJNi2GGnuQwTRuzTdfUEd+nnY5+6Zll4HiaP/tl1gMVr0eIZ8/+hc5e3ihd
	 gVGi7rSpiVYMMmp3ck2fy2vgYhZklUWtk+SwhntnnuDmYSrKrxH4oFK4SXHTkiWmAmkrN
	 /lQRNA4LUbw4Gn8zoXYsR619EsQu1kcW6bKDkWOAE2x/m9eZhI9aDq91O/kU5zC5jyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ec64fxiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197AF606A31A;
	Mon, 21 Dec 2026 16:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ec64fxiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C09D1F000D9;
	Mon, 21 Dec 2026 16:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869845;
	bh=DSSjqWq/rIBYbnpQYOa1zVthwilvNuu1q/72WquTpBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ec64fxiDrGV8oSJPMyMPqzHJw7ILqFHh3vtb8IIPaa7ULuN5von1nvmbAYBBFEGz/
	 i83eXpyb7Rk+tBlVWGByGPK0d/t2JTs/qMy3HYY5M82k6WMNfOB6C6bCL9O9nc5CPJ
	 BuiQsSL0T2wsk6dwxED0FKptJayonjug2OgcagL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyeongmin Kim <hareh4ru@gmail.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6.18 199/336] KVM: x86: Dont fall back to hrtimer when switching from hrtimer to hv timer
Date: Mon, 21 Dec 2026 16:52:20 +0100
Message-ID: <20261221155107.996190109@linuxfoundation.org>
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

commit b627ad50646383ca9305ca7b2e97bff6580ca448 upstream.

When switching KVM's local APIC timer from hrtimer *back* to the hypervisor
timer, never fall back to an hrtimer as the hrtimer is already running with
the desired/correct expiry.  KVM explicitly switches to the hv timer only
when scheduling in a vCPU that was blocking and was using the hv timer
prior to its task being scheduled out.  Because the hv timer runs only when
in the guest, KVM switches to the hrtimer before scheduling out the vCPU,
and so either the hrtimer (and vCPU's local APIC timer) has expired, or it
already is programmed correctly.

Attempting to reprogram the *running* hrtimer is especially problematic if
the timer expires while the vCPU is being scheduled back in, and the guest
is using the APIC timer in periodic mode.  If apic_timer_fn() races with
start_sw_timer() and specifically the handling of HRTIMER_RESTART, then KVM
can effectively corrupt hrtimer's tree. Because hrtimers processes timers
in sorted order, timers "behind" KVM's timer won't run until KVM's expiry
is reached.  If KVM's "bad" expiry is in the distant future, it can stall
hrtimers long enough to trigger the NMI watchdog and panic the host.

Duplicate the early check for a pending timer even though it's tempting to
add a helper, as there are multiple related cleanups that can and will be
done on top.

Fixes: a749e247f745 ("KVM: lapic: reorganize restart_apic_timer")
Cc: stable@vger.kernel.org
Reported-by: Kyeongmin Kim <hareh4ru@gmail.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2401,7 +2401,14 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic
 
 void kvm_lapic_switch_to_hv_timer(struct kvm_vcpu *vcpu)
 {
-	restart_apic_timer(vcpu->arch.apic);
+	struct kvm_lapic *apic = vcpu->arch.apic;
+
+	guard(preempt)();
+
+	if (!apic_lvtt_period(apic) && atomic_read(&apic->lapic_timer.pending))
+		return;
+
+	start_hv_timer(apic);
 }
 
 void kvm_lapic_switch_to_sw_timer(struct kvm_vcpu *vcpu)


