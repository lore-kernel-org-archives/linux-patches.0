Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874791;
	b=xC5QkAdlXqgXoviczm9QEwT86YLsiIf/koGyLAUMXe9fSeM7lvzS/fDYuQ4nVaWciCvF
	 eWhX7fM9QVhE3Gr4WFPxmZv7cMrc8nobXAUqUEli6W8PXazpdMBEcN4rMMB6P8E3z5kGy
	 6x26VwAnUpiD2NElVXfwF4SeON/EZ2zDyiYi4ReRrOVj9Z2/sN4kFlov2Bkr396AU5KnL
	 XPtO2kwHAY0ERsmVLw1zbPuK73YdYKVQdiIKa/PNnHULjtELnH1KIXb0+hNdLndVGDF/J
	 R9iKKRDHrbCOLXjTl/6Oyp1Yysl0oI1054I+zMWPmb5hBPpxGPPaXnHUgD8zmZELZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h3PEpyZrmC2OtLzjTZ/0piu2qffYqQWZRIFm74gemJw=;
	b=QpjUloEkniVrrVPKsCIaGGdUXI5P3sO3QY3xyp3WEVCwKIsQ5hFP3CeKhxtaUKj/pP1h
	 qYGsEsbYz05pSYyMNeyRtXtPqQ0R3LboDGc8BOVfOzvZGFOAcgoz7uzIr6o0nB0IxKFfV
	 CsVSb2MJ41BLd8fsVVxJ542KlQwHA0NSOx5bRO5jBYE/tBajgw11zl28kP4amT+3QvHAs
	 FG02IpqSFGwD4g7yG4EFpxUB2uOs/qZfFrdoE9oKD1v7DWVtsgLSV/qyWHtSV6uHpdgKW
	 RMRJttjnI1MX2sQ3Utqitx6+rXug3VIbtdAEkDVJiH2UYnfBXit6YEagWGefL3mYIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqZhphSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FABD60BAC21;
	Mon, 21 Dec 2026 17:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqZhphSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61A31F000D9;
	Mon, 21 Dec 2026 17:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874790;
	bh=h3PEpyZrmC2OtLzjTZ/0piu2qffYqQWZRIFm74gemJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CqZhphSRieLf940O9FtrddB15ZA1Ca+s7OKPOhUn4xDQsU+rHfFmyEJmiLP3JrHBW
	 86YFUWiE+g8FMBbc5F5V8R1njS/M4GVRqWIJWQcJcX+qj2mRV3XJRzXEv8OvLya/Az
	 I6Vi032FarpAHIKi8sRZTGcpnkwhjtYvS9mgxhRtFEvZNOkvzY1Tq0KyYcO5wCQHid
	 hF9MS59PNVCpCF5rC7kgAzwJBOuNwQ8oMVXYaG7HDuolpSFZ8UicspGb2UJBWBz2GC
	 7oopJw6BO6QlJVcKnc5zHOqzvPEcorWtDYApN11gLXYVPteLqLGZAdLS/JAjns+hpn
	 RlRebM3+AUkxA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ovidiu Bunea <ovidiu.bunea@amd.com>,
	Leo Chen <leo.chen@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Remove SDPIF_PORT_CONTROL programming for DCN31/35/42
Date: Mon, 21 Dec 2026 12:02:57 -0500
Message-ID: <20261221171316.1184659-862-sashal@kernel.org>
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

From: Ovidiu Bunea <ovidiu.bunea@amd.com>

[ Upstream commit ad4ac1b342562d8cbbe90abcc2a7abe5583077c2 ]

[why & how]
DCN IP team recommends SDPIF_PORT_CONTROL=0 as POR value for APUs.

The new POR value ensures that DCHUBBUB will not disconnect the SDP port to DF unless it explicitly
receives the pre_cstate_req signal. SDPIF_PORT_CONTROL=1 will only be used for IPS entry sequences,
where it will be restored to 0 upon IPS exit.

