Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874949;
	b=VgrHyQWGfRREjSLobWG1d+TUagA3hpogqbuCdMeyHkWLDdURhFQO/Y4snDO/bjFZ8Ai5
	 WYkLgsqoV7j9AHhiPgkQ1cnH+TUq9Fb//jyAXHulWKNx6UvqMWl2rnGW3j31hL3ck5rad
	 TvDJwA5vplpQtJ06KCKjnadUVJMNmKwXwYNWeqdMaN8o6+kJJMEAhkDiJW7JuIu7Rxd0T
	 jjBFrmxpaulgGFNuKCagMH0/j8b4jF9jPhZUPaleeFdFup6IFgh8D/sqKVprzCS+Fh8Bl
	 Omr98t1Jsgil7Sn4PNEfxvHiF9rIEzaVfUrD3sjBeYMGOMUwH50Remc4mrm6TfSDgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bGtnkSBwSs9G3aNfyP8PQ4yHVHCndNx5mFPI+Pvz84o=;
	b=bJJWWWDpi85T7+kqUE2PcMRFgOHVCqrUlYe92AgZqhUGntjNuA6o+kL/MHpugZkT78fD
	 k0SXzLWkDp9mJF15hnIFkGuK3xx1K5A4eCk1KuQ+c2KDh6OUn+ESpcn3ngzrtHCqLTBXt
	 bHqt5YnWIYOmC3OjCPh0t8WNcjRttVVw3btO9fFg1sH9SeeoNLRRrvy5uTCe6+SwNLKAk
	 9fxfO7VtwqqnKMQtAE3evjwhaaCVge/LSv2UwnliNbX4Co3pUGbSILlu7JCrJYsmBHtrr
	 SVsTfSqdZpMaybsDnwTjyI6orKMvU7tFBaqyZWRpoyc8w0brR1lL8tkiSOlh+n8tXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SRURZbe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E666166480;
	Mon, 21 Dec 2026 17:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRURZbe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B32F1F000DE;
	Mon, 21 Dec 2026 17:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874949;
	bh=bGtnkSBwSs9G3aNfyP8PQ4yHVHCndNx5mFPI+Pvz84o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SRURZbe/LwvycB0Gj3tdBofm1nOpfEDIm8/7xZM6ErMrQpT9CNkCi9Xs01spbPn1w
	 uEqE/Te+ni05Pcdt31dt+RtpwWYR1EXhS7M78vgtVKMPSAfcI5aYAVB9GpeFuTg5rW
	 v5OfuWjJuh8cXns85E2+ybBLyvbm1uTG2mDnlguVag0JjG1p82Y9chGK7BEQwdLd2k
	 5TcBaU6d7ykENToEo4oc7IaRMbE7pS05C+yspXKxMyJs4AqUi3gaYXV6rNkgOHLD6g
	 6nqUs+9cL4uKBofNfkWrNC7rEX7Gd6zazxXpNK+Tob9iumazS4ax18WNVT0ss+8vAL
	 28VaLMG21SIzw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chi Zhiling <chizhiling@kylinos.cn>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sj1557.seo@samsung.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] exfat: clear the volume dirty flag only when remounting read-only
Date: Mon, 21 Dec 2026 12:04:30 -0500
Message-ID: <20261221171316.1184659-955-sashal@kernel.org>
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

From: Chi Zhiling <chizhiling@kylinos.cn>

[ Upstream commit 7d390ca06fe71b6959c8c983a9e43230220029e4 ]

exfat_reconfigure() does not hold s_lock while calling
sync_filesystem(). Therefore, the filesystem can become dirty again
between the sync and clearing the volume dirty flag, leaving a dirty
filesystem with a clean volume flag.

Holding s_lock across sync_filesystem() is not an option because it can
lead to a deadlock: writeback takes s_lock in exfat_write_inode().
Instead, clear the volume dirty flag only when remounting the filesystem
read-only, where no writer can modify the filesystem after the sync.

