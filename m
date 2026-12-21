Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873755;
	b=IPtcNiHY5huzEie54xBcDmA+QdRwaD53UrEzznhFxat1BNZlDT2U06fu0WVGqPZ1tSDj
	 fVTfPnRyAjkhh4cA+4Wo37WtZGqVnatCR5OvS8/90GH2m/Tqyu552T3aPKXxT0MfWiSqB
	 Yw6r4jQGMgDCX00HZMEHu1G4f26tGSUAJ3GJI3RyMH+1HRrAxhotqNwgZKRQG32843GCV
	 bxQCYWtmr9V3PJgzsFXuISW/Ap+0JuJhudcNHkcGHLYLCej7XGWKvc9AyDPOOVhHDGD0R
	 EziPoSTxQ/xIxxlWgCiTn8wbjCg+AQFnj2UXmtV2m4fJGvtSudCeSwsnssU8q425ZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0AKHnjRVhfraSRPNidPJgudH9iFQ+wKWBcyLOVMkZIU=;
	b=xwCBY20+RIw40t+KRhJkMUzAOfLVwzyI8V7cAadLzbhePXwnTS1AFZ5XIdz0CoFNc9MS
	 Vt7EH6e0x4anY32eKi2IwWOAL90IgusQyzLro0erbM+/FnVnF1Ly+O4Ya5+G4/vn8xAP4
	 6HjZaz7pUGa5hxHMA6vuw0n1TZgVky8ZBJBza1lDCmZEOw8eRi0cktebUlWzaZ0fnJQ2R
	 Zo+oGz4SKRHI7iCfT8Km28VJJr0Nrk3JxLswn50zau8+HwRhARXnVrGTeqXLTXi4jtLUc
	 9OdDYWfZ9fMZSPoPsyeoljJhoVm7OeXR0DIS9xxM6HrOzLYVSes2Iqv0cIJGAqoXTAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTUz82TS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E889606B859;
	Mon, 21 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTUz82TS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBC81F000D9;
	Mon, 21 Dec 2026 17:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873755;
	bh=0AKHnjRVhfraSRPNidPJgudH9iFQ+wKWBcyLOVMkZIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTUz82TS7AJSOY1/ooWsK3VoRap3q13P5oJcIMgMT5IDB6/YYul5k+K6v0DLqTCKp
	 PshMFF/SWkN5hVBMH8bK5IWE6jNyWju2iYYZMsqHMhTdNAojNY9XquMTo8J0jVO7Ua
	 AFzLQSnYNIfTTzakR0tJ+QB2LevmHuckj144bTPwblIZsfGqzoIGOEt9x+ZL0qjrXp
	 KecVxs8Y+JSzXqhrzfhR1pyryw2UYgHaajjF1FfPaU+CIit+KcVtMh1OtfiZlKdGjq
	 qcUHBfvyFI34UL5uY8MV3eHmaZ0ER/sLt2WWolnYuBCmL0JNE2Hi5OWZGxPHP8YjGY
	 WP/8GGADC5auw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jesse Zhang <Jesse.Zhang@amd.com>,
	James Zhu <James.Zhu@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/amdgpu/mes12: clear event log on resume to avoid MES page fault
Date: Mon, 21 Dec 2026 11:53:39 -0500
Message-ID: <20261221171316.1184659-304-sashal@kernel.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 388c53d2135ca4c8c733c0b9a87ccc1720924b2b ]

The MES event-log/MSCRATCH region is only zeroed once at sw_init. On the
resume path (hw_init without sw_init) it retains stale data, so with
mes_log_enable=1 the MES firmware walks stale pointers on activation and
triggers a recoverable CPC page fault:

  [gfxhub] page fault (src_id:0 ring:153 vmid:0 pasid:0)
    in page starting at address 0x000000855c237000 from client 10
    GCVM_L2_PROTECTION_FAULT_STATUS:0x00000B33
    Faulty UTCL2 client ID: CPC (0x5)
    MORE_FAULTS: 0x1  WALKER_ERROR: 0x1  PERMISSION_FAULTS: 0x3
    MAPPING_ERROR: 0x1  RW: 0x0