Reviewed-by: Leo Chen <leo.chen@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ad4ac1b34256` to the checked-out v7.3.6 tree.** On DCN35,
normal display initialization forces `SDPIF_PORT_CONTROL=1`. On DCN42,
the normal watermark sequence writes it back to `1`. Both override AMD’s
specified APU behavior, under which the display hub waits for the Data
Fabric’s `pre_cstate_req` signal before disconnecting the port. The
patch removes those overrides, applies cleanly, and has hardware test
coverage. A particular crash, hang, or display failure attributable to
this register setting remains unverified. [Original AMD
submission](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg150891.html) · [AMD test
report](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151294.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/amd/display` · `Remove` · Stop programming SDP port
control during APU display initialization and watermark updates. |
| 1.2 Tags | `Reviewed-by: Leo Chen <leo.chen@amd.com>` · `Signed-off-
by: Ovidiu Bunea <ovidiu.bunea@amd.com>` · `Signed-off-by: Chenyu Chen
<chen-yu.chen@amd.com>` · `Tested-by: Daniel Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. These are all five trailers. There is no
`Fixes`, `Reported-by`, `Acked-by`, `Link`, or stable `Cc` trailer. |
| 1.3 Body | AMD’s DCN IP team specifies `0` for normal APU operation
and reserves `1` for IPS entry, with restoration to `0` on exit. The
stated failure mechanism is that the hub can disconnect the SDP port
without an explicit Data Fabric request. The message gives no affected
kernel version, end-user symptom, or reproducer. |
| 1.4 Hidden fix | The subject sounds like cleanup, but the deleted
statements write a hardware register. Removing them corrects which
component controls port disconnection during normal operation. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `dcn31_hubbub.c` +0/−5, `dcn35_hubbub.c` +1/−6,
`dcn42_hubbub.c` +1/−12. Total **+2/−23** across three implementations
of one hardware block. The two additions are a blank line and a revised
comment. |
| 2.2 Before and after | `hubbub31_init()` and `hubbub35_init()` each
lose an unconditional write of `1`. DCN42 loses
`hubbub42_set_sdp_control()` and both calls from
`hubbub42_program_watermarks()`. With `disable_stutter_for_wm_program`
enabled, the old code wrote `0` when `safe_to_lower` was false and `1`
when it was true. The patched watermark path leaves the field alone. |
| 2.3 Mechanism | Hardware-programming correctness. The DCN35 source
explicitly says that `1` ignores `df_pre_cstate_req`. The DCN42 optimize
phase re-established that setting outside IPS entry. |
| 2.4 Quality and risk | The change is limited to the port-control
field. DCN35 still programs request limits, and DCN42 still controls
self-refresh and programs watermarks. The important qualification is
that removing a write preserves the incoming register value. The patch
itself never writes `0` or implements IPS-exit restoration. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The DCN31 write came from `dbc2309cac2a` in **v6.3**, the
DCN35 write from `4435fc424000` in **v6.7**, and the DCN42 helper and
calls from `bd096a56da7c` in **v7.1**. All three introducing commits are
ancestors of local `HEAD`. These versions date the code’s introduction.
|
| 3.2 Fixes target | No `Fixes` target was supplied. Line blame and
release ancestry independently identify the origins above. |
| 3.3 Related history | `c446748aa3f2` updated DCN42 HUBBUB callbacks,
and `cb50faeb0d75` split out arbiter programming. The targeted port
writes survive both changes. The candidate was part of AMD’s DC 3.2.398
batch. |
| 3.4 Author | Ovidiu Bunea is a recurring AMD Display contributor. His
local history includes IPS-exit work in `f44c09444966`. `MAINTAINERS`
lists Harry Wentland and Leo Li for AMD Display Core and Alex Deucher
for the broader AMDGPU driver. |
| 3.5 Dependencies | No code prerequisite identified. The related
`322a0695ac2c` addresses the **DCHVM–rIOMMU** port through a DMU
command. Its documented IOMMU hang concerns that separate connection.
The later `162fac7a8eed` explicitly initializes port control on
**DCN60**. Neither supplies code used by this patch. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` encountered server errors. I
recovered the September 8 submission from the archive and independently
matched its Git patch ID to the commit. The AMD-GFX subject search found
one revision. The archived thread contains no direct reply to patch 04,
NAK, or requested change for it. [Original
message](https://lore.kernel.org/amd-gfx/20260908113338.2433445-5-chen-
yu.chen@amd.com/) · [Readable archive copy](https://www.mail-
archive.com/amd-gfx%40lists.freedesktop.org/msg150891.html) |
| 4.2 Recipients and testing | The raw message went to `amd-gfx`, with
both listed Display Core maintainers, reviewer Leo Chen, and tester
Daniel Wheeler copied. Wheeler reported series testing on **two APUs and
two discrete GPUs**, including display reconfiguration, suspend/resume,
and IGT. The report does not identify the tested DCN revisions or give
register readbacks. [Test report](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151294.html) |
| 4.3 Bug reports | The commit links no report. Searches for the
register and handshake found the submission but no independent report
tying this change to a crash, flicker, black screen, or hang. The number
of affected users is unknown. |
| 4.4 Series | This was **patch 04/66**. The adjacent patches refactor
RMCM and add a sink-stream test. The diff uses no interface from either,
and the standalone application check passed. [Series cover
letter](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg150888.html) |
| 4.5 Stable discussion | Stable-archive searches for
`SDPIF_PORT_CONTROL` and `pre_cstate_req` returned no matches. I found
no candidate-specific nomination or objection. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | Modified `hubbub31_init()`, `hubbub35_init()`, and
`hubbub42_program_watermarks()`. Deleted `hubbub42_set_sdp_control()`. |
| 5.2 Callers | **DCN31:** the initializer has a declaration and
definition, but no in-tree caller or callback assignment. **DCN35:**
`dcn35_init_hw()` calls `.dchubbub_init`, bound to `hubbub35_init()`.
**DCN42:** `.program_watermarks` points to
`hubbub42_program_watermarks()`, the sole caller of the deleted helper.
[DCN31 callback table](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c:1057) ·
[DCN35 initialization](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c:219) ·
[DCN42 callback table](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c:541) |
| 5.3 Callees | The deleted DCN42 helper performs one `REG_UPDATE`. The
enclosing function separately handles urgent, stutter, pstate, USR, and
Z8 watermarks. DCN31 and DCN35 use a separate register for clock gating.
|
| 5.4 Reachability | DCN35 reaches the write through AMD display
hardware initialization and the D0 resume path. On DCN42, a DRM atomic
modeset can reach `amdgpu_dm_atomic_commit_tail()` →
`amdgpu_dm_commit_streams()` → `dc_commit_streams()` →
`dc_commit_state_no_check()`. The prepare/optimize bandwidth callbacks
reach the watermark function with `safe_to_lower` false/true
respectively. The port-control branch is enabled in the DCN42 and DCN42B
production defaults. [Mode-commit dispatch](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:5058) · [DCN42
production setting](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c:804)
|
| 5.5 Similar code | DCN32 also writes this field and uses explicit
ASIC-revision checks around its watermark toggles. The candidate leaves
that implementation intact. [DCN32 watermark path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c:769) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The old writes are present at DCN31 line 1055, DCN35
line 538, and in the DCN42 helper called at lines 454 and 482. The
verified runtime benefit comes from DCN35 and DCN42 paths. |
| 6.2 Application | `git apply --check --index --verbose` passed for all
three files. The DCN35 hunk moved by one line. No adjustment is
required. |
| 6.3 Equivalent fix | Inspection of the local functions and their
callers confirms the old behavior is still active. The path-limited
local history search found no equivalent correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** AMD Display Core’s HUBBUB controls
the display hardware’s connection to the Data Fabric. Exposure is
specific to supported AMD display hardware. |
| 7.2 Activity | The latest 20 local AMD Display commits include DCN42
bandwidth and pstate changes and an IPS resume fix. The subsystem is
active. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected systems use AMD Display Core with the
relevant DCN resource pool. The DCN35 implementation is shared by
DCN3.5, 3.5.1, and 3.6. DCN4.2 and 4.2B share the affected watermark
implementation. These resource pools are under `CONFIG_DRM_AMD_DC_FP`. |
| 8.2 Trigger | The driver programs the field during ordinary hardware
initialization, D0 resume, or qualifying display commits. No timing race
is required. The atomic modesetting ioctl requires DRM master access. I
found no unrestricted userspace trigger. The frequency of actual
unwanted disconnections is unknown. |
| 8.3 Severity | **MEDIUM** for the verified hardware-handshake error.
The driver enables autonomous disconnection during normal operation. A
user-visible outage, data loss, or security impact attributable to this
setting has not been established. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The change
removes a known override in reachable paths and follows the hardware
team’s guidance. The remaining uncertainty is the field value supplied
by hardware or firmware across reset and IPS exit on individual
platforms. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for backporting is a specific hardware
handshake, conflicting writes on live paths in v7.3.6, a small
standalone correction, and AMD hardware testing. The limitations are the
unused DCN31 initializer, series-level test coverage, and the absence of
a measured register trace or independently reported end-user symptom.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Removes the two reachable
overrides identified by the hardware guidance. AMD supplied review and
hardware testing. |
| Fixes a real bug affecting users’ hardware | **PASS** | Production
initialization and modesetting select a port-control mode AMD reserves
for IPS entry. |
| Important issue | **PASS** | Hardware-quirk correction with a
specified failure mechanism. Evidence supports medium severity. |
| Small and contained | **PASS** | Three related files, +2/−23, with 56
hunk lines including ordinary diff context. |
| No new features or APIs | **PASS** | The only added lines are a
comment and whitespace. |
| Applies to the local tree | **PASS** | The exact commit diff passed
the indexed application check. |

