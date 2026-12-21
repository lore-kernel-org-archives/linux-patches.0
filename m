Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875075;
	b=f8eWSDi+NQkZ7Qj84NxgHQ63d0d3z76F0PqFZ/y1eHU+Bfgl+0f2FyN7B6ymeOnPRVRN
	 oIoaGaSuHuhu63CaS76PjiCzNv3O0igm6xaB5BurBAY0As2jFyGzLTxRANyBio65whiL4
	 8SpRHLDNAzIQrMB30c5H17rR2kWS3xuqjiH2xcLEFknlKLiQZHJ8WWBDKoLTMMslRg++j
	 HGOt98hHu/Zi5c6CtX9lnwcs/Gr6m3xYlNIrWZ/uXNOtefx7fapv5elz4/hHM48A6LPWU
	 vLwWwDQowUpzQV7T+d3YJ/0zESHaIiYlcCo9I82160Vco3h6TPDOe1CfLJuULggmJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=RBzEK93/bzv9Wq1CgouZiGCXMtJZFDn3ZjMzae6OK34=;
	b=gt3UlEWII6BXTXQ2sZorsWy/CtcXZkKveUyJeKL+0b9bptdLj/QHiSKwfH0urlS8YHjJ
	 quGnIBFwevBefvJbaE4Mi1WkHZvyBSBJvZmuvSlbwhnhQ3uaxyUBoTZHB3plBXAPn+aRS
	 asb+Pj6ZQnNddNLOCYgb9XvyhksruYI0rBJzuQovTpPD2+ujcQW7g1B6804MB3XMugumV
	 9fxE+ybqGQMPQ//5rCInPI8qXVCsU6a+Qixt84Po2NHbQNuaqWzJIAhpIt4elXWShxVDs
	 YiG9m8HPInmuMTeYI6jXvK6siQjiZc8m2LCw4caDFDEdsyR740Q5LAdWNBj/V9XClLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4D+CoHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5956073D1F;
	Mon, 21 Dec 2026 17:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4D+CoHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1F61F00AEB;
	Mon, 21 Dec 2026 17:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875074;
	bh=RBzEK93/bzv9Wq1CgouZiGCXMtJZFDn3ZjMzae6OK34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e4D+CoHkFeR2sUM067nPK4H91fuuBhpx93zyxVQw1h+6UB4qZ0gIU3Gm3UE4mYo59
	 9ReIOkxStFSO9M0F8hB6l6PJeIgvhrca6yv9N4RZ+440Fmsx2vu3Fu22BrwwD/+Wqs
	 S369yggQIVQLBbQa5y9rwGjh4XcSln1dYosi6Qr2j1g7BRc/FghHKIz2LpMs+FU6rt
	 7pm6B5QzJo1aNG8chxGw11Dy+TqDdlAbXRlL2oNbVnDoUmelMvbJ/WCCP+bLSbhLQv
	 /5rfAocAYZSyVQiWnoLIXPXAZWBv4Oou+W0llpBIA9bX+lQ7oDkXP3mRH0SnIebSwL
	 g5g+mpD/7LZeg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alvin Lee <Alvin.Lee2@amd.com>,
	Ilya Bakoulin <ilya.bakoulin@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Enable double buffering for DSCCLK updates
Date: Mon, 21 Dec 2026 12:05:41 -0500
Message-ID: <20261221171316.1184659-1026-sashal@kernel.org>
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

From: Alvin Lee <Alvin.Lee2@amd.com>

[ Upstream commit f670603d372a6205a5ab26a678cf7792a14697b3 ]

[Description]
Double buffering needs to be enabled for DSCCLK updates otherwise
a frame of underflow could occur when updating the DSC pipe config
or DSC clock.

