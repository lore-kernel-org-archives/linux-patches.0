Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869882;
	b=QEnE7xgQRrcOgngfMVTPeis63LwY4GsHzwSNhbiRolzLKUwAz1nHovJh2kMMbKLMvsls
	 cOs4t2jviGbSed7HjujntOxbOFNtDUYsngHwQ/r1EJpezWK/hPWFcQRK4LzTSKzw0swGc
	 4TyzkjE8Bpo38mxOYxvInOW0GcdUQrDWSu8GT43yoeMzOmt/EERhWnGlEE2IQJj9sqC9y
	 rChtuhcEveTqAHJQW4cmOx55NTjjk6H8IzF2Wb6QvCNlxG36niigxsnggsAm4jO5CTXv+
	 cUEvjkazcscmZ2MHlwsTCx4vCDUzs9RF9CJL6b3RoKY37vTfS0fCxWN4ZU6eMopzacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBdUrZdD1Xt4G+LFEj1m65xqRZah85T55MSMBrXPdbM=;
	b=tdBgaPqonaxqfk5XEb8KyIzCAzH4+jsm+J255LHeTKQKZSBK+ZF9lx++egkpDNNVz8ux
	 xfBq6dLegE8t1r+LD+aOGi36g8OimC9m9+mdZqxfvHMtwomU82YNf/F76jxoK5/NFbq1J
	 vehgfNRAWAHs9VjIX3tjccCiBQp7dUvBfijc00KkgYaj8zM7ctK3egb3NLTlld1hSKcdr
	 Nb6WUPyUJQrV0VTo0zkJFLjggbtV2kejpUW5niYDqMn63L99lW5YmukZYMVC76ZkvASH7
	 XIwgcS1ChvPyi6phxH6SpR4EFkNfQnCDZXe91JXzd0yUnM5awszd770JUI+5hy9bZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIUBGMKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670CC606A339;
	Mon, 21 Dec 2026 16:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIUBGMKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1BA1F000DA;
	Mon, 21 Dec 2026 16:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869882;
	bh=PBdUrZdD1Xt4G+LFEj1m65xqRZah85T55MSMBrXPdbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qIUBGMKZSvR8SYOj3DDZTLB7l+Ike0WRo+J8cnNBn/mun5X9sppsmuw3DGOexB8+E
	 5ce86ru7EMemAnQMuH7y7CLNFOWdcF+EGgLgL51of6kT/S0lEAaUgmoB3+mwWMp7Wv
	 Tr3AMTeJ1LJ8ytpYBON+z/e68FqSQHmX5YleGARQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 212/336] KVM: arm64: nv: Reset MMIO state when committing a nested exception
Date: Mon, 21 Dec 2026 16:52:33 +0100
Message-ID: <20261221155108.303354192@linuxfoundation.org>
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
@@ -1193,6 +1193,7 @@ int __kvm_arm_vcpu_get_events(struct kvm
 
 int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 			      struct kvm_vcpu_events *events);
+void commit_pending_events(struct kvm_vcpu *vcpu);
 
 void kvm_arm_halt_guest(struct kvm *kvm);
 void kvm_arm_resume_guest(struct kvm *kvm);
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2790,7 +2790,7 @@ static int kvm_inject_nested(struct kvm_
 	 * Make sure the exception actually took place before we load
 	 * the new context.
 	 */
-	__kvm_adjust_pc(vcpu);
+	commit_pending_events(vcpu);
 
 	kvm_arch_vcpu_load(vcpu, smp_processor_id());
 	preempt_enable();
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


