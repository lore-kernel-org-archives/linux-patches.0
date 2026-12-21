Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874755;
	b=vws0arWAiSFko/DJRECjPacKxf4lwFEM2eOn29UvokMcHj4vP2UQkDk8X3xhsxXNvM6x
	 Mtdwq05+cwUSJ+jl2ktAYhd3LUTIiKB6pRsggdS5PA3eYNM4M43FMhTwB6U5zKGiUrdhU
	 snJmeuQxjkK8L3SoZE2xwLppZyUa+uat8EaOF0KsQ+QDN9xeaEFmk7TW4lnrnkUxePQoW
	 WmVgYwBm1MKdWvhen4Z3evCAaMwarZ+n0JJJFDxuKFfFj73/WTToBdpZAd542q9lauizn
	 zr4WmHkoH96HGmo+WVCrEtMgYk99yo7Vd0mLo6CwqjxWeAcB44iw22HeBDd+JGGZcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=T1X+Pfd4i8gD5Oh83++IiyodPwnQXRmSCbJoCBqjrRs=;
	b=aoDMYmQCh22KZ+SDrEWrWFRp5IwlapzyHSq5eOBs0UHP3SiNsTUw69Kx8Cx9lHfiNUvc
	 O3vOP9cyHwLUHJeo8W4odLlNX+//GYbEWa53N+rOZX/oMe73BwbNr/T1OvyvAM6OMbZts
	 yxmZW4TqwKkwht8wtgtlg4KRwb2fn3+GjVZ39NHrMz55lqG0G8O8lRT4+haurML+D+jFD
	 ex+U7sKIA8ri/EW5D1UpJArWN20kiQdyPRIkrNBKKokButlB1mDD/ABfCXgm0lz3Y9Yy8
	 Q+QDChvVKGWmYHZDgddGzW5tGYuqsBUdHMzI6w2zM7B3uZ28HG1Bl9Hyb5EORZMIRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jloWQNvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8307060B8337;
	Mon, 21 Dec 2026 17:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jloWQNvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9A01F000E7;
	Mon, 21 Dec 2026 17:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874755;
	bh=T1X+Pfd4i8gD5Oh83++IiyodPwnQXRmSCbJoCBqjrRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jloWQNvVr1qzOMzZirpl3v/JwSrjRy0SnY7L7KPPqmVgOBt0d0YqnMle+C8YMyNnb
	 5ZeEMHrAmLT5pNhnMpBJLixL7WQxZXwJq8dYtHGV4bdTmWJZ0UQAluxoWipoiRtDoO
	 4XrddcaDOlQFjQfVG72Gjca7RCyeIcUbvumn9YPMPhPYdR98wOo+VZhmw0fNxvUlap
	 jARPYh9Yuzx+lubgTRyxVV33wedjcLcBbndVgTvPPGdEYK91SQVp1I6nu6sXetf5V3
	 9Mu8ILuRiCzy/jB5Lcq2v0hm0G4c/zFwbMmEH9cWhw/EOEsj8pJlXdjyYEhxyKbBSo
	 jNtdzsqirQSFw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nevenko Stupar <Nevenko.Stupar@amd.com>,
	Sridevi Arvindekar <sridevi.arvindekar@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
	Ray Wu <ray.wu@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amd/display: Fix DC Hub reference frequency assert range
Date: Mon, 21 Dec 2026 12:02:37 -0500
Message-ID: <20261221171316.1184659-842-sashal@kernel.org>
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

From: Nevenko Stupar <Nevenko.Stupar@amd.com>

[ Upstream commit ab796810df23c4c0b68db0b462b6609977b024fe ]

[Why & How]
The DC Hub reference frequency valid range was asserted incorrectly.
Correct the range to 20 to 50 MHz and update the comment accordingly.

