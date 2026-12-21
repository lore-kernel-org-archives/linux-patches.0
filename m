Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875171;
	b=NAmojbtv+ffaWKnzYqVSscSq9sK2i6IazcVWYUCqPIH/2DnLwjqXM53/EsFlqaZPeNNo
	 MpfSvEFIIp3cU5+B5M3AYC3Pa+dfBTFi/VsQviPP4+rW4lj4VI4ds33kLrsQ5F8KQ2xTS
	 S+Wwdd3D/wt3FIRP7IYiHxDxnEI3hqNJYNd686Fle6XoEc26STndcarKWrOivtlwgaIiU
	 RYvHw9evkp0rVCQgQpEZrsiA2aPqlCzyBnJWCGwrSpNzx8q7emmDW+VLmOuYk8g3zHLzZ
	 Db0vTA3ePTbfLTv92mAwyU6h7Ra2PvPvRpUc2wM9XWPWTJdqosAtDY1sXQBKPJ68zZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gc5BGuA1nm57GpxaGWsk2NNiz13A53d5/u7d4E19olo=;
	b=EnCI4Xrmiyuhx8And72+p5D4glDl/NAFv7ldgEe64tXrNB5lfC3LHVTQCt5TcUz8g4gr
	 g8ldsB7aLdi08iqCVigstEbF64ldzTUj4oAubjowVDZLbjUE4EsEu7WYIQilw+UoaImKx
	 nGwiGl43V7EBrMj1b/Q2koJ8ba0PT93PtPtJLN4s7jKkEmK+FRJ9lXO2XOSm88rCm1j1p
	 f2KpCYGVyEia/p88jKMOmRSuuIj9LO/GQ9g584655RupU6dAAdCbwF8RVi9q8U/AnenYH
	 R4IdveMurZS1d7IO54BUoWberjo9nl8TtowH9qPfKdvFacuDwO0E0nHo1xheQFDOylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UokfQMZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CBE606AB15;
	Mon, 21 Dec 2026 17:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UokfQMZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C111F000D9;
	Mon, 21 Dec 2026 17:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875170;
	bh=gc5BGuA1nm57GpxaGWsk2NNiz13A53d5/u7d4E19olo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UokfQMZnGtPSplIclpk2l1eRbiNSURAbO5zejnnSZgWFBnayyScBmibOIYkR6vevQ
	 kCY/lWHgNpIaINdwhc8tCtEtzCuxY8ARgCve1o37n6oM/h0pWxX1OanZaNKVF7FmYg
	 rsPPZZstwUWJVWpLbOipvhy7lP9qKL1Wrye5DJGM1eciF/wCa1bjQSkG95xGoDegNy
	 597muwLd35CV1q38G1pEKBXGMnnHFCRDmjemTikyHT7nhWwkVk8886ry7n1d7C6cRo
	 +q6FUuWu/Vk45j/3fZG1axCGvHYbQLss9sRfb2dlAMTx19Mo9yNrDEzi6Zolhb0jnN
	 aH3VMNRdaNkhg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Serialize HDMI FRL status polling against link detect
Date: Mon, 21 Dec 2026 12:06:35 -0500
Message-ID: <20261221171316.1184659-1080-sashal@kernel.org>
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

From: Fangzhi Zuo <jerry.zuo@amd.com>

[ Upstream commit 3e6272b40c8f8bd7ac1dffeefa950787369d5ff9 ]

[WHY]
The HDMI FRL status polling work can run concurrently with link detect
after an unplug/replug. Both paths access the same link through DDC and may
perform FRL link training, while the polling path also reads link state
without holding dc_lock.

[HOW]
Use mutex_trylock() to serialize the complete link walk, FRL status
polling, and retraining sequence with dc_lock. If the lock is busy,
defer the background poll to the next 200ms cycle instead of blocking
an active detect, modeset, or flip.

Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES.** This should go into 7.3.y. The bug code is in
this tree since v7.2, and the patch applies cleanly. A follow-up
(c396c883a9a8e) depends on this one, so the two should travel together.

## Phase 1: Commit message

