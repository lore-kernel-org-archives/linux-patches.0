Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874904;
	b=r60v84700IONBKDmZuPAsXbldJ7p00HZQJLzB/SODQkCN2FjR8BpUrjGcBmmSWmjVNE6
	 T2OxZ71ahGqGhuUezYKZtpvFn7EAvLjdzn8u6DY/Vd8UXSUpMiQlzhdjNKDwsTpD8Z0BZ
	 WsYjXmY/GS9FSXJQPIuzdyPKBBe3FJ2qcLESje4rmmaWhq22vjCEqPfaThqUYh3HM+Htm
	 xVz1Bygu/zY8P7rNiGkuPo6J8X3Z84scMsxuzLqe1OMRgQAhY6Xxb5Hp0vQrI10Pk9Jcv
	 IpOFPB8Dz3oKXmcSlvGqq7hg2UUF4O1+SbWs2kS8TfS9QqoRQqS82GyRVcV5VUXAkuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ydN4XXtn+SYdI1xbJILcW7Dzj0RnTokVTwL63YgmEsU=;
	b=v6t93JmU1zuYdwsqZ23dXoG7UYljjeNPDtpb0QD/AxkZ4Ges7ei/CAdKPgQnsKjBBbDO
	 WGMODaWDeTkYA4rAwgzPtLRNKXfb0xzPl9u8gGVjPa/MeE+gfkALs5l9K72mB71LuixAI
	 MNALaoQyEqbAylNIZyjRCD36VYUwo1Ab6RBUe/5yis5HO1EN6puomU4bH8IiSiHY7g9zo
	 rL/xz4QIRmMZZXReOXNnJQ66qdgjfPVtA/Hx1qHxQJTBmXscevGObucQDUsDZ2Yh+Wd4f
	 G82o0VKMh/1InU7M21TkANVZ86fTXffJUlkmFxIXwPR3BPraQ4NHbk6lw8aA+5HhlWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmCxBCrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E6C615E560;
	Mon, 21 Dec 2026 17:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmCxBCrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA38C1F000D9;
	Mon, 21 Dec 2026 17:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874903;
	bh=ydN4XXtn+SYdI1xbJILcW7Dzj0RnTokVTwL63YgmEsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bmCxBCrgA1xw6aOzEVOmwN94+1GKd0tjI/lehOWwDeRt+QecpwJ4d1v611B9Ygs1j
	 eLYTIC4K+5glaat4fBn/BTwn63zrinHK5Eb62Y9C1fxi3F513s7uF1zuqhcn5otaXf
	 zEFrjAR+od/faLHdDNsT7dveDep+o/L05XAiTuDJcu1q15n1EzZnW1+Se6vngrJUIO
	 HpncAKNqgRiBZ8A19ulwIa1/XoigzhK8c3/tjmo1J7l9I6pdjPLvidQ8US/UFMBKwS
	 Qm3iKY5IPgg5iIRCxyi9iclW8VuuMAEAXfe9DT3ErFBsQAXHsKD0sdyZPg4r1tmFvW
	 GLWZGfzZjG4Dg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ovidiu Bunea <ovidiu.bunea@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amd/display: Add condition to skip MALL calculations if there is no MALL
Date: Mon, 21 Dec 2026 12:04:03 -0500
Message-ID: <20261221171316.1184659-928-sashal@kernel.org>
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

[ Upstream commit fd81d335f067cd8055710d08798c36557b5a6b91 ]

[Why & How]
DCN42 has 0 bytes allocated for MALL, but this results in a 0 <= 0 comparison in
CalculateMALLUseForStaticScreen(), which blindly returns true.

This causes DML to calculate with is_using_mall_for_ss[n] = true.
Example:
0 + 0 <= 0  ->  true
        |
        v
   is_using_mall_for_ss[1] = true
        |
        v
   use_one_row_for_frame[1] = true
   PTE_BUFFER_MODE[1]       = true
        |
        v
   dpte_row_height    :     128  ->       808
   dpte_row_width_ub  : 196,608  -> 1,204,224
        |
        +--> DST_Y_PER_PTE_ROW_NOM_L = 808
        |
        +--> N_groups = ceil(1,204,224 / 65,536 / 2) = 10
                 |
                 v
        REFCYC_PER_PTE_GROUP_NOM_L = 8416 (0x20E0)

Currently, DML does not plumb out the programming for PTE_BUFFER_MODE and FORCE_ONE_ROW_FOR_FRAME,
but even adding that programming does not enable the mode to work with these values.

