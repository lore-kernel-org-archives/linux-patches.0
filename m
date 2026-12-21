Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869059;
	b=HzfXNTa67GNr1acLG+uA8Xh1P81oXpEMGFDOUrFbcyTry8HToJ5C4NB3OZHXBpxd08z6
	 l6ne49mccsJFhHGia+iZkKdAvz1f/+WfsumbDOH6uPrEyeID3rPdRw1RMrraMwK2cbOdJ
	 cj6b9ZwjOTnNh5fq0BBN/4lfi1ghR6r6sZJive3ZTQFF1iZ/GsH4f7+fLgPb/wxwm4DI3
	 iF40O3Oo+Tv3LFRAWwiRLIiya35HCFBituFXHbqJrPtaDRW5N2csVaOaZhk46usqT4IBe
	 Dlxbqzele5zYxemrEfPuNuOxtlxISU6GsCKxnU6H6oWvmaTHMlqb0rtCkRj/TcXmn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2IX+UDGgmXWiDCAOj2jj9hK+WVBKFpiZgmn592+n2s=;
	b=vuTyQ/RbxFI7C+tvztWDIRx0x0FXKy38Cd7hNOkFTybwg1a5YnviyVATJ3beriJlIRZh
	 yHvDBkjbPkpztQoLod1XwLgp97vdGHtdx/GTYp8JLsCXWLviWEeBMc/BeQwLYSm5iphBf
	 CV3RBevmNfWkfdxeTHAoutIS3fXQxDrsHBw1FF+0V6Ghu3Jdeye7jnRAXCskAPTy/RY8Q
	 rDGa3lhSzinwlYJ335nHqgKt2C86mFxgdype5UXTPn2JlSFHqlA3tNyCzB67e8Pi0tktQ
	 N3DnHW6KiSQnDZTXpMGfk+I3c8kG2yv4PFohCtWvalS3GgmfXLJ8EBm5fczwmmrO9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tSfgapDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBDE606A684;
	Mon, 21 Dec 2026 16:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tSfgapDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7000A1F000D9;
	Mon, 21 Dec 2026 16:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869058;
	bh=K2IX+UDGgmXWiDCAOj2jj9hK+WVBKFpiZgmn592+n2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tSfgapDi+CIX/Jx3XMGPiIiOU6FqfGdUDz7YgtIe9NETAJtPrF+ad0REUBajdWlPl
	 scUQ+WNqxf9htDDcbCSl//LGUg/oQYSybLjTUFBqVAcOzLxAulOmODiYcKQ/0EsJzl
	 krPd3lolRNYE+XM8Q/OBX2QPxhgBg6FFT354FtfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 245/359] KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved
Date: Mon, 21 Dec 2026 16:52:25 +0100
Message-ID: <20261221155111.751102043@linuxfoundation.org>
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

From: Christian Borntraeger <borntraeger@linux.ibm.com>

commit 7cb86c0b112283708100a53a900e3955ab36a419 upstream.

Shadow gmaps map host frames directly and do not hold references to
them; they rely on vsie unshadow events from the parent gmap to stay
consistent. When a memslot is deleted or moved, dat_delete_slot()
removes the parent entries with the raw exchange helpers, which do not
raise unshadow events, and kvm_arch_flush_shadow_memslot() is empty.

Once userspace unmaps the memory of the old slot, the mmu notifier finds
no memslot and does nothing, the host frames are freed, and existing
shadow gmaps still map them. A nested guest (guest 3) can then read and
write freed host memory.

Remove all shadow gmaps right after the parent entries of the old slot
have been removed, still under kvm->mmu_lock and before the ioctl
returns, so before userspace can unmap the memory. Memslot deletion is
rare; vSIE recreates shadows on demand.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c    |   21 +++++++++++++++++++++
 arch/s390/kvm/gmap/gmap.h    |    1 +
 arch/s390/kvm/gmap/kvm_mmu.c |   10 +++++++++-
 3 files changed, 31 insertions(+), 1 deletion(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -1278,6 +1278,27 @@ static void gmap_unshadow(struct gmap *s
 	gmap_put(sg);
 }
 
+/**
+ * gmap_unshadow_all() - Remove all shadow gmaps of a parent gmap.
+ * @parent: The parent gmap.
+ *
+ * Shadow gmaps map host frames directly and do not hold references to them.
+ * Use this when parent gmap entries are removed without raising vsie
+ * unshadow events, e.g. when a memslot is deleted or moved.
+ *
+ * Context: Takes parent->children_lock; kvm->mmu_lock may be held.
+ */
+void gmap_unshadow_all(struct gmap *parent)
+{
+	struct gmap *sg, *next;
+
+	guard(spinlock)(&parent->children_lock);
+	list_for_each_entry_safe(sg, next, &parent->children, list) {
+		if (is_shadow(sg))
+			gmap_unshadow(sg);
+	}
+}
+
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn)
 {
 	struct vsie_rmap *rmap, *rnext, *head;
--- a/arch/s390/kvm/gmap/gmap.h
+++ b/arch/s390/kvm/gmap/gmap.h
@@ -110,6 +110,7 @@ int gmap_insert_rmap(struct kvm_s390_mmu
 int gmap_protect_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gfn, gfn_t r_gfn,
 		      kvm_pfn_t pfn, int level, bool wr);
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn);
+void gmap_unshadow_all(struct gmap *parent);
 struct gmap *gmap_create_shadow(struct kvm_s390_mmu_cache *mc, struct gmap *gmap,
 				union asce asce, int edat_level);
 void gmap_split_huge_pages(struct gmap *gmap);
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -101,8 +101,16 @@ int s390_kvm_mmu_prepare_memory_region(s
 	}
 	scoped_guard(write_lock, &kvm->mmu_lock) {
 		kvm_s390_update_cmma_dirty(kvm, old);
-		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE)
+		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
 			rc = dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npages);
+			/*
+			 * The parent entries were removed without vsie unshadow
+			 * events, and shadow gmaps do not hold references to
+			 * the host frames they map. Drop all shadows before
+			 * userspace can unmap the memory of the old slot.
+			 */
+			gmap_unshadow_all(kvm->arch.gmap);
+		}
 		if (!rc && (change == KVM_MR_MOVE || change == KVM_MR_CREATE))
 			rc = dat_create_slot(mc, kvm->arch.gmap->asce, new->base_gfn, new->npages);
 	}


