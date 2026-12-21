Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873294;
	b=Y4lw3SMPxluInMJyJMjO4+/miSqfPcPyYuhM1LK+rMoDUj5gBZFfMXt2EBHRYcBx/l1I
	 0116nZcPvVT/bsxHJ6kks0PZKXirxW6x1NBvmo9NFgf0bzxElaljCL8mEtebgmXX6V09u
	 3Xur6MLCF2Di5Qz5XV3Zw+CcXwZB7jGUdMb6FByFBC+3ZCB/IUiTu1yPnaJPD4GJiyt0v
	 +rm5hGIdaTrcRr4N9IGQxFUO5eXUSJ/fob0THnsAac92N+fdRgMgrQvfA27+BlImLzror
	 p9YXtTmcwmbMfVIF9M03v7xrk7cwx/YZt0dn4eGg94OHdknxWP1f01oCUmOXNQwhOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gi4qzn0EbQCjz+uCD8v093AGB5o2DmLa6UTFH3Q0UKw=;
	b=2ORs0NK7YeM19RtRPzLKj3VP8pWSstYCmLQ9iMgXRVx2mvYo3X1KOvwwO0gnFtjdio/X
	 5angAR86VxJRtfsy6RM4zBTYeRXOpLiHUUtP3aHEmjARyS9UrUmyfKEVz8laIovkQAVWE
	 3pp3BqDyn5CKneXQGvrRx7eotZXy5P8zV/yj0puSJMFSd1kC3D4fpAZiFGtVsh8NiYtdv
	 YgH3CgXp1K7BkXYl0NTXLNIEE8aDLOHAiORlobNo6U+91oxQhmg5qWjcluHTQLD2JF2ry
	 8aQWStDumcq8XL/yT2m2xyEc5isPCe4fwQ9lgmIz/8wCwvILwvaiwDL553nxzmnvIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyvLSIDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BD5606BA43;
	Mon, 21 Dec 2026 17:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyvLSIDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA961F000DB;
	Mon, 21 Dec 2026 17:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873294;
	bh=gi4qzn0EbQCjz+uCD8v093AGB5o2DmLa6UTFH3Q0UKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kyvLSIDzf7GhaWeJevaunJbgXjmgmKz3w2ftmnH5OuHJML42TOPH5KYJm4bgbi7hu
	 uhkAcQ+BG0FGXzmZCnSRUNcP0NUtTkvOP4265LI78iLJ3Kbr032MoufPI5HZvY+gNM
	 3dRT8l+zS3Tt+2Ebseh3ZgdC0mZphXFXz01ETffGo++vSLsT2AypVfPtMLyvwu3gjZ
	 Qf2i/bvs6aWr7ALDYhwzV6fCtrArNroJCzhktcQvVFzN5NyPsdsiuOt2InXNMC2w2Z
	 CkLywY/PvzO+ET/vSISuR5i1CvxE6USxK39Xs5gRUXpo619PMUFGygM7DXzDAoohgn
	 1KbVsJPEc7y9A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sergey Gordeychik <scadastrangelove@gmail.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	arve@android.com,
	tkjos@android.com,
	maco@android.com,
	joel@joelfernandes.org,
	cmllamas@google.com,
	surenb@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] rust_binder: use KVVec for files_to_translate
Date: Mon, 21 Dec 2026 11:49:27 -0500
Message-ID: <20261221171316.1184659-52-sashal@kernel.org>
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

From: Sergey Gordeychik <scadastrangelove@gmail.com>

[ Upstream commit cad5591bc098ab367682e483ea7b34166cefdf12 ]

The num_fds value in a binder_fd_array_object is bounded by the
transaction buffer. However, its in-kernel metadata is larger than the
u32 array on the wire.

On 64-bit systems, FileEntry occupies 24 bytes. About 900,000 entries
therefore make files_to_translate request roughly 20.6 MiB of
physically contiguous memory, triggering a warning in
__alloc_frozen_pages_noprof.

translate_fds() later allocates Reservation entries from the same
count. At 16 bytes per entry, this requires another 13.7 MiB contiguous
allocation.

Neither vector requires physical contiguity. Use KVVec for both so
large allocations can fall back to vmalloc.

Tested under QEMU/KVM. The 900,000-entry reproducer no longer triggers
a page allocator warning, and a 300,000-entry transaction that repeats
one valid fd reaches translate_fds() without WARN or BUG.

