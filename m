Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874234;
	b=Kjid5SrEcd+n9bmz9PmfgptjeQi6OdZMSS/Kf4cAwojquO279g7Qf7YzFIIYr5dAhxtT
	 g+WBpA8i7CpvSGlBBqKgQAailz0fLyUy1PnW6KdLHco5ZTPk5A+zqxfUEel3+lF0AqUna
	 dtRGBf7MXVXpMqffn87xptRo2t7q3HExJMb6jbn76NS1G7MlbIgqWpC6R4YwskSkGAhwq
	 lRxp2T0lErM3imwms8iShSqBs31BrNKAggmGa9rjOTOmircGctUhi9LLFhrvWdlP7ldhK
	 bmkyZM8PcKA+0egn8Uogg5J7xZb1mUsK2oDX3B+LRtfRDf2cP/WAnHNkgm+RInHvuuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=q0O6xwwKig/wnTDRMMzAPjDAFn7Iglv/SBjG0kM/YlQ=;
	b=liYLH+hZ/v6R4htjJI49JKPlF+5uCpP8L7QNv2wHqkXjFDZvNm44R2R8iJ635h8bwUCr
	 0g1QvSH41EmckEb4TH1LO0f+wAJpf58alWrPsRQpyEChEKf9SUQBeU57b0XmRd7aUyV9o
	 UeUn9Had7Lp2QCAhlnnaIsv2NO8vS2CLFtyEwQFtr+y0YJCXJn4thH8VYmtTA/Mkg0+r5
	 QSNXetF2BXLkWmcv2Wi/4J5utpOKqZLEEo95As2rSIvjcNn8NTmWKJuwuXqBg6qNikjLM
	 /0+73HJ58M2CXv+vnPqnLIEEX4Ru3AYBO1tIK0OxxxQRuKgT5KhuWgfbqWBefIZe10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeV0fMCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D3B609731B;
	Mon, 21 Dec 2026 17:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeV0fMCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFD51F000D9;
	Mon, 21 Dec 2026 17:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874233;
	bh=q0O6xwwKig/wnTDRMMzAPjDAFn7Iglv/SBjG0kM/YlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AeV0fMCSOIVRJRu+Rr4Y6c9lQEXXUeqZ0qbUjPVF5EDu50UQqJyujaiejJWhwL1zP
	 TroPKZQxuhiQtolHKgcwqZvSHy6tJGnxoqR+Sbq1qkAdCeM7sGTHBkSzRvAtbZlwNT
	 Qi5SWMXDmcDhlpqlhqFUP/mLp/eD9D4waneD6WOqHkU0qRIbDNfgQDeyqSJ1nUDlhf
	 yo1cXIDLle29fBleZUQPjvlzDBL0ivQG4pNR+lgFZzISIojILe6u5OiTXE/eYBJ/g7
	 jKT/y1045ayMKgncHFIyZl+PS89N+08o+oWjby/jFp0bUWFhsMw3yuYiECGMVQr30I
	 b2MK4aH92HVww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: qgroup: do not leak -ENOENT from btrfs_remove_qgroup()
Date: Mon, 21 Dec 2026 11:57:48 -0500
Message-ID: <20261221171316.1184659-553-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 727bb633fea9a3b37061b837c85647218dc28485 ]

If btrfs_remove_qgroup() is called on a qgroup that only exists in the
rb-tree, then del_qgroup_item() will return -ENOENT, and we tolerate
that -ENOENT.

However if the to-be-deleted qgroup has no parent qgroups, the @ret will
not be updated, and will leak to user space.

It will make the ioctl() caller incorrectly assume the operation failed.

Fix it by resetting @ret to 0 after a successful or tolerated
del_qgroup_item() call, so the -ENOENT from del_qgroup_item() won't be
leaked.

Assisted-by: LLM (exposing this pre-existing problem)
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6, though the user-visible impact is
low. It's a one-line fix to a real wrong return code. Patch 1 of the
same 3-patch series is already in this tree, and this one applies
cleanly on top of it.

## Phase 1: Commit message forensics
- **1.1 Subject.** Subsystem `btrfs: qgroup:`; verb "do not leak". It
  stops a tolerated `-ENOENT` from being returned by
  `btrfs_remove_qgroup()`. Record: [btrfs qgroup] [do not leak] [stop
  returning a stale -ENOENT when the qgroup was in fact removed]
- **1.2 Tags.** Reviewed-by: Filipe Manana (btrfs core developer); SoB
  Qu Wenruo (qgroup author) and David Sterba (btrfs maintainer);
  `Assisted-by: LLM (exposing this pre-existing problem)`. There is no
  Fixes:, Reported-by:, Link: or Cc: stable. Record: maintainer-path
  review, no external reporter.
