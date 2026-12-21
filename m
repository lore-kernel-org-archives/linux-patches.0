Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874885;
	b=vKWxOhIUTr/FfVGzTSsauc/3RBvqTFllg/oxNPKn5L17/mQVDvsP0zefh7VZedGN3Ova
	 penyCym86bM8hPXxIW2I+xX2CpDgHSSCs0OwLi/ixbBeTJnST4u0bES05Cv63UUGWm1rT
	 tMlqd75lIsAR1k73O1X1IvfU3F0rlOvx02jXgRtArqv3es+4eqnsFxRpM1elZk923SFga
	 y2DTEh4o5w7YdQIMxknnM8RUj21sSxSDc7XW/aTrXqEP1jZ5MUeb25s5WI8RZiDyPcZpq
	 n2hWcg3Yrndbtn9Nte0AFduSnSF1PU9PecwIP+MkOgHfj95x4WeQGMTtjId/Z5CvEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=n6qdzVZi+JP6NZYjCp1JvFiqQpnuPtg0NprdJpUoHW0=;
	b=xvawgwy5K5T+EUFoPsXqdiFG+qKsaeif1tPULth+EN/6UsoU4ZsrxI99q2WRcrc5FeTo
	 OR2NiWF84OsYi+lPH1ifqiQqOAi8gGqz8R6MmPwzOYBkptjv+1+JwNjIOEXsgd2hJK0Wj
	 UZi2nwJbR00rDHwENka8jC4O++qXkFSMjJ4fkZuNCSr67Zo67/B+RfAYascxZWepEsaos
	 DU2vi3R/5t/2wfXVDPa9AT0GmNo2A4dPdaLuPDqiH1L0nH4R1EszXRKK3r6i+vEuD3DXO
	 kDUF1XmkpETTbHhjNUMwYjIXs488y98XJ+KS79P+fZnfde3YWAB5SBD7wtpTc0SALpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFSJ+Jw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178F360C0449;
	Mon, 21 Dec 2026 17:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFSJ+Jw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89EA1F000DA;
	Mon, 21 Dec 2026 17:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874884;
	bh=n6qdzVZi+JP6NZYjCp1JvFiqQpnuPtg0NprdJpUoHW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFSJ+Jw5as8p8IhTtPFeWd1Gr8XPWbIrG29PF7IaNYTFOi6PtSaahf+Jmleih2n8+
	 lbGP2ToQcfxLuskOnx5nhHfMjsRp0mgJ4O8xpHKDNCAZS4nNGT8im/UmJFeHt0tDbv
	 7HhTrvCPK5PufFyNcWOIgV8Zw5u+u2AqtoCHjzV82YHs2SwQtGANUYk41OJIBsjLZt
	 qjqE9I1bXM6thGcFw9XGBTLNsNTW0LQGxb21mD+dm2YL4lSl0qPkAvuDxcVowyiRES
	 aAmdJsVuD4mDIdHmhA8gn38IhIWEGv2Sa5+wGPpnfLMDEv0q5S6INn5L9UhnCf+6a8
	 CGW1nG9RGGpCA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gabe Teeger <gabe.teeger@amd.com>,
	Matthew Stewart <matthew.stewart2@amd.com>,
	Chenyu Chen <chen-yu.chen@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Bound DSC power gating loop by num_dsc
Date: Mon, 21 Dec 2026 12:03:52 -0500
Message-ID: <20261221171316.1184659-917-sashal@kernel.org>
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

From: Gabe Teeger <gabe.teeger@amd.com>

[ Upstream commit ad726d863900eb0de0f03fae5b9cabd214263343 ]

pg_cntl42_dsc_pg_status(i) should be bounded by the number of dsc,
which is different from the number of DPP on dcn42b.

Reviewed-by: Matthew Stewart <matthew.stewart2@amd.com>
Signed-off-by: Gabe Teeger <gabe.teeger@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ad726d863900` to the checked-out v7.3.6 tree.** DCN42B has
four display pipes and three Display Stream Compression (DSC) engines.
During hardware initialization and D0 resume, the local driver queries
DSC instance 3. Its register-table entry is zero, so the normal
register-read path reads GPU register offset zero and records the result
as the power state of a nonexistent engine. The four-line fix removes
that access and applies cleanly. [DCN42B resource
counts](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resource/dc
n42b/dcn42b_resource.c:745) · [Register table](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h:41) · [DSC
status reader](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c:79)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`. Action verb `Bound`. The
  stated intent is to limit DSC power-status queries to the number of
  DSC engines.
