Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868994;
	b=VV2uO7MuTA+UpaGOL13un+55HEVEmKGIR0Nx2GiR8vtULrK330EYBTIyliB13fzxzlhf
	 KSSHHMnfT/3RZd2pqXpopZdlt/khJlPRVgIrvfddq3sKGojjlUgrSyq9bi4PLZMH0JGz4
	 9tZrCJPxPSqwWLGksbE6EhLf5bn4+cl54qhFL/8UDNGPp9qojh6SYSTC4HmfgIW0G3maD
	 1itkNGnupYTgR77DGTD3sxvuis/9loZEVODCb5glH9qi/VqNJ1zSj0UFBhYWfrgU7b+1a
	 nhTHjJTjxAB2FZ2Bu3jTPxt02DVQQDuvhL9El79vGV4KsE6DuKDElFD9ZjL4mlOmyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vz6zbh+1gVzwb1mjMZsV1LZRgYohQzK9n+Eja+ScY5g=;
	b=nPX5TUnWDuFkftBnr2Z9dViMJDrUw9zIUPNKz9Jisb0plyeGGx97sgYURTqAJ2CwKEfJ
	 9iw+JDWTDNpNAqc0BMutX5zVbBSw/GoxTZMx8jI+nIIN58rX/jMWf5OzOt4ag5OkARaku
	 IN21S4eHn7olpURqOCbCFuaGqkFUSyh1Rz/3Sotpntb+Wlm5+4TeD22dnj9eV8G5IL8H9
	 UgGNNzyaHtMNWacO5wowxRDtwcMYEksm0e5PSCdxaXuw00ziSWKP7P2wrag3VQQtnRk3g
	 A90LFLagOZbgWxPolyKlNHtCkot7xNI/7X6h6HMZU+4gWDPsY91nH0026g0oSkDaMaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M3Bek/se";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA186606A334;
	Mon, 21 Dec 2026 16:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M3Bek/se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BB51F000D9;
	Mon, 21 Dec 2026 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868993;
	bh=Vz6zbh+1gVzwb1mjMZsV1LZRgYohQzK9n+Eja+ScY5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3Bek/seSoIDo9jBB4g8dc1feDgZbqHLCun/lBPF62Y46CWaSZ9ymNVNDyuPPig+j
	 JU55zh5nlDfg9/7et0SJVUsHOMTBSNeJtw1swBulTlqkPeUxKblaZQt4jGY0QZZ6GW
	 7mhaTSgtigTC5Gm91xvSwx45I2SX5JwfF49RJEyg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 217/359] KVM: x86: Cancel the HV timer when updating the divide count
Date: Mon, 21 Dec 2026 16:51:57 +0100
Message-ID: <20261221155111.105899988@linuxfoundation.org>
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

commit ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6 upstream.

When updating the divide count in response to a TDCR write, cancel the
backing host timer regardless of whether the APIC timer is using the HV
timer or an hrtimer.  KVM needs to ensure the hrtimer is canceled before
"restarting" the timer, otherwise KVM could clobber hrtimer's rbtree if
the hrtimer expires while it's being (re)programmed on a different pCPU.

If the new target expiration would cause start_hv_timer() to fail, e.g. due
to a too-large deadline, and the vCPU is preempted and migrated multiple
times between updating the expiration and reprogramming the timer, it's
possible for KVM to modify the hrtimer after its been already been armed,
resulting in KVM corrupting the rbtree.

  pCPU0                                | pCPU1
  -------------------------------------+-------------------------------------
  hv_timer_in_use = true
  kvm_lapic_reg_write(APIC_TDCR)       |
    hrtimer_cancel() # no-op           |
    update_target_expiration()         |
    <preempted, migrated to pCPU1>     |
                                       | kvm_arch_vcpu_load()
                                       |   kvm_lapic_restart_hv_timer()
                                       |     start_hv_timer() # returns -ERANGE
                                       |     start_sw_timer()
                                       |       cancel_hv_timer()
                                       |       hrtimer_start()
                                       | <preempted, migrated to pCPU0>
                                       |
                                       | __run_hrtimer()
                                       |   <unlocks hrtimer base>
                                       |   apic_timer_fn()
  restart_apic_timer()                 |
    start_hv_timer() # -ERANGE, again  |
    start_sw_timer()                   |
      start_sw_period()                |
        hrtimer_start()                |
          <enqueues in pCPU1's rbtree> |
                                       |     hrtimer_set_expires()
                                       |     <corrupts pCPU1's rbtree>

For obvious reasons, use cancel_apic_timer() to ensure the hrtimer isn't
rearmed due to falling back from the HV timer.

Fixes: c301b909e4b9 ("KVM: LAPIC: Apply change to TDCR right away to the timer")
Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-9-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/lapic.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2623,7 +2623,7 @@ static int kvm_lapic_reg_write(struct kv
 		update_divide_count(apic);
 		if (apic->divide_count != old_divisor &&
 				apic->lapic_timer.period) {
-			hrtimer_cancel(&apic->lapic_timer.timer);
+			cancel_apic_timer(apic);
 			update_target_expiration(apic, old_divisor);
 			restart_apic_timer(apic);
 		}


