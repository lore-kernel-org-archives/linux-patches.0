Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875281;
	b=scPKkPSMwH2u49+Be5yDsYqRW7X5bRSLFe+wDp4wYgtidQaXae42L8V5RGtqFagUYG29
	 E6Q60BmRL3OO26fM0oJbPsaD5rpMSzgarlNVF5VOU9iEjBexvkVyzsEBTAzOvgmJc5faN
	 swIxEOLX0A/0TlnaAWmhXGtGTEuJMsxd/AdGf1pXktQShmHjlwFaaAbLKLRb2F/X/bypv
	 5d9zcQR2XnZf0e3rGgjG/mBjS/GtULQXQUu1PBrUZZ4ItENxhNo1UC+SaDzMrfruXtZzC
	 Xlsrn2ic5pZNLSLNDW/P6/NeLHcis3LpAQko65tEaXWAU/4M47o1ICOgcxMm4pFllJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SelmOtiAcaFrWavm86STyspjYVgaB3iZ3kOT86I/vKk=;
	b=y2svkRTT0fP4MKrxkydelA2aP8rR6mwasXMfXNOpqxfFlk8hWbWJpPqztVinSg6THi85
	 kM7eamvB8mnVWWF7bMgVVKpyBV0CmVqD8WBUWome91LpHC5KSgf86bfm6mtvg8k0pQwSN
	 ISOBqYJv7jKk5EWzlojqqVtc04cp8UguWSqKvjS78Ghut3Nrr23Nd6fJNo28bgQMDAmxv
	 k7mHrKc362ehDBfHdVsmdJsf3OshjKZXVE2IXEz9Wlt65yDxu6oCOep1VRx8+dLL29dx+
	 yatJLAxgHXDb+SYot16erLxBsQWIS2RTrly65NHhvH6h2N5515E3hRbEjstNjEK6Dow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EINpDhUR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3573760D466E;
	Mon, 21 Dec 2026 17:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EINpDhUR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34371F000DA;
	Mon, 21 Dec 2026 17:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875280;
	bh=SelmOtiAcaFrWavm86STyspjYVgaB3iZ3kOT86I/vKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EINpDhURwOnlJbz3RX1bjpWm/kGZUXzduripjtbLyAEe3g5TfyvhbHB8RnBCa3MDc
	 9yX3x+pM2vip7gk8vq1ziaXMLKbP3n2dnbpvVt5os66chqTfOc2BVu8LIvTn33B1fR
	 0JAaTM+UD3WRruVHIpxYSYDk42eNBHnNX75vesH26CfRBbEVhlUPtT5MU+4m6cKAd1
	 ZdFgrS4bLjlt1foPa6mGVTM/eyL5ILaxGyFEx7usaJ0buwIPe18S0R+SEVecajp3g8
	 635sA7TpyilR5Vm6WGBZOD6B3G476cIweFn6nu76BC0pqsXBBq4++cbcXEBhh9C6sl
	 LXHCEtjJtqM5g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Daniel Vacek <neelx@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: zoned: avoid underflow of space info bytes_zone_unusable
Date: Mon, 21 Dec 2026 12:07:29 -0500
Message-ID: <20261221171316.1184659-1134-sashal@kernel.org>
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

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit a22acd489f3e882805c3a47d0f75a29704db5411 ]

The two functions btrfs_free_reserved_bytes() and
btrfs_reset_unused_block_groups() both manipulate
space_info->bytes_zone_unusable without using the accessor function
btrfs_space_info_update_bytes_zone_unusable() potentially risking an
underflow (in case of btrfs_reset_unused_block_groups()).

