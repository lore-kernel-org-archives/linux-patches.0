Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874571;
	b=g5D65ookW+GEjvXcNMC8PtiH2qo7MH7OiOAb2QxrZtC11hG/6f8q2SF3ZXlRAIshOfhI
	 5OFDosdIeXyDVLJtgaIVrJqqmR/rnabLsLHzDqfBw0pjaZyhlM5tr+OcFUEV8FC7ej6m7
	 VmikvLU6yDKqvkDBjlJUxdIbZM3bcnnPaRkAtrPjmLZgfCG5I8CVPmGbQ1tm8B6htYHMf
	 V8z7yD7cCAzQtISNU1IgklBkyfJa+U6uIxbEvlfCICn+cB7yNAlXqh1RnQjMFPXkMJzyJ
	 ybJ4qjudKTuDgpXtQhsXX+2M6qY9aqFR9mks9t6pKNlcMOkPdCLZZIu9iFbvLYHpjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JEFCK3EURNqAM9u97SphSHqWjmgX74MNAURkUKs5rd8=;
	b=fntOHNBYTup3HasjBLLYB/S63UPgxgPsUB1M24b0xm4TWsJ0pvp8arlfuiQPnDhDZgkj
	 K6PhzmCrbwwIM6r1pK98ML4n8lHG8lR2AHq52NAy5BaQhWqWPiSQHV+u2Qs3Pz6oeQAGh
	 2M4BgOSjNSlo7B9NDIzlC9Nwc0hxUm/NxwrpWTRqEAJyx/zrJFy4HyVf+EUnaANzjh3jL
	 T07cmIEGpqbIDSVHItPqtHGqm3HPRL+vgfVXWSIAGIiGIfFUbE24ailAffQZo0gD8fFnD
	 hFb3OWW1+/qrNWmgzuze9PxVs5PnQDE4zaak/Qg/PfyzkihB8LcTmeSDV3vbDC4c2Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ5IcvVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A297612BBB9;
	Mon, 21 Dec 2026 17:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ5IcvVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4651F000DA;
	Mon, 21 Dec 2026 17:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874571;
	bh=JEFCK3EURNqAM9u97SphSHqWjmgX74MNAURkUKs5rd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQ5IcvVxLUClSU4rdURlL0l0w+SVFKmkJ7rWLYfANTe4uX9KSSRWlxDtYg15bthlS
	 QKwWCTzhzFg+e0Qe8yy/5fAYA5X2NTfKLn2WboX8XZFnOHaUuv8KiiF0jMEX0bsLH6
	 MAaPEOB9VXNrcl4OfAyJfse6IHl+wCshT0MSyK3Pp60n/5i1jJtl7bWJ4gA9PLRmYm
	 nodPJvuYZWCLvdFRLaCaXIb6UULPbJFADJUPcZlJ0D7Vk7iiSFm7c5hWrgJGG6q9s5
	 1hUG7g8n/dXBD/oslKOTXmA/l83cLK8sViqdHqr093f+jQXFI4r7j4KytA8SSdQWHc
	 mZ+iR9E2SeaVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alvin Sun <alvin.sun@linux.dev>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>,
	ojeda@kernel.org,
	alex.gaynor@gmail.com,
	wedsonaf@gmail.com,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] rust: block: gen_disk: set fops.owner from driver module pointer
Date: Mon, 21 Dec 2026 12:00:57 -0500
Message-ID: <20261221171316.1184659-742-sashal@kernel.org>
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

From: Alvin Sun <alvin.sun@linux.dev>

[ Upstream commit 67a11f2e076016f054dc4a4a637d9b37530b7908 ]

Set `fops.owner` from the driver module pointer via
`this_module::<T::OwnerModule>().as_ptr()` instead of defaulting to
null, so the module cannot be unloaded while a block device is still
in use.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
Link: https://msgid.link/20260811-fix-gendisk-owner-v1-1-c0fe4a449ecb@linux.dev
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Link: https://patch.msgid.link/20260929-rust-block-for-v7-4-rc1-b4-v1-5-642a4c1aebd7@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# rust: block: gen_disk: set fops.owner from driver module pointer —
backport review for 7.3.6

**Recommendation: YES for this tree (v7.3.6).** Rust block drivers leave
`block_device_operations.owner` as NULL. Root can then unload such a
driver while one of its block devices is still open, and the later close
reads the fops table from freed module memory and oopses. The fix is 10
lines added and 24 removed, applies cleanly, and builds here. The
earlier patches from the same series, which fixed miscdevice, DRM,
configfs and binder, are already in v7.3. This patch fixes the one
abstraction that series missed.

The case for YES is modest. The only in-tree user is rnull, which is
marked "(Experimental)". Triggering the bug takes root and a deliberate
`rmmod` while a device is open. Nobody has reported hitting it.

