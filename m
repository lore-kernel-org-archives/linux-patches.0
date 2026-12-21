Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874380;
	b=0BWATRlWbZq5ai0MoAjbOxf/vFBhgXZMCGQVWkJ6hOZ64pCFC48BlpTHA376swPc5nmy
	 +M+CQIKyePIVLeEjPWoQF9uo+3whws62frq81MIDujpuCGeEawBbdEwA0bnwjXw2Iyt4W
	 zkREzoYaHI/+j8JiY9aOTEdQ1VmmnUfk0KDb6FHntkCv3VOKgFp581EX7nDkEfZZm+GO+
	 A8Bbus6ziEqz6q7+E+Oo86jwdewUCoLpMrqPThWOQio158hXQBhZfOx5pu0XOBiNb8vuM
	 8h3F7Ac1MBqP9BX2aKZJIgeHZNHpTvGaUZkTTdtGX1GPUi5WzRTuyU0sOngDISobobQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PcKjupKeXF4Z9cyMmvCfeMfJHmGAg4hXmqbdY2RLCXU=;
	b=SpqQ9oenvOqYkdaZu+cDJ2A/0rszU5mkaQmiIQbFYTO5JM9lWZA8ATPEjLI6QIQYTIVU
	 L1LrVlWiWYvrviAKJuxLVEfl4BCYMzxi8bisFGfWjNNa9PG/ZzrVRXSvjY7RoSBvvWHhp
	 1CI4a4LZxjArYuwPq7YjEVu3+aqtesWPYtRdcf1k833tA61gqC/phX7KXSL1FY7+evLio
	 XhYtHyaxfpxXUPAT+fqr4uHr3SHDT9rRCvOLklRG373k3D1PFLdvsUsfTZBECfSubXtFZ
	 368cyK0gLbsYByJuGokkKfHrqnvD9MnpuZRsuB1omdCdk5gE10zuNbBADtncTauf6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgGg3AfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98F9607C0B7;
	Mon, 21 Dec 2026 17:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgGg3AfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856191F000DA;
	Mon, 21 Dec 2026 17:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874380;
	bh=PcKjupKeXF4Z9cyMmvCfeMfJHmGAg4hXmqbdY2RLCXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgGg3AfQAIezWa9zfIgZgobTEoCQQm7+IoBIP5nnlnBJOUU4QF4rEtvRxFO1TMTWp
	 IJraW7Wutf8kzjwkkR+VdvB/kRGQn73Yd/kJR1fY21u3mURVUzptJtGoRZNGZLKs1w
	 cwmElRhY4WmPR7oupAkJezHm5e0D/pdXz+HaJZqFJDUVsxRGHTD/wjb+9WINNwCTVd
	 NUY5NP2LPhwDLKI8NoK9wAb6SJd0duY5YOev8Qtb+rmsoAdwJ2UTikceXn5jrw1GWp
	 axqL4vmyfGBg0We4fafv6MGgW4hyDQxBFBgiOXpRO0zDCDF+6Rs8sS+03I8dF1e3VJ
	 umL74qWGZGEfw==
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Select KUnit helpers
Date: Mon, 21 Dec 2026 11:59:05 -0500
Message-ID: <20261221171316.1184659-630-sashal@kernel.org>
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

[ Upstream commit 7c23fe74a152ea0fa0791e134d27c4a13cd8636c ]

[WHAT]
DRM_KUNIT_TEST_HELPERS has no prompt, so it can only be turned on by a
select.  DRM_AMD_DC_KUNIT_TEST merely depended on it, which forced the
amdgpu_dm KUnit config to enable CONFIG_DRM_KUNIT_TEST as well and drag
in the entire core DRM test suite.

[HOW]
Select DRM_KUNIT_TEST_HELPERS from DRM_AMD_DC_KUNIT_TEST, matching what
DRM_KUNIT_TEST and DRM_TTM_KUNIT_TEST already do, and drop
CONFIG_DRM_KUNIT_TEST from the amdgpu_dm kunitconfig.  The amdgpu_dm
tests now build standalone and a run executes only the amdgpu_dm suites.