For a normal read-only remount, reconfigure_super() calls
sb_prepare_remount_readonly() before ->reconfigure(), which returns
-EBUSY if any writer is still active. Afterwards
sb_start_ro_state_change() sets sb->s_readonly_remount, so
mnt_get_write_access() fails with -EROFS and no new writer can start
until the reconfiguration finishes. Therefore no writer can race with
the sync and the clearing.

Forced remounts are different: with SB_FORCE, reconfigure_super() skips
sb_prepare_remount_readonly(), so the writers active at that moment are
not blocked and can still dirty the filesystem after the sync. Do not
clear the volume dirty flag in this case.

Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. The patch applies cleanly, needs
nothing else, and fixes a real (if narrow) race that can leave an exFAT
volume inconsistent on disk while its dirty flag says it is clean.

## Phase 1: Commit message

- **Step 1.1, subject.** Record: `exfat:` subsystem, verb "clear … only
  when", meaning a narrowing condition. The intent is to stop clearing
  the on-disk VolumeDirty flag in cases where writers can still change
  the filesystem.
- **Step 1.2, tags.** Record: Signed-off-by Chi Zhiling (author) and
  Namjae Jeon (exfat maintainer, who applied it). There are no Fixes:,
  Reported-by:, Tested-by: or Link: tags.
- **Step 1.3, body.** Record: `exfat_reconfigure()` calls
  `sync_filesystem()` without holding `s_lock` and then clears the
  volume dirty flag. A writer running concurrently can dirty the
  filesystem between the sync and the clear, so a dirty filesystem ends
  up with a clean flag. Holding `s_lock` across the sync would deadlock,
  because `exfat_write_inode()` takes `s_lock`. The fix clears the flag
  only on a non-forced RW→RO remount, which is the one case where the
  VFS guarantees no writers.
- **Step 1.4, hidden fix?** Record: not hidden. It openly fixes a race
  that defeats crash-consistency detection.

## Phase 2: Diff

- **Step 2.1, inventory.** Record: one file (`fs/exfat/super.c`), one
  function (`exfat_reconfigure()`), +7/−3 lines.
- **Step 2.2, flow.** Record:
  - Before: every remount cleared the flag (RW→RW, RO→RO, RO→RW, forced
    RO).
  - After: only a remount where `(sb_flags & (SB_FORCE|SB_RDONLY)) ==
    SB_RDONLY && !sb_rdonly(sb)` clears it, i.e. a normal RW→RO
    transition.
- **Step 2.3, bug category.** Record: a race condition and logic error
  around the on-disk VolumeDirty flag. After a crash, the inconsistency
  is not detected, so neither fsck.exfat nor Windows chkdsk gets
  triggered.
- **Step 2.4, quality.** Record: obviously correct. It only removes a
  clear in unsafe cases, so the flag stays set longer, which is the
  conservative direction. It adds no locking and no new paths. One edge
  case: if the RO remount later fails with `-EINVAL`, the flag has
  already been cleared. The old code had the same behaviour, and since
  writers are blocked during this window, the next write re-sets the
  flag.

## Phase 3: Git history

- **Step 3.1, blame.** Record: the clear-in-reconfigure came from
  46a557694b464, "exfat: do not clear volume dirty flag during sync"
  (v6.16-rc1). That commit moved the clear from `->sync_fs` to
  `put_super` and reconfigure so the flag would only be cleared when no
  writer could race. The reconfigure placement left this race behind.
  `s_lock` wrapping was added by e6fd5d3a43170 (v6.18). Both are in
  7.3.6.
- **Step 3.2, Fixes: tag.** Record: none. The effective origin is
  46a557694b464, which is present here, and its backport (c53dc6f8e6ae8)
  exists on an older stable branch.
- **Step 3.3, related commits.** Record: the upstream commit is
  7d390ca06fe71 (merged for v7.4). The later commit d090f9f99a737
  (percent_in_use) is a separate feature and not required. This is a
  standalone single patch with no follow-up fixes referencing it.
