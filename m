Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874602;
	b=IgpGBY/nKmbGOZnt73L8k9BxRax68/fTwpS4iLuKlHhOIJoParBUuyDCJFQy+1RpIW5S
	 SqklYWKA6w69sg29KkaeCqcHRtB/iKDFGLT0//x5B5zifkUeLjgs3BA9Vm8pAl7WC99sX
	 jo1L4UeCuqKHqO7Bu4x6m2SPmU7JLzflHh+g3R3T5G0q3ZqZZQE/wZVdylpK8NSYaX501
	 GUzX1XtBsfZlOqUt2AXHMwbP24e/Ny3+8BUdf8hjp3wZlcqjOsr+qpD4ELqskKOtcVWKZ
	 DJhcH9Z1SSjdGc0WVRh5p7Iqn1ncvBpulQkCXxu30JGB0hxOqsCZvIEjHl6Q5UI4ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=w5nNfaq/hSbqhGcka4M4NLZoRcyVQE87WccLM61AeMs=;
	b=W2FAWekqfHOjwnVbxlcYQ1luDfw2vAIfZr5cJ1H7Y6pdbs/7IJlnoAbWT5QaetTlkgdM
	 1UaOokYl40jEAOsFXr6trzw24d4vUK19tacRaGJez7UIfd1+l5jIsBvesEaer8q9MomHV
	 MFm0V9/b2jGkOMzN2DGq5j2JGyeUdA7V1SdM4g8NOHYd/h8IU1fcf1V4nIw8PbVKorYgr
	 l8Al0Yqo00iVoYbkamuwU0EBRdk5CRhjOV2oxgjy1pT/8FqGWcC4yOJZCQPQcSDwwJJdy
	 gErd+tSrXJzB31GBSFFX11pJm8fkx+5R3Gl7mEQtUqYAFnIR/W6HQRQH1snPonfYHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNN3wsNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342746130BA2;
	Mon, 21 Dec 2026 17:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNN3wsNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D0F1F000DA;
	Mon, 21 Dec 2026 17:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874602;
	bh=w5nNfaq/hSbqhGcka4M4NLZoRcyVQE87WccLM61AeMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dNN3wsNRU3bNRL7BhIbBXBiBQBJUmT+yNhCkYxBIAs6IAd1wSNL9C6bcuPxmOvbGd
	 DdQpw/PL8bH/E/F5t4AeVeonovlTZ3NaJgZgHXj1XzZDJifUpJcQ2bncuR8bZx4OtN
	 1zcnXPKcXFkkR7D0749rmtzlvWBn6krhzjIzRrwuka4tNvAkLr/Qe9QdzidFyb1jvv
	 jDdm7er42pJrwnyOCWDz/NV8FEAZTbrvZe6mQpE9/nuz48wortD7G0N3BVfAqNiKtQ
	 eqvrOnXIvOGsgICqVjcw4ZaAS2iJkUuWTQR8vzq4Ju6ETAHU2rvS2051cq0ZxmCLQb
	 P9p9mxpFbjF8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	ChiaHsuan Chung <chiahsuan.chung@amd.com>,
	Wayne Lin <wayne.lin@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Move HDMI FRL Polling Outside dc_lock
Date: Mon, 21 Dec 2026 12:01:13 -0500
Message-ID: <20261221171316.1184659-758-sashal@kernel.org>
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

[ Upstream commit 406a850b0dd28d969bdbff726d7841d25d770cb3 ]

[Why]
amdgpu_dm_commit_streams() started or cancelled the self-rearming HDMI FRL
poll under dm->dc_lock. cancel_delayed_work_sync() can wait for a worker
that needs the same lock, creating a lock dependency that could deadlock.

[How]
Release dm->dc_lock after dc_commit_streams() and the idle-optimization
update, then scan the committed streams and start or stop FRL polling
outside the lock.

Cc: Harry Wentland <harry.wentland@amd.com>
Reviewed-by: ChiaHsuan Chung <chiahsuan.chung@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Signed-off-by: Wayne Lin <wayne.lin@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 7a1807cd11a8c2bd26d48de6829d82ae62ad622d)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7a1807cd11a8` to the checked-out v7.3.6 tree.** The display
commit holds `dm->dc_lock` while waiting for the HDMI FRL poll worker to
finish. That worker can be waiting for the same mutex to handle a link
retrain. The patch breaks the circular wait, keeps the hardware commit
and idle update under the mutex, and applies cleanly. [Commit
path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4624) · [Worker
path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:3186)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`, verb `Move`. The stated
  intent is to move HDMI Fixed Rate Link (FRL) polling control outside
  `dc_lock`.
