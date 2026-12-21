Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874681;
	b=fkp9paEiB4cj2Xi7x04AbFxm+W0GlKHw4d1SJa+9+CQP7n5YpO6IEEG6/sMTcV/wMMzw
	 HvIUOASXVYpXpOw4o3BbPjCSPJTmKh/tP3VdBKIsA1MYwMI1BwdAcxS/RmRJ0WUg5qdxf
	 hAzO+B5VWwPon6aRJAzRK4w/nl1XdkMnITaHzsFVI9tT4MCrDzkYN5FRnbG4hkMidKNsq
	 IuQuXLMcKAfxi7q4pibma8IU2svV0lrJy4xj+U718cOtXMkx2tLQ4DTPO3AwPQeyHKTxS
	 TvCXDJBfvGGRX+G9ga0gM5KfpKLFfBQNI2fOHucda672JbqonCT1tGk9hhUDrfWS0FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=u1huJZsWSfEbjC74lXOttKIm4HCPUhgBbtzSCXwfVlw=;
	b=HdpgEJmyZNQjnQwwnvGuNRNWCPqWSINFewNdGukq9LVUiPgeNPit3N8lOAOPeYSTDJr+
	 Pubs2EBGdfgiqOW8oiPpXaUP/xWFJa15+0T1s5Bfz/Jc6+Z7ylMD+xxhzHk1MoD5fLWTZ
	 NBBlw6PEQ18rnyznwht1bugn4rZS4SdU3QD/1EYb2/IP5QD3t2fw5LB+rqGwG+WAc5nt1
	 jxiycH0bSR5mwSb6icycls72KZU0MXaE1oS/NHczLvnlRYMIXBuweICCsPZSci8EVb/wI
	 tlgNbxufZ3aMA2Qk3rHcX+IQRTNiA7v0mCqr+pzqhcyf/EMvgCdvZVppALtfV2y8O2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at07KYOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68855606F9FF;
	Mon, 21 Dec 2026 17:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at07KYOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB391F000DB;
	Mon, 21 Dec 2026 17:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874681;
	bh=u1huJZsWSfEbjC74lXOttKIm4HCPUhgBbtzSCXwfVlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=at07KYOAcaKPQwEs8d3DJNPBmMfvaVckbKRzbQ/qUqp+4y9uHbabr+4cQvM3eid05
	 BguaAwZjccHxcR6n7ZPJZS5WJ76rg00ya0ksIlp3RZfyeTMrlE5FeP1oWgZPC0e6BJ
	 YDDzOaV+9G+zOc9SuCMZxmLGK1KkcYKsW3TclfHhj+OWsRZ3AvPzGFj+mTwsWlLdUV
	 e+sWiD8+Frnex1hG2mn4onD3cgbOWewsOg5dRaMbsIvaCLcm+UttM3J8lKiiBht0PB
	 jPCL11AvAdouPJzpWKjozE6PyNgVlT3c/IY+38eimECDKkFiIgg4TR0Xs1K2AHATv1
	 /Az7g0Zpe3FVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	mpe@ellerman.id.au,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] KVM: PPC: implement .flush_memslot for BookE and Book3S-PR
Date: Mon, 21 Dec 2026 12:01:58 -0500
Message-ID: <20261221171316.1184659-803-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Paolo Bonzini <pbonzini@redhat.com>

[ Upstream commit b076667f98ae16366ac6612cb535e4675d81d9b3 ]

kvm_arch_flush_shadow_memslot() is called when memslots are deleted and
moved, with no MMU notifier invalidation.  This means that the shadow
pages (HPTEs for PR, TLB entries for e500) retain mappings from host
pfns to the old slot's gfns.

