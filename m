Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874666;
	b=wxDvfqP6l46d3czA2I53pHkXqI4E2rO0UbEDw4D9ezSJRjLMIY2tQ0i/3kjApMnNd6Ms
	 /jaTizSB/PbNLd4Ud7RBQ6VtH3Gbw2G0CmyV2fBvDeIbMwbgWii2iXTcJjNI877yJ61C/
	 0fZsQ7Ft1gUgSTTfsHqel5xduE8wJt/GZSTtk0y+WFMtgg8ZpCJhvR9A/a+VEtCI5tz7z
	 1RgAHsLTRcjAiZIJymAsbBESZHxt/spTFeBgRgqtcLWUPHpHbhiEYLcdv0srL1sx3EeyZ
	 NHHg56IM7XV7okLEGlI3l66z+8NhSBT7uqguQCpXJ8Zl3XOKi+7h4HxVf4QaCEEJaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dR3s842eP4EbbvftOquv1aP1cTQbDarhIwMZ0pivXvI=;
	b=T4KxuYUljHDr7T4onHqAHsKoErrgdS0n1xlNI8R+lfMu8utknBvLv3rUR6Jxn9Frl1pn
	 qCaO+pWZk76Z/ME81Ohf3DPb4CijREZv1oQSUaw3nSc1P3l9T3G6v1znyAjHj3F+RdP/Q
	 5cDHV9qiEqEyvNd4O9uZySQh46Q1uns1dXzInmBN1FBK6jHniCNGyE0M2fCJeFzCNGA6D
	 pr4eNfyNWjnQ1zhOoS8W/97G7OyjcXcyTsmBsBs6hhWMMIM2uY5TSP/8OUjWTtT1HKeZC
	 xpGiiZ+nOmx7+YwWMqCcUpX7DHqLvu2/H2pxzQy7eJfReeZuztWmKXu0E1zjsQMa0uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkbbSFQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC63560B4658;
	Mon, 21 Dec 2026 17:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkbbSFQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2FC1F000D9;
	Mon, 21 Dec 2026 17:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874666;
	bh=dR3s842eP4EbbvftOquv1aP1cTQbDarhIwMZ0pivXvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nkbbSFQkBUBeXEOBgebPAF8C+fzOjxp+NuolCVugaYi/PMOHUTQ/JIqV3X/Sdvmkr
	 C/huPLpkNAnuh1jPz45BISCIdG4x4zoDYK+KgCShyDrMsnCr16YHrmtmekSenkP4am
	 eKv7mHjb8XKdsNM75A/MePcOS38wogJ4/7v5OcjZ9tzlLQVseaGSh05oGzMtjJfRp1
	 ueAfI6wXVKEC0S23vojmCajqKAeArj9YC9lqUNZk0JaBDQGi9rOB84KBibZ/8SYqdZ
	 vciWkEzU9x9twmgh4lk7ZzOffeuy8JDQTdKNrdGGWSV0gxPIqBDDNWREAkn/8mCAwF
	 raBuKKLspPnsg==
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
Subject: [PATCH AUTOSEL 7.3] gpu: nova-core: fix barrier usage in GSP->CPU messaging path
Date: Mon, 21 Dec 2026 12:01:50 -0500
Message-ID: <20261221171316.1184659-795-sashal@kernel.org>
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

[ Upstream commit 6cb331644c441ff4101a4f8726283a6ed0d5947e ]

In the GSP->CPU messaging path, the code reads the write pointer from GSP,
reads the response and advances the read pointer.

A LOAD->LOAD ordering is required after the write pointer read and the data
read. Add it as this is currently missing.

A LOAD->STORE ordering is required after the data read and the advance of
read pointer. Currently a Rust `SeqCst` barrier is used, which roughly maps
to `smp_mb(Full)`; this however does not order DMA operations (notably on
ARM, the generate barrier orders inner shareable and not outer shareable,
which is ordered by `dma_mb`). This ordering does not need to be in between
read pointer read and write, because it's for ordering between the ring
buffer data and the pointer; the RMW operation does not internally need a
barrier (nor it has to be atomic, as CPU pointers are updated by CPU only),
so move it to before the RMW sequence for clarity.

