Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911619;
	b=Mru8BpMlBn/cHTRErPIAFgWjU63dvEBzNp4BrVBn+I8qxRM5/Bzgt9BBHM6SZRzGIiZQ
	 EUs9PsGQXE3jI0VRTDurf55C5k0/hRflw6XeqDfO2jzNi4+ZWGIuph3jl6dk8Mzp3a4lB
	 jw2PLzhzMka4qJfFc3C3Nti3oLtwJgdpLjUYSS1HPlQqYXoH6+ECNYmcWYMjvT+lNVUPv
	 bejKz7TzO4YKPvWKI0amz6VLnUwPyoANQW7GsboiGlJ6iR86+lhYQF3Es8GBSnhmZN+Tg
	 p10JhXX0uaSwpA003opXdeS1BSEvAXyGXeoi89rmZ8DCmnqw4jjtg9iRlSz49sHS+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=THsR41+6f7BgAUQxwgrLBLeNKXKi7ZxuBmshKKZfHqk=;
	b=jo14+w0ehbQD4attjuYjdx6OVnXqR9h+Akztf9oXV/KufUg8AlQtb+q8IfJgbijhL2Sy
	 Qoan4UGh1PzAkqvzDqQwCL/ZmtB3qw6F4g6Myf7M06ZkVBDN3kMTcYuug2+/D4OF6/JKs
	 3YHKvryLdASs+lI7EHObQrdbGUkMQHw+zPNOqoqpj5Kw1Z5s9tIHP76qx47HOE3ocNGQa
	 +gKjEPjDRu8D88R1WCjtGm5p1H/cDR/G1dER1T/V7SOeJJjx49ZjrzgjRBPSmG7x7bGLO
	 tUrySSigWLFHNnKodJbFTnjvKRqvvQPMS+om9s/8t3/URHNFpSDAQ85pC4ax03FH88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftXBDQWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A43606A31A;
	Thu, 10 Dec 2026 14:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftXBDQWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6081F00936;
	Thu, 10 Dec 2026 14:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911618;
	bh=THsR41+6f7BgAUQxwgrLBLeNKXKi7ZxuBmshKKZfHqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ftXBDQWiq0Of9Ey92AH8x6r/+SJnAc9OpW90RfoeunHHSbmQdUf3VialkFt+W2fgP
	 o61JOQ2d2odHIRGjfnjDON4Px69ZueryvRFu5/U/OEBoZJ2Hbojop6pJnORbjvxmzD
	 Y+ifb4VukXqnhIumUEtLZ9wKokE1+QCkY/Q4WAVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 016/588] KVM: WARN if there are in-flight memslot updates when a VMs process exits
Date: Thu, 10 Dec 2026 14:31:28 +0100
Message-ID: <20261210134032.421076904@linuxfoundation.org>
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

[ Upstream commit fd00a80aa395b803832ebaf1c494d721e9483dbb ]

Move the sanity check on there being no outstanding memslot updates from VM
destruction to kvm_mmu_notifier_release(), i.e. WARN if there are
outstanding memslot updates when the VM is dying *or* the owning process is
exiting.  KVM subtly already guarantees (and relies on!) memslot updates to
be mutually exclusive with the mm dying.

If KVM unregistered its mmu_notifier between .invalidate_range_start() and
.invalidate_range_end(), then the invalidate count would be left elevated
until the VM is destroyed, but if there were an outstanding memslot update,
it would be impossible for the VM to be destroyed.

Opportunistically change the WARNs to WARN_ON_ONCE() so that a KVM bug
doesn't unintentionally DoS the host due to spamming dmesg (hanging a task
is bad enough).

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index eadd20efad5fd..7972d8dd2d55d 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -882,6 +882,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	struct kvm *kvm = mmu_notifier_to_kvm(mn);
 	int idx;
 
+	/*
+	 * No threads can be waiting in kvm_swap_active_memslots() as KVM only
+	 * allows KVM_SET_USER_MEMORY_REGION{,2} in process context, and only
+	 * from the process that created the VM, i.e. to @mm.  If @mm is dying,
+	 * then there can't possibly be outstanding memslot updates.
+	 */
+	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
+
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
@@ -1308,7 +1316,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.53.0