## Phase 1: Commit message
- **1.1 Record:** Subsystem is `rust: block: gen_disk`. The verb is
  "set". The intent is to fill in `fops.owner` so the module cannot be
  unloaded while a block device is in use.
- **1.2 Record:** Tags:
  - Signed-off-by: Alvin Sun (author), Andreas Hindborg (Rust block
    maintainer), Jens Axboe (block maintainer).
  - Two Link: tags: the v1 posting, and Andreas's pull for 7.4.
  - No Reported-by, Tested-by, Reviewed-by, Fixes or Cc: stable.
- **1.3 Record:**
  - **Bug:** `owner` is NULL, so `try_module_get(NULL)` in `bdev_open()`
    pins nothing.
  - **Symptom:** the module can be unloaded while a block device is in
    use.
  - **Version information:** none given.
  - **Thread context:** the v1 posting says the earlier "fops.owner fix
    series" (v9/v10) "covered DRM, miscdevice, configfs and binder, but
    missed the block layer's `GenDisk` abstraction".
- **1.4 Record:** This is a module-lifetime bug fix, not a cleanup. It
  also removes the `// TODO: Set to THIS_MODULE` marker.

## Phase 2: Diff analysis
- **2.1 Record:** One file, `rust/kernel/block/mq/gen_disk.rs`, 10 lines
  added and 24 removed. It touches `GenDiskBuilder::build()` and adds an
  associated const `GenDisk<T>::VTABLE`. It is a surgical, single-file
  change.
- **2.2 Record:**
  - **Before:** a function-local `const TABLE` listed every field
    explicitly with `owner: null_mut()`.
  - **After:** a per-`T` `VTABLE` sets `owner:
    this_module::<T::OwnerModule>().as_ptr()` and fills the rest with
    `..pin_init::zeroed()`. Every function pointer was None and `pr_ops`
    was null before, so those values do not change.
- **2.3 Record:** Reference counting / module lifetime.
  - `block/bdev.c:994` calls `try_module_get(disk->fops->owner)`, and
    lines 1040 and 1192 call `module_put(disk->fops->owner)`.
  - With `owner` NULL these do nothing. After `rmmod`, `disk->fops`
    points into the freed module's rodata.
  - On the final close, `blkdev_put_whole()` (bdev.c:765) reads
    `fops->release`, `bdev_release` calls
    `module_put(disk->fops->owner)`, and `disk_release` reads
    `fops->free_disk` (genhd.c:1318). Each of these reads freed module
    memory.
- **2.4 Record:** The fix is obviously correct and matches the pattern
  already in this tree at `rust/kernel/miscdevice.rs:434-435`. The only
  behaviour change is the intended one: `rmmod` now fails with EBUSY
  while a disk is open, as it does for C block drivers. Regression risk
  is very low.

## Phase 3: Git history
- **3.1 Record:** The NULL-owner `TABLE` dates from 3253aba3408aa
  ("rust: block: introduce `kernel::block::mq` module"), first released
  in v6.11. It is present in this tree.
- **3.2 Record:** There is no Fixes: tag. The effective origin is
  3253aba3408aa, which is in this tree.
- **3.3 Record:**
  - The upstream commit is 67a11f2e07601, part of
    `for-7.4/block-20261021`.
  - There is no later follow-up that references it.
  - Two upstream changes between 7.3 and this commit only touch import
    style (020185c5f4a55, 06e75dbe894f2). The `Send` bound fix
    e502b667ee70a is already here as acb67dcaf7c5a.
- **3.4 Record:** Alvin Sun wrote the whole fops.owner series that went
  into v7.3: 54f846db7b350, 98f256e272626, 7d3e99e93382f, 3ef975893041b
  (DRM), f9a2e4f3d762d (miscdevice), 003c01b2f0bad (configfs),
  d1ea160c4fbb4 (binder) and cdb7c5e018868. The block maintainer Andreas
  Hindborg applied this patch.
