Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875111;
	b=tmLVcYoD9MJ2zZ0PoklE90BM8CihgUilAUz69GZpVnYtXkjDDz3E4TRnpMqkr65JbFaN
	 zVfiidrccYkEW1tCX43T1e8yVsc4PIz4+xpJtU2g7jPky3qQzbCtIdWPHQ3bguLcWX9bu
	 KYaUDyhHCwV5R210WVwiHLQyOXkilSfJooaHUYRuJJoBQaitWQ54XgKXwTy8JcGOdGZke
	 0/ruwFTxeRnaF7Qf3l4A6bU4IUcYp30bR4aSaBGsdzy5QXlAJy4III/mJz3frJbvCro9V
	 biETyKsUr1ln16LUiO2a35LzHQ+eojsUTKb+9mWtO+opRSrMKSizXa3sPCBoCOVxmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0GMm3n36U/Dfc+XK7KOTjVE5WEVwx0+cdKQa0M4nvmE=;
	b=WT69Fo213iLoLaZdaklvmldCw9PgHoM66/BGqY270ox5NNKZC8PVFM8ZacYeu99mwk/F
	 BftiKFWun0C5w20eiiNIxTeJFVBcJbuaSJ0dVXWWnZ+UjZtACbstnPf8y6XuYjPH4BIw8
	 gqXEuYxbo7gJyQOc4iTENgJX5b4X0vEQKveN7oVTFjepdHbUNfLjtRSZpCA/SHo44ES+4
	 1ctQzKLtAW0IjH0515KoFODwE/JcGkKQLbHkptax9/l3dTzNstuADB18s9SCLzmgy77lN
	 Q/y5b1o1vfU/kE2Ir9Wm8e1tKF2BqmK+LJLTZfd0ETZsQRCYQQMC6DatLSMD4pbITBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iV2Hzq/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CBC617E564;
	Mon, 21 Dec 2026 17:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iV2Hzq/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8F61F000D9;
	Mon, 21 Dec 2026 17:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875111;
	bh=0GMm3n36U/Dfc+XK7KOTjVE5WEVwx0+cdKQa0M4nvmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iV2Hzq/tNawJn1ZiG7oNupc1LGnZt/Ct68J2exledeeKClZCW97ztIbYQa0MyxYIO
	 yiLD4G+GtEM3u30gxh8PEqjn5bEeUnGIZFKiIofCu7JLaOCYvoi4fBYZYiVsSwZshA
	 /Iic5buwVAmxBt4qAo7HH/NKHceQM+cVj5qGdxS3d5NtHM5pXSL4hzLMPC1uYPZcEU
	 shh2EJSfRB1GOL361UW69t3I7KGb+/1ulKA0BaHPzdbrq0Kv4LIwSZt88PWaMdfuMl
	 E0zt3Rzi5SHeZSXHUT44G3w7evp8QmcLO65VFbc+Dx5xtVRdGLX9Xp8zIVIwW7wvgf
	 l+XjVSzGHyJxg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Petr Vorel <pvorel@suse.cz>,
	Sasha Levin <sashal@kernel.org>,
	sj1557.seo@samsung.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] exfat: map allocated extents for swap activation
Date: Mon, 21 Dec 2026 12:06:02 -0500
Message-ID: <20261221171316.1184659-1047-sashal@kernel.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 4483ab85d1e0d934dfc827a828c8b265e82cdb4f ]

exFAT reports allocated ranges beyond valid_size as IOMAP_HOLE when
IOMAP_REPORT is set. iomap_swapfile_activate() also uses IOMAP_REPORT
while collecting physical extents for a swap file, so it treats the
preallocated tail as unallocated and rejects the file with -EINVAL.

Use swap-specific iomap operations that suppress IOMAP_REPORT before
mapping the file. This reports physically allocated ranges as
IOMAP_UNWRITTEN during swap activation without changing the
byte-accurate SEEK_HOLE and SEEK_DATA behavior of the regular iomap
operations.

Tested-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: exfat: map allocated extents for swap activation (upstream
4483ab85d1e0d)

### Phase 1: Commit message