Use btrfs_space_info_update_bytes_zone_unusable() in both function, in
the case of btrfs_free_reserved_bytes() it is mostly for documenting
purposes.

Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a22acd489f3e` to the checked-out **v7.3.6** tree
(`1a0388846138`). Its zone-reset path can subtract more unusable space
than the selected `space_info` owns. The resulting unsigned wrap affects
a counter Btrfs exposes through sysfs and uses to grant space
reservations. The existing accessor detects that debit, warns, and
clamps the counter to zero. Both patched kernel objects compiled, and a
focused arithmetic test passed.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `git log` and `git show` identified the subsystem as
`btrfs: zoned`, the action as `avoid`, and the claimed intent as
preventing `bytes_zone_unusable` underflow. |
| 1.2 Tags | The complete trailers are `Reviewed-by: Daniel Vacek
<neelx@suse.com>`, `Signed-off-by: Johannes Thumshirn
<johannes.thumshirn@wdc.com>`, and `Signed-off-by: David Sterba
<dsterba@suse.com>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, `Link`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies two direct updates and attributes the
underflow risk specifically to the subtraction during zone reset. The
message gives no affected version, observed failure, stack trace, or
reproducer. |
| 1.4 Hidden fix | The reset change explicitly fixes arithmetic
behavior. The author describes the reservation-release change as
primarily documentary. Reading the accessor confirms that it also traces
the credit. |