Reviewed-by: Ilya Bakoulin <ilya.bakoulin@amd.com>
Signed-off-by: Alvin Lee <Alvin.Lee2@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f670603d372a6` to the checked-out Linux v7.3.6 tree.** Its
DCN6 driver programs all four Display Stream Compression (DSC) clock
instances without first enabling double buffering. AMD identifies a
concrete consequence: a pipe or clock update can underflow for one
frame. The patch adds one masked register write per instance. It applies
cleanly, and both the patched clock implementation and its register-
table consumer compiled against this checkout. [Original
patch](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151485.html) · [Local clock
implementation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c:72)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/amd/display` is the subsystem. “Enable” is the
action. The stated intent is to double-buffer DSCCLK updates. |
| 1.2 Tags | `Reviewed-by: Ilya Bakoulin <ilya.bakoulin@amd.com>` ·
`Signed-off-by: Alvin Lee <Alvin.Lee2@amd.com>` · `Signed-off-by: George
Zhang <george.zhang@amd.com>` · `Tested-by: Dan Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. These are all five trailers. |
| 1.3 Body | Alvin Lee attributes a possible single frame of underflow
to updating the DSC pipe configuration or clock without double
buffering. The message gives no affected version, trace, occurrence
rate, or reproduction procedure. |
| 1.4 Hidden fix | “Enable” describes using a hardware control to
correct existing display behavior. The body explicitly identifies the
failure it prevents. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `dcn20/dcn20_dccg.h` **+4/−0**, `dcn60/dcn60_dccg.c`
**+4/−0**, `dcn60/dcn60_dccg.h` **+4/−0**. All three are under
`drivers/gpu/drm/amd/display/dc/dccg/`. Only `dccg60_set_dto_dscclk()`
changes executable behavior. |
| 2.2 Hunk behavior | The shared header adds four fields to the internal
shift and mask structures. The DCN6 header maps each field to
`DSCCLK_DTO_CTRL`. In the four C hunks, cases 0, 1, 2, and 3 each set
their own `DSCCLKn_DTO_DB_EN` before programming phase and modulo,
enabling the clock, and selecting its source. These are normal display-
programming paths. |
| 2.3 Mechanism | Hardware clock-update sequencing. The local ASIC
header defines separate double-buffer enables at bits 8, 9, 10, and 11.
`REG_UPDATE` performs a masked read-modify-write, so each call sets only
the selected instance’s bit. [Register definitions](/home/sasha/linux-
cve/drivers/gpu/drm/amd/include/asic_reg/dcn/dcn_6_0_0_sh_mask.h:3439) ·
[Register helper](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dc_helper.c:83) |
| 2.4 Quality | The field, instance, value, and write order agree across
all four cases. There is one extra register operation per invocation,
with no new allocation, lock, or public interface. The material
regression risk is the timing of a hardware clock transition. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7f7d7ea1fa515` (“Add new sources for DCN6”) introduced
all four clock sequences. Ancestry checks place their first mainline
release in the v7.3 cycle, present by v7.3-rc1. The older shared field
list traces to `9fc64eade85db`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Independent inspection confirmed that `7f7d7ea1fa515` and
`992694ad28584` (“Enable DCN6 sources compilation”) are both ancestors
of this checkout. |
| 3.3 File history | The later local DCN6 DCCG change, `3a2c4d55e32ad`,
updated allocation in the constructor. It left the clock sequence
intact. |
| 3.4 Author | Alvin Lee is a recurring AMD Display Core contributor.
Local history includes `d434acd1ca8d8`, another DCN6 change.
`MAINTAINERS` lists Harry Wentland and Leo Li for Display Core and Alex
Deucher, the candidate’s final signatory, for AMDGPU. [Display Core
maintainers](/home/sasha/linux-cve/MAINTAINERS:1112) · [AMDGPU
maintainers](/home/sasha/linux-cve/MAINTAINERS:22684) |
| 3.5 Prerequisites | The upstream file also had `5d26de23eff92`, which
assigned `base->inst` in the constructor. The candidate uses the
setter’s existing `inst` argument. The independent application and build
confirm that the constructor change is unnecessary here. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | Direct `b4 dig`, `-a`, and `-w`
searches returned server errors. I recovered George Zhang’s September
16, 2026 posting from the archive mirror and verified that its Git patch
ID matches the commit. The amd-gfx subject search returned one revision.
The archived thread shows zero direct replies to patch 05. [Original
posting and thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260916175301.368306-6-george.zhang@amd.com/) |
| 4.2 Review and testing | The original email went to `amd-gfx`, with
both Display Core maintainers, reviewer Ilya Bakoulin, and tester Dan
Wheeler copied. Wheeler reported testing the series on four systems,
including single-stream and multi-stream DSC configurations. The report
does not identify a DCN6-specific before-and-after test. [Original
recipients](https://lore-kernel.gnuweeb.org/amd-
gfx/20260916175301.368306-6-george.zhang@amd.com/) · [Wheeler’s test
report](https://mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151754.html) |
| 4.3 Bug report | The commit contains neither a `Reported-by:` nor a
`Link:` trailer. Searching the described failure found the author’s
posting. I could not establish an independent incident report or
affected-user count. |
| 4.4 Series | This was patch **05/64** in a mixed AMD display series.
Its diff, local register definitions, and standalone build establish
that the surrounding patches are unnecessary for this backport. [Series
cover letter](https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg151503.html) |
| 4.5 Stable discussion | The stable archive mirror returned no exact-
subject match. A broader DSCCLK/underflow search returned unrelated
threads. I found no stable-specific nomination or objection in those
results. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `dccg60_set_dto_dscclk()` is installed as
`.set_dto_dscclk` by the DCN6 DCCG function table. The DCN6 resource
pool constructs this DCCG and advertises four DSC units.
[Callback](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c:147) ·
[Resource count](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c:585)
|
| 5.2 Callers | `link_set_dsc_on_stream()` and
`dcn32_update_dsc_on_stream()` call the callback for a main pipe and
additional output-merge pipes. `hwss_dccg_set_dto_dscclk()` dispatches
queued clock updates built by the stream-update and output-merge
sequences. DCN6 installs the relevant `dcn401` output-merge operations.
[Link path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/link/link_dpms.c:744) · [Queued
dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c:3222) · [DCN6
operations](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c:156) |
| 5.3 Callees | `REG_UPDATE` and `REG_UPDATE_2` resolve to
`generic_reg_update_ex()`, which reads the register, merges the
requested fields, and writes it back. The candidate uses the same helper
as the existing clock-enable write. |
| 5.4 Reachability | A DRM atomic modeset can reach the AMD commit tail,
`dc_commit_streams()`, DCN6 controller programming, link power-on, DSC
enable, and finally the setter. The traced link path requires DSC and a
pixel clock **strictly above 48 MHz**. The atomic ioctl requires DRM
master access. [Atomic ioctl](/home/sasha/linux-
cve/drivers/gpu/drm/drm_ioctl.c:714) · [AMD commit
tail](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5033) · [DCN6 link
power-on](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c:295) |
| 5.5 Similar code | `3c9154310af71` removed double buffering on
**DCN401** because that generation could switch its mux before a valid
divider had latched and hang the bus. DCN401 and DCN42 use a different
setter from DCN6. This history is a concrete reason to preserve the
candidate’s DCN6-only scope. [DCN401 setter](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/dcn401/dcn401_dccg.c:796) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. Inspection of `HEAD` found the original programming
sequence in all four cases and all four hardware bit definitions. |
| 6.2 Application and build | The upstream diff passed both working-tree
and index `git apply --check`. In an isolated x86-64 build with AMDGPU
and Display Core enabled, the patched `dcn60_dccg.o` and
`dcn60_resource.o` compiled. I verified that both objects used the
patched headers. No backport adjustment was needed. |
| 6.3 Equivalent fix | A path-limited history search and inspection of
the current code found no equivalent DCN6 double-buffer enable. The
DCN401 sequencing fix applies to its separate callback. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The affected code controls AMD DCN6 display hardware. Its direct impact
is on DSC scanout. |
| 7.2 Activity | AMD Display Core is actively maintained. The latest 20
local display commits include DCN6 work such as `2c1b4d2e2aeb4`. History
of the specific clock setter shows that its original sequence persisted.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | DCN6 display users with AMD Display Core built and a
DSC stream using the DTO clock. The DCCG object is gated by
`CONFIG_DRM_AMD_DC_FP`. [Build rule](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/dccg/Makefile:113) |
| 8.2 Trigger | A qualifying DSC pipe or clock reconfiguration. Ordinary
authorized display configuration can reach it. The frequency of
underflow on such transitions is unknown. |
| 8.3 Severity | **MEDIUM.** The author identifies one frame of display
underflow. The available evidence establishes neither the exact visible
artifact nor a crash, persistent corruption, or security impact. |
| 8.4 Trade-off | **Moderate benefit for affected users, low backport
risk.** A real scanout failure can be avoided with one instance-specific
write on an existing path. Hardware timing remains the main uncertainty,
and the series-level DSC testing provides some coverage. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for inclusion is the documented failure,
reachable local path, correct register mappings, maintainer sign-off,
independent series testing, clean application, and successful targeted
build. The limiting evidence is the transient symptom and lack of an
isolated DCN6 hardware measurement. There is no demonstrated missing
dependency.

**9.2 Record:** Applying the requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10):

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Four matching hardware bits,
reviewed code, series-level DSC tests, and local compilation. |
| Real user-affecting bug | **PASS** | AMD identifies a one-frame
underflow on a reachable display-update path. |
| Important issue | **PASS** | Loss of correct scanout for a frame is a
functional hardware issue of medium severity. |
| Small and contained | **PASS** | 12 additions across three DCCG files.
The standard-context diff is 66 lines including headers. |
| No new feature or API | **PASS** | Internal field descriptions and
register programming only. |
| Applies to this tree | **PASS** | Applies verbatim to v7.3.6 and
builds with the affected driver enabled. |