Reviewed-by: Sridevi Arvindekar <sridevi.arvindekar@amd.com>
Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Nevenko Stupar <Nevenko.Stupar@amd.com>
Signed-off-by: Ray Wu <ray.wu@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ab796810df23` to the checked-out v7.3.6 tree.** The AMD
display driver can issue a kernel warning during hardware initialization
or resume for a valid DC Hub reference frequency from 20 MHz up to, but
excluding, 40 MHz. It also misses invalid frequencies above 50 MHz
through 60 MHz. The patch corrects both comparisons, applies cleanly,
and matches the limits already used by two sibling implementations. I
verified the warning path and tested the boundaries with simulated
register values. I found no field report attributable specifically to
this range check.

### Phase 1 — Commit message

- **1.1 Record:** `drm/amd/display` is the subsystem, `Fix` is the
  action, and the stated intent is to correct the DC Hub reference-
  frequency assertion.
- **1.2 Record:** The commit has six trailers, in order.

  | Trailer | Value |
  |---|---|
  | `Reviewed-by` | Sridevi Arvindekar `<sridevi.arvindekar@amd.com>` |
  | `Reviewed-by` | Dillon Varone `<dillon.varone@amd.com>` |
  | `Signed-off-by` | Nevenko Stupar `<Nevenko.Stupar@amd.com>` |
  | `Signed-off-by` | Ray Wu `<ray.wu@amd.com>` |
  | `Tested-by` | Dan Wheeler `<daniel.wheeler@amd.com>` |
  | `Signed-off-by` | Alex Deucher `<alexander.deucher@amd.com>` |

  There is no `Fixes`, `Reported-by`, `Acked-by`, `Link`, or `Cc`
  trailer.
- **1.3 Record:** The author identifies the incorrect limits and gives
  the valid range as 20–50 MHz. The message supplies no affected board,
  kernel version, trace, or reproduction procedure. The warning behavior
  is established by the local code. [Original
  submission](https://www.mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg150505.html)
- **1.4 Record:** This is an explicit logic fix. The comment edit
  accompanies a change to the condition that invokes
  `ASSERT_CRITICAL(false)`.

### Phase 2 — Diff

- **2.1 Record:** One file, one function, one hunk, **+2/−3**. The only
  modified function is `hubbub2_get_dchub_ref_freq()`. [Local
  function](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c:560)
- **2.2 Record:** With the global timer enabled, the function computes
  the hub frequency from the DCCG reference and halves it when `ref_div
  == 2`. It then checks the computed value. The hunk changes the
  accepted interval from **40,000–60,000 kHz** to **20,000–50,000 kHz**,
  inclusive. Both versions return the same computed frequency. The
  timer-disabled branch has its own assertion.
- **2.3 Record:** The bug is incorrect range validation. For example,
  the old check warns at 24,000 kHz and accepts 55,000 kHz. The
  corrected check accepts 24,000 kHz and warns at 55,000 kHz. Both
  accept exactly 50,000 kHz.
- **2.4 Record:** The patch changes two constants and their comment. It
  adds no register write, locking, allocation, or interface change. The
  material regression consideration is the newly emitted warning for
  values above 50 MHz through 60 MHz. AMD’s stated upper limit and the
  local sibling implementations support that behavior.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the old comparison and its comment to
  `bbeb64d0eb78` (“drm/amd/display: Add DCN2 HUBP and HUBBUB”). Ancestry
  checks place its first mainline release at **v5.3** and confirm it is
  in the local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected the
  blame-identified introducing commit directly and confirmed that it
  contained the 40,000–60,000 comparison.
- **3.3 Record:** The current-path history includes the HUBBUB directory
  move `f9c7818c9d653`, VA page-table work `4002a6c55e990`, return
  validation `673f816b9e1e9`, and narrowing-warning work
  `f4cdbb5d54057`. The original comparison survived these changes. The
  candidate was submitted in a batch and applies independently.
- **3.4 Record:** Nevenko Stupar is a recurring AMD Display Core
  contributor. The path-limited author log includes DML work
  `6a45e909c65a8` and a DCN401 fix `5dd63a0bfce52`. The local
  `MAINTAINERS` file lists Harry Wentland and Leo Li for AMD Display
  Core and Alex Deucher among the AMDGPU maintainers. [Display Core
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) · [AMDGPU
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** No prerequisite was identified. The candidate is in
  the local Torvalds `origin/master` history, and the entire target file
  at v7.3.6 is byte-identical to the candidate’s parent version.

### Phase 4 — Mailing list

- **4.1 Record:** The default `b4 dig` lookups encountered server
  errors. I recovered the original message from a public-inbox mirror
  and verified that its Git patch ID matches the commit. The subject
  search returned one revision. The 42-message series thread contains no
  direct reply to patch 24, no objection to it, and no stable nomination
  for it. [Original message and thread](https://lore-
  kernel.gnuweeb.org/amd-gfx/20260902050411.3473916-25-ray.wu@amd.com/)
- **4.2 Record:** The raw message was addressed to `amd-gfx` and copied
  both Display Core maintainers, both named reviewers, and Dan Wheeler.
  Wheeler reported testing the series on **two discrete-GPU and two APU
  systems**, including suspend/resume and IGT. The report gives no
  measured hub clock or boundary-specific hardware result. [Original
  recipients](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260902050411.3473916-25-ray.wu@amd.com/raw) · [Test
  report](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151054.html)
- **4.3 Record:** A published resume report names this function, but its
  trace points to **line 587**. I checked the reporter’s kernel tag.
  Line 587 is the **timer-disabled assertion**. The range assertion is
  at line 580. The report therefore supplies no evidence of a display
  failure caused by these limits. The number of users who have
  encountered the range warning is unknown. [Resume
  report](https://lkml.iu.edu/hypermail/linux/kernel/2602.3/08323.html)
- **4.4 Record:** This was patch **24/40** in the September 7 Display
  Core batch. Patches 23 and 25 concern DCN6 firmware locality and
  clock-register dumping. The exact preimage match and standalone apply
  check establish that neither is required. [Series cover
  letter](https://www.mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg150486.html)
- **4.5 Record:** Searches of the mirrored stable archive for the
  frequency-range wording and function name returned no results. I found
  no stable-specific nomination, objection, or technical reason to
  withhold the fix.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `hubbub2_get_dchub_ref_freq()` is the sole changed
  function. Semcode was unavailable, so I traced definitions, callback
  tables, and call sites in the checked-out source.
- **5.2 Record:** Eight HUBBUB tables select this implementation:
  `dcn20`, `dcn201`, `dcn21`, `dcn30`, `dcn301`, `dcn32`, `dcn401`, and
  `dcn60`. The `get_dchub_ref_freq` callback is invoked by the hardware-
  init routines in `dcn10`, `dcn201`, `dcn30`, `dcn31`, `dcn32`,
  `dcn35`, `dcn401`, `dcn42`, `dcn50`, and `dcn60`. The installed HUBBUB
  table determines which implementation runs. [DCN32 callback
  table](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c:1025)
- **5.3 Record:** `REG_GET_2` calls `generic_reg_get2()`, which reads
  one register and extracts the divider and enable fields.
  `ASSERT_CRITICAL(false)` invokes `WARN_ON`. `CONFIG_DEBUG_KERNEL_DC`
  controls the additional KGDB breakpoint. The warning itself is outside
  that configuration guard. [Register helper](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dc_helper.c:136) · [Assertion
  definition](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/os_types.h:75)
- **5.4 Record:** On DCN32, I traced `dm_hw_init()` → `amdgpu_dm_init()`
  → `dc_hardware_init()` → `dcn32_init_hw()` → HUBBUB callback. Resume
  also reaches hardware initialization through `dm_resume()` →
  `dc_set_power_state(D0)`. With valid firmware clock information and a
  HUBBUB instance, DCN32 passes the derived DCCG frequency to this
  helper. I found no direct unprivileged interface for supplying this
  frequency. [Driver initialization](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:692) · [D0
  transition](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/core/dc.c:6506) · [DCN32
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.c:826)
- **5.5 Record:** The DCN31 and DCN35 helpers both document a 20–50 MHz
  range and enforce the exact proposed comparisons. Each uses a 24,000
  kHz reference internally. That corroborates the range while leaving
  the actual clock on a particular board using the shared helper
  unverified. [DCN31 check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c:950) ·
  [DCN35 check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c:266)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is exactly **v7.3.6**, commit `1a0388846138`.
  The checked-out file contains the original comparison at line 579.
  [Local comparison](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c:579)
- **6.2 Record:** **Clean apply.** `git apply --check --index --verbose`
  succeeded against the local index and working tree. No adaptation is
  needed.
- **6.3 Record:** The local tree also contains `8783a18409b48`, which
  removed an extra clock query during resource-pool creation. Its diff
  addresses a separate call site. The hardware-init call and the old
  limits are both present in v7.3.6.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, driver-specific. This is AMDGPU Display
  Core hardware initialization shared across multiple DCN
  implementations.
- **7.2 Record:** The local 20-commit display log shows active
  maintenance, including watermark, writeback, display-link, and tracing
  fixes. The narrower file history and blame show that this particular
  comparison dates to the original DCN2 implementation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is AMDGPU Display Core users
  whose hardware selects the shared helper and whose derived frequency
  falls in one of the changed intervals. [Display Core
  configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/Kconfig:7)
- **8.2 Record:** Initialization or D0 resume reaches the check. The
  timer must be enabled, and the computed frequency determines the
  outcome. The trigger is deterministic. Its prevalence on deployed
  boards is unverified.
- **8.3 Record:** **MEDIUM** for a false kernel warning under the
  default warning policy. With `panic_on_warn=1`, the warning path calls
  `panic()`, making the consequence **CRITICAL** on a system meeting the
  trigger conditions. This is a verified policy consequence. I found no
  report of an actual panic, corruption, or display loss caused by the
  range check. [Kernel warning policy](/home/sasha/linux-
  cve/Documentation/admin-guide/sysctl/kernel.rst:893)
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  removes a false warning on valid clocks and restores the warning for
  invalid high clocks. The tighter upper bound can expose a previously
  silent hardware configuration, including on panic-on-warning systems.
  The matching sibling checks, AMD review, and four-system series test
  support the new limit.

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes the reachable
  incorrect warning, two corroborating sibling checks, independent
  review and testing, and an exact clean apply. The counterweight is
  that field incidence is unknown and the new upper limit intentionally
  enables additional warnings. No prerequisite or conflicting local fix
  surfaced.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Matches both sibling checks.
  AMD tested the series. Local boundary tests passed. |
  | Fixes a real bug affecting users | PASS | A valid clock can enter
  `WARN_ON` during display hardware initialization. |
  | Important issue | PASS | False kernel warning by default, with a
  verified conditional panic under `panic_on_warn=1`. |
  | Small and contained | PASS | One comparison and its comment, +2/−3
  in one function. |
  | No new feature or API | PASS | The existing diagnostic uses
  corrected limits. |
  | Applies to the local tree | PASS | Exact preimage match and
  successful indexed apply check. |

- **9.3 Record:** No exception is needed. This qualifies as a runtime
  correctness fix.
- **9.4 Record:** The verified diagnostic benefit and limited change
  justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, `HEAD` tag, and
matching project-memory location. No project memory index existed. A
path-limited search on local `master` missed the candidate. A targeted
ref search found `ab796810df23`, and `git show` confirmed its author,
body, and trailers. |
| 2 | Inspected the full diff, numstat, local function, and assertion
macro. Confirmed one hunk, +2/−3, the two inclusive intervals, and the
separate disabled-timer branch. |
| 3 | Ran line-limited blame, inspected the introducing source, checked
ancestry against v5.2, v5.3-rc1, v5.3, and `HEAD`, and searched path-
limited file, function, and author histories. Checked `MAINTAINERS` and
verified candidate ancestry in Torvalds `origin/master`. |
| 4 | Ran `b4 dig` in normal, revision, and recipient modes. Direct lore
returned errors, and a mirror-configured `b4` retry encountered a
response-format error. Read the mirrored raw message and full thread
directly. The mailed and committed patches share patch ID
`4704f83574b20d2fb9c2a4ea7e24c863a4b25746`. Checked recipients, revision
search, test reply, stable archive, related warning reports, and the
reporter’s tagged source line. |
| 5 | Searched callback assignments and call sites, traced a complete
DCN32 init and resume path, read the register and warning helpers, and
compared the DCN31 and DCN35 checks. |
| 6 | Compared the entire local file with the candidate’s parent, ran
the indexed apply check, and examined `8783a18409b48`. The preimages
match, the patch applies, and the earlier fix removed a different call.
|
| 7 | Read the local Display Core Kconfig, maintainer entries, and the
last 20 path-limited display commits. |
| 8 | Compiled the actual function from `HEAD` and from the candidate
with a stubbed register read and warning counter. **All 120 cases per
version passed**, covering frequency boundaries, four divider encodings,
and both timer states. Checked the kernel warning policy in
documentation and `kernel/panic.c`. |
| 9 | Compared the findings with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8). **Unverified:** board-level incidence, direct hardware
coverage of the changed intervals, and any field panic due to this
comparison. I did not boot a patched kernel locally. |

**YES**

 drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
index 032ab274cd781..e4b5fbc35df63 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c
@@ -575,9 +575,8 @@ void hubbub2_get_dchub_ref_freq(struct hubbub *hubbub,
 		else
 			*dchub_ref_freq_inKhz = dccg_ref_freq_inKhz;
 
-		// DC hub reference frequency must be around 50Mhz, otherwise there may be
-		// overflow/underflow issues when doing HUBBUB programming
-		if (*dchub_ref_freq_inKhz < 40000 || *dchub_ref_freq_inKhz > 60000)
+		// DC Hub reference frequency valid range is 20 to 50 MHz
+		if (*dchub_ref_freq_inKhz < 20000 || *dchub_ref_freq_inKhz > 50000)
 			ASSERT_CRITICAL(false);
 
 		return;
-- 
2.53.0