Signed-off-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Link: https://patch.msgid.link/20260901-rust-barrier-v4-2-94427f445310@garyguo.net
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The GSP-to-CPU receive path in this 7.3.6 tree still publishes the read
pointer with an SMP `SeqCst` fence and never orders the write-pointer
load against the payload load. That is a real DMA ordering bug on the
live command queue, and this commit is the fix for it.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [gpu: nova-core] [fix] [barrier usage on the GSP→CPU message
ring]

**Step 1.2**
Record:
- Reviewed-by: Eliot Courtney \<ecourtney@nvidia.com\> (NVIDIA; replied
  on the v4 thread)
- Link: https://patch.msgid.link/20260901-rust-
  barrier-v4-2-94427f445310@garyguo.net (`v4 2/2`)
- Signed-off-by: Gary Guo \<gary@garyguo.net\> (author)
- Signed-off-by: Danilo Krummrich \<dakr@kernel.org\> (nova-core
  maintainer, applied the series)
- No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. Absence
  of Fixes/Cc stable is expected for this review.

**Step 1.3**
Record: After the CPU reads the GSP write pointer it reads the message
and then advances the CPU read pointer. A LOAD→LOAD order between the
pointer and the payload is missing. The existing Rust `SeqCst` fence is
only an SMP full barrier (`smp_mb`), which on AArch64 is `dmb(ish)` and
does not order the CPU with the device; that requires `dma_mb`
(`dmb(osh)`). The LOAD→STORE barrier belongs before the read-pointer
update, not inside the CPU-only RMW. Symptom is a stale or torn GSP RPC,
or the GSP reclaiming a page the CPU is still reading. No version range
is stated.

