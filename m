Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874392;
	b=jghAHfm6UpE2jqrpFmyMUCIev1v++dd4GlKTcsQHVCFHifLw77T1EYq8eHc4z7L9qqSO
	 hILSbIaAfOwYw1XNVbZM0WB20x8r8Or/MPxoBBXIWqxwLd0al3ULkHRumujoS/pt/8qdE
	 hwxk0SlBG+YIINR9KsDzNZxm4i8WALJU5+/8/i1YD9gUJ6r57lwb4lJwhuNLoHXG2wplw
	 w9Ih4e9uAb5QSWduYCoTkEpF4txAJ1cdk9bRPszVL7ze5N6OPk8ZaJhFg7Bud+hOyOf8K
	 xniNQPx+zZU8zr9SjUPoTuyRkerXcJ5sYPl3gcr2WGfET9PohNsbq939cQAttGjwBbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CFUj5MSBAKm4EhgbwIEuJLxoYEgEpHKjA6gS9anDdNU=;
	b=nIX2zTurSEZIadNSsW0J2p/TJFyxmke/cCU4VYSzNOvEdT414/haf0W7kpsoK3cbLWcd
	 rvDyocord0lFtg0QD8LZhgR4A07LMV+P+uget8h7eQgPbFsSY1c79YfzkkJFI63TYcQbN
	 CHFwa/QeRMpnf4rSlOgGEm4etNA/PDC7MXAsIDf8r7LV+P/i7AQbWQQL9stc92hoprjL0
	 XVhFXUpS2tFizo8/ZKfe/xZuI4Fk+Tf53updIYkpqSODCz/d01nYFGqJjLgboxVps/V+e
	 tf+o26RHO8OdoxDmudTKzZ/E5HQecOqZbt7adQsmLsq6hEScdcE1rHhTrhcH6qpAaFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWesxDtw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FB86112167;
	Mon, 21 Dec 2026 17:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWesxDtw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C531F000DA;
	Mon, 21 Dec 2026 17:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874392;
	bh=CFUj5MSBAKm4EhgbwIEuJLxoYEgEpHKjA6gS9anDdNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aWesxDtwNUDA3/DonJN9pL8XdUAUEDx9PZNFxjciOedjlKQ/YZh6AUAKCJpDyk0mf
	 XxiufAT7bsjm46L8CU50Eb6fvDutu1aU9pbf574PulSvYrOHz6hzi+H8corBgH5pak
	 UXVCqrkejMzn4/UVRviGsoWjy2+GkkqndjpdaPVVbXiFu5ZHPQOqW5LcuUCVIlNvpO
	 +ngYkn541BWs7scbIKz6srBH8BNqQgT+86Biy6BqsXcWDOabemoXMZ0HyMPTTQzDnp
	 8ZE3xnQNIMAdHMljl2IUxlZvOkYePoIhMKfO48X0AlzF99975XHRDHsL+hoROrU7nI
	 pf9p9igpUZB5w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] drm/amdkfd: Skip pairwise CU mask check for GFX12.1
Date: Mon, 21 Dec 2026 11:59:12 -0500
Message-ID: <20261221171316.1184659-637-sashal@kernel.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 155d09cc41dc13c9318cde90309d2e5daa9c1feb ]

GFX12.1 doesn't follow the pair-wise CU mask requirement as
is the case for GFX 10,GFX 11 and GFX 12.
Currently, the ioctl call is returning error because of this
incorrect condition of checking for a pair of CUs to be enabled
in the CU mask.
Fix the issue by removing this check for GFX 12.1.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. GFX 12.1 KFD support and its CU-mask
mapper are already here, but `AMDKFD_IOC_SET_CU_MASK` still rejects
valid masks. This one-line version check should be backported.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdkfd] [Skip] [pairwise CU-mask check for
GFX 12.1]. The verb is “skip”: drop a validation that does not apply to
this ASIC.