**9.3 Record:** The applicable exception is a hardware-specific
programming correction. The local stable rules explicitly include
hardware quirks. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** Backport the commit as written to v7.3.6. The verified
DCN35 and DCN42 behavior is sufficient to justify it.

### Verification

- **Phase 1:** Located the commit by exact subject in path-limited
  upstream history. Read the complete commit object and compared its
  rationale and five trailers with the supplied message.
- **Phase 2:** Used `git show --numstat --patch` and inspected each hunk
  against the local function bodies. Confirmed the per-file counts, the
  two added non-executable lines, and the scope of the MMIO changes.
- **Phase 3:** Ran targeted `git blame`, inspected the introducing and
  related commits, and checked release boundaries and local ancestry
  with `git merge-base --is-ancestor`. Reviewed path-limited file,
  symbol, and author histories and the local `MAINTAINERS` entries.
- **Phase 4:** Tried `b4 dig -c`, `-a`, and `-w`. The default endpoint
  returned server errors, as did a mirror retry with `b4`. Direct
  archive retrieval recovered the raw submission and full thread. The
  posted diff and Git diff independently produced patch ID
  `afe58eb3fba24c4ee1d5de4abe18d008b2bf69a3`. Checked recipients,
  replies, the cover letter, test report, alternate revisions, bug
  keywords, and stable-archive results. [Submission](https://www.mail-
  archive.com/amd-gfx%40lists.freedesktop.org/msg150891.html) ·
  [Testing](https://www.mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151294.html)
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source inspection to trace callback assignments, resource
  constructors, initialization, resume, DRM atomic dispatch, watermark
  arguments, production flags, and sibling register writers.
- **Phase 6:** Verified the tag, SHA, and Makefile version. Checked the
  exact diff against the index and working tree. All hunks passed, and
  the three reviewed files had no staged or unstaged changes.
- **Phase 7:** Read subsystem ownership and the latest 20 path-limited
  AMD Display commits.
- **Phase 8:** Checked Kconfig and resource-pool guards, the DRM master
  permission check, the register writers, and AMD’s description of
  disconnection. **Unverified:** actual disconnect frequency, a
  resulting user-visible failure, exact APU revisions in the test
  report, and register values across reset or IPS exit. No local build
  or hardware test was run.
- **Phase 9:** Compared the evidence with the checked-out stable rules,
  confirmed upstream ancestry, and counted the patch with standard
  context. All investigation commands completed before the verdict.

**YES**

 .../drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c  |  5 -----
 .../drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c  |  7 +------
 .../drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c  | 13 +------------
 3 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
index cbcd227890139..35c94ca8335a0 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c
@@ -1048,11 +1048,6 @@ void hubbub31_init(struct hubbub *hubbub)
 				DISPCLK_R_DCHUBBUB_GATE_DIS, 1,
 				DCFCLK_R_DCHUBBUB_GATE_DIS, 1);
 	}
