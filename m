Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445064;
	b=lfKDR3TKF3THtDzw9Gn3t/mkJxyxMeJwWJ93CgDMVhdxoCcE5T0OqiNzEBObemFUFX8o
	 ScdvtoWTpPKpL9zbQwnYe3UGcMYfkuBTTlEGwEUq4pz/Xw13wKiQG3HJo3/LCwFnIdSsH
	 wwIGFOS9C30dKkY4xytnyt7ZfVWNuqQ452PDK1CHbelHrEROwV3gE5JMH/yt/Uzu5R0Af
	 t8Cn5wfCvEnj+8MImRrEfjBZcmr8aWXuZEiqLyxfDgvTGasAUCxr2mEwAWyGH3+ENpmEk
	 rkSaqqm8I7GEEDoxfAq5fo6YmBUZhp9r8uy8SlzfqlpeLOLiEPCrUxnQyqLO+KuGPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EWe72iwSad0Z21ZJLA2zZHOHZ5BYXb8UEGpOBBeFYkM=;
	b=zf5i9GQk6EtxLVhT1/5hDCModR+bgSSC9xees1UZawQaIa0sNlAEZytwzVI0i7W2dC3A
	 rBaWY1P7O1Kgn4NAGU71LHr9I8yQea7DWP7CUFjuExrT1c9bUq6IhFvDPvA6HgHpk/eA1
	 TAnlJJDdegfeo+F1XPNyBf8Hr+YYL44AvyeTima1Iq+ITbs8egYJLS1msd+amfaW8SysW
	 DoID3GtSoVxLw0phnbz1qXoo+na7eVdm2lRNrjamORgLYLInmmD7koKCMHAJXvHNU5N/v
	 WqBRyO5n+0oGMb+XhRHTOohQizWy86xKBZNAYc6IsQDCnr2ImR+exicQJ3i6TmPLq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tp9yku3M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FF4606A33D;
	Wed, 16 Dec 2026 18:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tp9yku3M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894EE1F00936;
	Wed, 16 Dec 2026 18:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445064;
	bh=EWe72iwSad0Z21ZJLA2zZHOHZ5BYXb8UEGpOBBeFYkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tp9yku3MSvPq1uYZvgTvFf641H75e61LbZQsLJfp+lwn/XENRsHp0a4zDKISWNnFW
	 cR2VU7iL0aykIo499RS9fVLBWCAF5gor8oOfvgRKanvdhs962lO4tAvSRX6ZodUAEO
	 4/SaIxLH7UPr5202uYJsUGbASAzZ3gO1QrVNVSZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 328/540] KVM: WARN if there are in-flight memslot updates when a VMs process exits
Date: Wed, 16 Dec 2026 15:49:45 +0100
Message-ID: <20261216145255.370863524@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 0e786482403fa..74c7e2d022dab 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -903,6 +903,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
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
@@ -1327,7 +1335,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.53.0



