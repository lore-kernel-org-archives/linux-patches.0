Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873615;
	b=2sxqlfcEQT1R9RGzFh/Nth/UKZg3Jxe1OryneHQh2//H+SoxvVzjc80kQzjK2zm/LNvB
	 eOZLrS1HKJt7Oz01C8eeO9P0YkXJw7t/mkgNGQeJ1Lp0oE2Ejn1osGrgBgOV1hXcEQyNQ
	 kvDI853zNJHlbNpcDPl65hzZZvQOAXTvrc4t2K/uqjIVDV4j/8FsH91EcQtuQP6CCbQOy
	 uq3tzYGUb7ENn1ZQ/2j73YOrvXalqoRd6PtfGRjwOP4m/MQDzw1wrr9lbqKf1XtY0SP/V
	 5l+lSNTMqDDFKCgXZfiiawPn3DgM3dc+dZt0vsvYO8Q27CJ8dOiU1fC5RsROnc9a9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y8PMRFZ/RoEOh6bjhGZZzA4FeJP7USjcS0G43HXFSq0=;
	b=N51WXBglbzEv+wwe1sWGdhSuFlbvzqxiwTf3AdCBVMJeDVYGWohN5Oc/xKpOAywznOUg
	 UDgqIIz1sVa+2zTA7jObXebIwiMWYM8B4WrYzEXv5sGwpFFp2SVYooiCCHL+d+vG8+mlm
	 u+Ku33oU2T0iMYu6r40RrzcZtlWyeBGth7PSkqwdLYkD1PcsT348I3jG6O1KWAOVK4H+n
	 2YikXG43napdSexTyyGefH9onktnASoZgHsf+aJpJ3q2s3CcEIIkvC23cmdZim91XRqNQ
	 JF+BZz3uHeFzRpTvVUfjUfK1MzdlxSkvVb8K+/3zTjocy92rEet3gCMFRDtjBdvhOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxvSXJH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86F560987F5;
	Mon, 21 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxvSXJH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D271F000D9;
	Mon, 21 Dec 2026 17:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873614;
	bh=Y8PMRFZ/RoEOh6bjhGZZzA4FeJP7USjcS0G43HXFSq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hxvSXJH7TvcHhJsUwAWYXZZ7ijt5KC1iQcWbg3C1lvnRq0cd+cvRR+TlnfonwB/uw
	 V6qhF3CPL7P0v0baxBP3uN8TkYHerFWmK78gvYSDxicNYCAYfjxAyOp/Gz2URRI2Mk
	 JlBb0fIgyH+3kCcwTwbEJ/sufY77mTiKeHrj/mx/fa3C1ZLcPfjx1uDjqtQfck05IU
	 kAhvdXvVPzRMgZfE4tXz3VG2Lrwq3H84WnjLWyfKjnEqCaZ7qWft924D6dXtqq8jG7
	 JK93LMORvU5yS1UTlH0/b8F5pQef6dmputa44vils9dI8wbcBmo1tfFc8Lc8mt6PPh
	 28+gyhx5QIebw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gary Guo <gary@garyguo.net>,
	Eliot Courtney <ecourtney@nvidia.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] gpu: nova-core: fix barrier usage in CPU->GSP messaging path
Date: Mon, 21 Dec 2026 11:52:21 -0500
Message-ID: <20261221171316.1184659-226-sashal@kernel.org>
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

From: Gary Guo <gary@garyguo.net>

[ Upstream commit 9e270c4fd863918883977615d7fc54c9b9d018c8 ]

In the CPU->GSP messaging path, the code reads the read pointer from GSP,
writes the command, advances the write pointer, and then notifies the GSP.

A LOAD->STORE ordering is needed after reading the read pointer from GSP
and writing the command. Control dependency exists here which provide the
needed ordering, but it's best to avoid depending on it.

A STORE->STORE ordering is needed after the command write and before the
write pointer advance. This is currently incorrectly done after the write
pointer advance (and before GSP notification), but this can cause issue if
GSP is still processing ring buffer, as it may observe the write pointer
advance before command write. Thus move this barrier to be before the write
pointer advance. Note that barriers are not needed between write pointer
advance and GSP notification, as MMIO accessors already carries the
required barrier.

