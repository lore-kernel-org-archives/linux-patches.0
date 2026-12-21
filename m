Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873664;
	b=KhFORALJkQepyPeJnLXFUjY8BQBTVT665gCQfqQuojb6kPa15Y7nsPaPxAVtnyL5gtOt
	 F3JHfIQ9gACIdfwqX+ZXQSQOej4X9FDE9lJtOXK2cWKBG5TF941KSmEWARY8CjOk5eMuT
	 /QJAosxyVXkuo7YaA16FDBzvzh5w8xz3kzuT2U0PJDFmpTDhQJ0du3EDBct2ykjwU0mND
	 xAtFvk0wV3o/O3uPJ6xdNo1RielH9yRVrDsbON5ClLRqgBCtqrQ8iWlMarM0aUS6O4ZjN
	 q9fEuc2ebM+GAJY8xXG3pOOe7WlLXNqXJleIpKcz4zzHyuxkbYIN0pciIaaH09JEGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JMOjcso0c4Mssaq6mF6ciJ8sn6SlsQOlmPxNMzauEow=;
	b=BvejRncF2cummtp7bBRHnOqBJCMp7+Xh0KKbQ0l7u03JkBqb4UxlPHgXHgT2zA7bGWVT
	 rH17fSvFW/6Rw8wDa86JGRK1+5oivMrKeY39Ac/XH0hRR5JGDwzdsBcw7PkiB1KeeUiQh
	 RHrRKg59Y00ykG/AyULCeYZTwaMbwzH91fCIy2+lHOqHxfcm08ymk4nYILcgHxrpLoup7
	 rA7m0DI7kqfSdAZ9yRtRzl6npThNrG5rOi81oiQYwTviuX748A9DTVErmmwawY5eBbj3m
	 BuMMs1vBNKjqOUfKEj2JAc2GGVvGvTY6M3JRkHIFj6xCo+kvccZiqX96vkfHV0wLo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NP/np9oj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEAA60A032F;
	Mon, 21 Dec 2026 17:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP/np9oj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2C11F000D9;
	Mon, 21 Dec 2026 17:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873664;
	bh=JMOjcso0c4Mssaq6mF6ciJ8sn6SlsQOlmPxNMzauEow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NP/np9ojWLKR29+BqQ84mhaDxXf5XP1SZgyRt+xeOSLuQMi+0rs2C2sIptw1BBan7
	 Kg9aiWWZMTAYq2x6sBmTodTKO1m7mAFjIdlSuxgPVu6TPTsbuoGG8eKxLuZvo5cqIh
	 p501cdY9/zk72jovxC72RGKqwcCMNc8bdgqe0XWTli46kb3M1NSBgVMimcuMn3OHTR
	 1S1MoX4RwCT/cdHOsIARpq61B7fqtyM6hbVlaOhdbZPjDtvH3+lMHEYMNrtRRZMvC1
	 h77owjL2k8BPiYx3b+r6bLJCl8KRjz+3/cGtNxIQl+z6PZyq660Zy6RrQsQohI0CWP
	 M6sUU0guHp0fQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Austin Zheng <Austin.Zheng@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Set DISPCLK per surface in DML
Date: Mon, 21 Dec 2026 11:52:49 -0500
Message-ID: <20261221171316.1184659-254-sashal@kernel.org>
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

From: Austin Zheng <Austin.Zheng@amd.com>

[ Upstream commit cc1c906e862ce9a2f8ede537493858f8640c25e8 ]

[Why & How]
Always set DISPCLK per surface.

Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Austin Zheng <Austin.Zheng@amd.com>
Signed-off-by: Ray Wu <ray.wu@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cc1c906e862ce` to the checked-out Linux v7.3.6 tree.** When
output data merger (ODM) validation rejects a display configuration, the
local code replaces the surface’s calculated display clock with zero.
DCN6 continues calculating timing before it acts on the rejection. In a
single-plane configuration without writeback, that zero reaches a
floating-point division **before** the prefetch code checks for zero.
The patch preserves the calculated clock and the independent rejection
flag. [Clock assignment](/home/sasha/linux-cve/drivers/gpu/drm/amd/displ
ay/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c:651
) · [Clock aggregation](/home/sasha/linux-cve/drivers/gpu/drm/amd/displa
y/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c:1124
) · [Timing arithmetic](/home/sasha/linux-cve/drivers/gpu/drm/amd/displa
y/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c:2658)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`. Action `Set`. The stated
  intent is to return the required DISPCLK for every surface.