**Step 1.4**
Record: This is an explicit barrier fix, not a cleanup disguised as a
fix.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/nova-core/gsp/cmdq.rs`, about +11/−12.
Functions: `gsp_write_ptr`, `advance_cpu_read_ptr`, plus imports. Scope:
single-file surgical fix. It is patch 2/2 of “gpu: nova: fix incorrect
GSP barrier usage”.

**Step 2.2**
Record:
- Imports: drop `core::sync::atomic::{fence, Ordering}`; add `Read` next
  to the existing `dma_mb` / `Full` / `Write` import.
- `gsp_write_ptr`: pointer load returned immediately → load, then
  `dma_mb(Read)`, then return.
- `advance_cpu_read_ptr`: `fence(Ordering::SeqCst)` between the local
  RMW and `set_read_ptr` → `dma_mb(Full)` before that RMW, then the same
  pointer update.

**Step 2.3**
Record: Synchronization / DMA ordering. The receive side of a device
ring is missing `dma_rmb` after the device write pointer, and it uses an
inner-shareable SMP fence instead of `dma_mb` before publishing the CPU
read pointer.

**Step 2.4**
Record: The change matches the documented DMA ring ordering (index, then
`dma_rmb`, then payload; payload reads, then `dma_mb`, then the consumer
index). It does not change the ring protocol, add a lock, or change a
userspace API. v4 notes an extra barrier on failed polls because the
barrier sits in the accessor; that path is not hot. Regression risk is
low. The committed diff assumes patch 1/2 has already imported `dma_mb`
and removed the other `fence()` use, so this diff does not compile on
the current file by itself.

## Phase 3: Git history

**Step 3.1**
Record: `gsp_write_ptr` / `advance_cpu_read_ptr` come from
`75f6b1de8133e` (“gpu: nova-core: gsp: Add GSP command queue bindings
and handling”, 2025-11-14). The current `fence(Ordering::SeqCst)`
placement was last touched by `0722567f5085b` (Gary Guo, 2026-07-06, I/O
projection). Both are ancestors of HEAD. The bug has been in this tree
since the queue existed.

**Step 3.2**
Record: No Fixes: tag. Not applicable.

**Step 3.3**
Record: Recent `cmdq.rs` history is API migration (`io_project`,
`dma::Coherent`, mutex, UB fixes such as `8e6c34785a300` and
`0073a17b46668`). None of those adds `dma_mb`. `git log -S dma_mb --
drivers/gpu/nova-core/` is empty. Standalone relative to older nova
history; it is patch 2/2 of the September 2026 series. Series base blob
of this file is `6da728201281`, which is exactly `HEAD:drivers/gpu/nova-
core/gsp/cmdq.rs`.

**Step 3.4**
Record: Gary Guo wrote `72856afd33f2f` (“rust: sync: Add generic memory
barriers”, 2026-08-04), which added typed `dma_mb`, and several nova-
core cleanups already in this tree. Eliot Courtney, who reviewed this
patch, also edited these invariants (`bbe6831c02d8a`).

**Step 3.5**
Record: `dma_mb` / `Read` / `Full` exist in
`rust/kernel/sync/barrier.rs` and `rust/helpers/barrier.c`. Patch 1/2
(`gpu: nova-core: fix barrier usage in CPU->GSP messaging path`, applied
as `9e270c4fd863`) is not in this tree. It only adds the `barrier`
import and fixes the opposite direction (`gsp_read_ptr`,
`advance_cpu_write_ptr`). This commit’s GSP→CPU logic does not depend on
those two functions, but the diff context does: it deletes the `fence`
import that `advance_cpu_write_ptr` still uses here.

## Phase 4: Mailing list

**Step 4.1**
Record: https://lore.kernel.org/nova-gpu/20260901-rust-
barrier-v4-2-94427f445310@garyguo.net/
Series: https://lore.kernel.org/nova-gpu/20260901-rust-
barrier-v4-0-94427f445310@garyguo.net/
Revisions: v1 (2026-04-02), v2 (2026-06-09), v3 (2026-08-19), v4
(2026-09-01). v4 is what was applied. v3 explicitly waited for a
v7.3-rc1 backmerge. v4 moved the barriers into the pointer helpers
(extra barrier on a failed poll, accepted as non-critical). No NAKs.
Eliot Courtney replied 2026-09-02 with Reviewed-by and no other
comments. Danilo Krummrich applied both patches to `drm-rust-next` the
same day (`9e270c4fd863`, `6cb331644c44`) for the next merge window,
which is after 7.3.

**Step 4.2**
Record: To: Danilo Krummrich, Alice Ryhl, Alexandre Courbot, David
Airlie, Simona Vetter. Cc: nova-gpu, dri-devel, linux-kernel. Maintainer
applied it; NVIDIA reviewer signed off.

**Step 4.3**
Record: No Reported-by, bugzilla, or syzbot link. The report is the
author’s ordering analysis, confirmed by the current code.

**Step 4.4**
Record: Sibling patch 1/2 fixes CPU→GSP the same way: `dma_mb(Full)`
after `gsp_read_ptr`, and `dma_mb(Write)` moved to before the write-
pointer store (today the `SeqCst` fence in `advance_cpu_write_ptr` runs
after `set_write_ptr`). Same file, same base blob as this tree.

**Step 4.5**
Record: `lore.kernel.org/stable` search for “nova-core barrier GSP”
found no stable discussion and no reason the patch was rejected for
stable.

## Phase 5: Code semantics

**Step 5.1**
Record: `gsp_write_ptr`, `advance_cpu_read_ptr`.

**Step 5.2**
Record: `gsp_write_ptr` is called only from `driver_read_area`. That is
polled by `wait_for_msg`, which `receive_msg` uses. Callers of
receive/send: `Gsp::get_static_info` (`gsp.rs`), GSP init-done
(`gsp/commands.rs`), the sequencer (`gsp/sequencer.rs`), and boot/unload
(`gsp/boot.rs`). `advance_cpu_read_ptr` is called only at the end of
`CmdqInner::receive_msg`, including when the message does not match.
This is the normal GSP RPC path, not an error-only path.

**Step 5.3**
Record: Pointer loads go through `io_read!` →
`CoherentIoBackend::io_read` → `SysMemBackend` `read_volatile`. Payload
bytes are ordinary reads of the slice from `driver_read_area`
(`from_raw_parts` on the coherent buffer). `read_volatile` does not emit
`dma_rmb` or `dma_mb`. `set_read_ptr` is `io_write!` of the same
coherent header.

**Step 5.4**
Record: Reachable when nova-core runs a GSP command (probe/boot and
later RPCs). `CONFIG_NOVA_CORE` and `CONFIG_DRM_NOVA` are `default n`
and the Kconfig text says the drivers are work in progress. MAINTAINERS
lists nova-core as Supported. An unprivileged user does not call this
directly; any userspace GPU use that reaches GSP RPCs does.

**Step 5.5**
Record: The CPU→GSP side in this tree has the matching bug (fence after
the write-pointer store, no `dma_mb` after `gsp_read_ptr`). That is
patch 1/2, not this commit.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). The buggy functions are present and match the pre-series
code. `gsp_write_ptr` returns the volatile load with no barrier.
`advance_cpu_read_ptr` still does `fence(Ordering::SeqCst)` and does not
call `dma_mb`. Introduced with the queue in November 2025, so it is in
7.3 from the start.

**Step 6.2**
Record: Local blob `6da728201281baab2e912a24abcbfbfdfced27f1` is the
index of patch 1/2. Patch 1 applies cleanly. This commit applies cleanly
on top of patch 1. Alone, the import hunk does not match (no `barrier`
import yet; `fence` is still used by `advance_cpu_write_ptr`).
Difficulty: clean as the two-patch series; small import backport if
taken alone. `dma_mb` is already in this tree via `72856afd33f2f`.
`6cb331644c44` and `9e270c4fd863` are not ancestors of HEAD. Series base
`89c07d98716a` is a linux-next tip and is not an ancestor either; the
nova file itself matches anyway.

**Step 6.3**
Record: No earlier `dma_mb` fix in `drivers/gpu/nova-core/`.

AArch64 checks out in this tree: `__smp_mb()` is `dmb(ish)`,
`__dma_mb()` is `dmb(osh)`, `__dma_rmb()` is `dmb(oshld)`. On x86,
`__dma_rmb()` is a compiler barrier and `__smp_mb()` is a locked add, so
the CPU reorder window is the weakly ordered case; the missing acquire
barrier is still absent on every architecture.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/gpu/nova-core` (Rust NVIDIA GSP core). Criticality:
IMPORTANT for machines that bind nova, not core kernel.
`CONFIG_NOVA_CORE` defaults off.