- **1.2 Record:** All five trailers, in order, are `Reviewed-by: Matthew
  Stewart <matthew.stewart2@amd.com>`, `Signed-off-by: Gabe Teeger
  <gabe.teeger@amd.com>`, `Signed-off-by: Chenyu Chen <chen-
  yu.chen@amd.com>`, `Tested-by: Daniel Wheeler
  <daniel.wheeler@amd.com>`, and `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`.
- **1.3 Record:** The author identifies the root cause as the different
  DSC and DPP counts on DCN42B. The message gives no kernel version,
  user-visible symptom, crash trace, or reproducer.
- **1.4 Record:** “Bound” describes a hardware-access correctness fix.
  The local capability and register tables independently confirm the
  error.

### Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c`, with **4
  additions and 0 deletions**. `pg_cntl42_init_pg_status()` is the only
  function changed.
- **2.2 Record:** The first hunk includes `resource.h`, which defines
  `struct resource_caps`. The second ends the HUBP/DPP loop after its
  per-pipe work and gives the DSC status read and cache update their own
  `num_dsc` loop. This changes normal initialization.
- **2.3 Record:** The fourth iteration selects the explicit `case 3` for
  `DOMAIN19_PG_STATUS`. DCN42B omits that register from its static
  table. Index 3 fits the six-element software array, so the
  demonstrated fault is the wrong register read and the resulting state
  recorded for DSC3. [Status switch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c:83) ·
  [Cache declaration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/inc/hw/pg_cntl.h:35)
- **2.4 Record:** Regression risk is low. The new bound matches DSC
  object construction. On plain DCN42, pipe fuses can reduce
  `pipe_count` while the driver still constructs DSCs up to `num_dsc`.
  The separate loop follows the resource model in that case too. [DCN42
  pipe fuses](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resou
  rce/dcn42/dcn42_resource.c:1997) · [DSC
  construction](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/res
  ource/dcn42/dcn42_resource.c:2334)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the shared loop to `bd096a56da7c`,
  first released in v7.1. `a3d3758b2ee1` introduced the four-pipe,
  three-DSC resource table, and `0a5e0416e191` wired DCN42B into Display
  Core. Both first appeared in v7.2 and are ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` target. Blame and
  release-tag ancestry establish the history above.
- **3.3 Record:** Local file history includes changes to DSC clock
  handling (`7874b9d6c59d`) and power-gating skip logic
  (`19e01bbaa1e5`). The original initialization loop survives both. The
  candidate was posted as patch 43 of 66.
- **3.4 Record:** Gabe Teeger is a recurring AMD display contributor
  whose local history includes DCN42B clock and power-management
  changes. Reviewer Matthew Stewart authored the DCN42B resource-table
  commit. Alex Deucher is listed as an AMDGPU maintainer.
- **3.5 Record:** The immediately preceding upstream commit,
  `b788a0cfb256`, enables power gating by default on DCN42B. It is
  absent from local `HEAD` and **is not a prerequisite**. The local
  `ignore_pg` setting guards power transitions. The hardware
  initialization path calls `init_pg_status` whenever the controller and
  callback exist. [Initialization call](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c:300)

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig`, including `-a` and `-w`, returned server
  errors. The archive mirror yielded the September 8 submission. Its raw
  email and the Git commit have the same patch ID,
  `81f2baa3d329e3ea9c5fcba306f02c430caa858c`. The exact-subject archive
  search returned one posting, and the thread shows zero direct replies
  to patch 43. I found no later revision, objection, or requested
  change. [Original patch email](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260908113338.2433445-44-chen-yu.chen@amd.com/)
- **4.2 Record:** The patch went to `amd-gfx`, with both listed Display
  Core maintainers, Harry Wentland and Leo Li, copied. Matthew Stewart
  supplied the review. Daniel Wheeler reported testing the series on two
  APU and two discrete-GPU systems, including DSC display configurations
  and suspend/resume. The report does not identify a DCN42B test
  machine. [Patch recipients](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260908113338.2433445-44-chen-yu.chen@amd.com/) · [Test
  report](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151294.html)