- **1.2 Record:** `Reviewed-by: Dillon Varone <dillon.varone@amd.com>`,
  `Signed-off-by: Austin Zheng <Austin.Zheng@amd.com>`, `Signed-off-by:
  Ray Wu <ray.wu@amd.com>`, `Tested-by: Dan Wheeler
  <daniel.wheeler@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. These are all five trailers.
- **1.3 Record:** The body says only “Always set DISPCLK per surface.”
  It identifies no symptom, reproducer, affected version, or root cause.
- **1.4 Record:** This is a correctness fix. Its significance comes from
  the caller continuing to use the numeric output after validation
  fails.

### Phase 2 — Diff

- **2.1 Record:** One file, `dml2_core_dcn5_calcs_display_pipe.c`, one
  function, `dcn5_calculate_odm_mode()`, one insertion and one deletion.
- **2.2 Record:** The sole hunk replaces `success ? DISPCLKRequired : 0`
  with `DISPCLKRequired`. Successful candidates already received that
  value. Failed candidates now receive it alongside a false support
  flag.
- **2.3 Record:** The bug is a logic error in an output parameter.
  `dcn5_calculate_odm_constraints()` assigns a clock for every switch
  branch, including the default. `dcn5_validate_odm_mode()`
  independently checks clock, pipe, timing, compression, and mode
  constraints. A failed check does not invalidate the calculated
  requirement. [Constraint calculation and
  validation](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_
  0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c:449)
- **2.4 Record:** Regression risk is low. The change introduces no new
  computation, alters no validation predicate, and preserves the chosen
  ODM mode and pipe count. The isolated test below verified those
  outputs for both acceptance and rejection.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the conditional assignment to
  `7f7d7ea1fa515`, “drm/amd/display: Add new sources for DCN6.” That
  commit added the file and first appeared in the v7.3 development
  cycle.
- **3.2 Record:** There is no `Fixes:` trailer to follow. An ancestry
  check independently confirmed that the introducing commit is in local
  `HEAD`.
- **3.3 Record:** The introducing commit is the only commit in the local
  history of the changed file. The upstream file history through the
  candidate contains the introduction and this one-line change.
- **3.4 Record:** Austin Zheng is a listed AMD Display Core DML
  maintainer. His local display history includes `2c5f15ee2c760`, “Fix
  number of opp,” and `db2373ad05d41`, “Fix presentation of Z8
  efficiency.” [DML maintainers](/home/sasha/linux-cve/MAINTAINERS:1121)
- **3.5 Record:** No prerequisite was identified. The complete local
  file is byte-identical to the candidate’s parent, and the patch refers
  only to existing variables.

### Phase 4 — Mailing list

- **4.1 Record:** The archived submission is `[PATCH 29/40]`, posted
  September 2, 2026. Its patch ID matches the commit. The amd-gfx exact-
  subject search returned one posting. The 42-message thread contains no
  direct reply or objection to patch 29 and no request to revise it.
  [Original posting](https://lore.kernel.org/amd-
  gfx/20260902050411.3473916-30-ray.wu@amd.com/)
- **4.2 Record:** Ray Wu sent it to `amd-gfx`, copying display
  maintainers Harry Wentland and Leo Li, author Austin Zheng, reviewer
  Dillon Varone, and tester Dan Wheeler, among others. Wheeler reported
  series testing on four systems, two APUs and two discrete GPUs. His
  report does not identify a test of this specific rejection path.
  [Series test report](https://mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg151054.html)
- **4.3 Record:** The commit has no `Reported-by:` or bug-report link.
  The submission and thread yielded no incident report or affected-user
  count.
- **4.4 Record:** This was part of AMD’s 40-patch display series. The
  posted diff and local applicability check establish that this change
  can stand alone. [Series cover letter](https://mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150486.html)
- **4.5 Record:** Stable-archive searches for the subject and for the
  helper/output names returned no matches. I found no stable-specific
  rationale or objection.

### Phase 5 — Code semantics

- **5.1 Record:** `dcn5_calculate_odm_mode()` is the only modified
  function.
- **5.2 Record:** There are three direct calls.
  `dcn5_ms_calculate_odm_mode_per_plane()` calls it twice to evaluate
  cases with and without display stream compression.
  `dcn6_ms_calculate_odm_mode()` calls it once per plane and records ODM
  failure separately. [DCN5 calls](/home/sasha/linux-cve/drivers/gpu/drm
  /amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_s
  upport.c:649) · [DCN6 call](/home/sasha/linux-cve/drivers/gpu/drm/amd/
  display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_suppor
  t.c:872)
- **5.3 Record:** The helper computes clocks for the candidate combine
  ratios, selects the ODM mode, calculates its constraints, and
  validates it. Downstream, DCN6 takes the maximum of writeback and per-
  surface requirements. A zero aggregate survives clock adjustment.
  Prefetch then calls the timing helper, which evaluates `3 / Dispclk`
  and passes the result into timing arithmetic that includes conversion
  to an integer. The explicit zero-clock check occurs later. [Clock
  adjustment](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_
  0/dml21/src/dml2_cga/dml2_cga_dcn6.c:58) · [Timing
  call](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml2
  1/src/dml2_core/dml2_core_dcn5_calcs_dchub.c:2764) · [Later zero
  check](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml
  21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c:2845)
- **5.4 Record:** The verified userspace entry is DRM atomic
  modesetting. AMD’s atomic check calls `dc_validate_global_state()`.
  DCN6’s bandwidth callback enters DML2.1, whose DCN6 validator runs ODM
  calculation and prefetch before the final ODM support check. The
  atomic ioctl requires DRM master access. [Atomic
  check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:6548) · [DCN6
  callback](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resourc
  e/dcn60/dcn60_resource.c:1920) · [ODM rejection](/home/sasha/linux-cve
  /drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_d
  cn6_funcs_mode_support.c:3334) · [Ioctl
  permissions](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714)
- **5.5 Record:** The separate DCN4 implementation also conditionally
  returns zero. This patch does not modify it. The recommendation rests
  on the traced DCN6 path. [DCN4 assignment](/home/sasha/linux-cve/drive
  rs/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_ca
  lcs.c:4268)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`. The Makefile confirms `7.3.6`. The conditional
  assignment is present at line 651.