Assisted-by: Copilot:Claude-Opus-5
Reviewed-by: Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `7c23fe74a152` to the checked-out **v7.3.6**
tree. I reproduced a configuration regression: when the core DRM tests
are disabled, KUnit rejects the requested AMD display test
configuration. With the patch, the same configuration passes, and both
the DRM helper and an AMD test that uses it compile. The benefit is
specific to developers and CI building these tests.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `drm/amd/display`, verb `Select`. The AMD display tests
should enable their required DRM KUnit helpers directly. |
| 1.2 Tags | `Assisted-by: Copilot:Claude-Opus-5` · `Reviewed-by:
Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>` · `Signed-off-by: Alex
Hung <alex.hung@amd.com>` · `Signed-off-by: George Zhang
<george.zhang@amd.com>` · `Tested-by: Dan Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. No `Fixes`, `Reported-by`, `Acked-by`,
`Link`, or stable `Cc` trailer. |
| 1.3 Body | The helper has no Kconfig prompt. The AMD tests depend on
it, so the shipped fragment enables the core DRM tests to select it. The
author reports that the change permits an AMD-only test run. The message
names no affected release and describes no crash or compiler diagnostic.
|
| 1.4 Hidden fix | This corrects a build-configuration bug. Removing
just the core-test setting on v7.3.6 makes KUnit report that the
requested AMD tests and helpers are missing. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | AMD display `Kconfig` changes by +2/−1 and
`amdgpu_dm/tests/.kunitconfig` by +0/−1. Total +2/−2. No C function
changes. |
| 2.2 Hunk behavior | The first hunk moves `DRM_KUNIT_TEST_HELPERS` from
`depends on` to `select`. The AMD test still requires DC, KUnit and
debugfs. The second hunk removes `CONFIG_DRM_KUNIT_TEST=y` from the
fragment and retains the helper request. |
| 2.3 Mechanism | A fragment cannot turn on this promptless helper
merely by assigning it `y`. The new `select` supplies the missing
relationship. The helper's own dependencies are satisfied: the enclosing
menu requires DRM, and the AMD test requires KUnit. |
| 2.4 Quality and risk | The change is confined to test configuration,
follows the existing core DRM and TTM pattern, and changes no driver
function or userspace API. Regression risk is low. [AMD test
option](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/Kconfig:68) ·
[DRM helper and test options](/home/sasha/linux-
cve/drivers/gpu/drm/Kconfig.debug:53) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `d28859a47058e` introduced the AMD test option.
`2da6b0b28f87c` later added the colorop tests, the helper dependency,
and the core-test workaround. The latter commit first appears in the
v7.2 release cycle and is an ancestor of this checkout. |
| 3.2 Introducing commit | There is no `Fixes` trailer. Inspecting the
blame result independently confirmed that the colorop test needed a mock
DRM device and introduced both lines involved in the regression. |
| 3.3 File history | Subsequent changes to these files enabled warnings
as errors, adjusted the stack-frame warning limit, and added DCE
configuration. The helper dependency and workaround persisted through
HEAD. |
| 3.4 Author | Alex Hung authored the introducing change and multiple
AMD display KUnit changes, including colorop and connector tests. The
local `MAINTAINERS` entry names Harry Wentland and Leo Li as AMD Display
Core maintainers. |
| 3.5 Prerequisites | The suite, helper, and Kbuild rules all exist
locally. Although submitted in a series, this patch applies and resolves
the configuration independently. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | George Zhang posted the matching diff
on September 16 as patch 11/64. The AMD archive subject search found one
posting. The thread shows zero direct replies to patch 11 and no patch-
specific objection or stable nomination. [Original
submission](https://lore.kernel.org/amd-
gfx/20260916175301.368306-12-george.zhang@amd.com/) · [Archived
thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260916175301.368306-64-george.zhang@amd.com/T/) |
| 4.2 Review and testing | The post went to `amd-gfx` and copied both
listed DC maintainers, reviewer Bhawanpreet Lakha, and tester Dan
Wheeler. Wheeler reported testing the series on two APU and two
discrete-GPU systems. That report documents series-level display
testing. [Series test report](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151754.html) |
| 4.3 Bug report | The commit provides no separate report or reporter.
The posting describes the configuration problem. The number of affected
users is unknown. |
| 4.4 Series context | The batch included display fixes and test
changes. Patch 10 changes `dmub_replay`, and patch 12 consolidates
blending tests. Neither is required for the configuration fix tested
here. [Series cover letter](https://mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151503.html) |
| 4.5 Stable discussion | A stable-archive subject search from September
1 through November 27 returned zero matches. Discussion under another
subject remains unverified and does not affect the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No functions are added or modified. The affected entry
points are the Kconfig option and the KUnit fragment. |
| 5.2 Consumers | The AMD display Makefiles use
`CONFIG_DRM_AMD_DC_KUNIT_TEST` to include the tests. The DRM tests
Makefile gates `drm_kunit_helpers.o` and the core DRM test objects
separately. [AMD test objects](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/tests/Makefile:14) · [DRM test
objects](/home/sasha/linux-cve/drivers/gpu/drm/tests/Makefile:3) |
| 5.3 Helper use | The AMD colorop test calls
`drm_kunit_helper_alloc_device()`,
`__drm_kunit_helper_alloc_drm_device()`, and
`drm_kunit_helper_create_primary_plane()`. This verifies why the AMD
tests need the helper object. [Colorop test](/home/sasha/linux-cve/drive
rs/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_colorop_test.c:186) |
| 5.4 Reachability | A developer or CI job supplies the fragment to
`kunit.py`, which runs `olddefconfig` and checks that the generated
configuration satisfies the request. The failure occurs during that
check, before kernel compilation, device probe, or a userspace graphics
operation. [KUnit configuration validation](/home/sasha/linux-
cve/tools/testing/kunit/kunit_kernel.py:281) |
| 5.5 Similar patterns | Core DRM and TTM KUnit already select this same
helper. VC4 and Xe also have helper selectors, so the core DRM suite is
specifically the shipped AMD fragment’s workaround. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` identifies `v7.3.6` at
`1a0388846138`. Both the dependency and its workaround are present. |
| 6.2 Backport difficulty | Clean apply. Both local file blobs match the
candidate’s parent exactly, and `git apply --check` passes for both
hunks. |
| 6.3 Equivalent fix | The local source still uses `depends on`. Path-
limited history showed no replacement fix, and local KUnit configuration
reproduced the failure. |