-
-	/*
-	only the DCN will determine when to connect the SDP port
-	*/
-	REG_UPDATE(DCHUBBUB_SDPIF_CFG0,	SDPIF_PORT_CONTROL, 1);
 }
 static const struct hubbub_funcs hubbub31_funcs = {
 	.update_dchub = hubbub2_update_dchub,
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
index 5e5a7a74346d6..43028d8f7a3d1 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c
@@ -530,12 +530,7 @@ void hubbub35_init(struct hubbub *hubbub)
 	hubbub35_set_fgcg(hubbub2,
 			  hubbub->ctx->dc->debug.enable_fine_grain_clock_gating
 				  .bits.dchubbub);
-	/*
-	ignore the "df_pre_cstate_req" from the SDP port control.
-	only the DCN will determine when to connect the SDP port
-	*/
-	REG_UPDATE(DCHUBBUB_SDPIF_CFG0,
-			SDPIF_PORT_CONTROL, 1);
+
 	/*Set SDP's max outstanding request
 	When set to 1: Max outstanding is 512
 	When set to 0: Max outstanding is 256
diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
index ddfc60e845a49..71bc926c70354 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c
@@ -431,13 +431,6 @@ static void hubbub42_allow_self_refresh_control(struct hubbub *hubbub, bool allo
 			DCHUBBUB_ARB_ALLOW_SELF_REFRESH_FORCE_VALUE, 0,
 			DCHUBBUB_ARB_ALLOW_SELF_REFRESH_FORCE_ENABLE, !allow);
 }
-static void hubbub42_set_sdp_control(struct hubbub *hubbub, bool dc_control)
-{
-	struct dcn20_hubbub *hubbub2 = TO_DCN20_HUBBUB(hubbub);
-
-	REG_UPDATE(DCHUBBUB_SDPIF_CFG0,
-			SDPIF_PORT_CONTROL, dc_control);
-}
 
 static bool hubbub42_program_watermarks(
 		struct hubbub *hubbub,
@@ -449,9 +442,8 @@ static bool hubbub42_program_watermarks(
 	struct dcn20_hubbub *hubbub2 = TO_DCN20_HUBBUB(hubbub);
 
 	if (!safe_to_lower && hubbub->ctx->dc->debug.disable_stutter_for_wm_program) {
-		/* before raising watermarks, SDP control give to DF, stutter must be disabled */
+		/* before raising watermarks, stutter must be disabled */
 		wm_pending = true;
-		hubbub42_set_sdp_control(hubbub, false);
 		hubbub42_allow_self_refresh_control(hubbub, false);
 	}
 	if (hubbub42_program_urgent_watermarks(hubbub, watermarks, safe_to_lower))
@@ -478,9 +470,6 @@ static bool hubbub42_program_watermarks(
 
 	if (safe_to_lower || hubbub->ctx->dc->debug.disable_stutter)
 		hubbub42_allow_self_refresh_control(hubbub, !hubbub->ctx->dc->debug.disable_stutter);
-	if (safe_to_lower && hubbub->ctx->dc->debug.disable_stutter_for_wm_program) {
-		hubbub42_set_sdp_control(hubbub, true);
-	}
 	hubbub32_force_usr_retraining_allow(hubbub, hubbub->ctx->dc->debug.force_usr_allow);
 
 	return wm_pending;
-- 
2.53.0