**Step 1.2:** Tags present:
- Signed-off-by: Mukul Joshi <mukul.joshi@amd.com> (author)
- Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)

No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
Fixes: and Cc: stable is expected for this review and is not a negative
signal. No syzbot report.

**Step 1.3:** Record: GFX 12.1 does not require user CU masks to enable
CUs in adjacent pairs, unlike GFX 10, 11, and 12. `pqm_update_mqd()`
still applies that check, so the set-CU-mask ioctl returns an error.
Root cause is an incorrect version condition, not a hardware failure. No
stack trace and no version range in the message.

**Step 1.4:** Record: This is an explicit bug fix, not a cleanup in
disguise. It removes a check that rejects valid userspace input on
hardware this driver already supports.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c`. Function
`pqm_update_mqd()`. About +2/−1. Single-file surgical change.

**Step 2.2:** Record: Before, any GC version `>= 10.0.0` with a user CU
mask walks the mask two bits at a time and returns `-EINVAL` unless each
pair is `0x0` or `0x3`. After, that walk runs only for `10.0.0 <=
version < 12.1.0`. GFX 10, 11, and 12.0 are unchanged. GFX 12.1 and
anything newer skip the walk and continue into `update_queue()`. This is
the normal ioctl path, not an error-path cleanup.

**Step 2.3:** Record: Logic/correctness fix, hardware-specific. The user
bitmask on GFX 12.1 is one bit per logical CU. Adjacent bits are
different XCCs, not a WGP pair. The 2022 WGP check treats them as pairs
and rejects a legal mask before `mqd_symmetrically_map_cu_mask_v12_1()`
can program it. That mapper still expands each accepted user bit to a
hardware pair (`en_mask = 0x3`); this patch only stops rejecting the
user format that mapper expects.

**Step 2.4:** Record: Obviously correct for this tree. GFX 10/11/12.0
behavior is unchanged. The comment above the check still says every WGP
ASIC must be pairwise; that comment is now slightly broad, and it does
not change behavior. Regression risk is limited to GC versions `>=
12.1.0`. In this tree the only such KFD device is GC 12.1.0
(`kfd_device.c` default probe returns NULL for any other GC version).

## Phase 3: Git history

**Step 3.1:** Record: `git blame` attributes the pairwise test to
`cff35798fad565` (“drm/amdkfd: fix cu mask for asics with wgps”,
Jonathan Kim, 2022-06-30). That commit is an ancestor of HEAD. It
correctly forced pairwise masks for GFX 10+ because KFD cannot tell CU
mode from WGP mode. The condition has no upper bound, so it started
applying to GFX 12.1 when that IP was added.

**Step 3.2:** Record: No Fixes: tag. The behavior this patch corrects is
the interaction of `cff35798fad565` with GFX 12.1 CU masking added later
by `a0806e7fe7aa6` (2026-01-05, “drm/amdkfd: Implement CU Masking for
GFX 12.1”), also an ancestor of HEAD. That commit installed a GFX 12.1
mapper that consumes user bits one at a time, and left the ioctl gate
unchanged.

**Step 3.3:** Record: Recent history of this file is unrelated
queue/CRIU work. `git log --grep=pairwise --
drivers/gpu/drm/amd/amdkfd/` shows only `cff35798fad565`. No earlier fix
for the GFX 12.1 case. The submitted mail was marked 01/13 inside a
larger amd-gfx bundle, but this diff does not depend on the other
subjects in that bundle (UALink, NPA, and similar 7.4 features).

**Step 3.4:** Record: Mukul Joshi is the author of the GFX 12.1 KFD
enablement in this tree, including `1fca2832e02e7` (KFD support),
`01bbc4a4b9478` (MQD manager), and `a0806e7fe7aa6` (CU masking). Alex
Deucher signed the patch off.

**Step 3.5:** Record: No prerequisite commit beyond code already in this
tree (`KFD_GC_VERSION`, `IP_VERSION`, `pqm_update_mqd`, and the v12.1
mapper). Standalone.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` cannot be run. lore.kernel.org returned an Anubis challenge
(403). The submission text was recovered from the amd-gfx archive
mirror: Alex Deucher sent Mukul Joshi’s patch on 2026-08-21, already
carrying Harish Kasiviswanathan’s Reviewed-by. The body and diff match
the candidate. It was later listed in the September 2026 `drm-next-7.4`
pull. No NAK or revision request appeared in the retrieved submission.
No Cc: stable in that text.

