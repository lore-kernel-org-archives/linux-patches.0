Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873465;
	b=TNsF2JMWHGrgQvr8DpwXSAEPFbTCRrgdNNR48OnxcI7aLyYcc73/Rj4TSX6e7d+IGlXV
	 ZgSRw4jn41Bn9y+Uisizo3ahY+K3yAJlbg0xtrB2RSnZt5b9JxVBuQQd2iu/NOzbvNU4S
	 dvav4tF9ttL04SH5C5wAZhj5lZRUESG8saPxoI9C1mxvnLzQLluNu+UjQOSRF9isR8Zbt
	 iTfEZrTUAM6zFsssrFrEhHY7t8S6zB9yvIWEqSIHPA1rMdmI7Cw8av6LvIy3a5FjsohDQ
	 htf7UNQZcQ3BLvhmoQZMnAIncVGkh3o/IK4gfhxwlCypiHkR9Dc56yqh99Vx2ywAOVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mPEKZETIF8tYN74H7v6i9AAH/xJ6IJVzjkzGUGp3nsY=;
	b=lGoUjz4hhY3LeGbNYY7IDDeCTR5nQOwiXx1zct6lwRyjZQ9G18N3I+t6yxOlSO+POSvO
	 0nXKzljAYwaoCxAwt7OsbWzLZIsfgF3PGkz1mTgwTfSY5noCCG3BBtZwT/cDzr7vw8tjY
	 nclbY5YbHz//FLf70IGkruwruyfG0ih1qC8IYqA5EsDeRXqaj7+7hr3O46JgpY7e7CJbX
	 VLv/kgtLOl88iHKq+jS8ScCejUJU03rLJb69L90WmBwbCFnb9dKC/ZuEqdRq9JNkh0X5G
	 XVRVK46+aIrwk0r9HbAvZoaRpZTf0n11ItvHEoflm2XxM5YFVWQYCdSc9KHT6oxFDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbzcLcDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086BE606B9AB;
	Mon, 21 Dec 2026 17:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbzcLcDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7FE1F000E4;
	Mon, 21 Dec 2026 17:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873464;
	bh=mPEKZETIF8tYN74H7v6i9AAH/xJ6IJVzjkzGUGp3nsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IbzcLcDuBPcqOjL7crsgSEHLoaZJw9IRiFEDDgc5yC1JFF7GqCJoBgAMtXL+JJKxT
	 sqYSfql3Y8leDaoET2qp30QpVZlqHKYYJW9a2hk0WpAF/C8rGAVnJpkJxq4DP1KW56
	 tSjhCC3Mwa2k+fFUshBH+afAogE6R0Fvp1IzjJcXbBHQ4cAuR4gyBDu/GzpxP6Nn0n
	 9KihZVPqhftTYjDpgaw7LOQ0bTzsO4ID+Szb3VTEpz05LJcpPEwQ+mGYMT9uCQJTA3
	 W9Oav5GRaRjR0Mo86UNwZBk0pOG/osoQciGSjxvloeUki7r3L9+sT5Jc0pEGm0Kjij
	 Bzbwnc0UEb2MA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Hung <alex.hung@amd.com>,
	Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>,
	George Zhang <george.zhang@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix KUnit writeback warnings
Date: Mon, 21 Dec 2026 11:50:58 -0500
Message-ID: <20261221171316.1184659-143-sashal@kernel.org>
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

From: Alex Hung <alex.hung@amd.com>

[ Upstream commit 47a84adcade0000dbc05dbc90229f7adcea17618 ]

[WHY]
Writeback mode tests call drm_mode_probed_add without holding
mode_config.mutex, producing a warning for every generated mode.

[HOW]
Hold the mutex around writeback mode enumeration and release it before
checking the returned count or inspecting the generated modes.