The simplest fix is to just block any opportunistic MALL calculations.

Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Chenyu Chen <chen-yu.chen@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `fd81d335f067c` to the checked-out **Linux v7.3.6** tree. Its
DCN42 display code sets every plane’s calculated MALL size to zero when
the hardware has no MALL allocation. The selector then treats an
eligible plane as fitting because `0 + 0 <= 0`. I reproduced that
incorrect selection with the local function and verified that the four-
line patch corrects it. The patch applies cleanly. [Local
selector](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dm
l21/src/dml2_core/dml2_core_dcn4_calcs.c:1976)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amd/display`. Action `Add`. The stated
  intent is to skip automatic static-screen cache selection when the
  display engine has no MALL allocation.
- **1.2 Record:** `Reviewed-by: Dillon Varone <dillon.varone@amd.com>`,
  `Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>`, `Signed-off-by:
  Chenyu Chen <chen-yu.chen@amd.com>`, `Tested-by: Daniel Wheeler
  <daniel.wheeler@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. These are all the trailers. There is no
  `Fixes`, `Reported-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author reports a DCN42 display mode that fails
  with the calculated values. In the example, the false cache selection
  changes the PTE row height from 128 to 808 and produces
  `REFCYC_PER_PTE_GROUP_NOM_L = 8416`. The author reports that adding
  programming for the two mode-control fields still did not make the
  mode work. The report identifies the hardware generation but gives no
  kernel version, crash trace, or complete display configuration.
  [Original submission](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150923.html)
- **1.4 Record:** Despite the subject verb `Add`, this is a correctness
  fix. The condition prevents the model from using a hardware resource
  whose capacity is zero.

### Phase 2 — Diff

- **2.1 Record:** One file, `dml2_core_dcn4_calcs.c`, one hunk, four
  insertions, zero deletions. The only modified function is
  `CalculateMALLUseForStaticScreen()`.
- **2.2 Record:** Previously, the function initialized every active
  plane’s output from its explicit override, then always entered the
  automatic selection loop. The patch returns between those operations
  when `MALLAllocatedForDCN == 0`. This is the normal calculation path.
- **2.3 Record:** The bug is a capacity-check logic error. With a zero
  budget and zero calculated surface sizes, an automatic plane whose PTE
  row fits the buffer can pass every eligibility check. The function
  then writes `true` to `is_using_mall_for_ss[k]`. The function itself
  returns `void`.
- **2.4 Record:** The guard is in the correct place. Every active output
  is initialized before returning, including explicitly force-enabled
  planes. A positive budget still permits exact fits. Changing `<=` to
  `<` would have broken that valid case. The patch adds no allocation,
  lock, register write, or interface. [Selection
  loop](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/dml2
  1/src/dml2_core/dml2_core_dcn4_calcs.c:1991)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both the comparison and the upstream
  zeroing of surface sizes to `70839da63605`, “Add new DCN401 sources,”
  first present in v6.11. DCN42 resource support came later in
  `bd096a56da7c`, with resource-pool dispatch enabled by `6b2dd7d37bad`
  in the v7.1 development cycle. Both the calculation and the DCN42 path
  exist in this checkout.
- **3.2 Record:** There is no `Fixes:` target. The introduction above
  was established from blame and release ancestry.
- **3.3 Record:** Local file history includes `29c0f7c655f4`, a zero-
  viewport divide-by-zero fix, and `761f2c927c36`, a TD-LUT input fix.
  The MALL selector still contains the original comparison. The
  candidate was submitted in a display patch series.
- **3.4 Record:** Ovidiu Bunea is a recurring AMD display contributor.
  His local history includes `23dee18f6503` on DML2.1 mode programming
  and `c2572d535be4` on DCN4x display programming. `MAINTAINERS` lists
  Austin Zheng and Jun Lei for DML and identifies final signatory Alex
  Deucher as an AMDGPU maintainer. [Maintainer
  entries](/home/sasha/linux-cve/MAINTAINERS:1112)
- **3.5 Record:** The fix uses an existing function argument and
  introduces no dependency. The nearby DCN42B capability patches modify
  that variant’s resource data. The DCN42 path already supplies zero in
  this tree, independently of those patches.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig`, `-a`, and `-w` returned server errors. I
  recovered the original September 8, 2026 submission from the archive
  and verified that its patch ID matches the commit. The subject search
  found one revision. The 68-message thread contained no direct reply to
  patch 60, NAK, or request to change it. [Archived patch and
  thread](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260908113338.2433445-61-chen-yu.chen@amd.com/)