Re-clear it before unhalting MES.

Reviewed-by: James Zhu <James.Zhu@amd.com>
Tested-by: James Zhu <James.Zhu@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `388c53d2135c` to the checked-out Linux v7.3.6 tree.** With
MES logging enabled, this tree reuses the previous session’s event-log
and scratch buffer when it restarts the GPU firmware. The patch clears
that buffer before either MES pipe starts. It addresses a reported,
recoverable GPU page fault, applies without edits, and compiled
successfully against this checkout.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `drm/amdgpu/mes12`. **Action:** “clear.” The
intent is to prevent a MES page fault on resume. |
| 1.2 | `Reviewed-by: James Zhu <James.Zhu@amd.com>` · `Tested-by: James
Zhu <James.Zhu@amd.com>` · `Signed-off-by: Jesse Zhang
<Jesse.Zhang@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. These are the complete trailers. |
| 1.3 | The author reports that MES firmware follows stale pointers when
reactivated with `mes_log_enable=1`. The supplied hardware log
identifies the CPC client, `WALKER_ERROR: 0x1`, and
`GCVM_L2_PROTECTION_FAULT_STATUS:0x00000B33`. The author describes the
fault as recoverable and gives no affected kernel or firmware version. |
| 1.4 | This is an explicit bug fix. The message identifies the failing
operation, records the hardware fault, and explains why software
initialization alone cannot prevent it on resume. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/gpu/drm/amd/amdgpu/mes_v12_0.c`, one hunk,
**11 additions and 0 deletions**. Only `mes_v12_0_enable()` changes. |
| 2.2 | Before the change, the enable path went straight to selecting
each pipe, programming its scratch address, and activating it. The patch
first checks the logging flag and CPU mapping, then clears exactly
`event_log_size` bytes. This runs once per enable call, before the pipe
loop. |
| 2.3 | **Initialization bug across suspend/resume.** Software
initialization allocates and clears the buffer. Hardware resume can
reuse the allocation without repeating software initialization. The new
clear restores the initial contents at the point firmware needs them. |
| 2.4 | The size and CPU pointer match the existing allocation and
initial `memset`. The patch adds no allocation, lock, or error path. Its
observable trade-off is that each activation discards the previous
session’s diagnostic log, including the contents exposed through
debugfs. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `335acfb64eb8` as introducing per-pipe MES12
scratch programming and the combined event-log/scratch allocation.
Ancestry places that code first in the **v6.14** release cycle and
confirms it is in local `HEAD`. This dates the driver mechanism. The
first firmware version exhibiting the fault is unknown. |
| 3.2 | The candidate has no `Fixes:` trailer. I inspected
`335acfb64eb8` directly. Its message confirms that firmware reads the
scratch registers on microcode start. |
| 3.3 | `144df260f3da` addressed two pipes writing to the same log
buffer. `4343f814e53f` simplified the resume callback. Neither clears
the buffer before activation. Recent local MES12 changes include ring
timeout reporting and queue dispatch fixes. |
| 3.4 | Jesse Zhang is a regular AMDGPU contributor. Path-limited
history shows fixes for GFX12, user queues, and MES ring fences.
`MAINTAINERS` lists Alex Deucher and Christian König for this driver. |
| 3.5 | The patch uses existing fields, the existing logging flag, and
`memset`. File history, the single-patch submission, and the successful
local build support applying it standalone. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. `b4 dig -a` found one
revision, v1, submitted September 15, 2026. The retrieved thread
contains the patch and James Zhu’s September 16 reply giving both review
and test confirmation. Neither message raises an objection or requests a
stable backport. [Original submission](https://lore.kernel.org/amd-
gfx/20260915071404.3906274-1-Jesse.Zhang@amd.com/) · [Review and test
reply](https://lore.kernel.org/amd-
gfx/de0dc981-0aa0-40c5-b24b-d70f76e30e9b@amd.com/) |
| 4.2 | `b4 dig -w` listed Jesse Zhang, `amd-gfx`, Alex Deucher,
Christian König, James Zhu, and Shaoyun Liu. Both listed driver
maintainers were included. James Zhu supplied the review and test
results. |
| 4.3 | The original submission contains the fault report. A lore search
for the distinctive fault wording returned the submission and its reply.
The number of affected users and the tester’s hardware and firmware
versions remain unverified. |
| 4.4 | The matching submission is a standalone `[PATCH]`. The revision
and author/subject searches found no companion patch. |
| 4.5 | Searches of the stable archive by subject and by `MSCRATCH`,
`CPC`, and `mes_log_enable` returned no matches. A control query against
the same archive returned a result. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `mes_v12_0_enable()` is the only modified function. |
| 5.2 | Two callers pass `true`: `mes_v12_0_kiq_hw_init()` and, when MES
KIQ is disabled, `mes_v12_0_hw_init()`. Three pass `false`:
`mes_v12_0_set_ucode_start_addr()`, `mes_v12_0_load_microcode()`, and
`mes_v12_0_kiq_hw_fini()`. Only the two activation calls reach the added
code. |
| 5.3 | The existing function takes `srbm_mutex`, selects each pipe,
writes its MSCRATCH registers when logging is enabled, then writes
`CP_MES_CNTL` to activate it. The clear precedes the first activation,
including on unified MES where two pipes share the allocation. |
| 5.4 | The local discovery code enables MES KIQ for GC 12.0.0 and
12.0.1. On those devices, the system PM callback reaches device IP
resume, GFX12 resume, `gfx_v12_0_hw_init()`, `gfx_v12_0_cp_resume()`,
and the registered `mes_v12_0_kiq_hw_init()` callback, which enables
MES. This establishes reachability even when the separate MES hardware-
init callback skips its own enable call. [GFX12 resume
path](/home/sasha/linux-cve/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c:3550)
· [MES12 activation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c:1987) |
| 5.5 | MES11 also programs MSCRATCH when logging is enabled. The report
and test cover MES12. The sibling implementation alone does not
establish the same fault there. |

## Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The local enable path contains the scratch programming and lacks the
pre-activation clear. The common initializer contains the one-time
clear. [Local enable path](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c:1310) · [Allocation and
initial clear](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c:63) |
| 6.2 | `git apply --check --index --verbose` succeeded with a two-line
offset. The only file difference between the candidate’s parent and this
checkout is in packet-completion polling. I applied the patch to a
temporary source copy and compiled `mes_v12_0.o` with
`CONFIG_DRM_AMDGPU=y`. No backport adjustment was needed. |
| 6.3 | A search of the local history and all driver references to
`event_log_cpu_addr` found no equivalent resume-time clear. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, hardware-specific. This is the AMDGPU Micro
Engine Scheduler activation path for the GC versions identified above. |
| 7.2 | The subsystem is active. The latest 20 local AMDGPU commits
include GFX12 power management, queue fixes, and MES timeout reporting.
|

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users need hardware using `mes_v12_0` and MES logging
enabled. The module parameter defaults to `0` and has sysfs mode `0444`.
[Parameter definition](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:691) |
| 8.2 | The documented trigger is resume with the log buffer retained
from a previous activation. This is a normal power-management path under
an opt-in configuration. Trigger frequency and direct unprivileged
control were not established. |
| 8.3 | **MEDIUM.** The evidence establishes a recoverable GPU page
fault during firmware activation. The report contains no system panic,
persistent hang, or data loss. |
| 8.4 | **Benefit outweighs low regression risk.** The patch prevents an
observed hardware fault for affected users. Its cost is one bounded
clear per logged activation and loss of the previous log contents.
Logging-disabled systems skip the clear. |

## Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** observed fault, reachable local path, matching buffer
bounds, independent review and test, clean application, successful
object build. **Against:** logging is opt-in, the reported fault is
recoverable, and earlier diagnostics are erased. **Unresolved:** exact
firmware coverage, incidence, and local hardware reproduction. |
| 9.2 | Stable criteria are recorded individually below. |
| 9.3 | No exception is needed. This qualifies as a driver
initialization bug fix. |
| 9.4 | Backport the commit unchanged to this checkout. |

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Clears the original
allocation before firmware activation. James Zhu reviewed and tested the
patch. |
| Fixes a real bug | **PASS** | The submission records a decoded CPC
page fault, and the local source contains the reported lifecycle. |
| Important issue | **PASS** | A real GPU memory-access fault occurs
during resume. Its recoverability limits severity. |
| Small and contained | **PASS** | One function, one hunk, 11 added
lines including the comment. |
| No new feature or API | **PASS** | Uses the existing allocation and
module parameter. |
| Applies to the local tree | **PASS** | Exact patch passed the apply
check and the patched driver object compiled. |

## Verification

- **Phase 1.** Matched the supplied subject, body, and four trailers to
  `git show 388c53d2135c`. Confirmed the commit is an ancestor of
  `origin/master`.
- **Phase 2.** Checked `git show --numstat`, the complete diff, and the
  local allocation, enable, unhalt, and debugfs-read code. These
  establish the scope, bounds, ordering, and diagnostic trade-off.
- **Phase 3.** Ran range-limited blame, inspected the originating and
  related commits, tested release and `HEAD` ancestry, and searched
  path-limited file and author history. Initial parallel history checks
  hit a temporary sandbox mount-space error. The read-only retry
  completed.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both
  archived messages. Direct web and Atom requests failed. The public-
  inbox mbox endpoint returned the original discussion and supplied the
  bug-report, series, and stable-list search results.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  reads identified the five callers, KIQ callback registration, PM
  dispatch, register writes, and sibling MES implementations.
- **Phase 6.** Checked the release tag, Makefile version, local file
  history, diff against the upstream parent, buffer references, and
  indexed patch applicability. The temporary AMDGPU-enabled build
  produced the patched object successfully.
- **Phase 7.** Checked the local `MAINTAINERS` entry, IP discovery
  cases, and latest 20 AMDGPU commits.
- **Phase 8.** Checked the parameter default and permissions, system
  sleep interface, resume call chain, debugfs reader, and reported fault
  status. No `/dev/dri` device was available for a local hardware test.
- **Phase 9.** Compared those results with the checkout’s [stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6). The decision relies on the documented recoverable fault,
  its verified local code path, and the tested fix.

**YES**

 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index bb9892d1bd051..688ebea9701de 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -1308,6 +1308,17 @@ static void mes_v12_0_enable(struct amdgpu_device *adev, bool enable)
 	uint32_t pipe, data = 0;
 
 	if (enable) {
+		/*
+		 * The event-log/MSCRATCH region is only zeroed once at sw_init.
+		 * On the resume path (hw_init without sw_init) it still holds the
+		 * previous session's data, so the MES firmware walks stale
+		 * pointers on activation and triggers a CPC page fault. Re-clear
+		 * it before unhalting MES.
+		 */
+		if (amdgpu_mes_log_enable && adev->mes.event_log_cpu_addr)
+			memset(adev->mes.event_log_cpu_addr, 0,
+			       adev->mes.event_log_size);
+
 		mutex_lock(&adev->srbm_mutex);
 		for (pipe = 0; pipe < AMDGPU_MAX_MES_PIPES; pipe++) {
 			soc24_grbm_select(adev, 3, pipe, 0, 0);
-- 
2.53.0