Implement the callback by unmapping the GFNs in the same way that Book3S-HV
does it.  Note that kvmppc_core_flush_memslot_pr() does not need TLB
invalidation, because kvmppc_mmu_pte_pflush() calls invalidate_pte()
on the entries, and that in turn invalidates the entry through either
the tlbie instruction or mmu_hash_ops.hpte_invalidate().

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b076667f98ae` to the checked-out Linux v7.3.6 tree.** On
this tree, KVM calls the PowerPC backend to invalidate a memory slot
before moving or deleting it. Both affected backends leave that callback
empty, so a guest can retain a translation to the slot’s former backing.
The patch connects those callbacks to invalidation code already present
in v7.3.6. It applies without edits, and the patched objects compiled
for all four configurations checked.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `KVM: PPC`, the verb is “implement,”
  and the stated intent is to invalidate shadow translations when BookE
  or Book3S-PR loses a memory slot. I matched the subject and supplied
  diff to upstream commit `b076667f98ae`. [Upstream commit](https://linu
  x.googlesource.com/virt/kvm/kvm/%2B/b076667f98ae16366ac6612cb535e4675d
  81d9b3)
- **1.2 Record:** `git show` found one trailer, `Signed-off-by: Paolo
  Bonzini <pbonzini@redhat.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** The author identifies a specific failure. Moving or
  deleting a slot need not change the host virtual mapping, so KVM
  cannot rely on an MMU notifier to invalidate existing translations.
  Book3S-PR can retain hashed page-table entries, and e500 can retain
  shadow TLB entries. The message gives no affected release, crash
  trace, reproducer, or field report. [Original submission](https://lkml
  .iu.edu/hypermail/linux/kernel/2611.2/16931.html)
- **1.4 Record:** This fixes an existing callback contract. The local
  header defines `kvm_arch_flush_shadow_memslot()` as the operation that
  flushes translations pointing to the slot. [KVM callback
  declaration](/home/sasha/linux-cve/include/linux/kvm_host.h:1264)

### Phase 2 — Diff and correctness

- **2.1 Record:** `git show --numstat --patch` found two hunks in two
  functions. `book3s_pr.c` gains seven lines and loses one. `booke.c`
  gains eight. Total scope is **15 insertions and one deletion**,
  entirely within PowerPC KVM.
- **2.2 Record:** `kvmppc_core_flush_memslot_pr()` previously returned
  immediately. It now passes the old slot’s half-open guest frame range
  `[base_gfn, base_gfn + npages)` to `kvm_unmap_gfn_range_pr()`. BookE’s
  `kvmppc_core_flush_memslot()` previously had an empty body. It now
  passes the same range to `kvm_unmap_gfn_range()` and calls
  `kvm_flush_remote_tlbs()` when requested. Both hunks change the normal
  slot-update path.
- **2.3 Record:** The bug is missing translation invalidation. PR’s
  helper walks the VM’s vCPUs and invalidates matching entries. The
  local e500 helper returns `true` unconditionally, making the caller’s
  remote flush essential. [PR range unmap](/home/sasha/linux-
  cve/arch/powerpc/kvm/book3s_pr.c:435) · [e500 range
  unmap](/home/sasha/linux-cve/arch/powerpc/kvm/e500_mmu_host.c:683)
- **2.4 Record:** The range and flush decision match the local helpers.
  The patch adds no allocation, lock, or public interface. Its main cost
  is a per-vCPU cache walk on PR or a full shadow TLB flush on e500
  during slot changes. One inherited limitation is that PR’s lower-level
  helper represents byte-range endpoints as `unsigned long`, which
  limits their width on 32-bit hosts. [PR physical-range
  flush](/home/sasha/linux-cve/arch/powerpc/kvm/book3s_mmu_hpte.c:292)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Targeted `git blame`, `git show`, and release-tag
  ancestry checks distinguish the origin of the callbacks from a later
  rename. The empty PowerPC per-slot hook appears in `2df72e9bc4c5` in
  v3.7. Commit `dfe49dbd1fc7`, first in v3.8, implemented the HV
  behavior and left BookE and PR empty. Commit `3a167beac07c`, first in
  v3.13, carried the PR no-op into the current operations callback. Both
  backend stubs are present at local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The provenance
  above comes from the actual diffs and ancestry checks.