- **4.2 Record:** Chenyu Chen sent the patch to `amd-gfx`, copying AMD
  Display Core maintainers Harry Wentland and Leo Li, reviewer Dillon
  Varone, and tester Daniel Wheeler. Wheeler reported testing the series
  on two APU and two discrete-GPU systems across multiple display
  configurations. His report does not identify a DCN42-specific retest.
  [Test report](https://lore-kernel.gnuweeb.org/amd-gfx/DS0PR12MB6534A15
  D702EE87054A12A6B9CBB2@DS0PR12MB6534.namprd12.prod.outlook.com/)
- **4.3 Record:** The original patch is the bug report I could verify. A
  search for the function and DCN42 returned that submission. The number
  of affected users and the exact visible symptom beyond the nonworking
  mode are unknown.
- **4.4 Record:** This was patch **60/66**. Patches 56 and 57 removed
  incorrectly advertised MALL capabilities from **DCN42B**. Their
  respective diffs touch the DCN42B resource file and bounding box.
  Neither supplies code required by patch 60 on DCN42. [Series cover
  letter](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150888.html)
- **4.5 Record:** The stable archive mirror returned no matches for the
  patch phrase. Direct lore access returned HTTP 403, and a broader
  stable search encountered an anti-bot page. I found no verified
  stable-specific nomination or objection. [Stable archive
  search](https://lore-
  kernel.gnuweeb.org/stable/?q=%22skip+MALL+calculations%22)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `CalculateMALLUseForStaticScreen()` is the sole
  modified function.
- **5.2 Record:** Its sole direct caller in this translation unit is
  `CalculateVMRowAndSwath()`. Both `dml_core_mode_support()` and
  `dml_core_mode_programming()` call it. Both explicitly zero each
  active plane’s MALL size when the allocation is zero. That establishes
  the two zero operands on the actual path. [Mode
  support](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/d
  ml21/src/dml2_core/dml2_core_dcn4_calcs.c:8993) · [Mode
  programming](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2
  _0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c:10818)
- **5.3 Record:** The helper reads per-plane inputs, writes the
  selection array, and calls only logging macros. Its caller uses that
  array to select one-row geometry and, with GPU virtual memory enabled,
  PTE buffer mode. The DCN42 hub later writes the derived row and PTE-
  group timing registers. [Caller](/home/sasha/linux-cve/drivers/gpu/drm
  /amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c:3140
  ) · [Register writes](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/hubp/dcn42/dcn42_hubp.c:190)
- **5.4 Record:** A DRM atomic modeset requiring global validation
  reaches `amdgpu_dm_atomic_check()`, `dc_validate_global_state()`,
  `dcn42_validate_bandwidth()`, and DML2.1. The DCN42 factory selects
  the DCN4 mode-support and programming functions traced above. This is
  reachable through ordinary display management. The atomic ioctl
  requires DRM master access. [Atomic check](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:6548) · [DCN42
  dispatch](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/dml2_0/
  dml21/src/dml2_core/dml2_core_factory.c:37) · [Ioctl
  permission](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:714)
- **5.5 Record:** The older `display_mode_core.c` has a similar capacity
  comparison. Its presence is not needed to establish the DCN42 bug. The
  DCN42 configuration examined here selects DML2.1. [Sibling
  implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_core.c:5824)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The local DCN42 resource setup enables DML2.1. Its
  display-core object is zero-initialized, DCN42 leaves
  `mall_size_total` at zero, and the SoC translator passes that capacity
  to DML in MiB. The unguarded selector is present. [DCN42 resource
  settings](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resourc
  e/dcn42/dcn42_resource.c:787) · [Capacity
  translation](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/soc_
  and_ip_translator/dcn42/dcn42_soc_and_ip_translator.c:145)
- **6.2 Record:** `git apply --check --verbose` succeeded with a two-
  line offset and no edits required. Applying the patch to a temporary
  copy of the local source produced a helper identical to the upstream
  fixed function.
- **6.3 Record:** The path-limited history search found no equivalent
  fix. Testing the local helper confirmed that it still selects both
  eligible automatic planes in a two-plane, zero-budget case.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, AMD Display Core’s Display Mode
  Library. The demonstrated impact is specific to display hardware and
  configuration.
