Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869121;
	b=FHOAMcRDPR7sSRU+gjc8i4ziAVqC1ppxN9xRzCONmpIvJxGjfzyGd+fiLUPLBas7mZd2
	 RYXW8cREhzwXoDbfbIvrt/n36+gqdjahmHyEfl5fiHxrmd8tEwoXj/yJ1Ek9ZCSKdmZjK
	 XXepAXYDF3HU/tHMlFzG86N05we343bD6gSQlBzAIz6edJ6sddavEmWVcO6kWy0IkPMtN
	 k6ZU4HJOth9x7macdoY3nrTwEBxsyeLkV2GYj6VSZxWA/MLpWX5aQBaQQAvWPxri8BjvU
	 ThnG18Yf8bWw+fAy4h6kRHt+hOuvX3yEGvD9ehnOkSVM3Ir1aJP7W1IbsKK424PFq1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dc/VmtWE7/1L2p/SAReU9bsTJYu/7b7xZTP7Pd9uvw4=;
	b=5jKurYDqRV6HbI+zBHAKmNKW5AAOHuFBqChYJwMwIIxb2KawL06PfPF4Jen9Wzf5g0YW
	 CqgUKm+inrQvARyd+esTYqCcfK6iCwi+T+aSsQ2KppXJqRXID2O3nJZ09HHNVWulRDU50
	 7bXKBTZrB9m+d5dBjTMXdH/m1ii28tDp11su97nqByBW6+Uzz48zCheLRLanfZ1ycU71z
	 nwcAmS9o9pDuWSlrjJnE7gHdCEVCLJWCvZvxTYO9rptv05ADu42nvVCB8SZvi7fTlfGmK
	 0pc2+r0fe3PnVkf9LsFuwbw3soaX60wI9vuRhmp9y6EpfNzX2kylFE7dLA8Y2KIY83g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oR1gLMj+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB77C606A31A;
	Mon, 21 Dec 2026 16:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oR1gLMj+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C681F000D9;
	Mon, 21 Dec 2026 16:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869121;
	bh=dc/VmtWE7/1L2p/SAReU9bsTJYu/7b7xZTP7Pd9uvw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oR1gLMj+Wn99Lw/Qx7YAZ8a9f12nOw/IAb5cveVu2lBEiMgU8PcIgaSMvKBm1C1Nz
	 SfniCWAiMkiuhtde8tk0DpWo7nnzwthz0cmVnh79WHDGS/FrqFAWFMnj8Mw1pYFCYs
	 sbvBAFVe5Fra34Si5mv0ebyM0PpV2mk/xVtDkKUg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 225/359] KVM: arm64: nv: Reset MMIO state when committing a nested exception
Date: Mon, 21 Dec 2026 16:52:05 +0100
Message-ID: <20261221155111.287732346@linuxfoundation.org>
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

From: Dan Carpenter <dan@pereq.eu>

commit 551e73d9e21ee2a6d045736246eafcd79b32d9c4 upstream.

KVM has two ways to commit a pending exception, commit_pending_events()
which also resets the MMIO emulation state, and a direct call to
__kvm_adjust_pc() which doesn't.  The EL1 to EL2 path in
kvm_inject_nested() uses __kvm_adjust_pc(), but it needs to use
commit_pending_events() instead.

The scenario is: the vcpu exits to userspace for an MMIO access and
userspace then injects a synchronous external abort or an SError using
the KVM_SET_VCPU_EVENTS ioctl.  If the vcpu is in L2 context and L1 has
asked for the exception, then kvm_inject_nested() enters the exception
straight away and vcpu->mmio_needed stays set.  On the next KVM_RUN,
kvm_handle_mmio_return() completes the access in L1's context so it
skips the first instruction of L1's exception vector and writes the
MMIO data to one of L1's registers.

Replace the __kvm_adjust_pc() with commit_pending_events() so that the
MMIO emulation state is cleared.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-221074@kernel.org/
Fixes: 9aba641b9ec2 ("KVM: arm64: nv: Respect exception routing rules for SEAs")
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261123-stale_mmio-v1-1-73f9c67a1bb0@pereq.eu
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/include/asm/kvm_host.h |    1 +
 arch/arm64/kvm/emulate-nested.c   |    2 +-
 arch/arm64/kvm/guest.c            |    2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)

--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1251,6 +1251,7 @@ int __kvm_arm_vcpu_get_events(struct kvm
 
 int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 			      struct kvm_vcpu_events *events);
+void commit_pending_events(struct kvm_vcpu *vcpu);
 
 void kvm_arm_halt_guest(struct kvm *kvm);
 void kvm_arm_resume_guest(struct kvm *kvm);
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2913,7 +2913,7 @@ static int kvm_inject_nested(struct kvm_
 	 * Make sure the exception actually took place before we load
 	 * the new context.
 	 */
-	__kvm_adjust_pc(vcpu);
+	commit_pending_events(vcpu);
 
 	kvm_arch_vcpu_load(vcpu, smp_processor_id());
 	vcpu_clear_flag(vcpu, IN_NESTED_EXCEPTION);
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -764,7 +764,7 @@ int __kvm_arm_vcpu_get_events(struct kvm
 	return 0;
 }
 
-static void commit_pending_events(struct kvm_vcpu *vcpu)
+void commit_pending_events(struct kvm_vcpu *vcpu)
 {
 	if (!vcpu_get_flag(vcpu, PENDING_EXCEPTION))
 		return;