Signed-off-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Link: https://patch.msgid.link/20260901-rust-barrier-v4-1-94427f445310@garyguo.net
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The CPU-to-GSP command path in this 7.3.6 tree publishes the ring write
pointer before the command bytes are ordered, so the GSP can consume a
stale or partial command. The fix is small, uses the DMA barrier API
already in this tree, and applies to the exact file that is checked out.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [gpu: nova-core] [fix] [barrier ordering on the
CPU→GSP command ring]. The subject is an explicit fix, not a cleanup or
feature.

**Step 1.2.** Record: Tags present:
- Signed-off-by: Gary Guo \<gary@garyguo.net\> (author)
- Reviewed-by: Eliot Courtney \<ecourtney@nvidia.com\>
- Link: https://patch.msgid.link/20260901-rust-
  barrier-v4-1-94427f445310@garyguo.net
- Signed-off-by: Danilo Krummrich \<dakr@kernel.org\> (subsystem
  maintainer, applied the patch)
- No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. Absence
  of Fixes/Cc stable is expected for this review and is not a negative
  signal.
- The message-id is `v4-1`, so this is patch 1 of a two-patch series
  (confirmed in Phase 4).

**Step 1.3.** Record: The CPU reads the GSP read pointer, writes the
command, advances the write pointer, then notifies the GSP. Two
orderings are required. LOAD→STORE after the read pointer is already
implied by a control dependency; the author adds an explicit barrier
rather than relying on that. STORE→STORE is the actual bug: the barrier
sits after the write-pointer update, so the GSP can observe the new
pointer while it is still scanning the ring and before the command
stores are visible. The barrier is moved to before the pointer update.
No extra barrier is required between the pointer update and the MMIO
notify, because the MMIO accessor already orders that. No stack trace,
no version range, no user report.