**Step 7.2**
Record: Active through 7.3 (GSP boot, sequencer, large RPCs, coherent-
DMA conversion). The queue code is longstanding relative to this
release, not a brand-new 7.4 feature.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and config-specific. Users who enable Nova on a
Turing-or-later NVIDIA GPU, especially AArch64 (Grace/Hopper-class
systems, where inner- vs outer-shareable matters).

**Step 8.2**
Record: Every GSP→CPU message: boot, `GetGspStaticInfo`, sequencer,
command replies. Not a rare error path. Not an unprivileged syscall by
itself.

**Step 8.3**
Record: Missing LOAD→LOAD can expose a new write pointer with a stale
payload (bad checksum → `EIO`, or a parsed message that does not match
what the GSP wrote). The SMP fence before the read-pointer store does
not keep the device from observing that store before the CPU’s payload
reads finish, so the GSP can reuse the page early. Severity: HIGH for
that driver (command-stream corruption / failed or wild GSP RPCs), not a
universal panic.

**Step 8.4**
Record: Benefit is high for Nova on weak memory models: this is the only
receive path. Risk is low: two barriers, no API or locking change,
maintainer-applied and NVIDIA-reviewed. The series base file matches
this tree.

## Phase 9: Synthesis

**Step 9.1**
For: real DMA ordering hole on the live receive path; code and `dma_mb`
API both in 7.3.6; file blob is the series base; small and reviewed;
failure mode is corrupted or prematurely recycled GSP messages.
Against: opt-in WIP driver; no user report or syzbot; patch 2/2 does not
`git apply` until patch 1/2 adds the import and drops the other
`fence()` (or the import hunk is adjusted and the `fence` import is
kept).
Unresolved: no runtime repro was run here. The ordering claim is backed
by the current accessors and the arch barrier definitions.

**Step 9.2**
1. Obviously correct and tested? PASS — standard ring barriers; reviewed
   by Eliot Courtney; applied by the maintainer. No separate Tested-by.
2. Fixes a real bug that affects users? PASS — receive path used by GSP
   boot and RPCs; barriers are absent in this tree.
3. Important? PASS — device/CPU memory-order bug can corrupt the command
   stream or let the GSP reuse a buffer still being read. HIGH for Nova,
   not universal.
4. Small and contained? PASS — one file, ~20 lines, two helpers.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS as the two-patch series (exact blob
   match). This diff alone needs the sibling import change or a trivial
   backport.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It qualifies as a normal bugfix.