- **1.1 Subject.** Subsystem `exfat:`. The verb is "map", which
  describes a fix. The commit makes swap activation see the physically
  allocated extents.
  Record: [exfat] [map] Stop rejecting preallocated swapfiles in
  `swapon`.
- **1.2 Tags.**
  - `Tested-by: Petr Vorel <pvorel@suse.cz>`, an LTP maintainer.
  - `Signed-off-by: Namjae Jeon`, the exFAT maintainer (confirmed in
    MAINTAINERS).
  - The committed version has no Fixes:, Reported-by:, Link: or Cc:
    stable. The version posted on the LTP list did carry `Fixes:
    03a43677ca91 ("exfat: add swap_activate support")`; it was dropped
    when the patch was applied.
- **1.3 Body.** On exFAT, allocated space beyond valid_size (VDL) is
  reported as `IOMAP_HOLE` when `IOMAP_REPORT` is set.
  `iomap_swapfile_activate()` iterates with `IOMAP_REPORT`, so it sees
  the preallocated tail as a hole and fails with -EINVAL ("has
  unallocated extents"). The visible symptom is that `swapon` fails on
  any exFAT swapfile created with `fallocate`.
- **1.4 Hidden fix?** No. This is a plain functional bug fix, and the
  LTP thread shows it is a regression.

### Phase 2: Diff

- **2.1 Scope.** One file, `fs/exfat/iomap.c`, +27/−1. It adds
  `exfat_swap_iomap_begin()`, `exfat_swap_iomap_next` and
  `exfat_swap_iomap_ops`, all under `CONFIG_SWAP`, and changes
  `exfat_iomap_swap_activate()` to use them. This is a surgical change.
- **2.2 Behaviour.**
  - Before: swap activation went through `exfat_iomap_ops` with
    `IOMAP_REPORT`. Ranges at or beyond valid_size came back as
    `IOMAP_HOLE`, so activation was rejected.
  - After: swap activation clears `IOMAP_REPORT`.
    `__exfat_iomap_begin()` then returns `IOMAP_UNWRITTEN` for those
    ranges, and the straddling extent is rounded up to the block
    boundary. `iomap_swapfile_iter()` accepts both `IOMAP_MAPPED` and
    `IOMAP_UNWRITTEN` (verified at `fs/iomap/swapfile.c:97-106`).
  - Regular `exfat_iomap_ops`, used by SEEK_HOLE/SEEK_DATA and reads, is
    unchanged.
- **2.3 Category.** Logic/correctness. The iomap mapping type was wrong
  for the swap consumer.
- **2.4 Quality.** The change is obviously correct. It reuses the
  existing non-REPORT branch of `__exfat_iomap_begin()`, the same path
  the normal read code already takes. Leaving the swap tail unwritten
  matches what ext4 and XFS do: swap only reads pages it has written
  itself. The `#ifdef CONFIG_SWAP` exists because 0-day reported an
  unused-variable warning; `iomap_swapfile_activate` is a macro that
  returns -EIO when !SWAP (`include/linux/iomap.h:767`). Regression risk
  is very low because only `swapon` on exFAT is affected.

### Phase 3: Git history

- **3.1 Blame.** The line `iomap_swapfile_activate(...,
  &exfat_iomap_ops)` comes from 03a43677ca91e, "exfat: add swap_activate
  support", which landed in v7.2-rc1. The IOMAP_REPORT→HOLE logic comes
  from b4b7fe2c7cbf5 (SEEK_HOLE/SEEK_DATA, v7.2-rc1). The iomap
  conversion itself is 82a81a7352bcf (v7.2-rc1). All three are in this
  tree.
- **3.2 Fixes: target.** The posted Fixes: target, 03a43677ca91e, is in
  this tree.
- **3.3 Related history.** exFAT got many valid_size-related fixes in
  7.4-rc1, several of which are already backported here (v7.3..HEAD).
  The candidate is standalone and has no prerequisites.
- **3.4 Author.** Namjae Jeon is the exFAT maintainer.
- **3.5 Dependencies.** It needs `DEFINE_IOMAP_ITER_NEXT` and
  `.iomap_next` in `struct iomap_ops`. Both exist in this tree;
  `exfat_iomap_ops` already uses them. The later mainline API change
  9e8fc16dc6b47 ("pass iomap_iter_next_fn directly") comes after the
  candidate, so it is not needed.

### Phase 4: Mailing list

- b4 dig could not match anything because lore returned errors. A lei
  search on the body found the thread.
- **LTP thread, "[LTP] [PATCH v1 1/1] swap: Add exfat to filesystems
  requiring tst_fill_file" (2026-08-25/26):**
  - Petr Vorel: "before v7.2 swap worked on exfat, now even with
    82a81a7352bc ... and your fix 03a43677ca91 ... is not working."
  - Cyril Hrubis: pre-filling the fallocated file shouldn't be needed
    now that swap_activate was added.
  - Namjae posted the fix inline with the Fixes: tag. Petr replied
    "LGTM. Tested-by".
- **0-day (2026-08-28).** The first version warned "exfat_swap_iomap_ops
  defined but not used" when !SWAP. Namjae said he would fix it, and the
  committed version has the `#ifdef`. This is the final version.
- No NAKs or objections. No explicit stable request was found.

### Phase 5: Code semantics

- **Function involved.** `exfat_iomap_swap_activate()`, the
  `.swap_activate` hook in `exfat_aops` (`fs/exfat/inode.c:313`).
- **Call path.** `swapon(2)` → `setup_swap_extents` →
  `a_ops->swap_activate`. Only privileged users (CAP_SYS_ADMIN) can call
  `swapon`.
- **How the bad state arises.** `exfat_fallocate()` calls
  `exfat_cont_expand()`, which allocates clusters but never advances
  valid_size (verified). `mkswap` then writes only the header. As a
  result, almost the whole swapfile sits beyond VDL.
- I found no other iomap_swapfile users with this pattern; this is
  specific to exFAT's VDL design.

### Phase 6: This tree

- **6.1** The tree is v7.3.6. The buggy code is present, and the
  regression dates from v7.2.
- **6.2** `git apply --check` applies cleanly, with offsets of 32 and 29
  lines. I applied it in a scratch worktree and built `fs/exfat/iomap.o`
  with W=1:
  - CONFIG_SWAP=y: clean.
  - CONFIG_SWAP=n: clean, no warnings, and `inode.o` also built.
- **6.3** No equivalent fix is in this tree, and there are no follow-up
  fixes for 4483ab85d1e0d upstream.

### Phase 7: Subsystem

The change is in fs/exfat, an IMPORTANT filesystem used on removable
media, SD cards and Android/embedded systems. The subsystem is very
active, with the iomap rewrite in 7.2 and many follow-up fixes.

### Phase 8: Impact and risk

- **Who is affected:** exFAT users who put a swapfile on exFAT.
- **Trigger:** the standard swapfile recipe (`fallocate` + `mkswap` +
  `swapon`) always fails. Files created with dd still work. LTP swap
  tests fail on exFAT.
- **Severity:** MEDIUM. This is a userspace-visible functional
  regression (swapon -EINVAL) relative to v7.1. It does not crash
  anything or corrupt data.
- **Benefit vs. risk:** the benefit is restoring v7.1 behaviour. The
  risk is very low: about 27 lines, limited to the swap-activation path,
  maintainer-authored, tested in LTP, and compile-tested here. The
  trade-off is favourable.

### Phase 9: Synthesis

**For backporting:**
- It is a real regression introduced in v7.2, which this tree has.
- The fix is small and self-contained, from the maintainer, and tested
  by an LTP maintainer.
- It applies cleanly and builds in both SWAP configurations.
- The posted version had a Fixes: tag pointing at a commit in this tree.

**Against:** this is a functional failure, not a crash, and swap on
exFAT is a niche setup.

**Unresolved:** I did not run swapon on exFAT myself; I am relying on
Petr Vorel's Tested-by.

**Stable rules:**

| # | Criterion | Result |
|---|-----------|--------|
| 1 | Obviously correct and tested | PASS (Tested-by; compile-tested
here) |
| 2 | Fixes a real bug | PASS (LTP failure, swapon EINVAL) |
| 3 | Important issue | PASS, borderline. It is a regression of basic
functionality, though not a crash. |
| 4 | Small and contained | PASS (+27/−1, one file) |
| 5 | No new features or APIs | PASS (internal ops only) |
| 6 | Applies to this tree | PASS (clean apply with offsets) |

No exception category applies. It is a regression fix restoring pre-v7.2
behaviour.

### Verification

- [Phase 1] `git show 4483ab85d1e0d`: tags are Tested-by Petr Vorel and
  SoB Namjae Jeon. No Fixes: in the committed version.
- [Phase 2] Read `__exfat_iomap_begin()` in this tree. Without
  `IOMAP_REPORT`, ranges at or beyond valid_size become
  `IOMAP_UNWRITTEN`. With it, they become `IOMAP_HOLE`.
- [Phase 2] `fs/iomap/swapfile.c:149` sets `.flags = IOMAP_REPORT`.
  Lines 97-106 accept only MAPPED/UNWRITTEN and fail other types with
  "has unallocated extents".
- [Phase 3] `git describe --contains` puts 03a43677ca91e and
  b4b7fe2c7cbf5 in the 7.2-rc1 window. `git blame` shows line 307 comes
  from 03a43677ca91e.
- [Phase 3] `git merge-base --is-ancestor 4483ab85d1e0d HEAD`: the
  candidate is not in the tree. Upstream it is part of the exfat-
  for-7.4-rc1 merge, whose message describes it.
- [Phase 3] MAINTAINERS: Namjae Jeon is the exFAT maintainer.
- [Phase 4] lei on lore: found the LTP thread containing Petr's "before
  v7.2 swap worked on exfat" statement, the posted patch with its Fixes:
  tag, and the Tested-by. Also found the 0-day unused-variable warnings
  and Namjae's "I will fix it".
- [Phase 4] b4 dig: failed because lore returned server errors.
- [Phase 5] `exfat_fallocate()` → `exfat_cont_expand()` never touches
  valid_size, verified with grep and awk.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` is clean
  (offsets 32/29).
- [Phase 6] Scratch worktree build of `fs/exfat/iomap.o`, W=1: clean
  with CONFIG_SWAP=y and with CONFIG_SWAP=n. The scratch worktree and
  build directories have been removed.
- [Phase 6] `git log 4483ab85d1e0d..linus-next -- fs/exfat fs/iomap`: no
  follow-up fixes found.
- UNVERIFIED: I did not run swapon at runtime on this tree; I rely on
  Petr Vorel's test.

Conclusion: the patch fixes a v7.2 regression in which `swapon` fails
with EINVAL on fallocate-created swapfiles on exFAT, and this 7.3.y tree
has that regression. It is a small, maintainer-authored, tested change
limited to swap activation that applies and builds cleanly here.

**YES**

 fs/exfat/iomap.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index f734d13d3fce5..e50ecbfbfbe0f 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -189,6 +189,27 @@ const struct iomap_ops exfat_iomap_ops = {
 	.iomap_next = exfat_iomap_next,
 };
 
+#ifdef CONFIG_SWAP
+static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
+		loff_t length, unsigned int flags, struct iomap *iomap,
+		struct iomap *srcmap)
+{
+	/*
+	 * Swap activation needs the physical mappings of preallocated
+	 * ranges. Do not report the VDL tail as a hole.
+	 */
+	return __exfat_iomap_begin(inode, offset, length,
+			flags & ~IOMAP_REPORT, iomap, false);
+}
+
+static DEFINE_IOMAP_ITER_NEXT(exfat_swap_iomap_next,
+		exfat_swap_iomap_begin);
+
+static const struct iomap_ops exfat_swap_iomap_ops = {
+	.iomap_next = exfat_swap_iomap_next,
+};
+#endif
+
 /*
  * exfat_write_iomap_end - Update the state after write
  *
@@ -304,5 +325,10 @@ const struct iomap_read_ops exfat_iomap_bio_read_ops = {
 int exfat_iomap_swap_activate(struct swap_info_struct *sis,
 			       struct file *file, sector_t *span)
 {
-	return iomap_swapfile_activate(sis, file, span, &exfat_iomap_ops);
+#ifdef CONFIG_SWAP
+	return iomap_swapfile_activate(sis, file, span,
+				       &exfat_swap_iomap_ops);
+#else
+	return -EIO;
+#endif
 }
-- 
2.53.0

