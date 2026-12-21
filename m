Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873238;
	b=CzEIWsFsl+buagSDXTZhlwwxBphZkF14aouMTp5Slzt1seH4mfivMdDoSVo+Kn3a7Fhs
	 E2Hx982d/xbexCZW54LHgIlEyayB02MeEWaYQhPY0GPrfCs31OLQe5TD0v0faOJvLGVt/
	 n8rfnwgAnTi5dtAMhOhBSBdDU8BgxInVpqW9KAqSxWehghl617aP+YxNqI5WytU42pOzR
	 nVhXyPAY0Ew8x0FhLeW4vh65kxLhVBWgYDahgyVlAMqVCo7gXKjtx0EO3OpdjLT/EMfmp
	 S24ZFC2X7RKqhgeS5ecITMeiLqOYTpHX4buwKpMxv5tgU4UloY7zU2hsolrHJQNMuFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PfnJWXnRUDVdyYMoDESLalTWKDTOvYOx7J77gXZJr3g=;
	b=RFaGv+CIiwGWT8AH8Qiz/bI/A2FRzggTCI7AK+krTvsNc2EcV2P3WmTr8bPun3L9tj7y
	 IADzv7qgEjHUmOr79Gh/17fGDrz12O0Q/eJQNmDyliIaz1BotlDmzIgULDUdOX0kP+aeH
	 1zvM5yqHkIvgsMuslLBnxUSu9/GHi1gOH0zdOMtjefTFeCwR/kON+RE7nOJwOwaJWbNFK
	 wmq6jDmZerW5LEsPI0xh4l4xM52ob7/xOz/hAC1DNFzfyBPFQ322fBAp3GAQa2PCKj7Yx
	 +cLn+6FBXmNXaJwM3iL+DPAbFQG2TJAtus/9eHJSHecZZbaq9ebhAqH50fKtDcUGPyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tt41A/Ku";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF4C606A699;
	Mon, 21 Dec 2026 17:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt41A/Ku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F011F000DA;
	Mon, 21 Dec 2026 17:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873238;
	bh=PfnJWXnRUDVdyYMoDESLalTWKDTOvYOx7J77gXZJr3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tt41A/Kus7hvTEA01MpBwbklRb/r3jfrZ34JFPyN9W6Vr31Vh4vZzClf0gRt4mwaM
	 tK4FoNxFyEau+NXcN3ZXagt5tKNG0+tVrfpnKJmPHqsGRle23GXtZurWoBAcwKHZP8
	 9NENWKveLwP98VwY/Ama9aBXVaz3WDYZLee1qRcGNBOtk++1xCiZuKh6jsJvWQoU0i
	 ZowmipEQBPY+lkuNLDeYrSuJ+/HmfZgVnWDVw5qMX4IwtZNHieCmqj/4YrxKUxjszO
	 FuJTbBAIDAtA0s14qB5CdcLSH2x5ttXpM+XUTxmFZRBhiGzrmWO0bE8846o4rRb9UZ
	 WB0pnFpC39KXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tal Zussman <tz2294@columbia.edu>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] btrfs: use folios for reading super blocks from the block device
Date: Mon, 21 Dec 2026 11:48:58 -0500
Message-ID: <20261221171316.1184659-23-sashal@kernel.org>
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

From: Tal Zussman <tz2294@columbia.edu>

[ Upstream commit cf7ded644ed72747748b62dd7eda7e67c2d1b547 ]

btrfs_read_disk_super() and the zoned super block log comparison go
through read_cache_page_gfp() and page_address(), and
btrfs_release_disk_super() recovers the page with virt_to_page(). Use
mapping_read_folio_gfp(), folio_address(), and virt_to_folio() instead.
This removes the last callers of read_cache_page_gfp() and put_page()
in btrfs.

Compute the super block address with offset_in_folio() as
write_dev_supers() does, rather than assuming it is at the start of
the page.

Assisted-by: Claude:claude-fable-5-1
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.y, though it's borderline. It is presented
as a folio conversion, but the `offset_in_folio()` change fixes a latent
superblock misread for zoned btrfs when PAGE_SIZE > 4K. On 4K-page
kernels it changes no behaviour, so the risk is close to nil. Nobody has
reported the bug, and I did not reproduce it on a large-page kernel.

## Phase 1: Commit message

- **1.1 Subject:** `btrfs:`, verb "use". The stated aim is to switch the
  superblock read helpers from page to folio APIs.
