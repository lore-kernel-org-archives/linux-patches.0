Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910182;
	b=hcLGLAqYMQuSUPorY7d4+aPO6uxCY1vrl09ABEnQpTSQfHHLA2C0s03X7X74iS4Ffswa
	 BH/J2RNCHnuRsQg4s9PqZYoBaYiE9o9fULpwAEEj6IWr+ZhaZTSP705+W+jjrBuDbImpu
	 bcxVV/ajvTsD38IO6/2CvS8OCw7hK3H+WOtXcM+QsWA3Pt8f/P8D+sPJJtNNhbb/nTLdW
	 fgRJpRm5WUsererqLLOnA8xMvjxV1ZJya48hGIPOcYR0BTv6yeCdAhNIvcYApUDt8/hvL
	 r4kZmPsW5XfNJEMa9znIV9xxJj4BQvalXH4Gsab8fDDCtYznNXLnjwL3uHAAPVk+YWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yAzvM6svpltksVrm9DWLO5mMS30OTktEzHizpHX2cpo=;
	b=brJvjvoyABJ1onQudH9Kpjc6Ky1MUKFt4CXvdx8kYBVb9bVJocpJ5AdV+cBaJF7s195W
	 jDduycM1AyYEIPq6DB3OzhkqesqOgCnp2VEluUTHx0qLOXrJF/erg48C81mL38NlHrz/H
	 a3dcPTjQicPRSB29TP6MUoPoXcP0J+VWnxD/q29oe/0G5IggO6xqk1HAEirCbmQhVKIye
	 joWfgN4psYeJBgnmiY7EhB1eFTyKKgC7l0aL/BJdtE+6410yQ/A+XZgK4iKzbznP1XmRo
	 BNPmcujpVfd8/WKYoO2UTjne3tBJ4aca2xOBn0FMhG7ECnnuOFU0et6EoOYqkUrQPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JHhYHE7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1610606A31D;
	Thu, 10 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JHhYHE7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169881F0092B;
	Thu, 10 Dec 2026 13:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910182;
	bh=yAzvM6svpltksVrm9DWLO5mMS30OTktEzHizpHX2cpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JHhYHE7jZaPoKEGkiKgw1X9Q4ldiTr600Z1mDOBTtVAiqpJ7/Ya6ihN/t0IPo8jUM
	 ohczd0oPpxp2uET6jC+dCBPInbJi2CB9lt5RjoVmHG436Frv9VUa6DVnn0R1/g5iGk
	 8WyEI5THBz23ErmhpMWcQ+ZrtlHIWYYoI2NBy+vE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Stefan Teodorescu <fane@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 005/509] KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
Date: Thu, 10 Dec 2026 14:32:32 +0100
Message-ID: <20261210134023.384558907@linuxfoundation.org>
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

[ Upstream commit d31322f7c0003c4b3cba9d44c85fd73aa877c9f9 ]

Queue a TLB flush when eagerly splitting a huge SPTE and adding a child
SPTE to the rmap fails due to hitting the recycle threshold.  If adding to
the rmap fails, __rmap_add() zaps the entire list of rmaps, including the
recently-added child SPTE.  Eliding the flush in that case is unsafe as the
huge SPTE is still PRESENT, after the TLB flush  performed by __rmap_add(),
i.e. can be (re)cached by running vCPUs.

Push the TLB flush out from __rmap_add() to its two callers by returning a
bool to indicate that a TLB flush is needed.  Return "TLB flush needed"
instead of success/failuire so that a feature cleanup can simply return the
result of kvm_zap_all_rmap_sptes() (which *should* always be true; if there
isn't at least one rmap entry, then things have really gone sideways).

Fixes: 0378739401cf ("KVM: x86/mmu: Avoid unnecessary flush on eager page split")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reported-by: Stefan Teodorescu <fane@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261113155010.442816-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2c2ff20f8ad0f..bf5e69499c0a7 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1700,7 +1700,7 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 
 #define RMAP_RECYCLE_THRESHOLD 1000
 
-static void __rmap_add(struct kvm *kvm,
+static bool __rmap_add(struct kvm *kvm,
 		       struct kvm_mmu_memory_cache *cache,
 		       const struct kvm_memory_slot *slot,
 		       u64 *spte, gfn_t gfn, unsigned int access)
@@ -1720,8 +1720,9 @@ static void __rmap_add(struct kvm *kvm,
 		kvm->stat.max_mmu_rmap_size = rmap_count;
 	if (rmap_count > RMAP_RECYCLE_THRESHOLD) {
 		kvm_zap_all_rmap_sptes(kvm, rmap_head);
-		kvm_flush_remote_tlbs_gfn(kvm, gfn, sp->role.level);
+		return true;
 	}
+	return false;
 }
 
 static void rmap_add(struct kvm_vcpu *vcpu, const struct kvm_memory_slot *slot,
@@ -1729,7 +1730,9 @@ static void rmap_add(struct kvm_vcpu *vcpu, const struct kvm_memory_slot *slot,
 {
 	struct kvm_mmu_memory_cache *cache = &vcpu->arch.mmu_pte_list_desc_cache;
 
-	__rmap_add(vcpu->kvm, cache, slot, spte, gfn, access);
+	if (__rmap_add(vcpu->kvm, cache, slot, spte, gfn, access))
+		kvm_flush_remote_tlbs_gfn(vcpu->kvm, gfn,
+					  sptep_to_sp(spte)->role.level);
 }
 
 static bool kvm_rmap_age_gfn_range(struct kvm *kvm,
@@ -7291,7 +7294,7 @@ static void shadow_mmu_split_huge_page(struct kvm *kvm,
 		 *
 		 * However, if a given SPTE points to a lower level page table,
 		 * that lower level page table may only be partially populated.
-		 * Installing such SPTEs would effectively unmap a potion of the
+		 * Installing such SPTEs would effectively unmap a portion of the
 		 * huge page. Unmapping guest memory always requires a TLB flush
 		 * since a subsequent operation on the unmapped regions would
 		 * fail to detect the need to flush.
@@ -7303,7 +7306,15 @@ static void shadow_mmu_split_huge_page(struct kvm *kvm,
 
 		spte = make_small_spte(kvm, huge_spte, sp->role, index);
 		mmu_spte_set(sptep, spte);
-		__rmap_add(kvm, cache, slot, sptep, gfn, sp->role.access);
+
+		/*
+		 * Queue a TLB flush if adding the SPTE to the rmap zapped the
+		 * child SPTE that was just added.  In that case, replacing the
+		 * huge SPTE with a shadow page will effectively unmap guest
+		 * memory (see above), as the huge SPTE is still PRESENT and
+		 * can be (re)cached in the TLB before it is replaced.
+		 */
+		flush |= __rmap_add(kvm, cache, slot, sptep, gfn, sp->role.access);
 	}
 
 	__link_shadow_page(kvm, cache, huge_sptep, sp, flush);
-- 
2.53.0