- **4.3 Record:** No `Reported-by:` or bug-report link appears in the
  commit. I found no separate report establishing a visible display
  failure or an affected-user count.
- **4.4 Record:** Patch 42 changes power-gating defaults. Patch 43
  corrects status enumeration. The local call path and clean-apply check
  establish that patch 43 stands alone. [Series cover
  letter](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg150888.html)
- **4.5 Record:** Stable-archive searches for the subject and
  `pg_cntl42_dsc_pg_status` returned no matches. I found no stable-
  specific nomination or objection.

### Phase 5 — Code semantics

- **5.1 Record:** The changed function is `pg_cntl42_init_pg_status()`.
  Its DSC status helper is unchanged.
- **5.2 Record:** `pg_cntl42_create()` installs the initializer in the
  controller function table. DCN42B inherits `dcn42_init_hw()`, which
  invokes that callback. [DCN42B sequencer setup](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_init.c:12)
- **5.3 Record:** The initializer queries HPO, I/O clocks, DIO, memory,
  HUBP/DPP, DSC, and plane/OTG status. The affected call goes through
  `pg_cntl42_dsc_pg_status()` → `REG_GET` → `generic_reg_get()` →
  `dm_read_reg_func()`. With the optional address-zero diagnostic
  disabled by default, the read proceeds to `cgs_read_register()`.
  [Register helper](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dc_helper.c:128) · [Register
  accessor](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:6676)
- **5.4 Record:** At bring-up, `dm_hw_init()` → `amdgpu_dm_init()` →
  `dc_hardware_init()` reaches `dcn42_init_hw()`. On resume,
  `dm_resume()` → `dc_set_power_state(D0)` reaches the same initializer.
  Neither path requires an active DSC stream. [Bring-up
  call](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:692) · [D0
  call](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/core/dc.c:6514)
- **5.5 Record:** DCN42 DSC power-up and power-down loops already use
  `num_dsc`, as does DCN42B DSC creation. DCN35 has a similar combined
  initialization loop. I did not establish a count mismatch there.
  [Power-down loop](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c:887) ·
  [DCN42B DSC creation](/home/sasha/linux-cve/drivers/gpu/drm/amd/displa
  y/dc/resource/dcn42b/dcn42b_resource.c:2310)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out file contains the original
  `pipe_count` loop, and the DCN42B constructor sets four pipes and
  three DSCs.
- **6.2 Record:** `HEAD` and the candidate’s parent have the identical
  affected-file blob, `2c87e33e909ee`. `git apply --check --verbose`
  passed. The patched translation unit also compiled against the local
  headers in an isolated single-object check.
- **6.3 Record:** The local file history and source show no equivalent
  correction. The existing DCN42B register-table fixes leave the
  erroneous fourth query reachable.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, hardware-specific.** The affected code
  belongs to AMDGPU Display Core. The DCN42 power-controller object is
  built under `CONFIG_DRM_AMD_DC_FP`. [Build rule](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/pg/Makefile:26)
- **7.2 Record:** The local subsystem is active. Its most recent 20
  commits include DCN42 bandwidth, register-access, resume, and display
  sequencing fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is systems using the
  DCN42B display path. The assessment applies to configurations that
  build and use that driver.
- **8.2 Record:** Hardware initialization or D0 resume suffices. The
  fourth iteration follows deterministically from the local counts. No
  timing race is required, and I verified no direct unprivileged syscall
  trigger.
- **8.3 Record:** **MEDIUM.** The concrete failure is a read at the
  wrong GPU register offset and a cached power status for an absent
  engine. A panic, hang, corruption, or visible display outage remains
  unverified.
- **8.4 Record:** The benefit outweighs the low regression risk. The fix
  eliminates a repeatable invalid hardware query while preserving all
  four HUBP/DPP queries. A callback test using both initializer bodies
  confirmed the exact indices visited.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a reachable local
  defect, the missing register entry, an exact preimage match, the
  successful object build, focused callback testing, and upstream review
  and series testing. The limits are the hardware-specific scope and the
  lack of a documented end-user symptom or identified DCN42B hardware
  test.
