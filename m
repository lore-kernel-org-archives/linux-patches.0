Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875006;
	b=gF07DgdI3DE9vA3MIHT+3+XT3Q58dKEChux3XljWOqCoTwsgJRSyHJvIj266ePHJdp7z
	 Hwe64u3muYozVDImv8KbtbZOWExEeW5/VLwy1r6CMvYICXNjRALG1yGZrsR2wVAK1ZF02
	 NeftgNPHmTKSx1u8sFDgyNjuF+R29Bzx/N2MidA5Wh9+8yaNR7BBR5ZKqVhc4sFmYDnr1
	 tu36LYAZodtyWEHZo9ZAM8GvOS+z1D5a84iS5Hpgbd/tu4hjrHKcdz9uMeQcOnY/160Ip
	 SieSW385WmLW5ktmk6KjQH/Jlj+nxpeLjAUlUOsIxL1Cdbmcg9lWW17ZyMFKdylOZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0TXzv8yc8cHJnGXFfJVPS6ojdi9tKF/QXaGfCxXxVdY=;
	b=vyVwSOhK4xuylFPR10ztHRn5qwADOq9zvimzWAGh+wE0KsAHvWcWmNyTH/HZr2jtJP8p
	 7g6Cp/wM6VcT0GI+xBdV76ciJaNNgbkaMDrLwLdJX51mVGAdSO/EpIWiGbeeUBDL2kAs1
	 owb8N4XjKDnBLGpEZsejyZ/NPVtK/K/8GJCHZ8eHOLFCdB4NgQ99taKAFeyU1c6/+TEZx
	 7loyx6wkSSqlFClOTJYS9uFoOLXj5rlrpmXgfN74NawjKvHWcLopY9qil5xqg2FdF/Jvc
	 CpwvkDxON/DUdn6Rpu07u1d2IF+PzA2EBJ8WfcoaCGcpWKrYfvIyAT17qnzfWNZ6UKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QLg/cYRZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8589E616EF86;
	Mon, 21 Dec 2026 17:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLg/cYRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177C61F000E7;
	Mon, 21 Dec 2026 17:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875006;
	bh=0TXzv8yc8cHJnGXFfJVPS6ojdi9tKF/QXaGfCxXxVdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLg/cYRZyUYNAfw1mraI4S909zea3FOLSSHqJohaSWJVj6nYD+l/ck1z+UebY1/as
	 lZrCWPeoI0cB94IgoC8Ttr5KDLYrTz3dnhu9dGY86/VonUSkJ4P9nRobLCTUbXVMD+
	 ZpobLewv+lVm3fawOATqbH3yP51sB7O4RAS+b8ecJs3wPudFKV5ufdGVVKv6C+yD2U
	 I5ePhFNpUm27y0vDykmpK3mUOKQQNhayFSiasFKtGAkqIfDscQlnrgKOAQ69mfoM9x
	 lzebFK2/UZCIbdRgDnwVfyowZFu+M1uzWXGHbhMfPPwBVKH53B/QMQbC/sXp7TJKSS
	 usnkJiGBXCYsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Guanghui Yang <3497809730@qq.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] btrfs: free unlinked replace target on initialization failure
Date: Mon, 21 Dec 2026 12:05:03 -0500
Message-ID: <20261221171316.1184659-988-sashal@kernel.org>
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

From: Guanghui Yang <3497809730@qq.com>

[ Upstream commit 12aeb0dc6405edf24056eae4d01202d696c78dca ]

btrfs_init_dev_replace_tgtdev() allocates the replacement target before
looking up its dev_t and initializing its zoned device information. If
either lookup_bdev() or btrfs_get_dev_zone_info() fails, the device has
not been linked into fs_devices->devices yet, but the error path only
drops the block device file reference.

Free the allocated device on this error path to release its name,
allocation state, zone info, and the device itself.

The issue was found by a failure-path metadata residual analyzer and
verified with targeted failure injection on v6.14.

Assisted-by: Codex:gpt-5
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Guanghui Yang <3497809730@qq.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: btrfs: free unlinked replace target on initialization
failure (upstream 12aeb0dc6405e) for the local v7.3.6 tree