**9.3 Record:** This is a hardware-specific programming correction in an
existing driver. It qualifies under the ordinary functional bug-fix
rule.

**9.4 Record:** Include the upstream patch as written for this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search. `git show
--format=fuller` verified the author, body, and five trailers. |
| 2 | Read every hunk and checked `--numstat`, both field-table
definitions, the ASIC shifts and masks, and the register helper.
Confirmed 12 additions and the order of all four writes. |
| 3 | Blamed the changed areas in all three files. Inspected the
introduction, build enablement, constructor change, and sibling
sequencing fix. Used ancestry checks, path-limited file and author
histories, and `MAINTAINERS` to verify provenance and roles. |
| 4 | Direct lore access and `b4` lookups failed. Retrieved the original
raw email from the mirror and matched patch ID
`0ccd5bc859b72c9c3e34e01a6c88fdf3001940e4`. Checked recipients, revision
search, thread replies, series testing, and stable archive results. |
| 5 | Semcode was unavailable. Source searches and function-body
inspection verified callback registration, direct and queued callers,
DCN6 hardware dispatch, the clock threshold, DRM access control, and the
separate DCN401 setter. The AMDGPU Makefile and link-service
registration were located after two initial path lookups missed them. |
| 6 | Checked the tag, Makefile version, exact `HEAD` source, local
history, and both apply checks. The checkout’s `.config` disables
AMDGPU, so I enabled it in an isolated build. After a temporary-
filesystem space failure, I moved the build and verified the compiler
resolved the patched files before rebuilding both objects successfully.
The reviewed checkout files remained untouched. |
| 7 | Checked subsystem ownership, Kbuild rules, and the 20 most recent
local display commits. |
| 8 | Cross-checked the author’s failure description against local
trigger conditions and Wheeler’s series report. **Unverified:** incident
frequency, exact visual symptom, and DCN6-specific before-and-after
hardware results. |
| 9 | Read `Documentation/process/stable-kernel-rules.rst`, checked
mainline ancestry, counted the standard-context diff, and evaluated the
six criteria against the local evidence above. |

