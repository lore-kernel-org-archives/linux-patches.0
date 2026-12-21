Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875256;
	b=O6x3Q+8SjbPRrCD6y2EKmsr0EtgZ/VqRReN+Xj/8KKU4mMivGMtRX6eSrmDbUoTkaHMW
	 2pZPEYLhpjNAyK0+eSn5hFYCF6sP5HnR2cbSZHM+tBrbSWCDpJCLmk1QgC4eRm8GUnjU5
	 4EswbWNDahvQ1R8LONtVR+JZtMZPsnRJuFfrE1c6Uge6U2gdOFkATPSBWlostXdOYpB5F
	 DN0ucVg0rm2Xd+bwG40N6GSJTdpBCckbqFUq1o6SxVdCdDnz1MbPqNEZat/3L4pB7ZYIM
	 zPZBcZH8C4Kdjs9hBycdPXmoJH1ytBAWX1AH56zi0b7PI4oPgK6tO2N31SYe3VIrSDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Rl3TW7ikMprq76WhEBmJXHztdO6F5/NV1dMwQCkoLec=;
	b=o8QseC03Pwy5encjQ89u/DHkDDj0bLrGz0RxGYlOhE20bwz2+APsEZfm+pGWAQlOhYdG
	 zXSWLf1LqSnpRA6qzx30ta62HpLgL2aTW3U68zWKhm/dv6k8DiKYEtQLsyxQDDHBqX1rS
	 DuwPoYHQr1MRHpgG+V/rDjRQz9auQLIpF/LJCz4hUHUIiEYUSeWgccpSQDRivCcwSc0PC
	 xpH1b7VMXP38YYiqV6oWuq4hGyHczdkckdq6jUDfJqU6lx59UEEn9Q3ccaysTFXSflpSt
	 WuNyLTgOWvV6p+nA+sttxgNYCXvRswFc5p3nX+oJNAOhzMkDj+txJLoQomdpi/uSAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1GDm1iY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF036074D9D;
	Mon, 21 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1GDm1iY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1881F000DA;
	Mon, 21 Dec 2026 17:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875256;
	bh=Rl3TW7ikMprq76WhEBmJXHztdO6F5/NV1dMwQCkoLec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m1GDm1iYeRMh4LpNAhVxD0ATxW8BoI66GptR9IFyDwv2mLrvW7WMbWi1Bswn0Mr8Z
	 +eW/IynM6jqIYERVXq0kIf5K0LsgY95L0KWeBJOG1B0u06h2kPj+1srbwiqgb4Q/WN
	 a1Eh8ySNV4cjMaXUiGtWh9BCNrwoCWj9VGc4qbpmPw2oKL4ysC/kOPJU+BhrIy8+H9
	 TJPpHgw3yOzUm5MtIq/0CBRfw1BUH+gvNBQ06FR/M97QaQndrziP8gP7XgC4BtIguC
	 hibXjZJVFTy42wTN6pPmifSP6Qg7mxW9ki2rB3afRysw/pKBlrh9ksbpQVFmGe7Q8i
	 htGllO3GmhV1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Hung <alex.hung@amd.com>,
	kernel test robot <lkp@intel.com>,
	Jerry Zuo <jerry.zuo@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix amdgpu_dm's kernel-doc warnings
Date: Mon, 21 Dec 2026 12:07:17 -0500
Message-ID: <20261221171316.1184659-1122-sashal@kernel.org>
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

[ Upstream commit 87c0087e8822779ee4445ba73f4be22ea889635c ]

[WHAT]
Document the amdgpu_dm struct members and function parameters reported
by kernel-doc. Convert non-kernel-doc prose comments to regular
comments and clarify the HDMI FRL polling fields.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202609051521.dVjPj9Zw-lkp@intel.com/
Assisted-by: Copilot:GPT-5.6-Luna
Reviewed-by: Jerry Zuo <jerry.zuo@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `87c0087e8822` to the checked-out **v7.3.6**
tree with a small adjustment to the HDMI FRL comments. The tested
backport removes **9 of 11 distinct `kernel-doc` warnings**, puts the
workqueue description on the correct field, and produces identical
preprocessed C for all three headers. The two remaining warnings concern
a separate CRC member-name mismatch. [Tested v7.3.6 patch](/tmp/amdgpu-
kdoc-review.Mv9CPGOs/amdgpu-dm-kernel-doc-v7.3.6.patch)