- **Step 3.4, author.** Record: Chi Zhiling is a regular contributor.
  The patch went in via maintainer Namjae Jeon.
- **Step 3.5, dependencies.** Record: none. All the symbols it uses
  (`SB_FORCE`, `sb_rdonly`, `sbi->s_lock`) exist in this tree.

## Phase 4: Mailing list

- **Step 4.1, discussion.** Record: `b4 dig -a` found two versions. In
  v1 (2026-09-03) the maintainer asked for an added `!sb_rdonly(sb)`
  check to skip RO→RO. v2 (2026-09-04) added it, and the maintainer
  replied "Applied it to #dev." There were no NAKs and no stable
  nomination.
- **Step 4.2, reviewers.** Record: the exfat maintainers (Namjae Jeon,
  Sungjong Seo) and Yuezhang Mo (author of the predecessor) were all on
  Cc.
- **Steps 4.3–4.5.** Record: there is no bug report (the race was found
  by code analysis), the patch is single, not part of a series, and I
  found no stable-specific discussion.

## Phase 5: Code semantics

- **Step 5.1, functions modified.** Record: `exfat_reconfigure()` only.
- **Step 5.2, callers.** Record: `exfat_reconfigure()` is
  `->reconfigure`, called from `reconfigure_super()` on `mount -o
  remount`, fsconfig reconfigure, and emergency remount (sysrq-u,
  `SB_RDONLY|SB_FORCE`).
- **Step 5.3, callees.** Record: `sync_filesystem()` and
  `exfat_clear_volume_dirty()`, which calls `exfat_set_vol_flags()` and
  does a FUA write of the boot sector.
- **Step 5.4, reachability.** Record: I checked the claims in the commit
  message against `fs/super.c:1080-1094` in this tree. A non-forced
  remount_ro calls `sb_prepare_remount_readonly()`. A forced one only
  calls `sb_start_ro_state_change()`, so writers already in progress
  keep running. `exfat_write_inode()` takes `s_lock` (inode.c:120),
  which confirms the deadlock argument.
- **Step 5.5, similar patterns.** Record: before the fix, both RW→RW
  remounts racing with writes and emergency remounts could produce
  "dirty FS, clean flag". The emergency case is exactly the sysrq-u-
  then-reboot scenario where the flag matters most.

## Phase 6: This tree

- **Step 6.1, code present?** Record: the tree is v7.3.6, and the buggy
  code is at `fs/exfat/super.c:777-780`. It has been there since v6.16.