- **1.3 Body.** If the qgroup exists only in the in-memory rb-tree,
  `del_qgroup_item()` returns -ENOENT and the code tolerates it. If the
  qgroup also has no parent qgroups, nothing overwrites `ret`. The
  removal then completes (rb entry deleted, sysfs entry removed, memory
  freed) but returns -ENOENT to the ioctl caller, which wrongly
  concludes the operation failed. Record: wrong errno to userspace on a
  successful removal.
- **1.4 Hidden fix?** No. It openly says it fixes a wrong return value.

## Phase 2: Diff analysis
- **2.1** One file, one line added (`ret = 0;`), in
  `btrfs_remove_qgroup()`. Surgical.
- **2.2** Before: when `del_qgroup_item()` returned -ENOENT and
  `qgroup->groups` was empty, `ret` stayed -ENOENT through
  `del_qgroup_rb()` and `kfree()` and was returned. After: `ret` is
  reset to 0 once the error has been accepted. If parent relations
  exist, the loop sets `ret` from `__del_qgroup_relation()` as before.
- **2.3** Logic/correctness bug: an error code is returned on the
  success path.
- **2.4** Obviously correct. Every path that reaches the new line has
  either `ret == 0` or a tolerated -ENOENT, and the loop re-assigns
  `ret` anyway. Regression risk is close to zero.