- **1.2 Tags:**
  - Reviewed-by: Qu Wenruo (btrfs reviewer).
  - Reviewed-by and Signed-off-by: David Sterba (btrfs maintainer).
  - Assisted-by: Claude.
  - No Reported-by, Fixes:, Link: or Cc: stable.
- **1.3 Body:** it is mostly a conversion. The second paragraph is the
  one behaviour change: "Compute the super block address with
  offset_in_folio() as write_dev_supers() does, rather than assuming it
  is at the start of the page." No symptom is described.
- **1.4 Hidden fix?** Yes. The read side assumes the superblock starts
  at the page boundary, while the write side places it with
  `offset_in_folio()`. When PAGE_SIZE > 4K, those two disagree for any
  superblock that is not page-aligned.

## Phase 2: Diff

- **2.1 Scope:** `volumes.c` (+7/−9) and `zoned.c` (+6/−6). Functions
  touched: `btrfs_release_disk_super()`, `btrfs_read_disk_super()` and
  `sb_write_pointer()`. It is a small fix confined to one subsystem.
- **2.2 Before and after:**
  - The read changes from `read_cache_page_gfp()` to
    `mapping_read_folio_gfp()`.
  - The address changes from `page_address(page)` to
    `folio_address(folio) + offset_in_folio(folio, bytenr)`.
  - The release changes from `put_page(virt_to_page())` to
    `folio_put(virt_to_folio())`.
  - In `sb_write_pointer()`, the `page[]` array goes away; the same
    offset fix applies.
- **2.3 Mechanism:** this is a logic bug (wrong buffer offset).
  - In zoned mode, `btrfs_advance_sb_log()` moves the write pointer by
    `SUPER_INFO_SECTORS` (4K) per commit.
  - `sb_log_location(READ)` returns `wp - 4K`, and the full/full compare
    case reads `ALIGN_DOWN(zone_end, 4K) - 4K`. Both are 4K-granular.
  - With 16K or 64K pages, `page_address()` returns the start of the
    page, which holds a different log entry. That entry is either an
    older superblock or unwritten space.
  - Every log entry stores the same `btrfs_sb_offset(i)` in its bytenr
    field. So a stale superblock passes both the magic check and the
    `btrfs_super_bytenr() != bytenr_orig` check.
- **2.4 Quality:** the change is obviously correct and mirrors
  `write_dev_supers()`, which already uses `offset_in_folio()` here.
  - On 4K pages the offset is always 0, so behaviour is identical.
  - For block devices with large logical blocks (a bdev page cache with
    larger folios), the old and new code both find the right address.
  - `bd_mapping` uses `GFP_USER` (`block/bdev.c:512`), so there is no
    highmem and `folio_address()` is safe.

## Phase 3: Git history