### Phase 1 — Commit message

- **1.1 Record:** `drm/amd/display` is the subsystem, `Fix` is the
  action, and the stated intent is to correct `amdgpu_dm` kernel-doc
  warnings.
- **1.2 Record:** The complete trailer set is `Reported-by: kernel test
  robot <lkp@intel.com>`, `Assisted-by: Copilot:GPT-5.6-Luna`,
  `Reviewed-by: Jerry Zuo <jerry.zuo@amd.com>`, `Signed-off-by: Alex
  Hung <alex.hung@amd.com>`, `Signed-off-by: George Zhang
  <george.zhang@amd.com>`, `Tested-by: Dan Wheeler
  <daniel.wheeler@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`, and `Closes:` pointing to the [kernel
  test robot report](https://lore.kernel.org/oe-kbuild-
  all/202609051521.dVjPj9Zw-lkp@intel.com/).
- **1.3 Record:** The author describes missing member and parameter
  documentation, a prose comment parsed as kernel-doc, and imprecise FRL
  wording. The message gives no affected version, crash trace, or
  runtime symptom.
- **1.4 Record:** The diff confirms the stated purpose. Every edit is
  inside a comment.

### Phase 2 — Diff

- **2.1 Record:** The upstream patch changes three headers in one driver
  directory. `amdgpu_dm.h` is +6/−1, `amdgpu_dm_irq.h` is +9/−0, and
  `amdgpu_dm_mst_types.h` is +1/−1. Total scope is **+16/−2**.
- **2.2 Record:** In `amdgpu_dm.h`, the patch adds an inline
  `power_module` description and rewords the FRL workqueue description.
  In `amdgpu_dm_irq.h`, it documents `adev` for init, fini, suspend, and
  early resume, and `irq_source` for unregister. In the MST header,
  changing `/**` to `/*` stops kernel-doc from interpreting the Panamera
  detection note as an API description.
- **2.3 Record:** The defect is in documentation extraction. Missing `@`
  entries generate missing-description warnings. The Panamera opener
  sends ordinary prose to the kernel-doc parser. The FRL edit describes
  existing workqueue behavior.
- **2.4 Record:** Running the local checker on the upstream parent and
  result reduced six distinct warnings to zero across the three headers.
  The local FRL layout requires an adjustment, detailed in Phase 6.

### Phase 3 — Git history

- **3.1 Record:** Blame and release-tag ancestry place the original IRQ
  comment blocks at `4562236b3bc0` in v4.15, the Panamera prose at
  `f4f3b7dedbe8` in v6.3, and both the power member (`3c108046e1d6`) and
  the FRL block (`5c9b8b27a883`) in v7.2. All four commits are ancestors
  of local `HEAD`. These dates establish when the relevant source
  appeared. The first checker version to warn is unverified.
- **3.2 Record:** There is no `Fixes:` trailer to follow.
- **3.3 Record:** The relevant preceding upstream change is
  `5119c2114595`. It separately documented the FRL workqueue, delayed
  work, and delay, documented `power_module` in the main struct comment,
  and corrected the CRC member name. Local `HEAD` lacks that commit and
  retains the older FRL block.
- **3.4 Record:** Alex Hung is a recurring AMD Display contributor. The
  path-limited author history includes display fixes and KUnit work,
  including `41b495570564` and `1cdb23735d50`. The local `MAINTAINERS`
  entry names Harry Wentland and Leo Li for AMD Display Core and Alex
  Deucher for the broader AMDGPU driver.
- **3.5 Record:** The upstream FRL hunk assumes the comment layout from
  `5119c2114595`. The tested backport incorporates the three relevant
  field descriptions directly. It requires no separate commit or driver-
  code change.

### Phase 4 — Mailing list and report