- **7.2 Record:** The subsystem is active. The latest 20 local display
  commits include DCN42 power-state work, display-register programming
  fixes, and trace fixes. Blame shows the faulty comparison predates
  that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated population is users of DCN42 displays
  with AMD Display Core enabled. The checked-out `.config` disables
  AMDGPU, so local execution testing covered the extracted helper.
- **8.2 Record:** The trigger is deterministic: zero MALL allocation, an
  active plane eligible for automatic selection, and a PTE row that fits
  the buffer. A display manager with modesetting access can enter this
  path. Field frequency is unknown.
- **8.3 Record:** **MEDIUM severity.** The author reports a nonworking
  display mode and provides the erroneous values. Local code and testing
  confirm the false selection and its effect on the calculation. A
  system crash, data loss, or security impact was not reported.
  [Original report](https://www.mail-archive.com/amd-
  gfx@lists.freedesktop.org/msg150923.html)
- **8.4 Record:** **High benefit for the affected mode, low regression
  risk.** An isolated C test of the original and patched functions
  passed **2,700 comparisons** across budgets, plane sizes, fit flags,
  and overrides. The zero-budget case reproduced before the patch and
  passed afterward. All tested positive-budget outputs agreed.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the reported mode
  failure, verified local call path, reproduced calculation error,
  upstream review and testing, and clean application. The limits are the
  unknown incidence and absence of a local hardware retest. Neither
  changes the demonstrated zero-budget error.
- **9.2 Record:** The six requested criteria, assessed against the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7), are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The guard follows output
  initialization. The focused test passed, and upstream recorded
  testing. |
  | Fixes a real user-affecting bug | PASS | The author reported a
  nonworking mode. Local execution reproduced the underlying false cache
  selection. |
  | Important issue | PASS | Incorrect display timing calculations
  prevent the reported hardware mode from working. |
  | Small and contained | PASS | Four inserted lines, one function, one
  file. |
  | No new feature or API | PASS | Uses the existing capacity argument
  and output array. |
  | Applies to this tree | PASS | The exact patch passed `git apply
  --check` on v7.3.6. |

- **9.3 Record:** No exception is needed. This is a display-programming
  correctness fix.
- **9.4 Record:** Backport the candidate as written to the checked-out
  tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the Makefile, `git describe HEAD`, and the HEAD commit.
Located the candidate by path-limited subject search and read its
author, body, and complete trailers with `git show`. |
| 2 | Inspected `git show --numstat --patch`, ran `git show --check`,
and read the entire selector and its output consumers. Confirmed one
four-line insertion and the position of the return. |
| 3 | Blamed the selector, both surface-zeroing branches, and DCN42
setup. Checked introducing commits against release tags and HEAD with
`git merge-base --is-ancestor`. Read path-limited file and author
histories and the relevant `MAINTAINERS` entries. |
| 4 | Tried all three `b4 dig` forms and direct lore access. Recovered
the raw mail and 68-message thread from the mirror. The mail and commit
both produced patch ID `9f47a48df3ecb8a7b3d6f5e726d2b3980a274559`.
Checked recipients, revisions, replies, the test report, companion
patches, and stable archive search results. |
| 5 | With no semcode tool available, used scoped source searches and
direct reads to trace the atomic ioctl, DCN42 dispatch, both DML
callers, output consumers, register writes, and sibling selector. |
| 6 | Checked capacity initialization, translation, local file history,
and the exact patch against the checkout. Applied it to a temporary
source copy and compared the resulting function with upstream. |
| 7 | Read AMD display Kconfig, build rules, maintainer entries, and the
latest 20 path-limited subsystem commits. |
| 8 | Compiled the original and patched helper with the local display
configuration type. Ran 2,700 two-plane comparisons. **Unverified on
hardware:** the precise failing display configuration, the example
register values on a live device, and field incidence. |
| 9 | Read the checked-out stable rules and evaluated each requested
criterion against the local source, test results, and archived
submission. |

**YES**

 .../dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c      | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
index 25aeb2de9bf1e..52d54674fff26 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
@@ -1999,6 +1999,10 @@ static void CalculateMALLUseForStaticScreen(
 #endif
 	}
 
+	/*  If no MALL is allocated for DCN, there is no need to calculate usage for static screen. */
+	if (MALLAllocatedForDCN == 0)
+		return;
+
 	SurfaceToAddToMALL = 0;
 	CanAddAnotherSurfaceToMALL = true;
 	while (CanAddAnotherSurfaceToMALL) {
-- 
2.53.0