- **3.1 Blame:**
  - The `zoned.c` read came from 12659251ca5df0 ("implement log-
    structured superblock", v5.11).
  - The `volumes.c` read came from 63f32b7b5d5a9 (v6.16). That merge
    removed the old scan-path `disk_super = p + offset_in_page(bytenr)`
    and adopted the variant without an offset. So the scan path in 7.3
    also lost the offset handling.
- **3.2 Fixes: tag:** none.
- **3.3 Related commits:** this is patch 7/7 of a folio-conversion
  series. The other six touch tests and compression and are independent
  of it. No mainline follow-up fixes reference cf7ded644ed72.
- **3.4 Author:** an occasional contributor; reviewed by Qu and merged
  by Sterba.
- **3.5 Dependencies:** none. `mapping_read_folio_gfp()` exists in 7.3
  (`include/linux/pagemap.h:999`). `git apply --check` succeeds cleanly
  on v7.3.6.

## Phase 4: Mailing list

- **4.1 Thread:** `b4 dig` found it at
  https://patch.msgid.link/20260907-btrfs-folio-
  conversions-v2-7-b5fe79f7607b@columbia.edu. v1 had 10 patches; v2 has
  7, and only the dropped v1 space-cache patches changed. Qu pushed it
  to for-next. The only open request from Sterba concerns a cast in
  patch 5.
- **4.2 Reviewers:** Sterba, Chris Mason, Qu and Willy were on the To/Cc
  lines. No objections were raised.
- **4.3 Bug report:** none found. A lore search for zoned superblock
  problems on 64K pages found nothing relevant.
- **4.4 Series context:** in the 2024 subpage+zoned thread, Qu says he
  tested on aarch64 with tcmu-runner emulating a zoned HDD. HM-SMR
  layouts normally put conventional zones at LBA 0, where the primary
  superblock has a fixed, aligned location. That plausibly explains why
  this misread was never seen.
- **4.5 Stable discussion:** none.

## Phase 5: Code reach

- **Callers of `btrfs_read_disk_super()`:**
  - `open_ctree()` (mount).
  - `super.c:2348` (`drop_cache` check).
  - `btrfs_get_bdev_and_sb()`.
  - `btrfs_scan_one_device()`.
  - `btrfs_scratch_superblock()`.
- **`sb_write_pointer()`:** reached from device scan and mount through
  `btrfs_sb_log_location_bdev()`.
- **Reachability:** both paths run on every mount and device scan.

## Phase 6: Local tree (v7.3.6)

- **6.1** The affected code is present (`volumes.c:1399-1404`,
  `zoned.c:135-143`), and nothing blocks zoned mode on large pages:
  `btrfs_check_zoned_mode()` has no PAGE_SIZE or sectorsize restriction.
  Subpage+zoned has been supported since 2024.
- **6.2** The patch applies cleanly.
- **6.3** No alternative fix is present in the tree.

## Phase 7: Subsystem

- **7.1** btrfs: important filesystem code, though this path only
  matters for zoned devices.
- **7.2** The subsystem is actively developed.

## Phase 8: Impact and risk

- **8.1 Who is affected:** zoned btrfs users whose superblock log zones
  are sequential-write-required (for example ZNS NVMe drives, which have
  no conventional zones) on kernels with pages larger than 4K. That
  means arm64 16K/64K, ppc64 64K and LoongArch 16K.
- **8.2 Trigger:** any mount or scan after more than one superblock
  write in the log zone.
- **8.3 Failure mode:** either a stale superblock is accepted (lost
  recent transactions and inconsistent state) or mount fails with
  -EINVAL. That is high severity, but the population is small.
- **8.4 Benefit versus risk:** low-to-medium benefit against near-zero
  risk. There is no change at all on 4K pages, the patch is 13+/15−
  lines, and it has been in mainline since v7.4-rc1 with no follow-ups.

## Phase 9: Synthesis

**For backporting:**
- A concrete read/write offset mismatch that can silently load a stale
  superblock.
- Two btrfs maintainers reviewed it.
- It is tiny, applies cleanly and has no dependencies.
- No behaviour change for 4K-page users.

**Against backporting:**
- It is framed as a cleanup, and nobody called it a bug fix.
- There is no user report.
- The affected configuration is rare.

**Unresolved:** I did not reproduce the misread on a large-page kernel.
The mechanism comes from reading the code.

**Stable rules checklist:**

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | PASS (mirrors `write_dev_supers()`,
reviewed, in mainline) |
| 2. Fixes a real bug | PASS (code-verified offset mismatch; runtime
unverified) |
| 3. Important issue | PASS (stale superblock or mount failure, on a
narrow configuration) |
| 4. Small and contained | PASS (28 lines, 2 files) |
| 5. No new features or APIs | PASS |
| 6. Applies to the local tree | PASS |

No exception category applies.

## Verification

- [Phase 1] Read the commit cf7ded644ed72 with `git show`: tags as
  listed, no Fixes: or Reported-by:. `git describe --contains` places it
  in the v7.4-rc1 merge window.
- [Phase 2] Read the local `volumes.c:1358-1420` and `zoned.c:87-160`.
  The read uses `page_address()` with no offset. `sb_log_location()`
  gives READ = `wp - BTRFS_SUPER_INFO_SIZE`. `btrfs_advance_sb_log()`
  moves `wp` by `SUPER_INFO_SECTORS`.
- [Phase 2] `write_dev_supers()` (`disk-io.c:3920-3946`) uses
  `offset_in_folio()` and `folio_address() + offset`, which confirms the
  asymmetry.
- [Phase 2] `block/bdev.c:512` sets the bdev mapping to `GFP_USER`, so
  there is no highmem concern.
- [Phase 3] `git blame`: lines from 63f32b7b5d5a9 (v6.16) and
  12659251ca5df0 (v5.11). `git show 63f32b7b5d5a9` shows the removed
  `offset_in_page(bytenr)`.
- [Phase 3] `git log origin/master --grep=cf7ded644ed7 -- fs/btrfs`
  found no follow-ups.
- [Phase 4] `b4 dig -a`: v1 → v2, and the applied version is v2. The
  mbox shows no objections, Qu pushed it to for-next, and nobody
  mentions stable.
- [Phase 4] `lei` searches found no report, plus Qu's 2024 subpage+zoned
  thread with the tcmu-runner test setup.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` is clean.
  `mapping_read_folio_gfp()` is declared at `pagemap.h:999`.
  `btrfs_check_zoned_mode()` has no page-size restriction.
- UNVERIFIED: no runtime reproduction on a 16K/64K-page kernel with
  sequential superblock log zones.

**YES**

 fs/btrfs/volumes.c | 16 +++++++---------
 fs/btrfs/zoned.c   | 12 ++++++------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index df6c3a1819f8d..d2da626642d00 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -1358,16 +1358,14 @@ int btrfs_open_devices(struct btrfs_fs_devices *fs_devices,
 
 void btrfs_release_disk_super(struct btrfs_super_block *super)
 {
-	struct page *page = virt_to_page(super);
-
-	put_page(page);
+	folio_put(virt_to_folio(super));
 }
 
 struct btrfs_super_block *btrfs_read_disk_super(struct block_device *bdev,
 						int copy_num, bool drop_cache)
 {
 	struct btrfs_super_block *super;
-	struct page *page;
+	struct folio *folio;
 	u64 bytenr, bytenr_orig;
 	struct address_space *mapping = bdev->bd_mapping;
 	int ret;
@@ -1388,7 +1386,7 @@ struct btrfs_super_block *btrfs_read_disk_super(struct block_device *bdev,
 		ASSERT(copy_num == 0);
 
 		/*
-		 * Drop the page of the primary superblock, so later read will
+		 * Drop the folio of the primary superblock, so later read will
 		 * always read from the device.
 		 */
 		invalidate_inode_pages2_range(mapping, bytenr >> PAGE_SHIFT,
@@ -1396,12 +1394,12 @@ struct btrfs_super_block *btrfs_read_disk_super(struct block_device *bdev,
 	}
 
 	filemap_invalidate_lock_shared(mapping);
-	page = read_cache_page_gfp(mapping, bytenr >> PAGE_SHIFT, GFP_NOFS);
+	folio = mapping_read_folio_gfp(mapping, bytenr >> PAGE_SHIFT, GFP_NOFS);
 	filemap_invalidate_unlock_shared(mapping);
-	if (IS_ERR(page))
-		return ERR_CAST(page);
+	if (IS_ERR(folio))
+		return ERR_CAST(folio);
 
-	super = page_address(page);
+	super = folio_address(folio) + offset_in_folio(folio, bytenr);
 	if (btrfs_super_magic(super) != BTRFS_MAGIC ||
 	    btrfs_super_bytenr(super) != bytenr_orig) {
 		btrfs_release_disk_super(super);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 6a7ffbf8bf57a..040e26b1d93df 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -123,24 +123,24 @@ static int sb_write_pointer(struct block_device *bdev, struct blk_zone *zones,
 	} else if (full[0] && full[1]) {
 		/* Compare two super blocks */
 		struct address_space *mapping = bdev->bd_mapping;
-		struct page *page[BTRFS_NR_SB_LOG_ZONES];
 		struct btrfs_super_block *super[BTRFS_NR_SB_LOG_ZONES];
 
 		for (int i = 0; i < BTRFS_NR_SB_LOG_ZONES; i++) {
 			u64 zone_end = (zones[i].start + zones[i].capacity) << SECTOR_SHIFT;
 			u64 bytenr = ALIGN_DOWN(zone_end, BTRFS_SUPER_INFO_SIZE) -
 						BTRFS_SUPER_INFO_SIZE;
+			struct folio *folio;
 
 			filemap_invalidate_lock_shared(mapping);
-			page[i] = read_cache_page_gfp(mapping,
-					bytenr >> PAGE_SHIFT, GFP_NOFS);
+			folio = mapping_read_folio_gfp(mapping, bytenr >> PAGE_SHIFT,
+						       GFP_NOFS);
 			filemap_invalidate_unlock_shared(mapping);
-			if (IS_ERR(page[i])) {
+			if (IS_ERR(folio)) {
 				if (i == 1)
 					btrfs_release_disk_super(super[0]);
-				return PTR_ERR(page[i]);
+				return PTR_ERR(folio);
 			}
-			super[i] = page_address(page[i]);
+			super[i] = folio_address(folio) + offset_in_folio(folio, bytenr);
 		}
 
 		if (btrfs_super_generation(super[0]) >
-- 
2.53.0