Found with the rust-in-peace agentic pipeline
(https://github.com/scadastrangelove/rust-in-peace).

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sergey Gordeychik <scadastrangelove@gmail.com>
Link: https://patch.msgid.link/20260828090757.96282-1-scadastrangelove@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `cad5591bc098a` to the checked-out **Linux v7.3.6** tree. A
Binder file-descriptor array can fit within the transaction buffer while
its kernel bookkeeping exceeds the size the page allocator can supply
contiguously. The resulting warning was reproduced. The patch changes
four lines, the local file exactly matches the upstream preimage, and
`git apply --check` passes. [Local allocation code](/home/sasha/linux-
cve/drivers/android/binder/allocation.rs:169) · [Author’s test
report](https://lists.openwall.net/linux-kernel/2026/08/28/727)

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `rust_binder`. The verb is “use.” The
  subject names `files_to_translate`, and the body explains why the
  receive-side reservations vector needs the same allocator.
- **1.2 Record:** The complete trailers are `Reviewed-by: Alice Ryhl
  <aliceryhl@google.com>`, `Signed-off-by: Sergey Gordeychik
  <scadastrangelove@gmail.com>`, `Link: https://patch.msgid.link/2026082
  8090757.96282-1-scadastrangelove@gmail.com`, and `Signed-off-by: Greg
  Kroah-Hartman <gregkh@linuxfoundation.org>`. Testing is documented in
  the body. There is no separate `Tested-by`, `Reported-by`, `Fixes`,
  `Acked-by`, or stable `Cc` trailer.
- **1.3 Record:** Each on-wire descriptor occupies four bytes. The
  author reports 24 bytes per `FileEntry` and 16 per `Reservation` on
  the tested 64-bit system. At 900,000 entries those vectors require
  about 20.6 MiB and 13.7 MiB respectively. The reported symptom was a
  warning in `__alloc_frozen_pages_noprof`. The message names no
  affected kernel release. [Original submission](https://lore.kernel.org
  /r/20260825161712.41471-1-scadastrangelove@gmail.com)
- **1.4 Record:** The allocator substitution fixes a reproducible error
  on the transaction path. The author reports that the larger test
  stopped warning under QEMU/KVM and a separate 300,000-entry test
  reached `translate_fds()` without a warning or BUG. That second result
  establishes how far the transaction progressed. Successful end-to-end
  delivery was not reported. [Test
  report](https://lists.openwall.net/linux-kernel/2026/08/28/727)

## Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/android/binder/allocation.rs`,
  changes by **+4/−4**. The affected functions are
  `Allocation::translate_fds()` and `TranslatedFds::new()`. Two struct
  fields also change. [Allocation source](/home/sasha/linux-
  cve/drivers/android/binder/allocation.rs:200)
- **2.2 Record:** The four edits switch the reservation allocation in
  `translate_fds()` to `KVVec::with_capacity`, the
  `FileList.files_to_translate` field to `KVVec<FileEntry>`, the
  `TranslatedFds.reservations` field to `KVVec<Reservation>`, and the
  empty reservation constructor to `KVVec::new()`. The first field
  controls sender-side vector growth. The reservation edits cover
  recipient-side translation, including its empty-result path.
- **2.3 Record:** This is an allocation failure caused by requiring
  physical contiguity for ordinary vector storage. Both vectors are
  accessed through Rust collection operations. The local `KVmalloc`
  implementation permits a virtually contiguous fallback when the
  physical allocation fails. [Rust allocator](/home/sasha/linux-
  cve/rust/kernel/alloc/allocator.rs:53) · [Kernel
  fallback](/home/sasha/linux-cve/mm/slub.c:7102)
- **2.4 Record:** Regression risk is low. The patch preserves
  `GFP_KERNEL`, descriptor reservation and installation order, and error
  propagation. It introduces no lock or UAPI change. The review concern
  about the separate `close_on_free` vector is addressed in Phase 4.
  [Translation and installation](/home/sasha/linux-
  cve/drivers/android/binder/allocation.rs:200)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes all four original lines to
  `eafedbc7c050c`, “rust_binder: add Rust Binder driver.” Ancestry
  checks place that change after v6.17 and in v6.18-rc1, making v6.18
  its first final release. It is an ancestor of this checkout.
- **3.2 Record:** There is no `Fixes` target to follow. Inspecting the
  introducing commit and blaming the exact lines independently
  established the origin.
- **3.3 Record:** Local file history includes `25917c05ab477`, which
  added FD translation tracepoints, and `fc74559e2dd44`, which changed
  FD closing. Neither replaced the affected allocations. The candidate
  is a standalone patch.
- **3.4 Record:** Sergey Gordeychik is the author. The path-limited
  author search found this candidate in mainline and no earlier commit
  by him under `drivers/android` in local `HEAD`. Alice Ryhl, who
  introduced the driver and reviewed this change, is listed as an
  Android driver maintainer. [Maintainers](/home/sasha/linux-
  cve/MAINTAINERS:1989)
- **3.5 Record:** No prerequisite backport is needed. The existing
  `kernel::prelude::*` import supplies `KVVec`, and this tree already
  implements its construction, reservation, and iteration operations.
  [Rust prelude](/home/sasha/linux-cve/rust/kernel/prelude.rs:82) ·
  [Vector implementation](/home/sasha/linux-
  cve/rust/kernel/alloc/kvec.rs:181)

## Phase 4 — Mailing-list review

- **4.1 Record:** `b4 dig` found the August 25 submission. Its `-a`
  output listed only v1, but the commit link and archived mail establish
  an August 28 v2. Both revisions have the same code patch ID as the
  commit. V2 corrected the subject prefix and moved the discovery-tool
  credit into the body. The retrieved discussion contained no NAK or
  stable nomination. [V1 discussion](https://lore.kernel.org/r/202608251
  61712.41471-1-scadastrangelove@gmail.com) · [V2
  submission](https://lists.openwall.net/linux-kernel/2026/08/28/727)
- **4.2 Record:** `b4 dig -w` identified LKML and all six locally listed
  Android maintainers as recipients: Greg Kroah-Hartman, Arve Hjønnevåg,
  Todd Kjos, Christian Brauner, Carlos Llamas, and Alice Ryhl. Ryhl
  supplied the `Reviewed-by`.
  [Review](https://lore.kernel.org/r/ao_iJG-f8707OjL9@google.com)
- **4.3 Record:** The linked submission contains the author’s test
  results and credits the `rust-in-peace` pipeline. I found no
  independent reporter or affected-user count. [V2
  report](https://lists.openwall.net/linux-kernel/2026/08/28/727)
- **4.4 Record:** The substantive review question concerned
  `close_on_free`, which still uses `KVec<u32>`. The author explained
  that each entry matches the four-byte wire size. Ryhl observed that
  relying on the relationship between the Binder buffer cap and the
  platform’s kmalloc limit is fragile. This leaves a separate allocation
  concern. The two larger metadata vectors independently justify the
  submitted fix. [Maintainer follow-up](https://lkml.rescloud.iu.edu/hyp
  ermail/linux/kernel/2608.3/11065.html)
- **4.5 Record:** Stable-list searches by subject and allocator-warning
  terms returned no matches. The direct archive page denied access, so
  this is a search result rather than proof that no discussion exists.
  It carries no weight in the verdict.

## Phase 5 — Code semantics

- **5.1 Record:** The modified functions are
  `Allocation::translate_fds()` and `TranslatedFds::new()`.
  `Allocation::info_add_fd_reserve()` and `info_add_fd()` also acquire
  the new allocator through the `files_to_translate` field.
- **5.2 Record:** `Transaction::prepare_file_list()` calls
  `translate_fds()` during recipient read work. `translate_fds()` calls
  `TranslatedFds::new()` when the allocation has no metadata. On the
  sending side, `Thread::translate_object()` invokes the reserve and
  append paths while copying transaction data. [Recipient
  path](/home/sasha/linux-cve/drivers/android/binder/transaction.rs:443)
  · [Sender path](/home/sasha/linux-
  cve/drivers/android/binder/thread.rs:846)
- **5.3 Record:** `translate_fds()` takes the queued files, allocates
  reservations, reserves recipient descriptors, and writes their numbers
  into the transaction buffer. `TranslatedFds::commit()` subsequently
  installs the files. Dropping an uncommitted
  `FileDescriptorReservation` releases the reserved descriptor. [Commit
  path](/home/sasha/linux-cve/drivers/android/binder/allocation.rs:603)
  · [Reservation cleanup](/home/sasha/linux-
  cve/rust/kernel/fs/file.rs:446)
- **5.4 Record:** The path is reachable from userspace through
  `BINDER_WRITE_READ`. A Binder thread processes writes on submission
  and dispatches transaction work on read. FD acceptance and Binder
  security checks constrain access. Both affected allocations run in
  task context. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/android/binder/process.rs:1688) · [Read/write
  dispatch](/home/sasha/linux-cve/drivers/android/binder/thread.rs:1635)
- **5.5 Record:** The driver already uses `KVVec` for size-dependent
  storage, including its page metadata. The nearby `close_on_free`
  allocation is the smaller-vector case identified in review. [Page
  metadata](/home/sasha/linux-
  cve/drivers/android/binder/page_range.rs:311) · [Close-on-free
  allocation](/home/sasha/linux-
  cve/drivers/android/binder/allocation.rs:208)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile reports `7.3.6`. Both affected vectors
  use `KVec` here. [Kernel version](/home/sasha/linux-cve/Makefile:2) ·
  [Vector fields](/home/sasha/linux-
  cve/drivers/android/binder/allocation.rs:569)
- **6.2 Record:** Local `HEAD` and the candidate’s parent contain the
  identical `allocation.rs` blob,
  `165cb797eb1e9da016593912db31062a839e5352`. `git apply --check
  --verbose` passed against the working tree. No backport adjustment is
  needed.
- **6.3 Record:** The local source retains both contiguous allocations.
  Path-limited history searches found no equivalent fix, and the
  introducing commit is present.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** Binder provides Android interprocess
  communication. This change is confined to the Rust implementation,
  selected by `CONFIG_ANDROID_BINDER_IPC_RUST`. [Driver
  configuration](/home/sasha/linux-cve/drivers/android/Kconfig:17)
- **7.2 Record:** The latest 20 local `drivers/android` commits show
  active maintenance, including Rust Binder poll wakeups, thread-exit
  work, and transaction handling. Blame shows the allocator choice
  predates those changes.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using Rust Binder
  and workloads transferring file descriptors. The reproduced sizes are
  for 64-bit systems. [Driver configuration](/home/sasha/linux-
  cve/drivers/android/Kconfig:17) · [Test
  report](https://lists.openwall.net/linux-kernel/2026/08/28/727)
- **8.2 Record:** The trigger is a sufficiently large FD transfer.
  Binder checks the array’s byte length against its parent buffer, but
  that bound accounts for four bytes per descriptor. An ordinary process
  with the necessary Binder access can reach the transaction path.
  Production frequency is unknown. [Bounds check](/home/sasha/linux-
  cve/drivers/android/binder/thread.rs:145) · [FD-array
  handling](/home/sasha/linux-cve/drivers/android/binder/thread.rs:846)
- **8.3 Record:** **MEDIUM** for the demonstrated failure: a page
  allocator warning and an allocation error that can prevent transaction
  delivery. The allocator rejects an unsupported order, and Binder
  handles translation failure by abandoning delivery. The report
  establishes neither data corruption nor an observed crash. [Page
  allocator](/home/sasha/linux-cve/mm/page_alloc.c:5383) · [Delivery
  error handling](/home/sasha/linux-
  cve/drivers/android/binder/transaction.rs:474)
- **8.4 Record:** **Meaningful benefit, low regression risk.** The patch
  removes two demonstrated or code-confirmed obstacles to large
  transfers. Small allocations retain the kmalloc path, and the driver
  already uses the fallback allocator elsewhere. The separate four-byte
  vector limits the scope of the improvement. [Allocator
  implementation](/home/sasha/linux-cve/mm/slub.c:7000)

## Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the reproduced
  warning, the matching local code, the author’s post-fix tests,
  maintainer review, and a clean apply. The limits are the separate
  `close_on_free` allocation, unknown production incidence, and lack of
  an independent local runtime test.
- **9.2 Record:** Applying the six requested criteria gives the
  following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The vectors require only
  virtual contiguity. The author exercised both affected stages under
  QEMU/KVM. |
  | Fixes a real user-affecting bug | PASS | Userspace Binder traffic
  reproduced the allocator warning. |
  | Important issue | PASS | An avoidable allocation failure can prevent
  IPC delivery. Demonstrated severity is medium. |
  | Small and contained | PASS | Four substitutions in one driver file.
  |
  | No new feature or API | PASS | Only private vector allocator choices
  change. |
  | Applies to this tree | PASS | Identical preimage and successful `git
  apply --check`. |

- **9.3 Record:** No exception category is needed. The patch qualifies
  as a runtime correctness fix.
- **9.4 Record:** Backport the upstream change as written to this
  checkout. The remaining review concern does not diminish the benefit
  of correcting the two larger allocations.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `cad5591bc098a` with a path-limited subject search on
`origin/master`. Read the author, complete body, trailers, and test
claims from the Git object. |
| 2 | Compared the supplied blob IDs and inspected the commit diff and
numstat. Confirmed four substitutions in one file. Read both allocator
implementations and the vector operations used by Binder. |
| 3 | Blamed both changed regions, inspected `eafedbc7c050c`, and ran
release and `HEAD` ancestry checks. Examined path-limited file, author,
and function history, the Rust prelude, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Its
patch-ID lookup returned a server error, and `-a` missed v2. Retrieved
both submissions by message ID, read the four-message v1 thread, and
confirmed that normalized v1, v2, and committed diffs share patch ID
`b056093b75787634468bca5f8dc913825607c7ee`. Direct lore HTTP requests
returned 403. The successful archive subject search found five LKML
messages, and stable-specific queries found no matches. |
| 5 | Semcode was unavailable. Used scoped source searches and function
reads to trace the ioctl, sender-side reserve, recipient read work,
reservation cleanup, and installation. Checked sibling `KVVec` uses. |
| 6 | Verified `git describe HEAD`, the Makefile version, both preimage
blob IDs, the working file against `HEAD`, and the dry-run apply.
Searched local file history for equivalent fixes. |
| 7 | Checked Android Kconfig, the driver Makefiles, `MAINTAINERS`, and
the latest 20 path-limited subsystem commits. |
| 8 | Checked the transaction-buffer cap, parent bounds, FD acceptance,
security checks, allocator order rejection, and Binder delivery error
handling. Recalculated the reported allocation sizes from the author’s
entry sizes. |
| 9 | Compared the evidence with the local stable rules and verified
upstream ancestry. **Unverified:** local build and QEMU results, full
delivery of the author’s larger transactions, and production incidence.
The verdict relies on the documented tests and verified local code. |

**YES**

 drivers/android/binder/allocation.rs | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/android/binder/allocation.rs b/drivers/android/binder/allocation.rs
index 165cb797eb1e9..ea9e8da810ade 100644
--- a/drivers/android/binder/allocation.rs
+++ b/drivers/android/binder/allocation.rs
@@ -208,7 +208,7 @@ impl Allocation {
         let num_close_on_free = files.iter().filter(|entry| entry.close_on_free).count();
         let mut close_on_free = KVec::with_capacity(num_close_on_free, GFP_KERNEL)?;
 
-        let mut reservations = KVec::with_capacity(files.len(), GFP_KERNEL)?;
+        let mut reservations = KVVec::with_capacity(files.len(), GFP_KERNEL)?;
         for file_info in files {
             let res = FileDescriptorReservation::get_unused_fd_flags(bindings::O_CLOEXEC)?;
             let fd = res.reserved_fd();
@@ -567,7 +567,7 @@ impl BinderObject {
 
 #[derive(Default)]
 struct FileList {
-    files_to_translate: KVec<FileEntry>,
+    files_to_translate: KVVec<FileEntry>,
     close_on_free: KVec<u32>,
 }
 
@@ -581,7 +581,7 @@ struct FileEntry {
 }
 
 pub(crate) struct TranslatedFds {
-    reservations: KVec<Reservation>,
+    reservations: KVVec<Reservation>,
     /// If commit is called, then these fds should be closed. (If commit is not called, then they
     /// shouldn't be closed.)
     close_on_free: FdsCloseOnFree,
@@ -595,7 +595,7 @@ struct Reservation {
 impl TranslatedFds {
     pub(crate) fn new() -> Self {
         Self {
-            reservations: KVec::new(),
+            reservations: KVVec::new(),
             close_on_free: FdsCloseOnFree(KVec::new()),
         }
     }
-- 
2.53.0