- **1.2 Record:** The commit has six trailers, in order:

  | Trailer | Value |
  |---|---|
  | `Cc` | Harry Wentland `<harry.wentland@amd.com>` |
  | `Reviewed-by` | ChiaHsuan Chung `<chiahsuan.chung@amd.com>` |
  | `Signed-off-by` | Fangzhi Zuo `<jerry.zuo@amd.com>` |
  | `Signed-off-by` | Wayne Lin `<wayne.lin@amd.com>` |
  | `Tested-by` | Dan Wheeler `<daniel.wheeler@amd.com>` |
  | `Signed-off-by` | Alex Deucher `<alexander.deucher@amd.com>` |

  There is no `Fixes`, `Reported-by`, `Acked-by`, `Link`, or stable-
  address trailer. The supplied cherry-pick annotation identifies the
  source commit.
- **1.3 Record:** The author describes a possible deadlock during
  synchronous cancellation of self-rearming work. The message gives the
  lock dependency and proposed fix. It supplies no affected version,
  hang trace, or field reproduction.
- **1.4 Record:** The neutral subject understates the change. The body
  explicitly identifies a deadlock, and both sides of the wait exist in
  the checkout.

### Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c`, with 6 insertions
  and 4 deletions. Only `amdgpu_dm_commit_streams()` changes.
- **2.2 Record:** The first upstream hunk places the headless, zero-
  vblank idle update and `mutex_unlock()` immediately after
  `dc_commit_streams()`. The second adds a blank line after the stream
  scan. The third removes the former idle update and unlock below the
  queue/cancel branch. The scan still starts polling if any committed
  stream uses FRL and synchronously cancels it otherwise.
- **2.3 Record:** This is a lock-order fix. The synchronous cancellation
  waits for an executing worker. If that worker needs `dc_lock`, holding
  the mutex across cancellation prevents both parties from completing.
  Releasing it before cancellation lets the worker finish. [Workqueue
  implementation](/home/sasha/linux-cve/kernel/workqueue.c:4552)
- **2.4 Record:** The fix is narrow. The newly unlocked scan reads the
  stream list supplied by the atomic transaction. DC state retains
  references to those streams. Hardware programming and the idle
  decision keep their existing mutex protection. [Stream list
  source](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4483) · [Stream
  retention](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/core/dc_state.c:428)

### Phase 3 — History

- **3.1 Record:** `git blame` attributes the queue/cancel block to
  `5c9b8b27a883`, *Tie FRL support into amdgpu_dm*. Its diff introduced
  both the synchronous cancellation and the worker’s mutex acquisition.
  It is an ancestor of local `HEAD`. Release-tag ancestry dates its
  first mainline appearance to v7.2-rc1.
- **3.2 Record:** There is no `Fixes` target to follow. Inspecting
  `5c9b8b27a883` independently established the origin. `0e967e086e75`
  later moved the worker into `amdgpu_dm_connector.c`, explaining the
  different blame attribution there.
- **3.3 Record:** Two relevant changes are present locally.
  `df94112ceebf` made polling recognize an active FRL link by its link
  rate. `2e8ff3ac79eb` shortened the workqueue name. Both leave the
  circular wait intact.