- **3.5 Record:** The prerequisites are `ModuleMetadata::THIS_MODULE`
  and `this_module()` (54f846db7b350), and the automatic `OwnerModule`
  in `#[vtable]` (7d3e99e93382f). Both are ancestors of HEAD and both
  are in v7.3. `Operations` is already `#[macros::vtable]`
  (`operations.rs:29`). The patch stands alone.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` found two postings:
  - v1, 2026-08-11 (msgid `20260811-fix-gendisk-owner-v1-1`).
  - The same patch as part of Andreas's 7.4 pull set, 2026-09-29.
- **4.1 Record (thread):** Miguel Ojeda asked Andreas for an Acked-by.
  Alvin explained that the block piece was overlooked when the series
  was posted, and that Andreas had suggested sending it standalone.
  There were no objections and no NAKs.
- **4.2 Record:** It went through the Rust block maintainer (Andreas)
  and the block maintainer (Jens). Miguel looked at it.
- **4.3 Record:** There is no bug report. The bug was found by code
  inspection while completing the series.
- **4.4 Record:** It is the block-layer companion to the fops.owner
  series, whose other parts are in v7.3.
- **4.5 Record:** A lei search of the stable list for this subject found
  nothing.

## Phase 5: Semantic analysis
- **5.1 Record:** Touches `GenDiskBuilder::build()` and the new
  `GenDisk::<T>::VTABLE`.
- **5.2 Record:** The only in-tree caller is rnull
  (`drivers/block/rnull/rnull.rs` and `configfs.rs`). Disks are created
  by writing `power=1` in configfs.
- **5.3 Record:** In `build()`, `__blk_mq_alloc_disk` is followed by
  setting `fops`, then `device_add_disk`. The block core then uses
  `fops->owner` and `fops->release` on every open and close.
- **5.4 Record:** It is reachable by root:
  1. Write `power=1` to create the disk.
  2. Open `/dev/rnullbN` and keep it open.
  3. Write `power=0`, which drops `GenDisk` and calls `del_gendisk`.
  4. `rmdir` the configfs item, which releases the configfs module pin
     (`fs/configfs/dir.c:1582-1583`).
  5. `rmmod rnull_mod` succeeds.
  6. Close the fd, which reads fops from the unloaded module.
- **5.5 Record:** The same bug class was fixed for miscdevice, DRM,
  configfs and binder in v7.3. GenDisk is the only one left.

## Phase 6: This tree
- **6.1 Record:** The tree is v7.3.6 (`git describe HEAD` and the
  Makefile agree). The buggy `TABLE` is at `gen_disk.rs:128-151`. The
  bug has been present since v6.11.
- **6.2 Record:** `git apply --check` applies cleanly, with only a -12
  line offset caused by import-style churn.
- **6.3 Record:** No other fix for this is present here.

## Phase 7: Subsystem
- **7.1 Record:** Rust block abstraction. This is peripheral: one
  experimental in-tree user, plus any Rust block drivers built on it.
- **7.2 Record:** The area is actively developed (several fixes in 7.3
  and 7.4).

## Phase 8: Impact and risk
- **8.1 Record:** Affects users with `CONFIG_RUST` and a Rust block
  driver; in-tree that means `BLK_DEV_RUST_NULL`.
- **8.2 Record:** Triggering requires `CAP_SYS_MODULE` (root) and
  unloading the module while a device is open. It is deterministic, not
  a race.
- **8.3 Record:** The failure is reading freed module memory on close,
  which oopses. Severity is HIGH as a failure mode, limited by the
  narrow trigger.
- **8.4 Record:** Benefit is moderate: it closes a real oops and
  finishes a series already in this tree. Risk is very low: a tiny
  change, a pattern already used here, and it compiles. Overall
  favourable.

## Phase 9: Synthesis
- **9.1 Record:**
  - **For:**
    - Real module-lifetime bug (freed fops read on close).
    - Tiny and obviously correct.
    - Applies cleanly with all prerequisites in v7.3; build-tested here.
    - Completes a fix series whose other parts are in v7.3.
    - Went through both maintainers.
  - **Against:**
    - Only one experimental in-tree user.
    - Root-only trigger.
    - No user reports.
  - **Unresolved:** runtime behaviour was not exercised; only a build
    test was done.
- **9.2 Record:** Stable rules checklist:
  1. Obviously correct and tested: **PASS**. Same pattern as miscdevice
     here; compiled; in mainline since the 7.4 merge.
  2. Fixes a real bug: **PASS**. NULL owner leaves the module unpinned.
  3. Important issue: **PASS (moderate)**. Oops / use-after-free of
     module memory, root-triggered.
  4. Small and contained: **PASS**. One file, 10 lines added and 24
     removed.
  5. No new features or APIs: **PASS**. `VTABLE` is a private associated
     const.
  6. Applies to this tree: **PASS**. `git apply --check` is clean.
- **9.3 Record:** No exception category applies. It is the Rust
  equivalent of the "missing `.owner = THIS_MODULE`" fixes that are
  routinely taken for C drivers.
- **9.4 Record:** YES.

## Verification
- [Phase 1] Read the full message of upstream 67a11f2e07601 with `git
  show`: only SoB and Link tags.
- [Phase 2] Diff: `TABLE` with NULL owner replaced by
  `GenDisk::<T>::VTABLE` with `owner = this_module::<T::OwnerModule>()`;
  other fields are zero, the same as before.
- [Phase 2] `grep` in `block/bdev.c` and `block/genhd.c`:
  `try_module_get(disk->fops->owner)` at 994, `module_put` at 1040 and
  1192, `fops->release` at 765, `fops->free_disk` at 1318.
- [Phase 3] `git blame`: the `TABLE` comes from 3253aba3408aa, which
  `git describe --contains` places in the `for-6.11/block` merge.
- [Phase 3] `git merge-base --is-ancestor` for 7d3e99e93382f and
  54f846db7b350 against HEAD: both present, and both are in v7.3 (`--is-
  ancestor v7.3`).
- [Phase 3] `git log v7.2..v7.3 --author="Alvin Sun"`: the sibling
  fops.owner commits (DRM, miscdevice, configfs, binder) are in v7.3,
  and none carries a Fixes or stable tag.
- [Phase 3] `git log 67a11f2e07601..origin/master` on
  `rust/kernel/block` and `drivers/block/rnull`: no follow-up fix.
- [Phase 4] `b4 dig -a`: v1 on 2026-08-11, then included in the
  2026-09-29 7.4 pull set.
- [Phase 4] Read the v1 thread via `lei`: Miguel asked for Andreas's
  ack; Alvin explained the gap; no objections.
- [Phase 4] `lei` search of the stable list: no matches.
- [Phase 5] `git grep GenDiskBuilder`: only rnull uses it. Read the
  rnull configfs power-store path and `fs/configfs/dir.c`
  module_get/put.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: applies cleanly
  with a -12 line offset.
- [Phase 6] Confirmed `rust/kernel/miscdevice.rs:434-435` already uses
  the same `owner: this_module::<T::OwnerModule>().as_ptr(),
  ..pin_init::zeroed()` pattern, `pin_init::zeroed` is a `const fn`, and
  bindgen derives `MaybeZeroable`.
- [Phase 6] Build test in a detached scratch worktree under `~/build`:
  - Config: tinyconfig plus `RUST=y`, `MODULES`, `CONFIGFS_FS`,
    `BLK_DEV_RUST_NULL=m`, `LLVM=1`, rustc 1.100.0.
  - `make vmlinux drivers/block/rnull/` exited with rc=0, no errors or
    warnings.
  - `rnull_mod.o` has a `.rela.rodata` relocation to `__this_module` at
    offset 0x78, which is the offset of `owner` in `struct
    block_device_operations`.
  - The scratch worktree and output were removed afterwards.
- [Phase 8] Trigger path (power=1, open, power=0, rmdir, rmmod, close)
  worked out from the code. **UNVERIFIED** at runtime: no VM
  reproduction was run.

**YES**

 rust/kernel/block/mq/gen_disk.rs | 34 ++++++++++----------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 4d49f33c6fab9..e7d4704719953 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -125,30 +125,9 @@ impl GenDiskBuilder {
             )
         })?;
 
-        const TABLE: bindings::block_device_operations = bindings::block_device_operations {
-            submit_bio: None,
-            open: None,
-            release: None,
-            ioctl: None,
-            compat_ioctl: None,
-            check_events: None,
-            unlock_native_capacity: None,
-            getgeo: None,
-            set_read_only: None,
-            swap_slot_free_notify: None,
-            report_zones: None,
-            devnode: None,
-            alternative_gpt_sector: None,
-            get_unique_id: None,
-            // TODO: Set to `THIS_MODULE`.
-            owner: core::ptr::null_mut(),
-            pr_ops: core::ptr::null_mut(),
-            free_disk: None,
-            poll_bio: None,
-        };
-
-        // SAFETY: `gendisk` is a valid pointer as we initialized it above
-        unsafe { (*gendisk).fops = &TABLE };
+        // SAFETY: `gendisk` is a valid pointer. We have exclusive access,
+        // since the disk is not added to the VFS yet.
+        unsafe { (*gendisk).fops = &GenDisk::<T>::VTABLE };
 
         let cleanup_failure = ScopeGuard::new_with_data((gendisk, data), |(gendisk, data)| {
             // SAFETY: `gendisk` came from `__blk_mq_alloc_disk()` above and
@@ -211,6 +190,13 @@ pub struct GenDisk<T: Operations> {
     gendisk: *mut bindings::gendisk,
 }
 
+impl<T: Operations> GenDisk<T> {
+    const VTABLE: bindings::block_device_operations = bindings::block_device_operations {
+        owner: crate::module::this_module::<T::OwnerModule>().as_ptr(),
+        ..pin_init::zeroed()
+    };
+}
+
 // SAFETY: `GenDisk` is an owned pointer to a `struct gendisk` and an `Arc` to a
 // `TagSet`. It is safe to send this to other threads as long as these two are `Send`.
 unsafe impl<T> Send for GenDisk<T>
-- 
2.53.0