**Step 4.2:** Record: Recipients from `b4 dig -w` are unverified (no
local SHA, lore blocked). The patch reached mainline through Alex
Deucher, the amdgpu maintainer, with an AMD reviewer already on it.

**Step 4.3:** Record: No bugzilla, syzbot, or Link: tag. The only
failure description is the author’s: the ioctl returns an error.
Severity from a public tracker is unverified.

**Step 4.4:** Record: The 01/13 label is a bundle of separate amd-gfx
patches. This hunk does not need them. The 7.4 pull also contains large
new features from the same author; those are not part of this commit.

**Step 4.5:** Record: Stable-list search could not be completed (lore
blocked). No stable discussion was visible in the retrieved amd-gfx
text. Unverified whether anyone later asked for or rejected a stable
backport.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Only `pqm_update_mqd()` is modified.

**Step 5.2:** Callers, from `git grep`:
- `kfd_ioctl_set_cu_mask()` in `kfd_chardev.c`, the
  `AMDKFD_IOC_SET_CU_MASK` handler (`kfd_ioctl.h`). This is the path
  that passes `minfo.cu_mask.ptr`.
- `set_perfcount()` in `kfd_device_queue_manager.c`. It passes a zeroed
  `minfo` with only a perfcount flag, so `cu_mask.ptr` is NULL and the
  pairwise check is not taken.

**Step 5.3:** Record: On success, `pqm_update_mqd()` calls
`dqm->ops.update_queue()`, which reaches the v12.1 MQD update and
`mqd_symmetrically_map_cu_mask_v12_1()`. That function tests one user
bit (`1U << (i % 32)`) and, if set, writes a hardware pair into the SE
mask.

**Step 5.4:** Record: Userspace `ioctl(AMDKFD_IOC_SET_CU_MASK)` →
`kfd_ioctl` → `kfd_ioctl_set_cu_mask` → `pqm_update_mqd`. `kfd_open()`
allows any 64-bit process that can open `/dev/kfd`; it does not require
`CAP_SYS_ADMIN`. A mask with only bit 0 set yields `cu_pair == 0x1`,
which is neither 0 nor `0x3`, so the ioctl returns `-EINVAL` and never
programs the queue. A full mask of all ones still passes, so queues that
do not use partial CU masks keep working.

**Step 5.5:** Record: The pairwise test exists only in
`pqm_update_mqd()`. The generic mapper in `kfd_mqd_manager.c` still uses
`en_mask = 0x3` for GC `>= 10.0.0`. GFX 12.1 does not use that mapper;
it has its own. No sibling copy of the ioctl check needs the same edit.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy condition is
present at `kfd_process_queue_manager.c` lines 666–678:
`KFD_GC_VERSION(...) >= IP_VERSION(10, 0, 0)` with no upper bound. KFD
initializes GC 12.1.0 (`kfd_device.c`, `gfx_target_version = 120500`,
`gfx_v12_1_kfd2kgd`). The v12.1 CU-mask implementation from
`a0806e7fe7aa6` is in this tree. The string “Skip pairwise CU mask
check” is not in the tree; the fix is not applied.

**Step 6.2:** Record: The three-line context matches this file. The lore
hunk was against line 663; here the same statement is at line 668.
Expected to apply cleanly with a small line offset. No conflicting local
change to this condition.

