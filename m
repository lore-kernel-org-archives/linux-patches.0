Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868969;
	b=vVkBYZ0ym9ed+xLNkqaX+iaUDBtjAiF/UyS6ePkqZpIo33mONpf7tpCcPso1AKBHnrIU
	 OGiK2MQAe+Qitk4ZVflf8gC5ZeNF5JGVKMieW8wygfpwreiMB6XW8fqM+p6RcPNdflgHM
	 S4HhSSHRg0+qI6co8SBYunt9dxpRTVO98N6xVe9s4jIaSyt6gr26VM6ZGh7KMYQLXnh6t
	 txaNa6nN/wTLVnu5bWAt+kRrYbkqfDafvqWpIu3rPmyciVDhwRpmh5OTyyR/6Q4ZULFRp
	 4YOg1wF0rmwDnHbRxv0IPrDu45MdCqilOHziVnwYEMqlEnnbQ+uwZRDottHPA8/2VCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Ix2HCtW2H6LhOO1FROq5jlh/kb9dHWd4mUU0buor3k=;
	b=KxaMZQ19uhqh6dGL0YoaBwfs9sWZCH2Fs0D2jMYA2dqMbvEa0BAhoNGAdXGlk1193JVX
	 YaXVp+uS2JSe0NOCYR0AFggTBylmjXpFnW75gamyWGf78o2MOnlJSXG6bJKtOKRvz2on1
	 mPtpKHUmVbS94/IRMjOjb/NF2++/0eyc5eJykKrQrjBBzSWOK/iB6Wn0em51grmMQ+uMs
	 MepcqLUw9jR3VMGqZHDg1se9rfZlJQE2tmzBsGWrcWxxxCdbH2W4pm2sCgUGBmsafNtSo
	 +Ary9BzKuN0Bkcp9H15gZQcmEc+NX/eXWFxHqeSTJbIqbL6iBCXppSjWD7Hl8D29tCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zixm4e/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30A9606A334;
	Mon, 21 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zixm4e/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9E51F000D9;
	Mon, 21 Dec 2026 16:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868968;
	bh=7Ix2HCtW2H6LhOO1FROq5jlh/kb9dHWd4mUU0buor3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zixm4e/zUWS0XhZkG311HKJUAKE8/PM/9+TMx3jRq1VUFBDhyaI5ETvtZsETMFdqx
	 qY/OAAELT/n0kqY6buOyBQZcmWexToaYWWlFjWVYQ7XWmyY5cr7Cqt3MEVrYEhFOWs
	 giTWHYIpVwMHgBjcnuRyzTbNr/KvGAxbyzMuGUq0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 7.3 208/359] KVM: x86/mmu: Allocate shadow paging metadata only from core KVM_RUN loop
Date: Mon, 21 Dec 2026 16:51:48 +0100
Message-ID: <20261221155110.900513346@linuxfoundation.org>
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

commit 7b2c6d8e3f35e5b191d51eab2a69ddcc752daa20 upstream.

Add a dedicated helper to (pre)allocate shadow paging metadata on the first
use of an indirect (shadow) root in a VM, and invoke it only from the core
KVM_RUN loop.  Restricting the metadata allocation to a single, curated path
will allow temporarily dropping kvm->srcu in order to take slots_lock, i.e.
will allow protecting the metadata with slots_lock instead of
slots_arch_lock.

Allocating metadata only in the core run loop is viable as it's impossible
for the other paths that lead to kvm_mmu_reload() to trigger the very first
shadow root allocation.  kvm_tdp_mmu_map_private_pfn() and
kvm_tdp_page_prefault() are explicitly limited to direct/TDP MMUs, and
kvm_arch_async_page_ready() will only run if the current MMU and the queued
work item are both (in)direct (and the only way to queue an async #PF in an
indirect MMU is by taking a fault in a loaded indirect MMU).

Bug the VM if KVM attempts to allocate a shadow root without having already
allocated the metadata, i.e. if the above assertion/analysis doesn't hold
true.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261208000541.76134-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kvm/mmu.h     |   14 ++++++++++++++
 arch/x86/kvm/mmu/mmu.c |   19 ++++++++-----------
 arch/x86/kvm/x86.c     |    4 ++++
 3 files changed, 26 insertions(+), 11 deletions(-)

--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -354,6 +354,20 @@ static inline bool kvm_memslots_have_rma
 	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
 }
 
+int __kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu);
+
+static inline int kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu)
+{
+	if (likely(vcpu->arch.mmu->root.hpa != INVALID_PAGE) ||
+	    vcpu->arch.mmu->root_role.direct)
+		return 0;
+
+	if (kvm_shadow_root_allocated(vcpu->kvm))
+		return 0;
+
+	return __kvm_mmu_prepare_shadow_root(vcpu);
+}
+
 static inline gfn_t gfn_to_index(gfn_t gfn, gfn_t base_gfn, int level)
 {
 	/* KVM_HPAGE_GFN_SHIFT(PG_LEVEL_4K) must be 0. */
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4100,13 +4100,6 @@ static int mmu_first_shadow_root_alloc(s
 	struct kvm_memory_slot *slot;
 	int r = 0, i, bkt;
 
-	/*
-	 * Check if this is the first shadow root being allocated before
-	 * taking the lock.
-	 */
-	if (kvm_shadow_root_allocated(kvm))
-		return 0;
-
 	mutex_lock(&kvm->slots_arch_lock);
 
 	/* Recheck, under the lock, whether this is the first shadow root. */
@@ -4168,6 +4161,9 @@ static int mmu_alloc_shadow_roots(struct
 	int quadrant, i, r;
 	hpa_t root;
 
+	if (KVM_BUG_ON(!kvm_shadow_root_allocated(vcpu->kvm), vcpu->kvm))
+		return -EIO;
+
 	root_pgd = kvm_mmu_get_guest_pgd(vcpu, w);
 	root_gfn = (root_pgd & __PT_BASE_ADDR_MASK) >> PAGE_SHIFT;
 
@@ -4191,10 +4187,6 @@ static int mmu_alloc_shadow_roots(struct
 		}
 	}
 
-	r = mmu_first_shadow_root_alloc(vcpu->kvm);
-	if (r)
-		return r;
-
 	write_lock(&vcpu->kvm->mmu_lock);
 	r = make_mmu_pages_available(vcpu);
 	if (r < 0)
@@ -4351,6 +4343,11 @@ err_pml4:
 #endif
 }
 
+int __kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu)
+{
+	return mmu_first_shadow_root_alloc(vcpu->kvm);
+}
+
 static bool is_unsync_root(hpa_t root)
 {
 	struct kvm_mmu_page *sp;
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -8262,6 +8262,10 @@ static int vcpu_enter_guest(struct kvm_v
 		}
 	}
 
+	r = kvm_mmu_prepare_shadow_root(vcpu);
+	if (r)
+		goto cancel_injection;
+
 	r = kvm_mmu_reload(vcpu);
 	if (unlikely(r)) {
 		goto cancel_injection;