- **Step 6.2, apply.** Record: the file's blob in HEAD is
  `a9ea36ba26938`, identical to the patch's pre-image index. `git apply
  --check` passes cleanly.
- **Step 6.3, existing fixes.** Record: no other fix for this race is in
  the tree.

## Phase 7: Subsystem

- **Step 7.1, criticality.** Record: `fs/exfat` is IMPORTANT. It is the
  default filesystem on SDXC cards and USB sticks, and is shared with
  Windows and macOS.
- **Step 7.2, activity.** Record: active development, with a steady flow
  of exfat fixes in v7.4.

## Phase 8: Impact and risk

- **Step 8.1, affected users.** Record: exfat users who remount, either
  RW→RW option changes or emergency remount.
- **Step 8.2, trigger.** Record: a remount concurrent with metadata
  writes, followed by power loss or crash before the flag is set again.
  Emergency remount followed by reboot hits it more directly. The
  trigger is timing-dependent and needs root for the remount.
- **Step 8.3, severity.** Record: MEDIUM. Nothing crashes, but an
  inconsistent volume (for example a FAT chain that doesn't match the
  file size, the case 46a557694b464 describes) is marked clean. Repair
  is then skipped, and continued use can turn it into real data
  corruption.
- **Step 8.4, risk-benefit.** Record: very low risk. Seven lines, and
  the only change is that the dirty flag stays set in more cases;
  regular RW→RO remount and unmount still clear it. The benefit is
  moderate: it restores the crash-consistency guarantee the earlier,
  already-backported fix was meant to provide.

## Phase 9: Synthesis

- **Step 9.1, evidence.**
  - For: a real race confirmed against VFS code in this tree; the patch
    completes the logic of 46a557694b464, which is in this tree and was
    backported to an older stable branch; it is tiny, maintainer-
    applied, and reviewed over two versions; it applies cleanly with no
    dependencies.
  - Against: there is no user report, the impact is integrity-detection
    rather than a direct crash, and the trigger needs a remount at the
    wrong moment.
  - Unresolved: no runtime testing evidence was posted.
- **Step 9.2, stable rules.**
  1. Obviously correct: PASS.
  2. Real bug: PASS (race verified in code).
  3. Important: PASS, marginally (it hides on-disk inconsistency after a
     crash).
  4. Small: PASS (+7/−3).
  5. No new features or APIs: PASS.
  6. Applies here: PASS (clean).
- **Step 9.3, exceptions.** Record: none apply.
- **Step 9.4, decision.** YES. It is a low-risk, correct-by-construction
  fix to filesystem integrity signalling in a commonly used removable-
  media filesystem.

## Verification

- [Phase 1] Read the full upstream commit 7d390ca06fe71 on
  origin/master; the tags are only two SoBs.
- [Phase 2] Read the diff: one hunk in `exfat_reconfigure()`, +7/−3.
- [Phase 3] `git blame`: lines 777-780 come from 46a557694b464 (in
  v6.16-rc1 per `git describe --contains`) and e6fd5d3a43170 (lock
  wrapping).
- [Phase 3] `git show 46a557694b464`: confirmed it introduced the clear
  in reconfigure and the clear in `put_super`.
- [Phase 3] `git log HEAD..origin/master -- fs/exfat/`: no follow-up fix
  references 7d390ca06fe71.
- [Phase 3] Found c53dc6f8e6ae8 ("exfat: do not clear volume dirty flag
  during sync") on an older stable branch, so the predecessor was
  backported.
- [Phase 4] `b4 dig -a`: v1 20260903092623.301981-1 and v2
  20260904032641.435958-1. Fetched both threads with `lei q`: the
  maintainer asked for the `!sb_rdonly` check, v2 added it, and the
  maintainer applied v2. No NAKs.
- [Phase 5] `fs/super.c:1036-1140` (this tree): SB_FORCE skips
  `sb_prepare_remount_readonly()`; emergency remount passes
  `SB_RDONLY|SB_FORCE`.
- [Phase 5] `fs/exfat/inode.c:113-125`: `exfat_write_inode()` takes
  `s_lock`, confirming the deadlock argument.
- [Phase 5] `exfat_set_vol_flags()` (super.c:72-100): writes the boot
  sector with FUA unless the sb is read-only, and subsequent writes call
  `exfat_set_volume_dirty()` again.
- [Phase 6] `git describe HEAD` gives v7.3.6. The HEAD blob is
  a9ea36ba26938, matching the patch's pre-image, and `git apply --check`
  succeeds.
- UNVERIFIED: no runtime reproduction of the race was found or
  performed.

**YES**

 fs/exfat/super.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index a9ea36ba26938..84f599b37a45f 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -775,9 +775,13 @@ static int exfat_reconfigure(struct fs_context *fc)
 	fc->sb_flags |= SB_NODIRATIME;
 
 	sync_filesystem(sb);
-	mutex_lock(&sbi->s_lock);
-	exfat_clear_volume_dirty(sb);
-	mutex_unlock(&sbi->s_lock);
+
+	if ((fc->sb_flags & (SB_FORCE | SB_RDONLY)) == SB_RDONLY &&
+	    !sb_rdonly(sb)) {
+		mutex_lock(&sbi->s_lock);
+		exfat_clear_volume_dirty(sb);
+		mutex_unlock(&sbi->s_lock);
+	}
 
 	if (new_opts->allow_utime == (unsigned short)-1)
 		new_opts->allow_utime = ~new_opts->fs_dmask & 0022;
-- 
2.53.0