## Phase 3: Git history
- **3.1 Blame.** The `if (ret && ret != -ENOENT) goto out;` check comes
  from 36b96fdc6b2dc6 ("btrfs: Report error on removing qgroup if
  del_qgroup_item fails", 2017, about v4.15). The bug has been in this
  tree since then.
- **3.2** No Fixes: tag. The logical origin is 36b96fdc6b2dc6, which is
  in this tree.
- **3.3 Series.** Upstream this is 3/3 of "btrfs: small fixes related to
  qgroup deletion":
  - 1/3 dd906477cc2c3 ("do not treat ret > 0 as error when deleting a
    qgroup") is already in this tree as eda6dba2125b1.
  - 2/3 65583d4749af1 (`qgroup_mark_inconsistent()` in
    `quick_update_accounting()`) is not in this tree. It only improves
    error reporting in another function and is not a prerequisite.
- **3.4** Qu Wenruo is a long-time qgroup maintainer/contributor.
- **3.5** No dependencies. `git format-patch -1 727bb633fea9a | git
  apply --check` succeeds, with Hunk #1 at offset -11.

## Phase 4: Mailing list
- **4.1** `b4 dig` matched the v1 series
  (cover.1790831600.git.wqu@suse.com) and found only one revision. The
  cover letter says patch 1 fixed the root issue from the bug report. It
  describes this patch as fixing "a pre-existing problem exposed by that
  'ret > 0' handling": the function "will return -ENOENT meanwhile still
  deletes the in-memory qgroup".
- **4.2** Filipe Manana gave Reviewed-by on the whole series ("Looks
  good, thanks."). No objections and no NAKs.
- **4.3** No external report for patch 3 itself. Patch 1 had a user
  report (c.f.a@posteo.de).
- **4.4** The series context is covered above. Patch 3 stands alone.
- **4.5** A lei search turned up the patch only in the "[GIT PULL] Btrfs
  updates for 7.4" list. Nothing on stable@ about it, and no rejection.

## Phase 5: Code semantics
- **5.1** Function changed: `btrfs_remove_qgroup()`.
- **5.2 Callers.**
  - `btrfs_ioctl_qgroup_create()` with `sa->create == 0` (qgroup
    destroy, needs CAP_SYS_ADMIN) returns `ret` straight to userspace.
  - `btrfs_qgroup_cleanup_dropped_subvolume()` already maps -ENOENT to
    0, so this patch doesn't change its behavior.
- **5.3 Callees.** `del_qgroup_item()` returns -ENOENT if the INFO item
  is missing (before deleting anything) or if the LIMIT item is missing
  (after deleting INFO).
- **5.4 Reachability.** An rb entry without matching on-disk items can
  come from `btrfs_read_qgroup_config()`, which creates an rb entry for
  a LIMIT item that has no INFO item (marked "inconsistent qgroup
  config"). Before patch 1, a failed remove also left such stale rb
  state; patch 1 is already here. The path is reachable from the destroy
  ioctl.
- **5.5** `__del_qgroup_relation()` already resets correctly with "At
  least one deletion succeeded, return 0". This patch brings the same
  pattern to the item deletion.

## Phase 6: Local tree
- **6.1** `git describe` gives v7.3.6. The buggy code is present at
  `fs/btrfs/qgroup.c:1839-1841`.
- **6.2** Applies cleanly, offset only.
- **6.3** No other fix for this is present; the `ret = 0` reset is
  missing here.

## Phase 7: Subsystem
- **7.1** fs/btrfs qgroups: IMPORTANT, but only for users with quotas
  enabled.
- **7.2** Actively maintained; several qgroup fixes have landed
  recently.

## Phase 8: Impact and risk
- **8.1 Who is affected.** btrfs users with qgroups enabled who destroy
  a qgroup.
- **8.2 Trigger.** Destroying a qgroup that has no parents and whose on-
  disk INFO/LIMIT item is missing. That is a rare, inconsistent state.
  It needs root.
- **8.3 Failure mode.** The ioctl reports failure ("No such file or
  directory") although the qgroup was removed from memory and sysfs.
  There's no crash or corruption. Severity LOW.
- **8.4 Benefit vs risk.** Low benefit, near-zero risk (one line,
  success path only, the other caller already ignores -ENOENT). On
  balance, mildly positive. It also keeps this function in line with
  upstream next to patch 1, which is already here.

## Phase 9: Synthesis
- **For:**
  - Real bug: userspace is told a successful operation failed.
  - One line and obviously correct.
  - Reviewed by Filipe Manana and merged by the btrfs maintainer.
  - Companion of a series patch already in this tree.
  - Clean apply, no dependencies.
  - The code has been buggy since about v4.15.
- **Against:**
  - Low severity: wrong errno only.
  - Rare trigger, and the main stale-state source is already fixed here
    by patch 1.
  - No user report for this specific symptom.
- **Unresolved:** I did not confirm a reproducer on 7.3.6. The trigger
  analysis comes from reading the code.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. Reviewed, and in mainline since
   the 7.4 merge window.
2. Fixes a real bug: PASS. Wrong ioctl result.
3. Important issue: FAIL. Wrong errno, not a crash or corruption.
4. Small and contained: PASS. One line.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

No exception category applies.

**Decision:** Yes. Rule 3 is weak, but this is an obviously correct one-
liner fixing a user-visible wrong result. The fix it completes (patch 1)
is already in the tree, and taking it carries no realistic regression
risk.

## Verification
- [Phase 1] Read the upstream commit 727bb633fea9a. Tags: Reviewed-by
  Filipe Manana, SoB Qu Wenruo and David Sterba, Assisted-by LLM. No
  Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read `btrfs_remove_qgroup()` and `del_qgroup_item()` in this
  tree. Confirmed `ret` stays -ENOENT when `qgroup->groups` is empty,
  and the function still deletes the rb entry and frees the qgroup
  before returning it.
- [Phase 3] `git blame`: the tolerated -ENOENT check comes from
  36b96fdc6b2dc6 (2017). The loop's `if (ret < 0)` comes from
  eda6dba2125b1, which is upstream dd906477cc2c3 (series 1/3), present
  in v7.3.6.
- [Phase 3] `git log` upstream: the series is dd906477cc2c3,
  65583d4749af1, 727bb633fea9a. `git merge-base --is-ancestor
  65583d4749af1 HEAD` says it is not in this tree; it changes only
  `quick_update_accounting()` and is not needed.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6
  succeeds, with Hunk #1 at offset -11.
- [Phase 4] `b4 dig -a` found a single v1 series. `b4 dig -m`: cover
  letter plus Filipe's "Reviewed-by ... Looks good". No objections.
- [Phase 4] lei search by subject found the patch only in the 7.4 btrfs
  pull list. No stable@ discussion.
- [Phase 5] Callers: the ioctl in `fs/btrfs/ioctl.c` (destroy path,
  CAP_SYS_ADMIN, returns `ret`) and
  `btrfs_qgroup_cleanup_dropped_subvolume()`, which already maps
  -ENOENT/-EBUSY to 0.
- [Phase 5] `btrfs_read_qgroup_config()` creates rb entries for LIMIT-
  only items ("inconsistent qgroup config"), which gives one reachable
  trigger.
- [Phase 6] `git describe HEAD` gives v7.3.6. The bug is present and
  unfixed.
- UNVERIFIED: no runtime reproduction. The frequency of the trigger in
  the field is unknown.

**YES**

 fs/btrfs/qgroup.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 8fe2b2c93f7a4..1fedd2a6a4610 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1843,6 +1843,7 @@ int btrfs_remove_qgroup(struct btrfs_trans_handle *trans, u64 qgroupid)
 	ret = del_qgroup_item(trans, qgroupid);
 	if (ret && ret != -ENOENT)
 		goto out;
+	ret = 0;
 
 	while (!list_empty(&qgroup->groups)) {
 		list = list_first_entry(&qgroup->groups,
-- 
2.53.0