**Step 6.3:** Record: `git log --grep=pairwise` and `--grep="CU mask"`
on `drivers/gpu/drm/amd/amdkfd/` show no other fix for this ioctl
failure. GFX 9.4.3 CU-mask commits are a different bug.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM amdgpu/amdkfd, the compute userspace interface
for AMD GPUs. Criticality: IMPORTANT for users of that GPU, peripheral
relative to the whole kernel. Only GFX 12.1 is affected.

**Step 7.2:** Record: The file and the GFX 12.1 KFD paths are actively
developed (CU masking landed 2026-01-05; later 7.3 commits touch the
same MQD manager). The bug is in code this stable series already ships,
not in a subsystem added after the branch.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and ASIC-specific. Users of a GFX
12.1 GPU who issue `AMDKFD_IOC_SET_CU_MASK` with a non-pairwise mask.
Other ASICs and workloads that never set a partial CU mask are
unaffected.

**Step 8.2:** Record: Trigger is a normal ROCm/KFD ioctl, not a race and
not an error path. Any process that can open `/dev/kfd` can issue it. On
this ASIC, adjacent user bits are different XCCs, so the masks the v12.1
mapper was written for fail the old check. How often ROCm sends a
partial mask is not quantified beyond the author’s statement that the
ioctl is returning an error.

**Step 8.3:** Record: Failure mode is `-EINVAL` from an existing ioctl,
so CU masking does not work. Not an oops, hang, memory corruption, or
privilege boundary change. Severity: MEDIUM as a functional break of a
supported userspace API on hardware this tree already enables. The
hardware WGP pairing itself stays inside
`mqd_symmetrically_map_cu_mask_v12_1()`.

**Step 8.4:** Record: Benefit is high for GFX 12.1 compute users: the
CU-mask feature added in this series actually accepts the masks its own
mapper implements. Risk is very low: one extra comparison, no new API,
no change for GC `< 12.1.0`, and no other KFD GC version in this tree
sits above that line. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:**

For backporting:
- Real, userspace-visible bug: `AMDKFD_IOC_SET_CU_MASK` returns
  `-EINVAL` for masks GFX 12.1 is designed to accept.
- The matching implementation (`mqd_symmetrically_map_cu_mask_v12_1`) is
  already in 7.3.6 and consumes one user bit at a time.
- Two-line condition, behavior of GFX 10/11/12.0 preserved.
- Reviewed by an AMD KFD developer and applied by the amdgpu maintainer
  in the 7.4 cycle.
- Applies to this file with only a line-number offset.

Against:
- Not a crash, leak, UAF, deadlock, or data corruption.
- Only GFX 12.1 users who set a non-pairwise CU mask hit it.
- The upper bound also skips any future GC `>= 12.1.0`. This tree has no
  such KFD device.
- The comment above the check is not updated.
- No public bug tracker or stable nomination was verified.

Unresolved: full lore reply thread and any later stable-list discussion
(lore blocked; commit SHA not in this tree). Neither is needed to see
that the check and the v12.1 mapper disagree.

**Step 9.2:**
1. Obviously correct and tested? PASS. The condition matches the v12.1
   mapper already in this tree. Maintainer sign-off. No separate Tested-
   by tag.
2. Fixes a real bug that affects users? PASS. The ioctl fails on
   supported hardware.
3. Important issue? PASS at MEDIUM. It breaks a shipped userspace API on
   an ASIC this stable tree supports. It is not a panic, but leaving the
   GFX 12.1 CU-mask path gated by the wrong rule makes that feature fail
   for its normal masks.
4. Small and contained? PASS. One comparison in one function.
5. No new features or APIs? PASS. Same ioctl, same structure. It stops
   rejecting input the in-tree mapper already handles.
6. Can apply to the local tree? PASS. The exact predicate is in
   `pqm_update_mqd()`; prerequisites `cff35798fad565` and
   `a0806e7fe7aa6` are ancestors of HEAD.

**Step 9.3:** Record: Not a device-ID, DT, build, or documentation
patch. It is a hardware-specific correctness fix of the same kind as a
quirk: the generic GFX 10+ rule is wrong for GFX 12.1, which this tree
already supports.