- **4.1 Record:** `b4 dig` returned server errors. A Lore lookup with
  `lei` recovered George Zhang’s September 16 submission, and its stable
  patch ID matched the commit exactly. The subject search found one
  submission. The archived thread had no patch-specific reply,
  objection, or request for changes. [Original
  submission](https://lore.kernel.org/amd-
  gfx/20260916175301.368306-26-george.zhang@amd.com/)
- **4.2 Record:** The submission went to `amd-gfx` and copied both
  listed Display Core maintainers, reviewer Jerry Zuo, and tester Dan
  Wheeler. Wheeler’s cover-letter reply reported testing the series on
  two APU and two discrete-GPU systems. That was series-level hardware
  testing. [Submission](https://lore.kernel.org/amd-
  gfx/20260916175301.368306-26-george.zhang@amd.com/) · [Test
  report](https://lore.kernel.org/amd-gfx/DS0PR12MB6534D6F491DC5A36670EF
  A3E9C842@DS0PR12MB6534.namprd12.prod.outlook.com/)
- **4.3 Record:** The robot’s `htmldocs` report lists missing
  descriptions for `power_module` and FRL members. Its newly flagged
  diagnostic concerns a `STATIC_IFN_KUNIT` declaration in
  **`amdgpu_dm_irq.c`**. This header patch does not fix that diagnostic.
  The report identifies one automated reporter and gives no end-user
  failure count. [Original report](https://lore.kernel.org/oe-kbuild-
  all/202609051521.dVjPj9Zw-lkp@intel.com/)
- **4.4 Record:** This was patch **25/64** in an AMD Display batch. The
  isolated application and checker tests establish that the surrounding
  driver and KUnit patches are unnecessary for this backport. [Series
  cover letter](https://lore.kernel.org/amd-
  gfx/20260916175301.368306-1-george.zhang@amd.com/)
- **4.5 Record:** The stable archive searches found no matching
  nomination or objection. The decision rests on the local test results.

### Phase 5 — Code semantics

- **5.1 Record:** Five declaration comments change. The functions are
  `amdgpu_dm_irq_init`, `amdgpu_dm_irq_fini`,
  `amdgpu_dm_irq_unregister_interrupt`, `amdgpu_dm_irq_suspend`, and
  `amdgpu_dm_irq_resume_early`. No function body changes.
- **5.2 Record:** `amdgpu_dm_init` and `amdgpu_dm_fini` call the IRQ
  init and fini functions. `dm_suspend` and `dm_resume` call the
  respective suspend and early-resume functions. The AMD Display search
  found direct unregister calls in the IRQ KUnit tests. [Lifecycle
  callers](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:482) ·
  [Unregister test](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/am
  dgpu_dm/tests/amdgpu_dm_irq_test.c:848)
- **5.3 Record:** The implementations confirm the parameter
  descriptions. Init allocates workqueues, fini releases them,
  unregister uses `irq_source` to locate a handler, and suspend and
  early resume call `amdgpu_dm_irq_set`. The FRL caller passes `_wq`,
  `_work`, and `_delay_ms` separately to `queue_delayed_work`,
  confirming their distinct roles. [IRQ
  implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c:341) · [FRL
  polling call](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c:3194)
- **5.4 Record:** The warning is reachable by running `scripts/kernel-
  doc` on the headers, with no GPU or privileged operation. The display-
  manager documentation explicitly extracts `amdgpu_dm.h`.
  [Documentation entry point](/home/sasha/linux-
  cve/Documentation/gpu/amdgpu/display/display-manager.rst:11)
- **5.5 Record:** Neighboring IRQ declarations already use `@adev`. Some
  corresponding `.c` definitions also document the parameter. The
  separate header comments still produce their own warnings when
  checked. [IRQ header](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h:64)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile agrees. All referenced fields,
  declarations, and the Panamera comment exist. The local checker
  reproduced eleven distinct warnings across these headers.