- **9.2 Record:** The six stable criteria evaluate as follows.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The bound matches resource
  construction. The callback test verifies coverage, and AMD tested the
  series. |
  | Fixes a real bug | PASS | The existing fourth iteration requests
  status from an absent DSC register. |
  | Important issue | PASS | A routine hardware-initialization path
  reads the wrong GPU register. Severity is medium. |
  | Small and contained | PASS | Four added lines, one file, one
  function’s behavior. |
  | No new feature or API | PASS | The change uses an existing
  capability field and preserves the callback interface. |
  | Applies to this tree | PASS | Identical preimage, successful apply
  check, successful object compilation. |

- **9.3 Record:** This is a hardware-specific correctness fix in an
  existing driver. It qualifies under the ordinary real-bug criterion
  without an exception.
- **9.4 Record:** Backport the candidate alone to v7.3.6.

### Verification

- **Phase 1:** `git show --format=fuller` verified the subject, author,
  body, and complete trailer list.
- **Phase 2:** Git blob diff, `--numstat`, and source inspection
  verified both hunks, the register switch, `MAX_PIPES`, both capability
  tables, and DSC construction.
- **Phase 3:** Line-limited `git blame`, path-limited file and author
  logs, `git show`, release-tag ancestry checks, and `MAINTAINERS`
  verified the origin, related commits, contributor roles, and
  independent applicability.
- **Phase 4:** Retried `b4` against lore and the mirror. Manual
  retrieval recovered the raw patch, recipients, thread, and test reply.
  `git patch-id --stable` matched email to commit. Subject, function,
  and stable-list searches established the archive findings above.
- **Phase 5:** `git grep`, `rg`, and source reads traced the
  constructor, callback assignments, bring-up and resume callers,
  register accessor, and sibling loops. Semcode was unavailable.
- **Phase 6:** Checked the Makefile version, `git describe`, `rev-
  parse`, file hashes, file history, `git diff --check`, and `git apply
  --check`. The patched file compiled to an x86-64 object containing
  `pg_cntl42_init_pg_status`. The checkout’s `.config` disables AMDGPU,
  so the isolated compilation explicitly enabled the Display Core flags.
- **Phase 7:** Inspected the display and power-controller Makefiles,
  `MAINTAINERS`, and the last 20 path-limited display commits.
- **Phase 8:** Compiled and ran the original and patched initializer
  bodies with instrumented status callbacks. For four pipes and three
  DSCs, DSC calls fell from four to three while HUBP/DPP calls stayed at
  four. Four pipes and four DSCs produced four calls in both versions.
  With three pipes and four DSCs, the patched version queried all four
  DSCs. These were callback tests without physical hardware.
- **Phase 9:** Checked the findings against the [local stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8). The decision rests on the verified invalid register
  access. Hardware-specific test coverage, downstream symptoms, and
  affected-user counts remain unverified.

**YES**

 drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
index 2c87e33e909ee..79f1b79eacc24 100644
--- a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
+++ b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
@@ -6,6 +6,7 @@
 #include "core_types.h"
 #include "dcn42_pg_cntl.h"
 #include "dccg.h"
+#include "resource.h"
 
 #define TO_DCN_PG_CNTL(pg_cntl)\
 	container_of(pg_cntl, struct dcn_pg_cntl, base)
@@ -582,7 +583,10 @@ void pg_cntl42_init_pg_status(struct pg_cntl *pg_cntl)
 		block_enabled = pg_cntl42_hubp_dpp_pg_status(pg_cntl, i);
 		pg_cntl->pg_pipe_res_enable[PG_HUBP][i] = block_enabled;
 		pg_cntl->pg_pipe_res_enable[PG_DPP][i] = block_enabled;
+	}
 
+	/* DSC count can be lower than pipe count (e.g. DCN42B has 4 pipes, 3 DSCs) */
+	for (i = 0; i < (unsigned int)pg_cntl->ctx->dc->res_pool->res_cap->num_dsc; i++) {
 		block_enabled = pg_cntl42_dsc_pg_status(pg_cntl, i);
 		pg_cntl->pg_pipe_res_enable[PG_DSC][i] = block_enabled;
 	}
-- 
2.53.0

