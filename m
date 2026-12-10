Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910160;
	b=sTYvZZ5EWTYYj6nOnfPyJDR4ihFq1KvlCutkupEK9M33eLf7W+5kKe16KC1NXr8zxNCY
	 NGmJQrRkivNRNqMK90MjIocdMI784MPpPGY18vYs5UnHa/tYil4GwuaXc/85UwpJJyXA1
	 +zVdnr1NKd/Ays8J+76hucIyPbNy6dxPe6rqHs8UTDDOXhjpk3Rx1w7ng/FiXE307wZhG
	 8XNJji/ms0Vh6RqdZkzDG7BAVhEcJSUURtiOXohdbgkdHKvahnobfnxDWgIt5j8218a+h
	 BHYzSHCdExSnQ3c7WR0mo41ZYkQxggB2dc9O9dJL01bomCRChhBWQhHN8ihLxUhzP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4dT+VoXAA4xxfPhwCj338f3V4f6Xj7Q/VklvVJaG7ak=;
	b=ceCkytZDtblvFyiANhUPA/mlnWBdvLizwK5yxvl4zzlMa+Pofp2XCUYZCuo3PvbQCm0/
	 3S22a4r0mVWfgR6bMv8uZgq7CSBy0BLFwKkD7FI3/HCe0mZe8KAVjfifKUkVADWQT7CC3
	 YFMkiAR4BBCbM0u8sX935ROI7fYfO5+M23R0L0GMVNmZT9LRgYtyD6A3cGPBEx2aWpNHJ
	 /rDN1zgGcwUlZUeMsE1TJs8N4Qugk1V4pY+UMx7u7upFwdNlRl4ackCDqhPn8fJbO13nm
	 t2X9YKA61FupKb/Zfzxb12SjvsFVuTigcXkZjuo+pk+wFaEt7MBraM+eI2DEpL1dd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZmJlUCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3FA606A325;
	Thu, 10 Dec 2026 13:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZmJlUCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E735E1F0092B;
	Thu, 10 Dec 2026 13:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910160;
	bh=4dT+VoXAA4xxfPhwCj338f3V4f6Xj7Q/VklvVJaG7ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZmJlUCDzSHwrjTa8yVhnwUynJ25ufZu13gdRxQ3+J0Z8p8wTBJ/2ba+w/PqcmfJs
	 O8wAqWO9x16BAxWlz0tFEPKLlv2cycWXLRC+hA/je71u8YU/gjCFAPco4ihRZ5t0y0
	 xpvWg9mfMGbLtPvBtO06btlEQ8I/rZjx8lGfFoFk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 015/509] KVM: WARN if there are in-flight memslot updates when a VMs process exits
Date: Thu, 10 Dec 2026 14:32:42 +0100
Message-ID: <20261210134023.664471334@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index d9a403d962a1c..6e11fd728932d 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -875,6 +875,14 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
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
@@ -1292,7 +1300,6 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * notifier between a start() and end(), then there shouldn't be any
 	 * in-progress invalidations.
 	 */
-	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 	if (kvm->mn_active_invalidate_count)
 		kvm->mn_active_invalidate_count = 0;
 	else
-- 
2.53.0