Assisted-by: Copilot:GPT-6-Astra
Reviewed-by: Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `47a84adcade0` to the checked-out **Linux
v7.3.6** tree. Both AMD writeback KUnit tests call mode enumeration with
an unlocked mutex. DRM checks that mutex for every mode it adds. With
default warning handling, the tests emit repeated kernel warnings. With
`panic_on_warn=1`, the first warning can stop the test kernel. The four-
line patch applies cleanly and corrects both callers. [Writeback
tests](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c:255)
· [DRM warning](/home/sasha/linux-cve/drivers/gpu/drm/drm_modes.c:111) ·
[Kernel warning policy](/home/sasha/linux-cve/Documentation/admin-
guide/sysctl/kernel.rst:893)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** A path-limited subject search on `origin/master`
  identified `47a84adcade0000dbc05dbc90229f7adcea17618`. The subsystem
  is `drm/amd/display`, the action is `Fix`, and the stated intent is to
  correct KUnit writeback warnings.
- **1.2 Record:** `git show` confirmed all six trailers, in order:

  ```text
  Assisted-by: Copilot:GPT-6-Astra
  Reviewed-by: Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>
  Signed-off-by: Alex Hung <alex.hung@amd.com>
  Signed-off-by: George Zhang <george.zhang@amd.com>
  Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
  Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
  ```

- **1.3 Record:** The author identifies two direct test calls that omit
  `mode_config.mutex`, reports a warning per generated mode, and
  explains where to release the lock. The message gives no affected
  version, stack trace, or separate bug report.
- **1.4 Record:** This is an explicit locking fix. The patch satisfies
  the condition DRM checks and preserves the diagnostic for other
  callers.

### Phase 2 — Diff

- **2.1 Record:** `git show --numstat` and comparison of the supplied
  blob IDs confirmed **4 insertions, 0 deletions**, all in
  `amdgpu_dm_wb_test.c`. Two test functions change.
- **2.2 Record:** `dm_test_wb_get_modes_returns_modes()` now locks
  around enumeration and unlocks before checking `count > 0`.
  `dm_test_wb_get_modes_bounded_by_max()` takes the same lock and
  releases it before walking the generated modes to check the 3840×2160
  bounds.
- **2.3 Record:** This corrects a caller locking error. The writeback
  helper calls `drm_add_modes_noedid()`, which calls
  `drm_mode_probed_add()` for each successfully duplicated mode. That
  function executes `WARN_ON(!mutex_is_locked(...))` before appending to
  `probed_modes`. DRM documents the mutex as protecting that list.
  [Writeback helper](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_wb.c:81) · [Mode-
  generation loop](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_edid.c:7319) · [List locking
  contract](/home/sasha/linux-cve/include/drm/drm_connector.h:2217)
- **2.4 Record:** Each lock pair encloses one call, with no assertion or
  early return inside it. The mock DRM device initializes the mutex
  through `drmm_mode_config_init()`. Each case inspects its own mock
  connector after enumeration. Regression risk is very low. [Mock-device
  setup](/home/sasha/linux-
  cve/drivers/gpu/drm/tests/drm_kunit_helpers.c:61) · [Mutex
  initialization](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_mode_config.c:618)

### Phase 3 — History

- **3.1 Record:** Line-scoped `git blame` attributed both unlocked calls
  to `948739e14f3cc`, “drm/amd/display: Add KUnit tests for writeback
  connector.” Its diff adds both calls. Ancestry and tagged-file checks
  place their first mainline release in **v7.3**. Both calls were
  present by v7.3-rc1.
- **3.2 Record:** There is no `Fixes:` trailer to follow. `git merge-
  base --is-ancestor 948739e14f3cc HEAD` independently confirmed the
  introducing commit is in this checkout.
- **3.3 Record:** File history showed that `ed772ccfba62e` changed the
  mock connector allocation in both cases. Its diff leaves the
  enumeration calls unlocked. A later upstream test expansion,
  `6bc0d0abb2297`, accounts for the different file context. The clean
  applicability check in Phase 6 establishes that the expansion is
  unnecessary here.