The three UML configuration runs gave these results. `n` means the
option was disabled in the generated configuration.

| v7.3.6 configuration | AMD DC tests | DRM test helpers | Core DRM
tests | `kunit.py config` |
|---|---:|---:|---:|---|
| Shipped fragment | `y` | `y` | `y` | Pass |
| Focused fragment, original Kconfig | `n` | `n` | `n` | Fail |
| Same focused fragment, patched Kconfig | `y` | `y` | `n` | Pass |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, AMD DRM Display Core. The
affected operation is narrower than the driver: configuring its KUnit
tests. |
| 7.2 Activity | The latest 20 local display commits include tracing,
display timing, writeback, and link-encoder changes. The subsystem is
active. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Developers and CI jobs building AMD display
KUnit tests independently. |
| 8.2 Trigger | Request the AMD tests with their normal prerequisites
enabled and no other selector enabling the helper. This is
deterministic. An unprivileged developer can encounter it while
configuring a build. |
| 8.3 Severity | **LOW** overall. The focused configuration fails
validation, while the shipped workaround configures successfully and
includes the core DRM suite. The investigation found no runtime display
failure. |
| 8.4 Risk versus benefit | The benefit is restoring an independently
selectable test suite. Risk is low given the satisfied helper
dependencies, two-file scope, successful configuration check, and
targeted compilation. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting is a reproduced configuration
regression, an identified introducing commit in local history, an exact-
context patch, and successful compilation of a helper and its consumer.
The case against is the limited audience and a working, broader test
configuration. A complete local kernel link and KUnit suite run remain
unverified.

