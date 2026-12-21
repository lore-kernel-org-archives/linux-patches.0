Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870177;
	b=b4lqc2ceLxTX6LfruX+AEIa5W1xc9QS5jz/u06sriBOkbKA5izQm5alc4zayXnMAmY7j
	 azQZIDQjxQ+a2T1Syac1fH+FDrpK5dKXIDTqw2FQ1CEiUTPa6rFgaTQK9A5XfTWEU7GAt
	 w9S5mvHjfh4lLoTF0RmIj6lEHCxr8/ea+AysY2M7vnPlx091yLeMGv7BCwOn+oLe3ohcK
	 K/thFHMRU10H1BqQLMbHmiiuedJMSmtI4lUdc7o9c2vOUvtjjupxKKYjLlYpuzFDtJQ85
	 6HCPL1XOt6eER1kRxfEBEGgv/5j5YL+XUfMQQpH9vpWPdAm2rhie/vG0llExC+Bsq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhgDimVYiqR9n/Ye75LnWxneripJaMKmyn+wg8rEJ0w=;
	b=FWkPjYdnqsAjmoSNlLOeWWsRvx7UAhDDJFapLCK0VaRFIeagM7AjR4fQ4Sp2XJreSP8d
	 eg8XXzk0ZXh9fJ4rCeDeaQUHJsMLkRiA66H/u2neDlMSR3IKMNJz8fZ20N1kJwbMFifei
	 /pHBGZmjTQtY++4GIaDIZrCbq2gJEvC+PMwIF6OsPQbdtWl9Jlhprf6gR9ZMjfjrflcjN
	 eViHjgxuKwD1YzBrA6nKJX1Bf4ZphF7ea5PY51XWOjSD4/yBdvpBchTjXXap3BjJWsqqa
	 q20FC0FOqFYv/7iYZH5OPv8IyIaPq1IkOls4KvQPP7e+dwjYkR5eWtQPLArTdkpc/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wZBhdIHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC38C606A31A;
	Mon, 21 Dec 2026 16:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wZBhdIHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5431F000DC;
	Mon, 21 Dec 2026 16:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870177;
	bh=UhgDimVYiqR9n/Ye75LnWxneripJaMKmyn+wg8rEJ0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wZBhdIHmiKppy3KmEptYeUc3TxWioP4Coo+WhhngnYDLT1yHaukCGzhJlSFqNSPZp
	 S77JKaUQi9KrT+9S2yXfGByPFPL89nhkQZrh20XxFT+BBxHBUFUiAm7vzBj9LPS3P0
	 T8CXYzsM+owD/JTczNj0EM5l1gxWQE2aw/FRllJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Aashish Sharma <aashish@aashishsharma.net>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 333/336] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 21 Dec 2026 16:54:34 +0100
Message-ID: <20261221155111.129013922@linuxfoundation.org>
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

From: Aashish Sharma <aashish@aashishsharma.net>

[ Upstream commit 69d2d6dede2d6e424c58d74031a2680994374b73 ]

kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
callback, which can run concurrently from __mmu_notifier_release() and
mmu_notifier_unregister() when the last mm and KVM fd references are
dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
kvm_mmu_free_memory_cache() without locking, which is not thread-safe
and can double-free split_page_cache.

Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
(where split_page_cache is still empty). Keep freeing both the stage-2
PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
mmu_notifier_unregister() completes and all VM references are gone (see
commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
kvm_arch_destroy_vm()")).

Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
Cc: stable@vger.kernel.org # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
Link: https://patch.msgid.link/20261130221638.3810805-1-aashish@aashishsharma.net
Signed-off-by: Marc Zyngier <maz@kernel.org>
[ sashal: Skipped deleting the kvm_uninit_stage2_mmu() call because it was already absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/include/asm/kvm_mmu.h |    1 -
 arch/arm64/kvm/arm.c             |    4 +++-
 arch/arm64/kvm/mmu.c             |    6 ------
 arch/arm64/kvm/nested.c          |    2 +-
 4 files changed, 4 insertions(+), 9 deletions(-)

--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -175,7 +175,6 @@ void kvm_stage2_wp_range(struct kvm_s2_m
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -218,7 +218,7 @@ int kvm_arch_init_vm(struct kvm *kvm, un
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -269,6 +269,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -995,12 +995,6 @@ out_free_pgtable:
 	return err;
 }
 
-void kvm_uninit_stage2_mmu(struct kvm *kvm)
-{
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
-	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
-}
-
 static void stage2_unmap_memslot(struct kvm *kvm,
 				 struct kvm_memory_slot *memslot)
 {
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1205,7 +1205,7 @@ void kvm_arch_flush_shadow_all(struct kv
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*