- **6.2 Record:** Both worktree and index `git apply --check` passed. No
  adjustment is needed.
- **6.3 Record:** The local helper still returns zero on rejection, and
  its DCN6 consumer still reaches the timing calculation. File history
  and direct inspection found no equivalent fix.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, hardware-specific.** This is AMD display
  mode validation. The local hardware mapping selects the affected DCN6
  implementation for `DCN_VERSION_6_0`. [Project
  mapping](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/d
  ml21/dml21_translation_helper.c:45)
- **7.2 Record:** The wider subsystem is active. The latest 20 local AMD
  display commits include clock, writeback, and timing fixes. The
  changed helper file itself has had no local edits since introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified population is AMD DCN6.0 display users
  with the floating-point Display Core code enabled. DCN6.0 enables DML2
  and DML2.1 in its driver defaults. [Build
  configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/Makefile:27) · [DCN6
  defaults](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resourc
  e/dcn60/dcn60_resource.c:649)
- **8.2 Record:** ODM validation must fail for a plane. The zero-divisor
  case additionally requires that no other plane or writeback supply a
  positive clock. A single-plane candidate without writeback satisfies
  that second condition. Field frequency is unknown.
- **8.3 Record:** **MEDIUM on verified evidence.** The old code supplies
  a zero divisor to display timing arithmetic and can subsequently flag
  a prefetch failure for the already-rejected candidate. A kernel crash,
  blank screen, or security impact was not established. [Prefetch result
  handling](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/
  dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c:2846)
