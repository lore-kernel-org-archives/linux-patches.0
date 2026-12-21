Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869046;
	b=EEJnGuQW9p8A94R6vF2eUUBrXe1NKrfTk0E1kMEr8H/Ne6zY2MIeOJyXyAPAtNzAtiJb
	 pnbwq7/sT2+GkG9EcHF7dCDc5fmSq7bvpn9JlyPbFmg3R0do8mzfuEHXnopBqq/08DQCq
	 LiKmIkytFVzArIsbgkEVgwqHPNyd4i6XgM+t5/FeToeD6pUBv2zYq7E4Em5wBMtKLhv3G
	 DdbjOPq32jHTngZ4P+nKWG9/nkga+UeTx+PONTWOlnSS6NWAayM21cWZ7xsuaRFK+y3cN
	 7Q92ljjoJ+rFXYL6bs1A0aE3peSM2yA0Nb3M5Ol6giIV+db/gNqJuHrsrC+iYGTMuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uMkVp2+jQXbhGIcbuIm6tBo/yv8EcsKfjNCxiarKGzQ=;
	b=amtV0MhOChZG56U2B5V8gAmgT6E+0fOPUWMYfNZxYG4PQoKskUhlRR89Wbj9MO+MtncE
	 6MO6R+tsyDRuL4sEN+9WvFQ6aNDGT34VcXrXMQgLF961hjRCcLN1JRTF1TK/0cN15gWhX
	 nTl/GfUqBmAksuucXRhPEI+74lPlRzUhNxIxTcQu8bIJqqbft3Fukjj1oP2zq0TOweM9S
	 9QrcSco1F4Yx9INswUpTIjG0gUYKagriWbe3kAYI8DUazjyy3Q21sEMYzQ9752iroMxDa
	 k1aSiDURAFn2MBdqSDliyxf7LAtUj5JcIncLCuNwj0+T3SuQTQni+zWLal8iuDwsqYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gfJlMtcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBEC606A686;
	Mon, 21 Dec 2026 16:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gfJlMtcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC5B1F000DA;
	Mon, 21 Dec 2026 16:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869046;
	bh=uMkVp2+jQXbhGIcbuIm6tBo/yv8EcsKfjNCxiarKGzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gfJlMtcmEu5zJ4rJq/QupumI89FJfIMsBVgEDFVArGLviSPU1ZkRpfMsjnf10GTgx
	 /Mbw7MlySplwuqwjth1PJqDDYovP33gzaWc1RwKOP7d4KWLv50UkjjyQpxJtTCqK+8
	 UsAQNQ38NGXbsYB+iGztXKYqw+PeiV1zN0iChqr8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 240/359] KVM: s390: Only allocate page table when cmma is enabled
Date: Mon, 21 Dec 2026 16:52:20 +0100
Message-ID: <20261221155111.632920877@linuxfoundation.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit 902c7ba6a48cb396b02d7f56ad0a1115e6469f86 upstream.

When a guest-originated page fault happens, if CMMA is enabled, and if
the fault looks like it is the first fault in the segment, allocate
only the page table, and do not attempt to also actually fault-in the
memory. Whether the fault is the first one is determined by checking
that the gmap tables have neither page tables nor large pages for the
faulting address.

For a CMMA-enabled guest, the first fault in a segment is almost surely
caused by the guest running ESSA. Once the page table is in place, even
if all the entries within are not present, ESSA will not cause any
further page faults.

If the origin of the fault was not ESSA, a new DAT fault will occur
immediately, which will then go through the normal path (since the ptes
are now reachable) and actually fault-in the memory.

Without this fix, ESSA will cause a fault on the first page of each
segment (1M block). If userspace is backing the guest with huge pages
(hugetlbfs or THP), the page fault will be resolved by faulting in the
whole huge page. The result is that, at guest startup, the whole guest
memory is faulted in, since the guest will usually mark all of its
memory at boot using ESSA.

With this fix, no extra guest memory is allocated. This will also
prevent the first page in each segment from being faulted in, regardless
of hugepages.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/dat.h     |    1 +
 arch/s390/kvm/gmap/faultin.c |   27 +++++++++++++++++++++++++--
 arch/s390/kvm/s390/s390.c    |    1 +
 3 files changed, 27 insertions(+), 2 deletions(-)

--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -505,6 +505,7 @@ struct guest_fault {
 	bool attempt_pfault;	/* Attempt a pfault first */
 	bool valid;		/* This entry contains valid data */
 	bool crste_region3;     /* Whether crstep refers to a region3 entry */
+	bool guest_originated;	/* Fault event actually generated by guest operation */
 	void (*callback)(struct guest_fault *f);
 	void *priv;
 };
--- a/arch/s390/kvm/gmap/faultin.c
+++ b/arch/s390/kvm/gmap/faultin.c
@@ -37,8 +37,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu
 	struct kvm_s390_mmu_cache *mc = NULL;
 	struct kvm_memory_slot *slot;
 	unsigned long inv_seq;
-	int rc = -EAGAIN;
-	int foll;
+	bool cmm_first_fault;
+	int foll, rc;
 
 	foll = f->write_attempt ? FOLL_WRITE : 0;
 	foll |= f->attempt_pfault ? FOLL_NOWAIT : 0;
@@ -53,6 +53,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu
 	scoped_guard(read_lock, &kvm->mmu_lock) {
 		if (gmap_try_fixup_minor(kvm->arch.gmap, f) == 0)
 			return 0;
+		cmm_first_fault = uses_cmm(kvm->arch.gmap) && f->guest_originated && !f->ptep &&
+				  f->crstep && crste_none(READ_ONCE(*f->crstep));
 	}
 
 	if (!mc) {
@@ -62,6 +64,27 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu
 		mc = local_mc;
 	}
 
+	/*
+	 * For guest-originated faults when CMMA is active, if no leaf
+	 * tables were present, allocate the page table only, do not also
+	 * fault-in the memory.
+	 */
+	if (cmm_first_fault) {
+		int flags = DAT_WALK_ALLOC;
+
+		rc = kvm_s390_mmu_cache_topup(mc);
+		if (rc)
+			return rc;
+		scoped_guard(read_lock, &kvm->mmu_lock) {
+			flags |= uses_skeys(kvm->arch.gmap) ? DAT_WALK_USES_SKEYS : 0;
+			rc = dat_entry_walk(mc, f->gfn, kvm->arch.gmap->asce, flags,
+					    TABLE_TYPE_PAGE_TABLE, &f->crstep, &f->ptep);
+			if (!rc)
+				return 0;
+		}
+	}
+
+	rc = -EAGAIN;
 	while (rc == -EAGAIN) {
 		f->valid = false;
 		inv_seq = kvm->mmu_invalidate_seq;
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4616,6 +4616,7 @@ static int vcpu_dat_fault_handler(struct
 	struct guest_fault f = {
 		.write_attempt = wr,
 		.attempt_pfault = pfault_enabled(vcpu->arch.gmap),
+		.guest_originated = true,
 	};
 	int rc;
 