- **1.1 Subject.** `drm/amd/display:`, verb "Serialize". It adds locking
  to a background worker that races with link detect.
- **1.2 Tags.** SoB Fangzhi Zuo (AMD display developer), Reviewed-by
  Harry Wentland (AMD DC maintainer), Tested-by Dan Wheeler (AMD display
  QA), SoB Alex Deucher (amdgpu maintainer). There is no Reported-by,
  Link, Fixes or Cc: stable.
- **1.3 Body.** After an unplug/replug, the HDMI FRL status poll worker
  runs at the same time as link detect. Both use DDC on the same link
  and both may run FRL link training. The poll also reads link state
  without `dc_lock`. The fix covers the whole link walk with
  `mutex_trylock(&dm->dc_lock)`. If the lock is busy, the poll is
  skipped until the next 200 ms cycle.
- **1.4 Hidden fix?** It is an explicit race fix. Phase 2 shows it also
  fixes a deadlock that the message does not mention.

## Phase 2: Diff analysis

- **2.1 Scope.** One file, `amdgpu_dm_connector.c`, +21/−14, all in
  `hdmi_frl_status_polling_work()`. Most of the line count is re-
  indentation.
- **2.2 Before and after.**
  - Before: for each HDMI link with a sink and an active FRL rate, the
    worker calls `dc_link_frl_poll_status_flag()` with no lock. It takes
    `dc_lock` only around `dc_link_detect(..., DETECT_REASON_RETRAIN)`.
  - After: the whole loop, both the poll and the retrain, runs under
    `dc_lock` taken with trylock. A failed retrain now prints
    `DRM_ERROR`. The worker still requeues itself unconditionally.
- **2.3 Bug mechanism.** This is a race, plus a deadlock I found in the
  code.
  - **What the unlocked poll does.** `hdmi_frl_poll_status_flag()`
    (`dc/link/protocols/link_hdmi_frl.c:202`) is not read-only. It does
    SCDC DDC reads and writes, including clearing the `FRL_START` and
    `FLT_UPDATE` flags. It programs HPO training patterns through
    `set_hdmi_training_pattern()` and PHY EQ through
    `prog_eq_setting()`. It can also run
    `hdmi_frl_perform_link_training_with_retries()` itself, at
    `link_hdmi_frl.c:~299`. All of this ran with no lock, at the same
    time as HPD detect, commits and flips, which all hold `dc_lock`.
  - **Deadlock (my own finding, not in the message).** In this tree,
    `amdgpu_dm_commit_streams()` takes `dc_lock` at `amdgpu_dm.c:4624`.
    When no FRL stream remains, it calls
    `cancel_delayed_work_sync(&dm->hdmi_frl_status_polling_work)` at
    `amdgpu_dm.c:4644`, still holding the lock. The old worker blocks in
    `mutex_lock(&dm->dc_lock)` when `link_update` is true. If the commit
    holds the lock while the worker is waiting for it, the commit waits
    for the worker and the worker waits for the lock. That is an AB-BA
    deadlock. With trylock the worker never blocks, so it cannot happen.
- **2.4 Quality.** The change is small and easy to check.
  - **No new deadlock.** I checked `__cancel_work_sync()` in
    `kernel/workqueue.c:4552-4571`. It disables the work during the
    flush, so the worker's self-requeue after a failed trylock is
    refused and the cancel finishes.
  - **Lockdep.** Lockdep adds no dependency edges for trylock, so this
    should not create a lockdep report.
  - **Cost.** Commits and flips may now wait behind a poll or retrain.
    The DDC reads are short, and the retrain was already done under
    `dc_lock`.

## Phase 3: Git history