**YES**

 drivers/gpu/drm/amd/display/dc/dccg/dcn20/dcn20_dccg.h | 4 ++++
 drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c | 4 ++++
 drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.h | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn20/dcn20_dccg.h b/drivers/gpu/drm/amd/display/dc/dccg/dcn20/dcn20_dccg.h
index cecfb0a680309..f47733db96f78 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn20/dcn20_dccg.h
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn20/dcn20_dccg.h
@@ -256,6 +256,10 @@
 	type DSCCLK1_EN;\
 	type DSCCLK2_EN;\
 	type DSCCLK3_EN;\
+	type DSCCLK0_DTO_DB_EN;\
+	type DSCCLK1_DTO_DB_EN;\
+	type DSCCLK2_DTO_DB_EN;\
+	type DSCCLK3_DTO_DB_EN;\
 	type DISPCLK_DCCG_GATE_DISABLE;\
 	type DCCG_GLOBAL_FGCG_REP_DIS; \
 	type PHYASYMCLK_EN;\
diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c b/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c
index 1d6d193b23c71..772bd83f0fac3 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.c
@@ -76,6 +76,7 @@ static void dccg60_set_dto_dscclk(struct dccg *dccg, uint32_t inst,
 
 	switch (inst) {
 	case 0:
+		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK0_DTO_DB_EN, 1);
 		REG_UPDATE_2(DSCCLK0_DTO_PARAM, DSCCLK0_DTO_PHASE, 1,
 				DSCCLK0_DTO_MODULO, 1);
 		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK0_EN, 1);