- **3.3 Record:** I inspected the last 20 local changes to the two files
  and the adjacent upstream PowerPC changes. The candidate’s parent,
  `599210e5544d`, removes a redundant configuration guard from BookE’s
  TLB-request handler. Both local configurations that build `booke.o`
  already satisfy that guard. The separate `93862ef1afdd` change handles
  whole-VM flushing. The local move/delete path invokes the per-slot
  callback independently.
- **3.4 Record:** `MAINTAINERS` lists Paolo Bonzini as the KVM
  maintainer. A path-limited author history also confirms earlier e500
  MMU work, including `55f4db79c4d94` and `03b755b2aa48d`. [KVM
  maintainers](/home/sasha/linux-cve/MAINTAINERS:14274)
- **3.5 Record:** Searches for the affected functions, inspection of
  their declarations and build guards, and the four object builds
  confirmed that the range type, both unmap helpers, and the remote-
  flush operation exist locally. No prerequisite cherry-pick was
  identified.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c b076667f98ae` matched the submission by
  exact patch ID. `b4 dig -a` found one revision, v1, dated November 20,
  2026. The thread saved with `b4 dig -m` contained only the original
  submission. It records no objection, requested change, review
  endorsement, or stable nomination. [Matched thread](https://patch.msgi
  d.link/20261120133623.479601-1-pbonzini@redhat.com)
- **4.2 Record:** `b4 dig -w` confirmed that the recipients included KVM
  reviewer Sean Christopherson, PowerPC KVM maintainer Madhavan
  Srinivasan, reviewer Nicholas Piggin, and the KVM, Linux kernel, and
  `linuxppc-dev` lists. The retrieved thread establishes delivery to the
  review audience. [Submission
  headers](https://lists.openwall.net/linux-kernel/2026/11/20/1925) ·
  [PowerPC KVM maintainers](/home/sasha/linux-cve/MAINTAINERS:14338)
- **4.3 Record:** The commit and retrieved submission contain no bug-
  report link or reporter. Field incidence, user count, and reporter-
  assessed severity are **unverified**.
- **4.4 Record:** The exact-match submission is a standalone `[PATCH]`.
  Its diff matches the commit, and `b4` found no numbered series or
  later revision.
- **4.5 Record:** Searches of accessible indexes found the submission
  and KVM pull request. Direct stable-list searches returned HTTP 403 on
  retry, and alternate archive queries also failed. A separate stable
  nomination or objection is **unverified** and carries no weight in the
  verdict.

### Phase 5 — Code paths

- **5.1 Record:** The only modified functions are
  `kvmppc_core_flush_memslot_pr()` and BookE’s
  `kvmppc_core_flush_memslot()`. Semcode was unavailable, so I used `git
  grep` and read the definitions and callers.
- **5.2 Record:** In v7.3.6, `kvm_invalidate_memslot()` calls
  `kvm_arch_flush_shadow_memslot(kvm, old)`. PowerPC forwards it to
  `kvmppc_core_flush_memslot()`. BookE implements that symbol directly.
  Book3S dispatches through `kvm_ops->flush_memslot`, which selects the
  PR callback for a PR VM. [Generic caller](/home/sasha/linux-
  cve/virt/kvm/kvm_main.c:1841) · [PowerPC
  forwarding](/home/sasha/linux-cve/arch/powerpc/kvm/powerpc.c:767) ·
  [Book3S dispatch](/home/sasha/linux-cve/arch/powerpc/kvm/book3s.c:863)
- **5.3 Record:** PR’s `kvmppc_mmu_pte_pflush()` calls
  `invalidate_pte()` for matching entries. The 32-bit implementation
  clears the hardware entry and issues `tlbie`. The 64-bit
  implementation calls `mmu_hash_ops.hpte_invalidate()`. This accounts
  for the absence of a separate PR shootdown. On BookE, the vCPU handles
  `KVM_REQ_TLB_FLUSH` through `kvmppc_core_flush_tlb()`, which
  invalidates shadow TLB state and clears its tracking data. [PR
  32-bit](/home/sasha/linux-
  cve/arch/powerpc/kvm/book3s_32_mmu_host.c:49) · [PR
  64-bit](/home/sasha/linux-
  cve/arch/powerpc/kvm/book3s_64_mmu_host.c:24) · [BookE
  flush](/home/sasha/linux-cve/arch/powerpc/kvm/e500_mmu_host.c:292)
- **5.4 Record:** I traced the VM memory-region ioctl through
  `kvm_vm_ioctl_set_memory_region()`, `kvm_set_memory_region()`, and
  `kvm_set_memslot()`. The generic code publishes the invalid slot
  before calling the architecture hook with the old slot. This is
  reachable during a userspace VM-management operation. [Slot
  update](/home/sasha/linux-cve/virt/kvm/kvm_main.c:1903) · [VM
  ioctl](/home/sasha/linux-cve/virt/kvm/kvm_main.c:5228)
- **5.5 Record:** Book3S-HV already invalidates mappings in its own slot
  callback. PR dirty logging already uses the same per-vCPU physical-
  range flush. KVM’s MMU-notifier code also honors a backend’s request
  for a remote flush. [HV slot flush](/home/sasha/linux-
  cve/arch/powerpc/kvm/book3s_64_mmu_hv.c:855) · [PR dirty
  logging](/home/sasha/linux-cve/arch/powerpc/kvm/book3s_pr.c:1875) ·
  [Generic flush decision](/home/sasha/linux-
  cve/virt/kvm/kvm_main.c:639)

### Phase 6 — Local applicability and tests

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
  and `HEAD` is `1a0388846138e`. I verified both no-op bodies in that
  checkout. [Local PR callback](/home/sasha/linux-
  cve/arch/powerpc/kvm/book3s_pr.c:1893) · [Local BookE
  callback](/home/sasha/linux-cve/arch/powerpc/kvm/booke.c:1847)
- **6.2 Record:** `git apply --check --index` passed for the exact
  upstream diff. I applied it to temporary copies of the local sources
  and cross-compiled the affected objects for **Book3S-32 PR, Book3S-64
  PR, e500v2, and e500mc**. `file` and `llvm-nm` confirmed PowerPC
  objects and callback symbols. The first e500v2 build stopped because
  Clang rejected the configuration’s `8540` CPU name. It passed with
  `CONFIG_TARGET_CPU=8548`. `git diff --check` and `checkpatch.pl` also
  passed.
- **6.3 Record:** Path-limited history and current source showed no
  equivalent local fix. Related commit `bcb63dcde8299` corrected which
  slot the generic caller passes. Both backend bodies still do nothing
  with it. An isolated test of the patched callback bodies verified the
  old slot pointer, range boundaries, and flush call counts for two
  ranges and both BookE helper return values. Hardware behavior was
  **not runtime-tested**. The host is x86-64 and has no `/dev/kvm`.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, platform-specific.** The affected code
  enforces guest memory mappings for PowerPC KVM. The build rules select
  these objects for Book3S PR and e500 configurations. [PowerPC KVM
  build rules](/home/sasha/linux-cve/arch/powerpc/kvm/Makefile:124)
- **7.2 Record:** `git log -20 -- arch/powerpc/kvm/` showed active local
  work, including recent MMU locking and memory-lifetime fixes.
  `MAINTAINERS` describes 64-bit PR as receiving occasional fixes and
  lists Book3E and 32-bit support as orphaned. [Subsystem
  status](/home/sasha/linux-cve/MAINTAINERS:14338)

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is VMs using Book3S-PR or
  BookE/e500 on PowerPC hosts. Book3S-HV has a separate callback.
- **8.2 Record:** The relevant operation is a move or deletion of a slot
  with cached guest translations. The ioctl is available to a process
  with the VM file descriptor and the owning address space. I found no
  additional capability check on this path. Deployment permissions and
  the frequency of slot changes are **unverified**. [VM ownership
  check](/home/sasha/linux-cve/virt/kvm/kvm_main.c:5206) · [Memory-slot
  API](/home/sasha/linux-cve/Documentation/virt/kvm/api.rst:1367)
- **8.3 Record:** **HIGH severity.** A cached guest translation can
  continue to select the old backing after KVM has revoked that guest-
  physical mapping. That is a concrete memory-isolation and correctness
  failure. An observed crash, data-corruption incident, or guest escape
  is **unverified**.
- **8.4 Record:** **High benefit, low backport risk.** The patch
  restores invalidation at the point where generic KVM requires it,
  using existing backend mechanisms. The principal trade-off is the work
  of flushing cached translations during slot updates. I did not measure
  its latency.

### Phase 9 — Stable rules and decision

- **9.1 Record:** The evidence for backporting is the reachable local
  bug, the existing invalidation helpers, the clean apply, and the build
  and callback tests. The qualifications are the full e500 flush cost,
  the inherited 32-bit PR range width, and the absence of a PowerPC
  runtime result. Field incidence and separate stable-list discussion
  remain unverified.
- **9.2 Record:** I checked the six requested criteria against the diff,
  the local code, and the tests above. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing backend semantics
  match the new calls. Four object builds and isolated callback tests
  passed. Hardware runtime coverage remains open. |
  | Fixes a real user-affecting bug | PASS | The VM slot-update path
  reaches two empty invalidation callbacks. |
  | Important issue | PASS | Stale translations compromise guest memory-
  map integrity. |
  | Small and contained | PASS | Two callback bodies, 15 insertions, one
  deletion. |
  | No new feature or API | PASS | Implements the existing per-slot
  invalidation contract. |
  | Applies to the local tree | PASS | Exact upstream diff applies to
  v7.3.6 and the affected objects compile. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  correctness fix under the ordinary stable rules.
- **9.4 Record:** Backport the upstream diff unchanged to the checked-
  out v7.3.6 tree.

**YES**

 arch/powerpc/kvm/book3s_pr.c | 8 +++++++-
 arch/powerpc/kvm/booke.c     | 8 ++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kvm/book3s_pr.c b/arch/powerpc/kvm/book3s_pr.c
index ecfb88bf6464d..babe42a98c8a3 100644
--- a/arch/powerpc/kvm/book3s_pr.c
+++ b/arch/powerpc/kvm/book3s_pr.c
@@ -1893,7 +1893,13 @@ static int kvm_vm_ioctl_get_dirty_log_pr(struct kvm *kvm,
 static void kvmppc_core_flush_memslot_pr(struct kvm *kvm,
 					 struct kvm_memory_slot *memslot)
 {
-	return;
+	struct kvm_gfn_range range = {
+		.slot = memslot,
+		.start = memslot->base_gfn,
+		.end = memslot->base_gfn + memslot->npages,
+	};
+
+	kvm_unmap_gfn_range_pr(kvm, &range);
 }
 
 static int kvmppc_core_prepare_memory_region_pr(struct kvm *kvm,
diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
index 13ad4cf5fa71f..4ecdf29e87dd5 100644
--- a/arch/powerpc/kvm/booke.c
+++ b/arch/powerpc/kvm/booke.c
@@ -1846,6 +1846,14 @@ void kvmppc_core_commit_memory_region(struct kvm *kvm,
 
 void kvmppc_core_flush_memslot(struct kvm *kvm, struct kvm_memory_slot *memslot)
 {
+	struct kvm_gfn_range range = {
+		.slot = memslot,
+		.start = memslot->base_gfn,
+		.end = memslot->base_gfn + memslot->npages,
+	};
+
+	if (kvm_unmap_gfn_range(kvm, &range))
+		kvm_flush_remote_tlbs(kvm);
 }
 
 void kvmppc_set_epcr(struct kvm_vcpu *vcpu, u32 new_epcr)
-- 
2.53.0