- **3.4 Record:** Path-limited author history shows Alex Hung wrote the
  original tests and contributed multiple AMD Display fixes, including
  writeback and KUnit fixes. `MAINTAINERS` lists Harry Wentland and Leo
  Li for AMD Display Core and final signatory Alex Deucher for AMDGPU.
  [Display maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) ·
  [AMDGPU maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** The function-name history search, local definitions,
  and patch inspection identified no missing prerequisite. Both tests,
  the mutex, and the enumeration helper exist at `HEAD`.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig -c 47a84adcade0`, `-a`, and `-w` returned
  archive server errors. The archived original email identifies George
  Zhang’s September 16 submission as **patch 51/64**. Its blob IDs and
  four inserted lines match the commit. The archived thread shows zero
  direct replies to this patch. I found no later revision or patch-
  specific objection. A complete revision history remains unverified.
  [Original submission and thread](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260916175301.368306-64-george.zhang@amd.com/T/)
- **4.2 Record:** The original headers identify `amd-gfx` as the
  recipient. Both Display Core maintainers, reviewer Bhawanpreet Lakha,
  and tester Dan Wheeler were copied. Wheeler reported testing the
  series on two APU and two discrete-GPU systems. His report does not
  identify an execution of these two KUnit cases. [Submission
  headers](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260916175301.368306-64-george.zhang@amd.com/T/) · [Tester’s
  report](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151754.html)
- **4.3 Record:** There is no `Reported-by:` or `Link:` trailer. The
  original submission describes the warnings. An independent incident
  report and affected-user count remain unverified.
- **4.4 Record:** Patches 43–50 address warnings in other AMD display
  tests. The cover letter groups them with the writeback change. This
  patch can be applied independently. [Series cover
  letter](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151503.html)
- **4.5 Record:** I found no stable nomination or objection in the
  retrieved discussion. Direct Lore searches were inaccessible, one
  `lei` query exhausted temporary storage, and the stable-list retry
  timed out. Indexed searches found no matching stable-specific
  discussion. Archive coverage remains incomplete.

### Phase 5 — Call paths

- **5.1 Record:** The only modified functions are
  `dm_test_wb_get_modes_returns_modes()` and
  `dm_test_wb_get_modes_bounded_by_max()`.
- **5.2 Record:** `git grep` found both registered as `KUNIT_CASE`
  entries in the `amdgpu_dm_wb` suite. KUnit dispatches them through
  `test_case->run_case(test)`. [Suite registration](/home/sasha/linux-cv
  e/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c:419)
  · [KUnit dispatch](/home/sasha/linux-cve/lib/kunit/test.c:435)
- **5.3 Record:** Each case allocates a mock DRM device and virtual
  connector, then invokes the writeback callback directly. The callback
  enumerates modes through `drm_add_modes_noedid(connector, 3840,
  2160)`.
- **5.4 Record:** The normal DRM `GETCONNECTOR` path takes
  `mode_config.mutex` before calling `fill_modes` for a forced probe.
  The probe helper reaches the driver’s `get_modes` callback with that
  locking contract. The verified unlocked path is the KUnit invocation.
  [Connector ioctl](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_connector.c:3545) · [Probe
  helper](/home/sasha/linux-cve/drivers/gpu/drm/drm_probe_helper.c:568)
- **5.5 Record:** A nearby DRM client modeset test already locks around
  probing and unlocks before its assertion. Sibling upstream commit
  `c7a6a646807b3` uses the same mutex around mode insertion in AMD
  connector tests. [Local DRM test precedent](/home/sasha/linux-
  cve/drivers/gpu/drm/tests/drm_client_modeset_test.c:110)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The top-level Makefile agrees. The unlocked calls are
  present at lines **276** and **311**. [First call](/home/sasha/linux-c
  ve/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c:276
  ) · [Second call](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/am
  dgpu_dm/tests/amdgpu_dm_wb_test.c:311)
- **6.2 Record:** The target file matched `HEAD`. Piping the upstream
  diff into `git apply --check --verbose` succeeded for **both hunks**,
  each with a −145-line offset. No backport adjustment is needed.
  Initial temporary-filesystem errors interrupted several read-only
  commands. The tree, history, and applicability checks succeeded on
  retry.
- **6.3 Record:** The path-limited warning and mutex history search
  found no equivalent fix. Direct inspection confirmed both callers
  still omit the lock and the DRM core still checks it.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL for this change.** It touches the AMD
  Display Core writeback unit tests. Kbuild gates the test object on
  `CONFIG_DRM_AMD_DC_KUNIT_TEST`, which depends on AMD DC, KUnit,
  debugfs, and DRM KUnit helpers. [Kconfig](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/Kconfig:68) · [Test
  Makefile](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/tests/Makefile:27)
- **7.2 Record:** The latest 20 path-limited AMD display commits show
  active development, including writeback, tracing, connector, and
  display-timing fixes. The local writeback test file itself has five
  commits in its history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people running the AMD
  display KUnit suite on a kernel built with its dependencies. The
  checkout’s current `.config` disables both KUnit and AMDGPU. I did not
  run the suite locally.
- **8.2 Record:** Either test reaches the warning when enumeration
  successfully creates a mode. It requires no competing thread or
  unusual timing. I found no ordinary unprivileged DRM operation that
  invokes either test case.
- **8.3 Record:** **MEDIUM** with default warning handling, because the
  test emits a kernel warning for each added mode. **CRITICAL to the
  test kernel** when `panic_on_warn=1`, because the warning handler
  calls `panic()`. This conditional consequence is verified in code. An
  observed panic, production display failure, or data loss was not
  established. [Warning handler](/home/sasha/linux-
  cve/kernel/panic.c:528)
- **8.4 Record:** Benefit is concrete for stable test runs, particularly
  those configured to stop at the first warning. Risk is very low
  because the change takes the existing mutex in two mock-device tests,
  with the same lock boundaries used by DRM probing.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the warning in this
  checkout, the direct trigger, the established locking contract,
  independent review, and clean application. The principal limitation is
  test-only reach. Case-specific runtime results, a complete revision
  history, and exhaustive stable-list coverage remain unverified.
- **9.2 Record:** I checked the local stable rules and applied the
  requested criteria. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Both lock pairs satisfy the
  exact DRM check. The commit carries review and testing trailers, with
  testing documented at series level. |
  | Fixes a real bug affecting users | PASS | Running either affected
  KUnit case exercises an unlocked caller on this tree. |
  | Important issue | PASS | Repeated kernel warnings can terminate a
  warning-fatal test run. |
  | Small and contained | PASS | Four additions in two functions in one
  test file. |
  | No new features or APIs | PASS | Uses the existing mutex around
  existing calls. |
  | Applies to the local tree | PASS | Both upstream hunks passed `git
  apply --check`. |

- **9.3 Record:** No device-ID, quirk, DT, build, or documentation
  exception applies.
- **9.4 Record:** Backport `47a84adcade0` as written. It removes a
  verified source of kernel warnings from v7.3.6 test runs at very low
  regression risk.

**YES**

 .../gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c
index 3454cf3714148..5cc8e35e70110 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_wb_test.c
@@ -273,7 +273,9 @@ static void dm_test_wb_get_modes_returns_modes(struct kunit *test)
 	drmm_connector_init(drm, connector, &dm_wb_test_connector_funcs,
 			    DRM_MODE_CONNECTOR_VIRTUAL, NULL);
 
+	mutex_lock(&drm->mode_config.mutex);
 	count = amdgpu_dm_wb_connector_get_modes(connector);
+	mutex_unlock(&drm->mode_config.mutex);
 
 	/* drm_add_modes_noedid should return at least one mode */
 	KUNIT_EXPECT_GT(test, count, 0);
@@ -308,7 +310,9 @@ static void dm_test_wb_get_modes_bounded_by_max(struct kunit *test)
 	drmm_connector_init(drm, connector, &dm_wb_test_connector_funcs,
 			    DRM_MODE_CONNECTOR_VIRTUAL, NULL);
 
+	mutex_lock(&drm->mode_config.mutex);
 	amdgpu_dm_wb_connector_get_modes(connector);
+	mutex_unlock(&drm->mode_config.mutex);
 
 	/* All modes must fit within 3840x2160 */
 	list_for_each_entry(mode, &connector->probed_modes, head) {
-- 
2.53.0