- **3.1 Origin.** The polling worker came with 5c9b8b27a8838 ("Tie FRL
  support into amdgpu_dm", v7.2-rc1). The unlocked poll has been there
  since then.
- **3.2 Fixes tag.** None to follow. The bug comes from 5c9b8b27a8838,
  which is in this tree.
- **3.3 File history.**
  - df94112ceebfb (frl_link_rate gate, v7.3-rc1) is in this tree, and
    the patch context includes it.
  - Mainline also has 11b7722b8ac69 (KUnit refactor that makes the
    function non-static). It is not in this tree, but it only changes
    the signature line, which is outside the patch context.
  - The follow-up **c396c883a9a8e** ("Skip HDMI FRL status polling while
    link is down", v7.4-rc1) fixes a DMCUB wedge on FRL hotplug. Its
    message says "The check runs under dc_lock", so it is built on this
    candidate.
- **3.4 Author.** Fangzhi Zuo is the author of the FRL polling code and
  its related fixes.
- **3.5 Dependencies.** None. Upstream it is 3e6272b40c8f8, in v7.4-rc1.
  `git apply --check` succeeds on v7.3.6.

## Phase 4: Mailing list

- **4.1–4.5.** I could not find the thread.
  - `b4 dig` failed: "Server returned an error" on every lookup.
  - `lei q` subject searches on lore returned no matching message.
  - So I found no review discussion, no stable nomination and no NAK.
    The review and test tags are the only evidence of review.

## Phase 5: Semantic analysis

- **5.1 Function.** Only `hdmi_frl_status_polling_work()` changes.
- **5.2 Scheduling.** `amdgpu_dm_commit_streams()` queues it every 200
  ms while an FRL stream is active, and cancels it under `dc_lock`
  (`amdgpu_dm.c:4639-4645`).
- **5.3 Callees.** `dc_link_frl_poll_status_flag()` →
  `hdmi_frl_poll_status_flag()` does DDC I/O, HW programming and link
  training. `dc_link_detect()` does the retrain.
- **5.4 Reachability.** Any system with an HDMI 2.1 FRL sink on
  supported AMD hardware hits this. Plug, unplug and modeset are enough;
  no special privilege is needed.
- **5.5 Similar code.** The other `dc_lock` users in `amdgpu_dm.c` (boot
  detect at line 2557, resume detect at line 2018, HPD) all hold the
  lock around detect. The poll worker was the outlier.

## Phase 6: Local tree

- **6.1 Code present?** Yes. The local function body
  (`amdgpu_dm_connector.c:3164-3197`) matches the pre-image exactly.
- **6.2 Apply.** It applies cleanly. The only difference is `static
  void` versus `void`, and that line is outside the hunk. `DRM_ERROR` is
  available here through `amdgpu.h` → `amdgpu_ring.h` → `drm_print.h`.
- **6.3 Already fixed?** No. Neither this commit nor c396c883 is in
  v7.3..HEAD.

## Phase 7: Subsystem

- **7.1** amdgpu display (DRM driver). Importance: **IMPORTANT** (a
  widely used GPU driver).
- **7.2** Very active. FRL is new in 7.2 and 7.3 and is receiving a
  stream of fixes.

## Phase 8: Impact and risk

- **8.1 Who is affected.** AMD GPU users with an HDMI FRL (HDMI 2.1)
  display.
- **8.2 Trigger.** Hotplug or replug, or a modeset, while the poll is
  running. It is timing-dependent but happens every 200 ms while FRL is
  active.
- **8.3 Severity.** Concurrent link training and PHY programming can
  break FRL training, leaving a blank display after replug. The deadlock
  would hang the atomic commit and the display stack. Severity is
  **MEDIUM-HIGH**.
- **8.4 Risk versus benefit.** Benefit is moderate to high. Risk is low:
  one function, trylock with a skip-on-busy fallback, and it was tested
  by AMD QA.

## Phase 9: Synthesis

- **For backporting:**
  - It is a real race: unlocked HW programming and link training against
    detect and modeset.
  - The trylock also removes an AB-BA deadlock with
    `cancel_delayed_work_sync()` under `dc_lock`.
  - It is small, applies cleanly, and has the maintainer's review and QA
    testing.
  - It is the prerequisite for the follow-up DMCUB-wedge fix
    c396c883a9a8e.
- **Against:** no user report or lore thread was found, and the deadlock
  is my own code analysis, not a reported failure.
- **Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (Tested-by, simple trylock
pattern) |
| 2. Fixes a real bug | PASS (unlocked training against detect) |
| 3. Important issue | PASS (blank display, possible deadlock) |
| 4. Small and contained | PASS (one function, +21/−14) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (clean) |

- **9.3 Exception category.** None applies.
- **9.4 Decision:** YES. c396c883a9a8e should be queued together with
  it.

## Verification

- [Phase 1] I read the full message of upstream 3e6272b40c8f8 in linux-
  next/master. The tags are as listed above.
- [Phase 2] I read `hdmi_frl_poll_status_flag()`: it does DDC writes,
  `set_hdmi_training_pattern`, `prog_eq_setting` and
  `hdmi_frl_perform_link_training_with_retries()`, all with no lock.
- [Phase 2] `amdgpu_dm.c:4624-4650` calls `cancel_delayed_work_sync()`
  on the poll work while holding `dc_lock`. The old worker does
  `mutex_lock(&dm->dc_lock)` (local lines 3187-3190).
- [Phase 2] `kernel/workqueue.c:4552-4571`: `__cancel_work_sync` uses
  `WORK_CANCEL_DISABLE` during the flush, so the self-requeue is
  refused.
- [Phase 3] `git describe --contains`: 5c9b8b27a8838 is in v7.2-rc1,
  df94112ceebfb in v7.3-rc1, 3e6272b40c8f8 and c396c883a9a8e in
  v7.4-rc1.
- [Phase 3] `git log -L` on the function from v7.3 to the candidate
  shows only 11b7722b8ac69 (KUnit refactor, signature only) and the
  candidate.
- [Phase 3] `git show c396c883a9a8e`: its message relies on the poll
  running under `dc_lock`.
- [Phase 4] `b4 dig` failed with "Server returned an error". `lei`
  subject searches returned no matching message. UNVERIFIED: review
  discussion.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  candidate succeeds.
- [Phase 6] `DRM_ERROR` is reachable through `amdgpu.h` →
  `amdgpu_ring.h` (`drm/drm_print.h`).
- UNVERIFIED: no user or bug report; the deadlock is not observed in the
  field. I did not build the patch; I only checked that it applies and
  that its headers resolve.

**YES**

 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 646be46bae724..3782889d762aa 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3183,26 +3183,33 @@ static void hdmi_frl_status_polling_work(struct work_struct *work)
 	struct dc *dc = dm->dc;
 	struct dc_link *dc_link;
 	bool link_update = false;
+	bool link_detected;
 
-	for (int i = 0; i < MAX_LINKS; i++) {
-		dc_link = dc->links[i];
+	/* Defer to the next cycle rather than block on a busy dc_lock. */
+	if (mutex_trylock(&dm->dc_lock)) {
+		for (int i = 0; i < MAX_LINKS; i++) {
+			dc_link = dc->links[i];
 
+			if (!dc_link || !dc_link->local_sink)
+				continue;
 
-		if (!dc_link || !dc_link->local_sink)
-			continue;
-
-		if (!dc_is_hdmi_signal(dc_link->connector_signal))
-			continue;
+			if (!dc_is_hdmi_signal(dc_link->connector_signal))
+				continue;
 
-		if (dc_link->frl_link_settings.frl_link_rate == 0)
-			continue;
+			if (dc_link->frl_link_settings.frl_link_rate == 0)
+				continue;
 
-		link_update = dc_link_frl_poll_status_flag(dc_link);
-		if (link_update) {
-			mutex_lock(&dm->dc_lock);
-			dc_link_detect(dc_link, DETECT_REASON_RETRAIN);
-			mutex_unlock(&dm->dc_lock);
+		link_update =
+			dc_link_frl_poll_status_flag(dc_link);
+			if (link_update) {
+				link_detected =
+					dc_link_detect(
+						dc_link, DETECT_REASON_RETRAIN);
+				if (!link_detected)
+					DRM_ERROR("HDMI FRL retrain failed\n");
+			}
 		}
+		mutex_unlock(&dm->dc_lock);
 	}
 
 	queue_delayed_work(dm->hdmi_frl_status_polling_wq,
-- 
2.53.0