@@ -92,6 +93,7 @@ static void dccg60_set_dto_dscclk(struct dccg *dccg, uint32_t inst,
 
 		break;
 	case 1:
+		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK1_DTO_DB_EN, 1);
 		REG_UPDATE_2(DSCCLK1_DTO_PARAM, DSCCLK1_DTO_PHASE, 1,
 				DSCCLK1_DTO_MODULO, 1);
 		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK1_EN, 1);
@@ -103,6 +105,7 @@ static void dccg60_set_dto_dscclk(struct dccg *dccg, uint32_t inst,
 
 		break;
 	case 2:
+		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK2_DTO_DB_EN, 1);
 		REG_UPDATE_2(DSCCLK2_DTO_PARAM, DSCCLK2_DTO_PHASE, 1,
 				DSCCLK2_DTO_MODULO, 1);
 		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK2_EN, 1);
@@ -114,6 +117,7 @@ static void dccg60_set_dto_dscclk(struct dccg *dccg, uint32_t inst,
 
 		break;
 	case 3:
+		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK3_DTO_DB_EN, 1);
 		REG_UPDATE_2(DSCCLK3_DTO_PARAM, DSCCLK3_DTO_PHASE, 1,
 				DSCCLK3_DTO_MODULO, 1);
 		REG_UPDATE(DSCCLK_DTO_CTRL, DSCCLK3_EN, 1);
diff --git a/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.h b/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.h
index 3f068ccfcdd54..3a6b65dee154c 100644
--- a/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.h
+++ b/drivers/gpu/drm/amd/display/dc/dccg/dcn60/dcn60_dccg.h
@@ -96,6 +96,10 @@
 	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK1_EN, mask_sh),\
 	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK2_EN, mask_sh),\
 	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK3_EN, mask_sh),\
+	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK0_DTO_DB_EN, mask_sh),\
+	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK1_DTO_DB_EN, mask_sh),\
+	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK2_DTO_DB_EN, mask_sh),\
+	DCCG_SF(DSCCLK_DTO_CTRL, DSCCLK3_DTO_DB_EN, mask_sh),\
 	DCCG_SF(DSCCLK0_DTO_PARAM, DSCCLK0_DTO_PHASE, mask_sh),\
 	DCCG_SF(DSCCLK0_DTO_PARAM, DSCCLK0_DTO_MODULO, mask_sh),\
 	DCCG_SF(DSCCLK1_DTO_PARAM, DSCCLK1_DTO_PHASE, mask_sh),\
-- 
2.53.0