### Phase 2 — Diff and arithmetic

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat -p` found **2 insertions and 2
deletions**. Each file has one replacement, in
`btrfs_free_reserved_bytes()` and `btrfs_reset_unused_block_groups()`. |
| 2.2 Before and after | Reservation release credits the same
`num_bytes` to a writable zoned group through the accessor. After a
successful zone reset, Btrfs passes `-reclaimed` to the accessor in
place of direct unsigned subtraction. The reset error path is outside
the change. [Reservation release](/home/sasha/linux-cve/fs/btrfs/block-
group.c:4061) · [Reset debit](/home/sasha/linux-
cve/fs/btrfs/zoned.c:3225) |
| 2.3 Mechanism | `bytes_zone_unusable` is `u64`. The helper accepts an
`s64` delta, checks a negative delta against the current balance,
executes `WARN_ON(1)` on a shortfall, and sets the balance to zero if
execution continues. A debit equal to the balance legitimately reaches
zero without warning. [Counter declaration](/home/sasha/linux-
cve/fs/btrfs/space-info.h:155) · [Accessor
implementation](/home/sasha/linux-cve/fs/btrfs/space-info.h:266) |
| 2.4 Quality and risk | Both sites already hold the lock the helper
asserts. Valid updates retain their arithmetic result, and both gain the
existing tracepoints. The material regression consideration is
`panic_on_warn=1`, which can turn a detected imbalance into a panic.
Clamping bounds the damage but cannot reconstruct the correct balance of
two misaccounted groups. [Kernel warning policy](/home/sasha/linux-
cve/kernel/panic.c:528) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Line-range `git blame`, `git show`, and release-tag
ancestry checks identified `453a73c3069a` as the origin of the unchecked
reset debit, first in mainline v6.14. `bf9821ba4792` introduced the
reservation-release credit in v6.12. Both are ancestors of this
checkout. |
| 3.2 Introducing commit | The candidate has no `Fixes` target.
Inspection of the blamed commits showed that `453a73c3069a` introduced
in-place zone reset for fully unusable block groups. `bf9821ba4792`
fixed a missing credit for freed reservations. Its historical ENOSPC
report concerned that missing credit and does not establish an ENOSPC
incident for this candidate. |
| 3.3 Related changes | The path-limited 20-commit history and
candidate-parent history identified `5fabb1cf25d7`, a local metadata
write-pointer fix, and `c5f878eefdd4`, the preceding upstream reset-
error requeue change. They address different operations. The candidate
is independently applicable. |
| 3.4 Author | Two path-limited author histories showed repeated zoned
Btrfs fixes by Johannes Thumshirn, including reset, zone-finish, and
active-zone handling. `MAINTAINERS` lists David Sterba, the final
signatory, as Btrfs maintainer. [Btrfs
maintainership](/home/sasha/linux-cve/MAINTAINERS:5675) |
| 3.5 Prerequisites | Accessor blame identified `8cd44dd1d17a` for the
zoned-counter accessor and `7de9ca1f30b7` for its current calling
convention. The required interface and both call sites exist locally.
Path-limited function-name searches, the application check, and the
object builds found no prerequisite for these two replacements. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c`, its retry, `-a`, and `-w`
encountered archive server errors. Direct web fetches also missed the
patch pages. An archive mirror identified the thread, and `lei`
retrieved the original messages. I found v1 on September 14 and v2 on
October 2, 2026. Both posted diffs and the committed diff have the same
patch ID, `61fc9a348296e79dccab7b1c11870574e4441468`. No later revision
surfaced in the subject search. [Original
submission](https://lore.kernel.org/linux-
btrfs/20260914085248.347198-5-johannes.thumshirn@wdc.com/) · [v2
submission](https://lore.kernel.org/linux-
btrfs/20261002073715.2191177-5-johannes.thumshirn@wdc.com/) |
| 4.2 Review | Both revisions went to `linux-btrfs`. V1 copied Naohiro
Aota, David Sterba, and Qu Wenruo. V2 copied Aota and the author. Sterba
suggested enforcing accessor use more broadly. Thumshirn declined the
extra churn. Daniel Vacek explicitly reviewed v2. The retrieved patch
replies contained no NAK or stable nomination. [Sterba’s
review](https://lore.kernel.org/linux-
btrfs/20260914150811.GJ54722@twin.jikos.cz/) · [Author’s
reply](https://lore.kernel.org/linux-
btrfs/ar9dTrpxbbJ2ha9D@mayhem.fritz.box/) · [Vacek’s
review](https://lore.kernel.org/linux-btrfs/CAPjX3FeuysXEhHRECegEjXHuuC=
k=hrGBV4ORymSS3FD4q_Cxw@mail.gmail.com/) |
| 4.3 Bug report | The cover letter describes a code-review finding. The
retrieved threads and a separate search on the function and counter
yielded no user incident, sanitizer report, or filesystem reproduction
for this debit. The number of affected users is unknown. [Series cover
letter](https://lore.kernel.org/linux-
btrfs/20260914085248.347198-1-johannes.thumshirn@wdc.com/) |
| 4.4 Series | This was patch 4/4. The preceding patches cover active-
zone counting, extent-buffer lifetime, and requeue after reset failure.
Patch 3 explains the extra surrounding code in the supplied diff. The
local build verified that patch 4 works without it. [Series and review
thread](https://lore-kernel.gnuweeb.org/linux-
btrfs/20261002073715.2191177-4-johannes.thumshirn@wdc.com/) |
| 4.5 Stable discussion | The direct stable-archive web lookup failed.
Corrected, date-bounded `lei` searches of the stable list by counter
name and by counter plus `underflow` returned no matching discussion
from September 1 through November 30, 2026. |

### Phase 5 — Call paths and accounting ownership