The commit fixes a small memory leak on an error path that only root can
reach. The fix is obviously correct, two btrfs maintainers reviewed it,
and it applies cleanly here. Benefit is modest and risk is close to
zero, so my answer is YES.

### Phase 1: Commit message
- **1.1 Subject.** Subsystem `btrfs` (dev-replace). The verb is "free":
  a leak fix on an error path.
- **1.2 Tags.**
  - Reviewed-by: Qu Wenruo and David Sterba (btrfs maintainers).
  - SoB: the author, then Sterba.
  - Assisted-by: Codex:gpt-5.
  - No Reported-by, Link, Fixes or Cc: stable.
- **1.3 Body.** `btrfs_init_dev_replace_tgtdev()` allocates the target
  `btrfs_device` before calling `lookup_bdev()` and
  `btrfs_get_dev_zone_info()`. If either of those fails, the `error:`
  label only drops the bdev file. The device struct, its name string,
  its `alloc_state` tree and any zone info leak. The author says it was
  found by a static "failure-path residual analyzer" and confirmed with
  failure injection on v6.14.
- **1.4** This is an explicit leak fix, not one hidden behind cleanup
  wording.

Record: btrfs dev-replace leaks an unlinked `btrfs_device` on two
failure paths; the fix frees it.

### Phase 2: Diff
- **2.1 Scope.** 3 files, +9/-4.
  - `dev-replace.c`: `device` is initialised to NULL; a new `tmp_device`
    is used for the list walk; `device` is reset to NULL when
    `btrfs_alloc_device()` returns an error pointer; the error path
    calls `btrfs_free_device(device)` when it is non-NULL.
  - `volumes.c`: `btrfs_free_device()` is made non-static.
  - `volumes.h`: adds its prototype.
- **2.2 Why `tmp_device` is needed.** Without it, `list_for_each_entry`
  would leave `device` pointing at a list head after the walk, and a
  later `goto error` would free a bogus pointer. The NULL reset after
  `IS_ERR` stops it freeing an error pointer. Both are needed for the
  new free to be correct.
- **2.3 Category.** Resource/memory leak on an error path (category a).
- **2.4 Is the free safe?**
  - The device has never been added to `fs_devices->devices`; that
    `list_add` comes after the last `goto error`.
  - `post_commit_list` is still empty, so the `WARN_ON` inside
    `btrfs_free_device()` cannot fire.
  - `btrfs_get_dev_zone_info()` already calls
    `btrfs_destroy_dev_zone_info()` on its own failure, and that sets
    `zone_info = NULL`, so there is no double free.
  - `btrfs_free_device()` never touches `bdev_file`, which is still
    released afterwards by `btrfs_release_device_allow_freeze()`.

  Regression risk is very low.

### Phase 3: Git history
- **3.1 Blame.**
  - Allocation: bb21e30260a672 (2022).
  - `lookup_bdev` failure path: 4889bc05a96e0, v5.18 merge window.
  - Zone-info call: 16beac87e95e2 (v5.17 window); the original zone-info
    call came from 5b316468983df (v5.11 era).
  - `btrfs_release_device_allow_freeze`: 8b6b55bfc7d1a (vfs-7.3-rc1).

  All of this is in v7.3.6.
- **3.2** No Fixes: tag to follow.
- **3.3 Related commits.** None after 12aeb0dc6405e touch `dev-
  replace.c` in origin/master (v7.4-rc5), and no later commit references
  it with a Fixes: tag. It is a standalone patch, not part of a series.