**Step 9.4:** Backport it to this 7.3.6 tree. The CU-mask ioctl is wrong
for the only GFX 12.1 device KFD supports here, the fix is tiny, and it
does not change older ASICs.

## Verification

- [Phase 1] Parsed the supplied message: author Mukul Joshi, Reviewed-by
  Harish Kasiviswanathan, SOB Alex Deucher. No Fixes:, Reported-by:,
  Link:, or Cc: stable.
- [Phase 2] Diff is the `pqm_update_mqd()` predicate: add
  `KFD_GC_VERSION(...) < IP_VERSION(12, 1, 0)`.
- [Phase 2] Read `mqd_symmetrically_map_cu_mask_v12_1()`: user bit test
  is `1U << (i % 32)`; hardware write is still `en_mask = 0x3`.
- [Phase 2] Read generic `mqd_symmetrically_map_cu_mask()`:
  `wgp_mode_req` and `en_mask = 0x3` for GC `>= 10.0.0`.
- [Phase 3] `git blame -L 650,690`: pairwise loop from `cff35798fad565`
  (2022-06-30). `git merge-base --is-ancestor` confirms it is in HEAD.
- [Phase 3] `git show a0806e7fe7aa6`: GFX 12.1 CU masking, 2026-01-05,
  ancestor of HEAD. `git log --grep=pairwise` on amdkfd shows no other
  fix.
- [Phase 3] `git log --author='Mukul Joshi' --
  drivers/gpu/drm/amd/amdkfd/` lists the GFX 12.1 enablement commits,
  including CU masking.
- [Phase 4] `b4` is installed. `b4 dig -c` was not run: the commit is
  not in this tree and no SHA was provided.
- [Phase 4] Web search found the 2026-08-21 amd-gfx submission and the
  September 2026 `drm-next-7.4` pull listing this subject. Diff text
  matches. No NAK in that excerpt.
- [Phase 4] lore.kernel.org and lore stable search failed the Anubis
  challenge. Stable-list history is UNVERIFIED.
- [Phase 5] `git grep pqm_update_mqd`: callers are
  `kfd_ioctl_set_cu_mask` and `set_perfcount`. Perfcount passes a zeroed
  `minfo` with no CU mask.
- [Phase 5] `AMDKFD_IOC_SET_CU_MASK` is in
  `include/uapi/linux/kfd_ioctl.h` and the ioctl table. `kfd_open()`
  rejects only 32-bit processes, not unprivileged 64-bit openers.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile `7.3.6`. Lines
  666–678 still have the unbounded `>= IP_VERSION(10, 0, 0)` check.
- [Phase 6] `kfd_device.c` KFD GC versions top out at `IP_VERSION(12, 1,
  0)`. Unknown GC versions are not registered.
- [Phase 6] No commit in this file’s history replaces this check.
- [Phase 8] Failure mode verified in code: `cu_pair && cu_pair != 0x3`
  returns `-EINVAL`. Not a crash path.
- UNVERIFIED: full review replies on lore, any later stable nomination,
  and how often production ROCm sends a partial mask. The code
  disagreement does not depend on those.

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 9316a5fceefd7..e4cc31826b008 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -665,7 +665,8 @@ int pqm_update_mqd(struct process_queue_manager *pqm,
 
 	/* ASICs that have WGPs must enforce pairwise enabled mask checks. */
 	if (minfo && minfo->cu_mask.ptr &&
-			KFD_GC_VERSION(pqn->q->device) >= IP_VERSION(10, 0, 0)) {
+			KFD_GC_VERSION(pqn->q->device) >= IP_VERSION(10, 0, 0) &&
+			KFD_GC_VERSION(pqn->q->device) < IP_VERSION(12, 1, 0)) {
 		int i;
 
 		for (i = 0; i < minfo->cu_mask.count; i += 2) {
-- 
2.53.0