**Step 1.4.** Record: Not a hidden bug fix. The subject and body
describe a concrete ordering bug. The LOAD→STORE half is defensive; the
STORE→STORE move is the bug fix.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/gpu/nova-core/gsp/cmdq.rs`.
About +14/−4. Functions touched: `gsp_read_ptr`,
`advance_cpu_write_ptr`, plus the `kernel::sync::barrier` import.
Single-file surgical change.

**Step 2.2.** Record:
- Import hunk: adds `dma_mb`, `Full`, and `Write`.
  `core::sync::atomic::{fence, Ordering}` stays, because
  `advance_cpu_read_ptr` still uses `fence(Ordering::SeqCst)`.
- `gsp_read_ptr`: before, a plain volatile read of the GSP read pointer.
  After, the same read, then `dma_mb(Full)`, then return. This runs on
  the command-allocation path (`driver_write_area` and the space-poll in
  `driver_write_area_size`).
- `advance_cpu_write_ptr`: before, compute and `write_volatile` the
  write pointer, then `fence(Ordering::SeqCst)`. After, `dma_mb(Write)`
  first, then the pointer store. No fence after the store. Called from
  `send_single_command` immediately before `Cmdq::notify_gsp`.

**Step 2.3.** Record: [synchronization / memory-ordering bug]. The write
pointer and the command payload live in the same coherent DMA mapping
shared with the GSP. Payload bytes are ordinary stores through `&mut
[u8]`. The pointer is `io_write!` → `write_volatile`. Rust volatile
accesses are not ordered with non-volatile accesses, and a `SeqCst`
atomic fence is a CPU fence (`core::sync::atomic::fence`), not
`dma_wmb()`. In this tree that fence is after the pointer store, so it
does not order the payload stores before the store the GSP uses to
discover a new command. `dma_mb(Write)` maps to `bindings::dma_wmb()`
(`rust/kernel/sync/barrier.rs`). `notify_gsp` uses `bar.write_reg`, and
`pci::Bar` uses `MmioBackend`, which calls `writel` (not
`writel_relaxed`), so the doorbell path already carries an I/O barrier.
That barrier orders both prior stores before the MMIO kick; it does not
stop the GSP from observing the pointer store before the payload stores
if it is already scanning the ring.

**Step 2.4.** Record: The fix is the standard DMA ring pattern: write
payload, `dma_wmb()`, publish the index. It is minimal. Regression risk
is low. The queue is covered by `Cmdq.inner`'s mutex, so dropping the
CPU `SeqCst` fence does not open a CPU-to-CPU race. Extra barriers only
add ordering. The `dma_mb(Full)` on every read-pointer poll is slightly
heavier and, by the author's own statement, redundant with the control
dependency; it is still correct.

## Phase 3: Git history

**Step 3.1.** Record: The buggy shape is in this tree. `git blame` shows
the pointer helpers and `advance_cpu_write_ptr` coming from
`75f6b1de8133e` ("gpu: nova-core: gsp: Add GSP command queue bindings
and handling", 2025-11-14) and the current I/O projection form from
`0722567f5085b` (Gary Guo, 2026-07-06). The post-store
`fence(Ordering::SeqCst)` is the code the patch deletes. The command
queue has been in-tree since late 2025, well before 7.3.

**Step 3.2.** Record: No Fixes: tag. Not applicable. The introducing
commit is the original queue implementation, not a later regression.

**Step 3.3.** Record: Recent history on this file is Nova GSP queue work
(I/O projection, UB fixes, large-RPC continuations, mutex, Coherent DMA
conversion). No earlier barrier fix. `git log --grep='barrier usage' --
drivers/gpu/nova-core` is empty. This commit is patch 1/2; patch 2 is
the opposite direction (`GSP→CPU`) and is not a prerequisite. This patch
stands alone.

**Step 3.4.** Record: Gary Guo is a Rust-for-Linux contributor, not the
Nova maintainer. In this tree he added the barrier API (`72856afd33f2f`,
"rust: sync: Add generic memory barriers", 2026-08-04) and several nova-
core/I/O commits. Danilo Krummrich applied the fix. Eliot Courtney
(NVIDIA) reviewed it.

**Step 3.5.** Record: The only dependency is
`kernel::sync::barrier::{dma_mb, Full, Write}`. `72856afd33f2f` is an
ancestor of HEAD (`git merge-base --is-ancestor` succeeded).
`dma_mb(Write)` and `dma_mb(Full)` match the signatures in
`rust/kernel/sync/barrier.rs`. No other commit is required.
`advance_cpu_read_ptr` is intentionally left alone.

## Phase 4: Mailing list

**Step 4.1.** Record: The commit is not in this repository, so `b4 dig
-c <sha>` cannot be used. `b4 dig` on the message-id returned "Cannot
find a commit matching …". lore.kernel.org returned 403. The v4
submission and the v3 thread were retrieved from public archives.

- v4 (the applied text): https://lore.landau.one/lkml/20260901-rust-
  barrier-v4-1-94427f445310@garyguo.net/ — subject `[PATCH v4 1/2]`,
  dated 2026-09-01. The diff matches the candidate exactly, including
  moving `dma_mb(Write)` into `advance_cpu_write_ptr`.
- v3 (2026-08-19) put `dma_mb(Full)` in `driver_write_area` and
  `dma_mb(Write)` in `send_single_command`, and still removed the late
  `SeqCst` fence. Eliot Courtney asked for the write barrier to live
  inside `advance_cpu_write_ptr` so a later caller cannot forget it:
  https://lore.landau.one/lkml/DKXLSOCZBYYX.1OE2DF4LYRMV5@nvidia.com/.
  v4 did that. No NAK. No Cc: stable suggestion was visible in the
  retrieved review. The applied commit carries Eliot's Reviewed-by, so
  v4 is the version that landed.
- Danilo's DRM Rust pull for v7.4-rc1 (2026-10-12, based on Linux
  7.3-rc1) lists both commits under "GSP messaging fixes: Correct DMA
  barriers in both queue directions": `gpu: nova-core: fix barrier usage
  in CPU->GSP messaging path` and `gpu: nova-core: fix barrier usage in
  GSP->CPU messaging path`.

**Step 4.2.** Record: v4 went to Danilo Krummrich, Alice Ryhl, Alexandre
Courbot (NVIDIA), David Airlie, Simona Vetter, and Cc nova-gpu, dri-
devel, linux-kernel. The Nova and DRM maintainers were on the
submission. Eliot Courtney reviewed it.

**Step 4.3.** Record: No bugzilla, syzbot, or user report. The bug is
from code inspection of the ring protocol. Severity is the author's: if
the GSP is still walking the ring, it can see the write pointer move
before the command data.

**Step 4.4.** Record: Series is two patches, one per direction. Patch 2
fixes `GSP→CPU` (`advance_cpu_read_ptr` still uses
`fence(Ordering::SeqCst)` in this tree). Patch 1 does not depend on
patch 2. Taking only this commit leaves the other direction unfixed; it
does not make this commit incorrect.

**Step 4.5.** Record: No stable-list discussion found. The 7.4 pull
treats it as a fix, not a feature. Nothing was found that says it was
deliberately kept out of stable.

## Phase 5: Code semantics

**Step 5.1.** Record: `DmaGspMem::gsp_read_ptr`,
`DmaGspMem::advance_cpu_write_ptr`. Both are private methods on the
shared GSP queue.

**Step 5.2.** Record:
- `gsp_read_ptr` is called from `driver_write_area` and
  `driver_write_area_size`. The size helper is polled from
  `allocate_command` until space exists.
- `advance_cpu_write_ptr` is called only from
  `CmdqInner::send_single_command`, which then calls `notify_gsp`.
- `send_single_command` is used by `send_command` (single and
  split/continuation RPCs). Public entry points are `Cmdq::send_command`
  and `Cmdq::send_command_no_wait`.
- Callers outside this file: `gsp/boot.rs` (`SetSystemInfo`,
  `SetRegistry`, `UnloadingGuestDriver`) and `gsp.rs`
  (`GetGspStaticInfo`). `Gpu::new` calls `gsp.boot` from PCI probe. This
  is driver context, not a user syscall.

**Step 5.3.** Record: Read pointer uses `MsgqRxHeader::read_ptr` →
`io_read!` → `read_volatile` on coherent DMA memory. Write pointer uses
`MsgqTxHeader::set_write_ptr` → `io_write!` → `write_volatile`.
Notification is `NV_PGSP_QUEUE_HEAD` via `writel`. Payload fill happens
in the caller before `advance_cpu_write_ptr`, through normal slice
stores.

**Step 5.4.** Record: Reachable whenever Nova boots a GSP, which is the
probe path for every device the driver binds (NVIDIA VGA and 3D class,
Turing and later). Not reachable from an unprivileged syscall unless the
module is loaded and a GPU is probed. Once loaded, every GSP RPC hits
the buggy publish.

**Step 5.5.** Record: The sibling function `advance_cpu_read_ptr` still
has its fence before the pointer store, which is the right side of the
store, but it is still a CPU `SeqCst` fence rather than `dma_wmb()`.
That is patch 2's bug, still present here, and not changed by this
commit.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy code is
present at `drivers/gpu/nova-core/gsp/cmdq.rs` lines 415–456:
`gsp_read_ptr` has no barrier, and `advance_cpu_write_ptr` stores the
pointer and then does `fence(Ordering::SeqCst)`. The queue has existed
since v7.0-era Nova (commit dated 2025-11-14). The bug was not
introduced after 7.3 branched.

**Step 6.2.** Record: Clean apply. `git rev-parse HEAD:drivers/gpu/nova-
core/gsp/cmdq.rs` is `6da728201281baab2e912a24abcbfbfdfced27f1`, which
is the blob the patch was generated against (`index 6da728201281`). The
`dma_mb` API the patch calls is already in this tree.

**Step 6.3.** Record: No other fix for this ordering is in this tree.
The 7.4 pull is based on 7.3-rc1 and carries this commit, so 7.3.y does
not have it.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM / Nova Core GPU driver (`drivers/gpu/nova-
core`). Criticality: IMPORTANT for users who enable it (it claims NVIDIA
display-class devices and boots the GSP), PERIPHERAL relative to the
whole kernel. `Kconfig` says `default n` and "This driver is work in
progress and may not be functional." It is not under `drivers/staging`.

**Step 7.2.** Record: Actively developed through the 7.3 cycle (GSP
boot, command queue, firmware, vGPU). The bug is in code that has been
the driver's command transport since the queue was added, not in a
brand-new 7.4-only subsystem.

## Phase 8: Impact and risk

**Step 8.1.** Record: Config-specific and driver-specific. Only
`CONFIG_NOVA_CORE=y/m` on little-endian 64-bit with Rust and PCI. Those
kernels bind Nova to NVIDIA VGA and 3D controllers and run this path
during GSP boot.

**Step 8.2.** Record: Trigger is every command submission, not a rare
error path. The GSP is the consumer of this ring; seeing the index
before the payload is the failure mode the barrier exists to prevent.
Not an unprivileged userspace trigger. On x86 the CPU will not reorder
the stores, but the compiler is allowed to reorder the non-volatile
payload stores against `write_volatile` of the index, and the existing
fence is on the wrong side of that store. On weakly ordered CPUs the CPU
can reorder them as well, and a `SeqCst` fence is not `dma_wmb()`.

**Step 8.3.** Record: Failure mode is the GSP firmware observing a
write-pointer update before the command bytes. That produces failed
RPCs, init timeouts, and a wedged GPU. The unload path in this tree
already warns that a failed GSP shutdown requires a GPU reset before the
driver can bind again. This is not, by itself, a demonstrated host oops
or a verified host-memory corruption bug. Severity: HIGH for anyone
running the driver. Host DMA corruption from a torn command payload was
not verified and is not part of the decision.

**Step 8.4.** Record: Benefit is high for Nova users: the driver's only
command channel stops being able to publish a command the device can
tear. Risk is very low: one file, ordering only, prerequisite API
already merged, blob matches, maintainer-applied and NVIDIA-reviewed.
The WIP Kconfig text limits the population; it does not make the bug
unreal for the people who turn the driver on.

## Phase 9: Synthesis

**Step 9.1.** For: real device-visible ordering bug on every GSP RPC,
including probe; wrong barrier type and wrong placement; small and
obviously the usual ring publish sequence; `dma_mb` already in 7.3.6;
patch applies to the exact blob in this tree; reviewed by NVIDIA and
applied by the Nova maintainer; listed as a fix in the 7.4 pull; self-
contained without patch 2.

Against: optional WIP driver, `default n`, no user or syzbot report, no
stable nomination; the LOAD→STORE `dma_mb(Full)` is stronger than the
author says is strictly required; the GSP→CPU direction remains buggy
until patch 2.

Unresolved: no original lore.kernel.org thread body (403) and no `b4`
hit, because the commit object is not in this checkout. The v4 diff and
the v3 review were checked via archives and match the candidate. No
evidence of a NAK.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Standard `dma_wmb` before
   publishing a device ring index. Reviewed by Eliot Courtney; applied
   by Danilo Krummrich. No separate Tested-by.
2. Fixes a real bug that affects users? PASS. The GSP command ring can
   expose the write pointer before the command data. Anyone who probes a
   GPU with this driver hits it.
3. Important issue? PASS. Device can consume a partial command, failing
   GSP init or wedging the GPU so it needs a reset. Not a host oops.
4. Small and contained? PASS. One file, roughly fourteen lines, two
   functions.
5. No new features or APIs? PASS. Uses the existing `dma_mb` helper.
6. Applies to this tree? PASS. Blob `6da728201281` matches, and `dma_mb`
   is already present.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The driver is optional and
still marked work in progress, but the broken code is the live command
path, the fix cannot change behavior except to close the ordering hole,
and nothing it needs is missing here. Patch 2 should be evaluated on its
own; it is not a reason to hold this one.

## Verification

- [Phase 1] Parsed subject and body from the candidate. Tags: Gary Guo
  SOB, Eliot Courtney Reviewed-by, msgid Link, Danilo Krummrich SOB. No
  Fixes, Reported-by, syzbot, or Cc: stable.
- [Phase 2] Read `gsp_read_ptr` / `advance_cpu_write_ptr` in
  `drivers/gpu/nova-core/gsp/cmdq.rs` (lines 415–456). Current code
  stores the write pointer, then `fence(Ordering::SeqCst)`. Payload
  stores are normal `&mut` stores in `send_single_command`; pointer
  update is `write_volatile` via `io_write!` (`gsp/fw.rs`,
  `rust/kernel/io.rs` `SysMemBackend`).
- [Phase 2] `rust/kernel/sync/barrier.rs`: `dma_mb(Write)` →
  `bindings::dma_wmb()`, `dma_mb(Full)` → `bindings::dma_mb()`. Import
  path `kernel::sync::barrier` is public from `rust/kernel/sync.rs`.
- [Phase 2] `notify_gsp` uses `bar.write_reg`. `rust/kernel/pci/io.rs`
  sets `Bar`'s backend to `MmioBackend`, which calls `writel`
  (`rust/kernel/io.rs`).
- [Phase 3] `git blame -L 400,470 -- drivers/gpu/nova-core/gsp/cmdq.rs`:
  queue from `75f6b1de8133e` (2025-11-14), current I/O form from
  `0722567f5085b`.
- [Phase 3] `git merge-base --is-ancestor 72856afd33f2f HEAD` succeeded.
  That commit added `dma_mb` on 2026-08-04.
- [Phase 3] `git log --grep='barrier usage' -- drivers/gpu/nova-core`
  found nothing. `git log --oneline -30 -- drivers/gpu/nova-
  core/gsp/cmdq.rs` shows no prior barrier fix.
- [Phase 4] `b4 dig` on the message-id: no local commit. lore.kernel.org
  fetch: 403. v4 patch text and v3 review (Eliot Courtney, barrier
  should live in `advance_cpu_write_ptr`) retrieved from lore mirrors.
  v4 diff matches the candidate.
- [Phase 4] DRM Rust v7.4-rc1 pull (based on Linux 7.3-rc1) lists this
  commit and the GSP→CPU companion under "GSP messaging fixes".
- [Phase 5] Call chain: `Gpu::new` → `gsp.boot` → `send_command_no_wait`
  / `send_command` → `send_single_command` → `advance_cpu_write_ptr` →
  `notify_gsp`. Also `GetGspStaticInfo` and `UnloadingGuestDriver`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. File blob
  `6da728201281baab2e912a24abcbfbfdfced27f1` matches the patch index.
- [Phase 7] `drivers/gpu/nova-core/Kconfig`: tristate, `default n`,
  "work in progress and may not be functional." PCI ID table matches
  NVIDIA VGA and 3D class.
- [Phase 8] Failure mode taken from the commit message and the ring
  code. Host-memory corruption via a torn DMA address was not verified
  and did not drive the decision.
- UNVERIFIED: full v4 reply thread on lore.kernel.org (403) and whether
  anyone later reported a field hit. The applied diff and the recorded
  Reviewed-by were verified from the candidate and the v4 archive copy.

**YES**

 drivers/gpu/nova-core/gsp/cmdq.rs | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 6da728201281b..bfd61e678802f 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -27,6 +27,11 @@ use kernel::{
     ptr,
     sync::{
         aref::ARef,
+        barrier::{
+            dma_mb,
+            Full,
+            Write, //
+        },
         Mutex, //
     },
     time::Delta,
@@ -413,7 +418,12 @@ impl DmaGspMem {
     //
     // - The returned value is within `0..MSGQ_NUM_PAGES`.
     fn gsp_read_ptr(&self) -> u32 {
-        MsgqRxHeader::read_ptr(io_project!(self.0, .gspq.rx)) % MSGQ_NUM_PAGES
+        let ptr = MsgqRxHeader::read_ptr(io_project!(self.0, .gspq.rx)) % MSGQ_NUM_PAGES;
+
+        // ORDERING: LOAD->STORE ordering needed to order `gsp_read_ptr` read before data write.
+        dma_mb(Full);
+
+        ptr
     }
 
     // Returns the index of the memory page the CPU can read the next message from.
@@ -447,12 +457,12 @@ impl DmaGspMem {
 
     // Informs the GSP that it can process `elem_count` new pages from the command queue.
     fn advance_cpu_write_ptr(&mut self, elem_count: u32) {
+        // ORDERING: STORE->STORE ordering needed to order `cpu_write_ptr` write after data write.
+        dma_mb(Write);
+
         let tx = io_project!(self.0, .cpuq.tx);
         let wptr = MsgqTxHeader::write_ptr(tx).wrapping_add(elem_count) % MSGQ_NUM_PAGES;
         MsgqTxHeader::set_write_ptr(tx, wptr);
-
-        // Ensure all command data is visible before triggering the GSP read.
-        fence(Ordering::SeqCst);
     }
 }
 
-- 
2.53.0