**9.2 Record:** The stable criteria applied to this checkout are below.
[Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Helper prerequisites hold. The
same focused fragment fails before and passes after. Two representative
objects compile. |
| Real bug affecting users | PASS | KUnit rejects the requested AMD-only
configuration on v7.3.6. |
| Important issue or qualifying exception | PASS | Reproducible build-
configuration failure under the stated Kconfig dependency exception.
Runtime severity is low. |
| Small and contained | PASS | Two insertions and two deletions across
two test-configuration files. |
| No new features or APIs | PASS | The change connects an existing suite
to its existing helper. |
| Applies to this checkout | PASS | Both preimages match, and the apply
check passes. |

**9.3 Record:** Build fix, specifically a Kconfig dependency correction.

**9.4 Record:** Backport the candidate to v7.3.6. It restores the
focused configuration with no prerequisite patches or backport
adjustments.

### Verification

- **Phase 1:** Matched the supplied subject and diff to upstream commit
  `7c23fe74a152`. Read the complete commit body and trailers with `git
  show`.
- **Phase 2:** Checked both hunks and `--numstat`. Located the helper
  definitions and sibling selectors in `drivers/gpu/drm/Kconfig.debug`
  after an initial lookup at `ttm/Kconfig` found no such file.
- **Phase 3:** Ran line-limited blame on both files, inspected
  `2da6b0b28f87c`, and checked ancestry at the v7.1 and v7.2-rc1
  boundary and at HEAD. Reviewed path-limited file, subject, and author
  history and the AMD Display Core maintainer entry.
- **Phase 4:** `b4 dig`, including `-a` and `-w`, returned server
  errors. Direct web access to lore also failed. Recovered the posting,
  recipients, thread, and test report from the archived mail. After
  temporary-storage, cache-access, and quoting issues, the corrected
  `lei` queries completed with one matching AMD posting and zero stable-
  list subjects in the stated interval.
- **Phase 5:** Semcode was unavailable. Traced the configuration through
  KUnit validation, AMD and DRM Makefiles, and the colorop test’s helper
  calls using local source searches.
- **Phase 6:** Checked the kernel version, HEAD, both preimage blobs,
  clean application, and target-file status. Initial sandbox reads hit
  temporary-storage exhaustion and were retried. The configured source
  tree also blocked the first out-of-tree Kconfig run. All three
  comparison runs completed in a clean temporary source view.
- **Phase 7:** Read the subsystem entry in `MAINTAINERS` and the latest
  20 path-limited display commits.
- **Phase 8:** Compared generated `.config` files and KUnit exit
  statuses. The failing run named exactly the AMD test and helper
  options as missing. An initial direct AMD object target missed its
  include path. The retry through the driver’s `amdgpu/../display`
  Kbuild path compiled both `amdgpu_dm_colorop_test.o` and
  `drm_kunit_helpers.o` with core DRM tests disabled.
- **Phase 9:** Checked the local stable rules against the reproduced
  failure, patch size, test results, and applicability. A full suite
  run, affected-user count, and differently titled stable discussions
  were not used as evidence.

**YES**

 drivers/gpu/drm/amd/display/Kconfig                      | 3 ++-
 drivers/gpu/drm/amd/display/amdgpu_dm/tests/.kunitconfig | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/Kconfig b/drivers/gpu/drm/amd/display/Kconfig
index 617bc1932524a..a319680c329b1 100644
--- a/drivers/gpu/drm/amd/display/Kconfig
+++ b/drivers/gpu/drm/amd/display/Kconfig
@@ -67,7 +67,8 @@ config DRM_AMD_SECURE_DISPLAY
 
 config DRM_AMD_DC_KUNIT_TEST
 	tristate "KUnit tests for the AMD DC display driver" if !KUNIT_ALL_TESTS
-	depends on DRM_AMD_DC && KUNIT && DEBUG_FS && DRM_KUNIT_TEST_HELPERS
+	depends on DRM_AMD_DC && KUNIT && DEBUG_FS
+	select DRM_KUNIT_TEST_HELPERS
 	default KUNIT_ALL_TESTS
 	help
 	  This option enables KUnit tests for the AMD Display Core driver.
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/.kunitconfig b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/.kunitconfig
index c7c8527dbb106..0c26c510f7a52 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/.kunitconfig
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/.kunitconfig
@@ -6,7 +6,6 @@ CONFIG_DRM_AMD_DC=y
 CONFIG_DEBUG_FS=y
 CONFIG_DRM_AMD_DC_KUNIT_TEST=y
 CONFIG_FW_LOADER=y
-CONFIG_DRM_KUNIT_TEST=y
 CONFIG_DRM_KUNIT_TEST_HELPERS=y
 CONFIG_DRM_KMS_HELPER=y
 CONFIG_DRM_TTM=y
-- 
2.53.0