- **8.4 Record:** **Moderate benefit, low risk.** The fix removes a
  concrete arithmetic error from modeset validation. The independent ODM
  failure flag continues to disqualify an unsupported candidate.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the reachable
  arithmetic error, a one-line correction, a clean apply, independent
  review, and testing. The limiting evidence is that the candidate is
  already unsupported when the value changes and no hardware incident
  was reported. The downstream calculation still executes, which makes
  the correction worthwhile.
- **9.2 Record:** The six requested criteria are assessed below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Clock assigned on every branch.
Isolated before/after test and upstream series testing. |
| Fixes a real bug affecting users | PASS | The modesetting validation
path can consume a fabricated zero clock. |
| Important enough for stable | PASS | Prevents division by zero and
invalid timing arithmetic during validation. |
| Small and contained | PASS | One assignment in one function. |
| No new feature or API | PASS | Existing output parameter and support
flag retain their roles. |
| Applies to this tree | PASS | Exact parent blob and successful dry
runs. |

- **9.3 Record:** No exception category applies. This qualifies as an
  ordinary correctness fix.
- **9.4 Record:** The verified arithmetic error and low regression risk
  justify backporting to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject and supplied patch to `cc1c906e862ce`. `git
show --format=fuller` confirmed the body, author, committer, and five
trailers. |
| 2 | `git show --stat --patch` confirmed the single hunk. Read the
constraint switch, validation returns, and all four output assignments.
|
| 3 | Line-limited blame, file-scoped history, author history,
`MAINTAINERS`, and ancestry checks established the introduction and
maintainer role. The introducing commit is in v7.3-rc1 and local `HEAD`,
and predates neither the file nor the v7.3 development cycle. |
| 4 | `b4 dig` and its separate `-a` and `-w` searches returned archive
server errors. Direct Lore access also failed. Recovered the raw posting
and 42-message thread from a public-inbox mirror. The posted and
committed diffs have identical patch ID
`dbd8d517cbd4c0d875a729f059f38dcf31aba2c1`. Checked recipients, replies,
series testing, revisions, and the stable archive. |
| 5 | No semcode tool was available. Source searches and function reads
traced all three calls, DCN6 dispatch, aggregation, zero-preserving
adjustment, prefetch timing, integer conversion, and final rejection.
Checked DCN4 separately. |
| 6 | `git describe`, Makefile inspection, blob comparison, scoped
history, and dry runs verified v7.3.6 and clean applicability. The local
preimage is `83098c1fa50b7`. |
| 7 | Read hardware mapping, build configuration, DCN6 defaults, and the
latest 20 commits under `drivers/gpu/drm/amd/display`. |
| 8 | Compiled the extracted ODM helper and its calculation dependencies
before and after the change. A supported 148.5 MHz case returned 148.5
MHz in both builds. A rejected case returned 0 MHz before and 148.5 MHz
after. Both builds agreed on support status, ODM mode, and pipe count.
The first harness compile omitted the math header’s `isNaN` macro.
Including the source definition resolved it, and both tests passed. |
| 9 | Compared the findings with the checked-out stable rules.
**Unverified:** hardware failure symptoms, field frequency, and whether
upstream hardware testing exercised this exact branch. The local test
covered the helper, not a full kernel build or hardware modeset. |

**YES**

 .../dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c
index 83098c1fa50b7..d5ceb5d803f35 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_display_pipe.c
@@ -648,7 +648,7 @@ void dcn5_calculate_odm_mode(
 	*ODMMode = DecidedODMMode;
 	*TotalAvailablePipesSupport = success;
 	*NumberOfDPP = NumberOfDPPRequired;
-	*RequiredDISPCLKPerSurface = success ? DISPCLKRequired : 0;
+	*RequiredDISPCLKPerSurface = DISPCLKRequired;
 #ifdef __DML_VBA_DEBUG__
 	DML_LOG_VERBOSE("DML::%s: ODMMode = %d\n", __func__, *ODMMode);
 	DML_LOG_VERBOSE("DML::%s: NumberOfDPP = %d\n", __func__, *NumberOfDPP);
-- 
2.53.0