| Step | Record: |
|---|---|
| 5.1 Modified functions | Semcode was unavailable. Diff headers, `git
grep`, and function-body inspection identified exactly the two functions
listed in Phase 2. |
| 5.2 Callers | `flush_space()` is the sole direct caller of the reset
function, in `RESET_ZONES`. The four direct reservation-release callers
are `btrfs_free_tree_block()`, `btrfs_free_reserved_extent()`,
`move_existing_remap()`, and `do_remap_reloc_trans()`. The tree-block
caller takes an earlier pinning path on zoned filesystems. [Reset
caller](/home/sasha/linux-cve/fs/btrfs/space-info.c:949) · [Tree-block
release](/home/sasha/linux-cve/fs/btrfs/extent-tree.c:3621) · [Reserved-
extent release](/home/sasha/linux-cve/fs/btrfs/extent-tree.c:4932) |
| 5.3 Callees and side effects | Reset issues `blkdev_zone_mgmt(...,
REQ_OP_ZONE_RESET, ...)`, updates free space under the space-info and
block-group locks, then calls `btrfs_return_free_space()`. Reservation
release adjusts the reservation and calls
`btrfs_try_granting_tickets()`. The ticket calculation consumes
`btrfs_space_info_used()`, which includes the affected counter. [Space-
used calculation](/home/sasha/linux-cve/fs/btrfs/space-info.h:290) ·
[Ticket calculation](/home/sasha/linux-cve/fs/btrfs/space-info.c:590) |
| 5.4 Reachability | I traced the buffered-write path through
`btrfs_check_data_free_space()`, `btrfs_reserve_data_bytes()`, and
`reserve_bytes()`. An unsatisfied reservation can queue the data-reclaim
worker. Its flush sequence includes `RESET_ZONES`. A user with ordinary
file-write permission can therefore reach reclaim indirectly. Whether
any particular write reaches the debit depends on space pressure and an
eligible group. [Write entry](/home/sasha/linux-
cve/fs/btrfs/file.c:1445) · [Reservation](/home/sasha/linux-
cve/fs/btrfs/delalloc-space.c:143) · [Reclaim states](/home/sasha/linux-
cve/fs/btrfs/space-info.c:1430) |
| 5.5 Similar patterns | A Btrfs-wide search found exactly these two
direct arithmetic assignments to `bytes_zone_unusable`. Block-group
removal and read-only transitions already use the checked helper for
debits. [Removal](/home/sasha/linux-cve/fs/btrfs/block-group.c:1128) ·
[Read-only transition](/home/sasha/linux-cve/fs/btrfs/block-
group.c:1492) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe --exact-match HEAD` returned
`v7.3.6`, consistent with the Makefile. Both raw updates are present.
Crucially, zoned Btrfs creates a primary space-info and subgroups with
the **same type flags and separate balances**. Fully unusable groups go
onto a filesystem-wide list. Reset selects from that list by type flags,
while debiting the caller’s `space_info`. Matching flags therefore do
not establish that the reclaimed bytes were credited to the balance
being debited. [Subgroup creation](/home/sasha/linux-cve/fs/btrfs/space-
info.c:295) · [Credit to the owner](/home/sasha/linux-
cve/fs/btrfs/space-info.c:382) · [Unused list](/home/sasha/linux-
cve/fs/btrfs/block-group.c:1866) · [Reset selection](/home/sasha/linux-
cve/fs/btrfs/zoned.c:3141) |
| 6.2 Application | `git apply --check --verbose` accepted the standard
commit diff with line offsets only. I also checked the supplied 20-line
context. Its `zoned.c` hunk fails because the trailing requeue code is
absent. Using the ordinary commit diff requires no code adjustment. I
applied it in a temporary source tree and compiled both `block-group.o`
and `zoned.o` with `CONFIG_BTRFS_FS=y` and `CONFIG_BLK_DEV_ZONED=y`. |
| 6.3 Equivalent fix | Path-limited history searches and inspection of
both statements found no equivalent local guard. The nearby assertion
compares `reclaimed` with the **block group’s capacity**. It does not
check the **space-info balance** that is about to be debited. [Assertion
and subtraction](/home/sasha/linux-cve/fs/btrfs/zoned.c:3222) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — Btrfs filesystem space accounting.
The affected behavior is specific to zoned mode. The Btrfs Makefile
gates `zoned.o` on `CONFIG_BLK_DEV_ZONED`, and the reset function also
checks the mounted filesystem’s mode. [Build
configuration](/home/sasha/linux-cve/fs/btrfs/Makefile:39) · [Runtime
check](/home/sasha/linux-cve/fs/btrfs/zoned.c:3117) |
| 7.2 Activity | `git log -20 --no-merges HEAD -- fs/btrfs` showed
active maintenance, with local commits dated November 17–23, including a
zoned block-group fix. The age of this particular debit was established
separately by blame and ancestry. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of writable zoned Btrfs filesystems
performing space reclaim. The wrong `u64` value is directly visible
through the `bytes_zone_unusable` sysfs attribute and feeds reservation
decisions. [Sysfs attribute](/home/sasha/linux-cve/fs/btrfs/sysfs.c:903)
· [Reservation decision](/home/sasha/linux-cve/fs/btrfs/space-
info.c:1820) |
| 8.2 Trigger | The accounting debit follows a successful reset of an
eligible fully unusable group that passes the read-only check. Wrap
occurs if `reclaimed` exceeds the selected balance. Code inspection
establishes the ownership mismatch that permits this. Its frequency and
an end-to-end unprivileged reproduction are unverified. |
| 8.3 Severity | **MEDIUM for verified impact** — incorrect filesystem
space reporting and incorrect input to reservation decisions. I compiled
the checkout’s accessor and the candidate’s exact call expressions into
a focused C test. Credit, ordinary debit, exact debit, zero debit, and
excessive debit all passed. With a 4 KiB balance and an 8 KiB debit, the
old expression wrapped to `2^64 − 4096`; the accessor recorded one
warning and returned zero. The test stubbed kernel warning, trace, and
lock hooks. It did not exercise a mounted filesystem. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The patch
prevents a large false balance at a point that can immediately grant
waiting reservations. It reuses established code under the required
lock. Its limits are the warning policy and the fact that the underlying
ownership discrepancy can persist. No attributable on-disk corruption,
crash, or specific application error was verified. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a concrete local ownership mismatch, a
reachable unchecked debit, a user-visible counter, reservation
consumers, independent review, clean standard application, successful
object builds, and tested arithmetic. **Against:** the clamp provides
partial recovery, and a warning can panic a system configured for that
behavior. **Unverified:** field frequency, a user incident, and mounted-
filesystem runtime testing. |
| 9.2 Stable rules | **1. Correct and tested — PASS:** source review,
two object builds, and five focused arithmetic cases. **2. Real user-
affecting bug — PASS:** a permitted debit can wrap a reported and
consumed counter. **3. Important issue — PASS:** allocator-accounting
correctness during reclaim. **4. Small and contained — PASS:** two
substitutions. **5. No new feature or API — PASS:** existing internal
helper. **6. Applies locally — PASS:** the standard diff applied and
compiled. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exception | None applies. This qualifies as a filesystem
accounting fix under the ordinary stable criteria. |
| 9.4 Decision | Include the two-line fix in the checked-out v7.3.6
tree. The verified benefit is preventing unsigned wrap in live space
accounting. |

**YES**

 fs/btrfs/block-group.c | 2 +-
 fs/btrfs/zoned.c       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 38c69754c1d5a..d9e19fd6e70b2 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -4081,7 +4081,7 @@ void btrfs_free_reserved_bytes(struct btrfs_block_group *cache, u64 num_bytes,
 	if (bg_ro)
 		space_info->bytes_readonly += num_bytes;
 	else if (btrfs_is_zoned(cache->fs_info))
-		space_info->bytes_zone_unusable += num_bytes;
+		btrfs_space_info_update_bytes_zone_unusable(space_info, num_bytes);
 
 	space_info->bytes_reserved -= num_bytes;
 	space_info->max_extent_size = 0;
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 040e26b1d93df..5faba37d1aca2 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3304,7 +3304,7 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 		ASSERT(reclaimed == bg->zone_capacity,
 		       "reclaimed=%llu bg->zone_capacity=%llu", reclaimed, bg->zone_capacity);
 		bg->free_space_ctl->free_space += reclaimed;
-		space_info->bytes_zone_unusable -= reclaimed;
+		btrfs_space_info_update_bytes_zone_unusable(space_info, -reclaimed);
 		spin_unlock(&bg->lock);
 		btrfs_return_free_space(space_info, reclaimed);
 		spin_unlock(&space_info->lock);
-- 
2.53.0