**Step 9.4**
Backport this to 7.3.6 together with patch 1/2, or with the import hunk
adjusted so `advance_cpu_write_ptr` still compiles. The GSP→CPU bug is
in this tree, `dma_mb` is already available, and the fix is the correct
ordering for that ring.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message; Link
  msgid is `v4 2/2`.
- [Phase 2] Diff hunks match `gsp_write_ptr` and `advance_cpu_read_ptr`
  in `drivers/gpu/nova-core/gsp/cmdq.rs`.
- [Phase 3] `git blame -L 401,456`: lines from `75f6b1de8133e` and
  `0722567f5085b`; `git log -S dma_mb -- drivers/gpu/nova-core/` empty;
  `git log --oneline -30 -- drivers/gpu/nova-core/gsp/cmdq.rs` shows no
  prior barrier fix.
- [Phase 3] `HEAD:drivers/gpu/nova-core/gsp/cmdq.rs` = `6da728201281`,
  patch 1’s base blob.
- [Phase 4] Fetched v4 2/2 raw mail, cover letter, patch 1/2, Eliot
  Courtney Reviewed-by replies, and Danilo’s “Applied” mail
  (`9e270c4fd863`, `6cb331644c44` on `drm-rust-next`).
- [Phase 4] Stable-list search returned no discussion of this fix.
- [Phase 5] Call chain: `driver_read_area` → `wait_for_msg` →
  `receive_msg` → `advance_cpu_read_ptr`; callers in `gsp.rs`,
  `commands.rs`, `sequencer.rs`, `boot.rs`. `CoherentIoBackend::io_read`
  is `read_volatile` with no barrier.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `git merge-base --is-
  ancestor` : `6cb331644c44` and `9e270c4fd863` are not in HEAD.
  `dma_mb` is in `rust/kernel/sync/barrier.rs`.
- [Phase 6] arm64: `__smp_mb` = `dmb(ish)`, `__dma_mb` = `dmb(osh)`.
  x86: `__dma_rmb` = compiler barrier, `__smp_mb` = locked add.
- [Phase 7] MAINTAINERS “CORE DRIVER FOR NVIDIA GPUS [RUST]” status
  Supported; Kconfig `default n` and “work in progress”.
- [Phase 8] Failure mode is stale payload or early buffer reuse on the
  GSP receive ring.
- UNVERIFIED: no runtime test of the race on hardware.

**YES**

 drivers/gpu/nova-core/gsp/cmdq.rs | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index bfd61e678802f..14a7113076547 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -2,13 +2,7 @@
 
 mod continuation;
 
-use core::{
-    mem,
-    sync::atomic::{
-        fence,
-        Ordering, //
-    },
-};
+use core::mem;
 
 use kernel::{
     device,
@@ -30,6 +24,7 @@ use kernel::{
         barrier::{
             dma_mb,
             Full,
+            Read,
             Write, //
         },
         Mutex, //
@@ -409,7 +404,12 @@ impl DmaGspMem {
     //
     // - The returned value is within `0..MSGQ_NUM_PAGES`.
     fn gsp_write_ptr(&self) -> u32 {
-        MsgqTxHeader::write_ptr(io_project!(self.0, .gspq.tx)) % MSGQ_NUM_PAGES
+        let ptr = MsgqTxHeader::write_ptr(io_project!(self.0, .gspq.tx)) % MSGQ_NUM_PAGES;
+
+        // ORDERING: LOAD->LOAD ordering needed to order `gsp_write_ptr` read before data read.
+        dma_mb(Read);
+
+        ptr
     }
 
     // Returns the index of the memory page the GSP will read the next command from.
@@ -437,12 +437,11 @@ impl DmaGspMem {
 
     // Informs the GSP that it can send `elem_count` new pages into the message queue.
     fn advance_cpu_read_ptr(&mut self, elem_count: u32) {
+        // ORDERING: LOAD->STORE ordering needed to order `cpu_read_ptr` write after data read.
+        dma_mb(Full);
+
         let rx = io_project!(self.0, .cpuq.rx);
         let rptr = MsgqRxHeader::read_ptr(rx).wrapping_add(elem_count) % MSGQ_NUM_PAGES;
-
-        // Ensure read pointer is properly ordered.
-        fence(Ordering::SeqCst);
-
         MsgqRxHeader::set_read_ptr(rx, rptr)
     }
 
-- 
2.53.0