- **3.4 Author.** An outside contributor with a run of similar failure-
  path fixes. One sibling fix, 40fe154ba049a ("clean up target device if
  block group marking fails"), is already in this tree.
- **3.5 Dependencies.** None. `btrfs_free_device()` exists here, has the
  same signature, and nothing else declares that symbol.

### Phase 4: Mailing list
- **4.1 Revisions.** `b4 dig -a` found v1 and v2, both dated 2026-08-08.
  - On v1, Qu asked the author to disclose LLM use and suggested
    initialising `device` to NULL instead of adding a boolean.
  - v2 does both. Qu gave Reviewed-by and said "Pushed to for-next
    branch."
  - The applied version is v2.
- **4.2 Recipients.** Chris Mason, David Sterba, linux-btrfs and LKML
  were on Cc.
- **4.3** No external bug report; the problem came from the analyzer.
- **4.4** Standalone patch.
- **4.5** Nobody discussed stable in the thread, and there were no NAKs.
  I did not search the stable list separately: my broad lei query hit
  its timeout, and I relied on the b4 thread instead.

### Phase 5: Code semantics
- **Call chain.** `btrfs_init_dev_replace_tgtdev()` ←
  `btrfs_dev_replace_start()` ← `btrfs_dev_replace_by_ioctl()` ←
  `btrfs_ioctl_dev_replace()`, which checks `capable(CAP_SYS_ADMIN)` at
  `ioctl.c:3204`.
- **Ways to trigger it:**
  - `lookup_bdev()` fails. This needs the path to change between opening
    the device and the lookup, which is unlikely.
  - `btrfs_get_dev_zone_info()` fails. This only happens on ZONED
    filesystems, because the function returns 0 early otherwise. It can
    return -ENOMEM, -EIO from zone reports, -EUCLEAN on bad superblock
    zone state, or -EINVAL on zone-size limits.
- **Similar patterns.** `btrfs_init_new_device()` already frees the
  device on its error path, so this change makes the two paths
  consistent.

### Phase 6: Local tree
- **6.1** v7.3.6 has exactly the code that leaks.
- **6.2** `git apply --check` of the upstream patch passes cleanly on
  all three files.
- **6.3** No other fix for this bug is in the tree.

### Phase 7: Subsystem
btrfs is an important filesystem and is actively developed. The affected
path is device replace, a maintenance operation.

### Phase 8: Impact
- **Who is affected.** Mainly btrfs users running device replace on
  zoned filesystems.
- **Trigger.** Root only, on a rare failure. A deterministic failure,
  such as a target device with bad SB zone state, leaks again on every
  retry.
- **Failure mode.** A kernel memory leak of a few hundred bytes to a few
  KB per failure (zone bitmaps and zone cache). Severity is LOW to
  MEDIUM.
- **Risk.** Very low: 9 lines, only on the error path, and it frees an
  object that nothing else references.

### Phase 9: Synthesis
- **For backporting:**
  - It is a real leak, confirmed by failure injection.
  - It is small and obviously correct.
  - Qu and Sterba both reviewed it.
  - It applies cleanly with no dependencies.
  - No follow-up fixes are needed.
  - A sibling fix from the same author is already in this tree.
- **Against:** Low impact. The path is root-only and rarely hit, and
  nobody has reported hitting it.
- **Stable rules:**

  | Rule | Result |
  |---|---|
  | Obviously correct | PASS |
  | Fixes a real bug | PASS |
  | Important issue | weak PASS (kernel memory leak) |
  | Small and contained | PASS |
  | No new features | PASS (exporting a helper inside btrfs is not an
  API) |
  | Applies to this tree | PASS |

- **Exception category:** none applies.

### Verification
- [Phase 1] `git show 12aeb0dc6405e`: tags as listed; +9/-4 across 3
  files.
- [Phase 2] Read the local `btrfs_init_dev_replace_tgtdev()`: the
  `error:` label only calls `btrfs_release_device_allow_freeze()`, so
  the leak exists here.
- [Phase 2] Read `btrfs_alloc_device()`, `btrfs_free_device()` and
  `btrfs_destroy_dev_zone_info()`: the free is safe. `zone_info` is set
  to NULL after it is destroyed, and `post_commit_list` is still empty.
- [Phase 3] `git blame`: the leaking paths come from 4889bc05a96e0
  (v5.18 window) and 16beac87e95e2 / 5b316468983df. The freeze-deny
  helper comes from 8b6b55bfc7d1a (7.3-rc1). All are present locally.
- [Phase 3] `git log 12aeb0dc6405e..origin/master -- fs/btrfs/dev-
  replace.c`: empty. A `--grep=12aeb0dc6405` search over fs/btrfs:
  empty.
- [Phase 3] `git merge-base --is-ancestor 40fe154ba049a HEAD`: the
  sibling fix is in the tree.
- [Phase 3] `git describe --contains`: the commit landed in the v7.4-rc1
  merge window and is in origin/master (v7.4-rc5).
- [Phase 4] `b4 dig -a`: v1 and v2 found. Read both threads: Qu's review
  led to v2, which got his R-b and was applied. No NAKs and no stable
  discussion.
- [Phase 5] `ioctl.c:3204`: the dev-replace ioctl requires
  CAP_SYS_ADMIN. `btrfs_get_dev_zone_info()` returns 0 early on non-
  ZONED filesystems.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream patch is clean.
- [Phase 6] `git grep btrfs_free_device`: no other declarations or users
  outside `volumes.c`, so the new prototype cannot clash.
- UNVERIFIED: I did not compile-test the patched files in this tree. I
  did not do a separate search of the stable list; the lei query hit its
  timeout and I deleted its 564 MB output.

**YES**

 fs/btrfs/dev-replace.c | 10 +++++++---
 fs/btrfs/volumes.c     |  2 +-
 fs/btrfs/volumes.h     |  1 +
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0284be0e4e826..cdfe093e5c5c4 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -235,7 +235,8 @@ static int btrfs_init_dev_replace_tgtdev(struct btrfs_fs_info *fs_info,
 				  struct btrfs_device **device_out)
 {
 	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
-	struct btrfs_device *device;
+	struct btrfs_device *device = NULL;
+	struct btrfs_device *tmp_device;
 	struct file *bdev_file;
 	struct block_device *bdev;
 	u64 devid = BTRFS_DEV_REPLACE_DEVID;
@@ -264,8 +265,8 @@ static int btrfs_init_dev_replace_tgtdev(struct btrfs_fs_info *fs_info,
 
 	sync_blockdev(bdev);
 
-	list_for_each_entry(device, &fs_devices->devices, dev_list) {
-		if (device->bdev == bdev) {
+	list_for_each_entry(tmp_device, &fs_devices->devices, dev_list) {
+		if (tmp_device->bdev == bdev) {
 			btrfs_err(fs_info,
 				  "target device is in the filesystem!");
 			ret = -EEXIST;
@@ -285,6 +286,7 @@ static int btrfs_init_dev_replace_tgtdev(struct btrfs_fs_info *fs_info,
 	device = btrfs_alloc_device(NULL, &devid, NULL, device_path);
 	if (IS_ERR(device)) {
 		ret = PTR_ERR(device);
+		device = NULL;
 		goto error;
 	}
 
@@ -328,6 +330,8 @@ static int btrfs_init_dev_replace_tgtdev(struct btrfs_fs_info *fs_info,
 
 error:
 	/* Undo the open-time freeze deny. */
+	if (device)
+		btrfs_free_device(device);
 	btrfs_release_device_allow_freeze(bdev_file);
 	return ret;
 }
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index f2c3ebbe5cab7..df6c3a1819f8d 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -403,7 +403,7 @@ static struct btrfs_fs_devices *alloc_fs_devices(const u8 *fsid)
 	return fs_devs;
 }
 
-static void btrfs_free_device(struct btrfs_device *device)
+void btrfs_free_device(struct btrfs_device *device)
 {
 	WARN_ON(!list_empty(&device->post_commit_list));
 	/*
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index e516c874f349a..c73fac1acc1bc 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -798,6 +798,7 @@ void btrfs_rm_dev_replace_remove_srcdev(struct btrfs_device *srcdev);
 void btrfs_rm_dev_replace_free_srcdev(struct btrfs_device *srcdev);
 void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 				      bool allow_freeze);
+void btrfs_free_device(struct btrfs_device *device);
 unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
 				    u64 logical);
 u64 btrfs_calc_stripe_length(const struct btrfs_chunk_map *map);
-- 
2.53.0