- **6.2 Record:** Plain `git apply --check` rejected the upstream FRL
  hunk. A three-way merge succeeded mechanically but left “Workqueue for
  HDMI FRL status polling” attached to `@hdmi_frl_status_polling_work`,
  the delayed-work field. The tested adaptation uses upstream’s separate
  descriptions for `_wq`, `_work`, and `_delay_ms`. It applies cleanly
  to v7.3.6. [Local FRL layout](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:731)
- **6.3 Record:** The local annotations and checker output confirm that
  an equivalent fix is absent. The adapted patch leaves two diagnostics
  from one pre-existing discrepancy: the comment names
  `dm_boot_time_crc_info`, while the member is `boot_time_crc_info`.
  [CRC annotation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h:740)

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** subsystem, AMDGPU Display Core. The
  affected output is developer documentation for the display manager.
- **7.2 Record:** The last twenty local display-subtree commits show
  active maintenance, including IRQ-adjacent, timing, and tracing fixes.
  The three-header history separately identifies the comment-layout
  difference relevant here.

### Phase 8 — Impact and risk

- **8.1 Record:** The beneficiaries are documentation readers,
  developers, and CI jobs checking these headers.
- **8.2 Record:** The diagnostics reproduce on each direct checker run
  against the original headers. The trigger requires neither AMD
  hardware nor a timing window.
- **8.3 Record:** **LOW severity.** Ordinary `kernel-doc -none` exits
  successfully with warnings. `-Werror` exits 3 on the original headers
  and still exits 3 on the adapted headers because of the two CRC
  diagnostics. The adapted patch does resolve all five IRQ parameter
  warnings and the malformed Panamera-comment warning.
- **8.4 Record:** **Modest benefit, very low regression risk.** Nine
  diagnostics disappear, and generated documentation gains accurate
  descriptions. Preprocessor output is byte-identical for each
  original/adapted header pair.

### Phase 9 — Decision

- **9.1 Record:** Evidence for inclusion is a reproducible documentation
  defect, a reviewed upstream change, a tested local adaptation, and
  identical C output. The limitations are the FRL context mismatch, the
  two remaining CRC diagnostics, and the separate `.c` warning in the
  robot report. A full HTML build and hardware test of the local
  adaptation were not performed.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:12)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Checked the field roles,
generated documentation, warning counts, and preprocessed headers. |
| Fixes a real problem | PASS | Nine reproduced diagnostics disappear in
v7.3.6. |
| Important runtime or build issue | FAIL | Low-severity documentation
issue. No production build failure or runtime failure was established. |
| Small and contained | PASS | Three headers. Upstream is +16/−2. The
adaptation is +28/−4 and 83 lines counting hunk context. |
| No new feature or API | PASS | All three headers produce identical
preprocessed C. |
| Applies to the local tree | PASS | The linked standalone adaptation
passed `git apply --check` and an actual application to copies of the
v7.3.6 headers. |

- **9.3 Record:** The **documentation-fix exception** applies. The
  measurable benefit is accurate generated member documentation and
  fewer checker diagnostics.
- **9.4 Record:** Backport the tested adaptation to v7.3.6. A mechanical
  cherry-pick leaves the workqueue description on the wrong field.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | A path-limited subject lookup found `87c0087e8822` on