- **3.4 Record:** Fangzhi Zuo is a recurring AMD display contributor.
  The author-filtered history includes the active-link-rate correction
  and other HDMI fixes. `MAINTAINERS` lists Harry Wentland and Leo Li
  for AMD Display Core and Alex Deucher for AMDGPU. [Display
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) · [AMDGPU
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** No missing prerequisite was found. The patch uses the
  existing stream array, mutex and work item. It applies independently
  of the later teardown change. An equivalent mainline commit,
  `406a850b0dd2`, has the same stable patch ID.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig -c`, `-a`, and `-w` returned server errors. A
  manual archive search recovered Wayne Lin’s November 11 amd-gfx
  submission, patch **08/74**. Its diff matches the candidate. The
  archived entry shows zero direct replies. I found no NAK or requested
  change for patch 08. The complete revision history remains unverified.
  [Original patch](https://mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg155449.html) · [Series
  thread](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261111014100.3596072-9-Wayne.Lin@amd.com/T/)
- **4.2 Record:** The recovered headers show `amd-gfx` as the recipient,
  with display maintainers Harry Wentland and Leo Li copied, along with
  Dan Wheeler and others. The committed trailers separately establish
  ChiaHsuan Chung’s review and Wheeler’s testing. [Submission
  headers](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261111014100.3596072-9-Wayne.Lin@amd.com/T/)
- **4.3 Record:** The candidate identifies no reporter or linked bug. I
  could not verify a field occurrence or affected-user count for this
  deadlock.
- **4.4 Record:** Patch 10/74, `709b7a5aff3a`, stops polling during
  driver teardown in `amdgpu_dm_fini()`. It addresses a different
  lifetime issue. A later workqueue-lifetime series explicitly describes
  rebasing over this lock fix. Neither supplies a prerequisite for patch
  08. [DC series](https://lore-kernel.gnuweeb.org/amd-
  gfx/20261111014100.3596072-9-Wayne.Lin@amd.com/T/) · [Follow-up
  series](https://lore-kernel.gnuweeb.org/amd-gfx/20261118-frl-polling-
  wq-teardown-v2-1-957e61c0b698@protonmail.com/T/)
- **4.5 Record:** Direct stable-archive queries failed, and fallback
  searches did not establish a stable-specific nomination, objection, or
  exclusion. This remains unverified and carries no weight in the
  verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The sole modified function is
  `amdgpu_dm_commit_streams()`. The relevant worker is
  `hdmi_frl_status_polling_work()`.
- **5.2 Record:** The stream helper has one direct caller,
  `amdgpu_dm_atomic_commit_tail()`, which calls it when the transaction
  contains a new DM state with a DC context. The worker runs as delayed
  work and requeues itself with a configured 200 ms delay.
  [Caller](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5055) · [Worker
  registration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:3242)
- **5.3 Record:** The changed region calls `dc_commit_streams()`,
  conditionally calls `dc_allow_idle_optimizations()`, and controls the
  poll with `queue_delayed_work()` or `cancel_delayed_work_sync()`. On
  the worker side, a positive `dc_link_frl_poll_status_flag()` result
  leads to `mutex_lock(&dm->dc_lock)` around `dc_link_detect(...,
  DETECT_REASON_RETRAIN)`. [Commit operations](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4623) · [Retrain
  branch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:3183)
- **5.4 Record:** A userspace atomic modeset can reach the helper
  through `drm_mode_atomic_ioctl()`, DRM atomic commit,
  `drm_atomic_helper_commit()`, and the AMD commit-tail callback. The
  ioctl requires DRM master authority. A client authorized to modeset
  can reach this path in normal display operation. [Ioctl
  registration](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714) ·
  [AMD callback registration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:2125)
- **5.5 Record:** A search of the local display manager found one
  synchronous cancellation of this particular FRL work item. Nearby HDMI
  hotplug-debounce and HDCP cancellations operate on different work
  items.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile confirms 7.3.6. At this `HEAD`, the commit path takes the
  mutex at line 4624, cancels at 4644, and unlocks at 4650. The worker
  takes the same mutex at line 3188. [Commit-side
  wait](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:4644) · [Worker-
  side wait](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:3188)
- **6.2 Record:** `git apply --check --index --verbose` accepted all
  three upstream hunks with a line offset of −126. A second check with
  30 lines of context also passed. No backport adjustment is needed.
- **6.3 Record:** The path-limited history and current source show no
  equivalent local repair. The earlier FRL polling changes leave the
  synchronous wait inside `dc_lock`.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, driver-specific. The affected code is
  AMDGPU Display Manager’s atomic modesetting path for HDMI FRL.
- **7.2 Record:** The local AMD display history is active. Its 20 most
  recent entries include HDMI capability, writeback, clock and trace
  fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is AMD Display Core users with
  active HDMI FRL polling. The local driver’s default feature mask omits
  `DC_FRL_MASK`, which limits exposure. [Default
  mask](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:220) · [FRL enable
  check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:567)
- **8.2 Record:** The timing condition is a commit whose new
  configuration has no FRL stream overlapping an already-running poll
  that needs the mutex for retraining. A pending timer alone is
  insufficient. The frequency in deployed systems is unknown.
- **8.3 Record:** **CRITICAL for the affected display operation.** The
  modeset and the poll worker can each wait indefinitely for the other.
  The evidence establishes a display-commit deadlock. It does not
  establish a kernel panic or whole-system freeze.
- **8.4 Record:** **High benefit for exposed users, low regression
  risk.** The change removes a concrete circular wait. The stream scan
  uses transaction-owned state, the hardware operations remain
  serialized, and the patch introduces no new work item, interface, or
  polling policy.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes both verified sides
  of the deadlock in local code, a normal modesetting path, a reviewed
  and tested upstream fix, and a clean application. The factors limiting
  its benefit are the opt-in FRL configuration and the timing-dependent
  trigger. Field frequency, exact test coverage, and complete mailing-
  list history remain unknown.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Unlock precedes the
  synchronous wait. Dan Wheeler supplied `Tested-by`. |
  | Fixes a real, user-facing bug | PASS | A display commit can wait for
  a worker blocked on its mutex. |
  | Important issue | PASS | The affected modeset can deadlock. |
  | Small and contained | PASS | One function, one file, +6/−4. |
  | No new feature or API | PASS | The diff changes lock scope and
  operation ordering. |
  | Applies to this tree | PASS | Both indexed dry-runs passed on
  v7.3.6. |

- **9.3 Record:** No exception is needed. A hang is an ordinary stable-
  fix category. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)
- **9.4 Record:** Backport the candidate unchanged to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the source commit with `git show -s --format=fuller` and
compared it with the supplied message. Confirmed the author, intent and
six trailers. |
| 2 | Inspected the upstream diff and `--numstat`, then read the
surrounding local function. Confirmed the hunk behavior, +6/−4 scope and
mutex placement. |
| 3 | Blamed both files, inspected the introducing and related commits,
checked release and `HEAD` ancestry, and ran path-limited file, author
and subject histories. Compared `7a1807cd11a8` and `406a850b0dd2` with
`git patch-id --stable`. Both returned
`e1bac256b768149e2acfbbddef276c7282a01975`. |
| 4 | Tried `b4 dig` by commit, retried the lookup, and tried revision
and recipient modes. Direct lore lookups failed. Archive mirrors
supplied the posted patch, recipient headers, reply count, companion
patch and later series context. Searches did not verify a stable-list
disposition. |
| 5 | Traced the DRM ioctl, permission check, blocking and nonblocking
commit dispatch, AMD callback, worker registration, poll result and
workqueue flush. Read DC state ownership and stream retention code, and
searched sibling cancellation sites. |
| 6 | Checked the repository root, `HEAD` (`1a0388846138`), release
description, Makefile and source-file status. Inspected recent file
history and ran both indexed application checks. The driver files match
`HEAD`. |
| 7 | Read the relevant `MAINTAINERS` entries and the latest 20 path-
limited AMD display commits. |
| 8 | Read the display Kconfig, feature-mask default, FRL enablement,
worker filters and retrain branch. Severity and benefit are assessments
of that verified wait cycle. Runtime frequency, affected-user count and
hardware reproduction are **unverified**. |
| 9 | Checked the local stable rules against the upstream diff, testing
trailer and clean application. I did not build or hardware-test the
patch locally. |

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index efd50296863e6..9b8702ed56b59 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4750,6 +4750,11 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 	dc_exit_ips_for_hw_access(dm->dc);
 	WARN_ON(!dc_commit_streams(dm->dc, &params));
 
+	/* Allow idle optimization when vblank count is 0 for display off */
+	if (dm->active_vblank_irq_count == 0 && amdgpu_dm_is_headless(dm->adev))
+		dc_allow_idle_optimizations(dm->dc, true);
+	mutex_unlock(&dm->dc_lock);
+
 	bool frl_stream_found = false;
 
 	for (i = 0; i < params.stream_count; i++) {
@@ -4760,6 +4765,7 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 			break;
 		}
 	}
+
 	if (frl_stream_found) {
 		if (queue_delayed_work(dm->hdmi_frl_status_polling_wq,
 				       &dm->hdmi_frl_status_polling_work,
@@ -4769,10 +4775,6 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 		if (cancel_delayed_work_sync(&dm->hdmi_frl_status_polling_work))
 			drm_dbg_kms(dev, "200ms frl status polling stops ...\n");
 	}
-	/* Allow idle optimization when vblank count is 0 for display off */
-	if ((dm->active_vblank_irq_count == 0) && amdgpu_dm_is_headless(dm->adev))
-		dc_allow_idle_optimizations(dm->dc, true);
-	mutex_unlock(&dm->dc_lock);
 
 	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
 		struct amdgpu_crtc *acrtc = to_amdgpu_crtc(crtc);
-- 
2.53.0