`origin/master`. `git show` verified the subject, author, body, and
trailers. |
| 2 | Inspected every hunk, checked `--numstat` and `git diff --check`,
and ran the local parser on upstream parent/result headers. Distinct
warnings fell from 6 to 0. |
| 3 | Ran bounded blame on all three headers, inspected the originating
commits and `5119c2114595`, checked ancestry against adjacent release
tags and `HEAD`, and reviewed path-limited file, function, and author
history. |
| 4 | `b4 dig -c`, `-a`, `-w`, and a direct retry returned server
errors. Direct Lore web fetches also failed. Two broad mail queries
timed out. Narrow `lei` queries recovered the original patch, full
66-message series thread, recipient list, test reply, and robot report.
`git patch-id --stable` matched the posting to the commit. Scoped stable
searches returned no match. |
| 5 | Semantic-index tools were unavailable. `git grep`, implementation
reads, the FRL call site, and the documentation directive verified
callers, callees, field roles, and the warning trigger. |
| 6 | Checked `git describe`, Makefile version, local annotations,
recent header history, direct application, and three-way results. The
warning counts were 11 at `HEAD`, 4 after mechanical three-way
application, and 2 with the supplied adaptation. |
| 7 | Checked the AMD Display Core and AMDGPU `MAINTAINERS` entries and
the last twenty local display commits. |
| 8 | Ran ordinary and strict `kernel-doc`, inspected generated
reStructuredText, and compared preprocessed output for all three
headers. A temporary sandbox startup failure was recovered and the
comparison completed. |
| 9 | Applied the supplied patch with whitespace errors enabled to clean
header copies. All three outputs matched the tested files byte-for-byte.
The checkout’s three headers remained unmodified. Full `htmldocs`, a
full kernel build, local hardware testing, and the first release of the
checker to emit these warnings are unverified. |

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h        | 7 ++++++-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h    | 9 +++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.h  | 2 +-
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index e550e7b5de475..f1c133b5cc7a1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -590,6 +590,11 @@ struct amdgpu_display_manager {
 	struct amdgpu_dm_backlight_caps backlight_caps[AMDGPU_DM_MAX_NUM_EDP];
 
 	struct mod_freesync *freesync_module;
+	/**
+	 * @power_module:
+	 *
+	 * Power management module.
+	 */
 	struct mod_power *power_module;
 	struct hdcp_workqueue *hdcp_workqueue;
 
@@ -731,7 +736,7 @@ struct amdgpu_display_manager {
 	/**
 	 * @hdmi_frl_status_polling_wq:
 	 *
-	 * workqueue for 200ms frl status polling
+	 * Workqueue for HDMI FRL status polling.
 	 */
 	struct workqueue_struct *hdmi_frl_status_polling_wq;
 	/**
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
index bc16ecc67329c..6ba567df5f0ab 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
@@ -44,6 +44,8 @@ enum dmub_notification_type;
  *
  * This function should be called exactly once - during DM initialization.
  *
+ * @adev: AMDGPU device.
+ *
  * Returns:
  *	0 - success
  *	non-zero - error
@@ -55,6 +57,8 @@ int amdgpu_dm_irq_init(struct amdgpu_device *adev);
  *
  * This function should be called exactly once - during DM destruction.
  *
+ * @adev: AMDGPU device.
+ *
  */
 void amdgpu_dm_irq_fini(struct amdgpu_device *adev);
 
@@ -82,6 +86,7 @@ void *amdgpu_dm_irq_register_interrupt(struct amdgpu_device *adev,
  *	by amdgpu_dm_irq_register_interrupt().
  *
  * @adev: AMD DRM device.
+ * @irq_source: IRQ source to unregister.
  * @ih_index: irq handler index which was returned by
  *	amdgpu_dm_irq_register_interrupt
  */
@@ -126,6 +131,8 @@ void amdgpu_dm_hpd_fini(struct amdgpu_device *adev);
 /**
  * amdgpu_dm_irq_suspend - disable ASIC interrupt during suspend.
  *
+ * @adev: AMDGPU device.
+ *
  */
 void amdgpu_dm_irq_suspend(struct amdgpu_device *adev);
 
@@ -133,6 +140,8 @@ void amdgpu_dm_irq_suspend(struct amdgpu_device *adev);
  * amdgpu_dm_irq_resume_early - enable HPDRX ASIC interrupts during resume.
  * amdgpu_dm_irq_resume - enable ASIC interrupt during resume.
  *
+ * @adev: AMDGPU device.
+ *
  */
 void amdgpu_dm_irq_resume_early(struct amdgpu_device *adev);
 void amdgpu_dm_irq_resume_late(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.h
index 2ae9d4b88888f..0132f737c137c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.h
@@ -37,7 +37,7 @@
 
 #define DP_BRANCH_VENDOR_SPECIFIC_START 0x50C
 
-/**
+/*
  * Panamera MST Hub detection
  * Offset DPCD 050Eh == 0x5A indicates cascaded MST hub case
  * Check from beginning of branch device vendor specific field (050Ch)
-- 
2.53.0

