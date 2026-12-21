Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874339;
	b=fY1tTAX6C19Hda1pM7zh92fWn9VsuQm8OqmcPuFX5ituA1EjVarPL8QJRgOV92xlg+UE
	 vmArh5KN5B/qdA7kqMoYElr+AyC2eDng61u6IEZlq+NfSR4z2rjUhUZvRDFOtjWECgvG0
	 OlbI9qYHBW7kQVzlXQYYBpGzb9ajPNpQ8yEyqfSS2vVoVbh5u2z8+YbPgNriuSQ0F7OPj
	 nd0CHcyc8vjFT+HsbdQhuM5rQJdkDCIy/yduusMkxu/smx5OHNwDChJTtkdTZQ6Q4hdDl
	 c7OyYU1N0YURBTxb5ZDmjIcwhGeonTnpUuN+myrun28A1HamiyIDKkMEsq/BsDWL2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Ws6XRo7gJKsbuBbm+JmsoaNNqQdWFy5UXDWjtPVVnHA=;
	b=yJ4eRzyZTYzdNWoqYk+Fp7Z2eQ0LLoCwvXLirKu5UONyBbfFLgsaiRJKgvHhmiwWqwos
	 B+Yj1zrVO9zXiQ2LUoIGfciHfKVw3HInOmREQG8W1/V8JeA3vpwM7pg8PEB3pRdIB5PKI
	 6KbaS2QEyZWdobIk+qkhzMtiXmELgOad6RmrA5Axm7M7Ulx/2q+2yD7dkL0/SKBmwFDZr
	 B11v/8wiNp3H3qwPKW4dQbtQW9oph5xxIWG4m25t3Uc8rEs1LpfPIPvQYkKrhkrocd6WT
	 zK3vpBw2cxYZ6LC4PLg0ki8DZlYWRXnROzqRPGuqDJvrU1Ngiru9wbXb8l9mGqSkeMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClHi2uAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F9B609BFE4;
	Mon, 21 Dec 2026 17:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClHi2uAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EF91F000DE;
	Mon, 21 Dec 2026 17:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874339;
	bh=Ws6XRo7gJKsbuBbm+JmsoaNNqQdWFy5UXDWjtPVVnHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ClHi2uAsWpRPomXgLHZAVo6z9tfIQDZT0wVz0NmKpcmoJOrtItwbNJ+XCqbUrQqe8
	 9w5BrOMHXLSvYQXznoDGL+XaOUIYMuaonxcyBVAVaG/OL42hddi+mTRkVcXB1Ejjd1
	 6sA8xrC6H+ZCr/rC3zRv0qHTif65n4Iu/kNcK1aLlioTwux8JFcxFMIdItFx7lzqXE
	 qJfk8Bv8AEIVTEviBLBl9q6/HEoLO6Ld27k2q1/wPs8NdGuCaluFLLHQLj2MPFqxup
	 JmeXgWj8utXDmnNb5ewJSMy1XFRL3nvboGR/E2xqSC2oqR6SN+Uy8utNmsxFYhFBFL
	 4Fn5JRLKYiM0Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hawking Zhang <Hawking.Zhang@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: use GNU make rwildcard instead of find
Date: Mon, 21 Dec 2026 11:58:42 -0500
Message-ID: <20261221171316.1184659-607-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Hawking Zhang <Hawking.Zhang@amd.com>

[ Upstream commit 7b2007715830ff42717bbfe9e45fb70a499a646a ]

Replace external find calls with GNU Make’s $(rwildcard …)
to collect files. Depending on ‘find’ can fail if it’s
unavailable or returns no matches, which left CFLAGS_*
unset. In that case, floating-point code was built
with -mno-sse, leading to build failures.

Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is Linux 7.3.6. This patch should be backported: it is a
two-line build fix for AMD display, the buggy `find` logic is still in
this tree, and a missing `find` leaves DML2 floating-point objects
without FPU flags so `amdgpu` fails to build.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/display] [use / replace] [collect DML2
sources with GNU make `rwildcard` instead of an external `find`].

**Step 1.2:** Record: Tags present are only `Signed-off-by: Hawking
Zhang <Hawking.Zhang@amd.com>` and `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. There is no `Fixes:`, `Reported-by:`,
`Tested-by:`, `Reviewed-by:`, `Link:`, or `Cc: stable` on the committed
text. That absence is expected for a candidate and is not treated as a
negative signal. Alex Deucher is the amdgpu maintainer.

**Step 1.3:** Record: If `find` is missing or returns no names,
`DML2_C_FILES` is empty, the `CFLAGS_*` / `CFLAGS_REMOVE_*` loop never
runs, and DML2 objects keep the kernel’s no-FPU flags (`-mno-sse` on
x86, soft-float / general-regs-only elsewhere). Floating-point display
code then fails to build. No stack trace and no version range are given
in the message.

**Step 1.4:** Record: This is a build fix stated as such, not a cleanup
disguise. The failure mode is a hard build error of `amdgpu` when
`CONFIG_DRM_AMD_DC_FP` is on.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/gpu/drm/amd/display/dc/dml2_0/Makefile`. Net change is one
added helper and one replaced assignment (`+2/-1` in the submitted
diff). No C sources, no API, no behavior change at runtime. Scope:
single-file build-system fix.

**Step 2.2:** Record: Before, `DML2_C_FILES` comes from `$(shell find
$(DML2_ABS_PATH) -name '*.c')`. After, a recursive `rwildcard` built
from GNU make `wildcard`/`foreach`/`filter` lists the same `*.c` files,
and the existing `foreach` still assigns `CFLAGS_$(AMDDALPATH)/…` and
`CFLAGS_REMOVE_$(AMDDALPATH)/…`. The path anchor (`abspath` of this
makefile) is unchanged. Affected path: makefile parse time for every
DML2 object, not a runtime error path.

**Step 2.3:** Record: Build-correctness fix. Empty discovery skips FPU
flags. On x86, `KBUILD_CFLAGS` includes `-mno-sse -mno-sse2`;
`CC_FLAGS_FPU` is `-msse -msse2`. On arm64, `CC_FLAGS_NO_FPU` is
`-mgeneral-regs-only`. Without the per-file override, DML2 float code is
compiled as a non-FPU unit.

**Step 2.4:** Record: The helper is the usual GNU make recursive
wildcard. On this tree it returns the same 56 `.c` files as `find`, with
an empty diff. No symlinks under `dml2_0/`, so there is no symlink-loop
risk. `rwildcard` is not used anywhere else in the tree. Regression risk
is low: when `find` works, the file list is unchanged; when `find` is
absent, flags are applied instead of silently skipped.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` shows the `find` line came from
`18bcc49d879c8` (Prike Liang, 2026-07-23), “Fix DML file discovery for
out-of-tree builds”, which is an ancestor of `HEAD`. The discovery loop
itself was added by `4bb2f0721ed8a2` (Rafal Ostrowski, 2026-02-18),
“Move FPU Guards From DML To DC - Part 2”, also an ancestor of `HEAD`.
Both are in 7.3.6.

**Step 3.2:** Record: No `Fixes:` tag. The bug was introduced by
switching FPU flags from an explicit object list to a generated file
list in `4bb2f0721ed8a2`. Not applicable as a tag lookup.

**Step 3.3:** Record: Recent history of this makefile is frame-size
limit tweaks (`fbc988f236a60`, `15814c01ac576`, `0fd5e9ddf362b`,
`d03d1ac2b0089`) plus `18bcc49d879c8`. None of them replace `find`. The
candidate is not “patch X/Y”. It sits on top of the absolute-path anchor
that is already in this tree, and the surrounding lines match, so it
applies as written.

**Step 3.4:** Record: Hawking Zhang is a long-time AMD display author
(`drm/amd/display` and `drm/amd/dc` commits in this tree). Alex Deucher
both signed off and sent the rebased patch. Recent Hawking commits in
`dml2_0/` specifically were not found; his display commits elsewhere in
the subsystem are present.

**Step 3.5:** Record: Depends on the `DML2_C_FILES` loop from
`4bb2f0721ed8a2` and the `THIS_MAKEFILE_PATH` anchor from
`18bcc49d879c8`. Both are in this checkout. No new helper, config
symbol, or header is required. GNU make 4.0 is already the documented
minimum.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` was not usable because the commit is not
in this tree, so there is no local hash. Lore search found two
submissions of the same subject:

- v1, Hawking Zhang, 2026-04-16: https://lore.kernel.org/all/20260416125
  412.29552-1-Hawking.Zhang@amd.com/ — replaces `find` while the path
  was still `$(FULL_AMD_DISPLAY_PATH)`.
- Rebase, Alex Deucher, 2026-08-21: https://lore.kernel.org/all/20260821
  160207.751241-1-alexander.deucher@amd.com/ — same two-line change on
  top of the absolute-path makefile. This matches the diff under review
  (`index 5388bf094fbcd`).

No NAK and no newer revision. The subject is in Dave Airlie’s drm pull
for 7.4-rc1 (2026-10-22), which is after Linux 7.3 (2026-10-18). No
follow-up reverting or fixing `rwildcard` showed up on lore.

**Step 4.2:** Record: v1 went to `amd-gfx`, Alex Deucher, and Harry
Wentland. Carlos Llamas replied on 2026-05-19:
https://lore.kernel.org/all/agx9uxrYxzXgcGuO@google.com/ with `Tested-
by: Carlos Llamas <cmllamas@google.com>`. That tag is on the April
patch, not copied onto the August rebase or the commit text you were
given.

**Step 4.3:** Record: Carlos wrote that after `4bb2f0721ed8` his build
failed at modpost with unresolved soft-float helpers in `amdgpu.ko`
(`__eqdf2`, `__adddf3`, `__mulsf3`, `__extendsfdf2`, and others; further
warnings suppressed). He said this patch fixes that. His report is dated
before `18bcc49d879c8`, so part of what he hit was the out-of-tree path
bug that this tree already contains a fix for. The August rebase was
still sent after that path fix, specifically to drop the `find`
dependency.

**Step 4.4:** Record: Standalone patch, not a series. The only related
in-tree commit is the earlier path anchor, which this change keeps.

**Step 4.5:** Record: No stable-list thread for this subject. The lore
stable query returned nothing useful.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: No C function changes. The makefile symbols
touched are `rwildcard`, `DML2_C_FILES`, and the existing `CFLAGS_*` /
`CFLAGS_REMOVE_*` assignments driven by `DML2_RELATIVE_O_FILES`.

**Step 5.2:** Record: `drivers/gpu/drm/amd/display/dc/Makefile` adds
`dml2_0` to `DC_LIBS` only under `CONFIG_DRM_AMD_DC_FP`, then `include`s
`dc/dml2_0/Makefile`. `drivers/gpu/drm/amd/display/Makefile` is included
from `drivers/gpu/drm/amd/amdgpu/Makefile` when `CONFIG_DRM_AMD_DC` is
set. The result is per-object `CFLAGS` on the `amdgpu` link.

**Step 5.3:** Record: Callees are GNU make builtins (`wildcard`,
`foreach`, `filter`, `patsubst`, `eval`). The external `find` process
goes away.

**Step 5.4:** Record: Reachable for any build with
`CONFIG_DRM_AMD_DC_FP`. `DRM_AMD_DC` defaults to `y` and selects
`DRM_AMD_DC_FP` when `ARCH_HAS_KERNEL_FPU_SUPPORT` is set (x86 selects
that unconditionally). This is a normal distro amdgpu build, not an
obscure option.

**Step 5.5:** Record: `dc/dml/Makefile` still sets FPU flags with an
explicit object list and does not call `find`. The only `$(shell find
…)` in the display driver is this one line. Other in-tree `find` uses
(`usr/include`, DT bindings, firmware) are not on the amdgpu compile
path.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. `Makefile` is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. Line 65 is still
`DML2_C_FILES := $(shell find $(DML2_ABS_PATH) -name '*.c')`. The bug is
present. It dates from February 2026 (`4bb2f0721ed8a2`), well before 7.3
(2026-10-18).

**Step 6.2:** Record: Clean apply. The August patch context
(`THIS_MAKEFILE_PATH`, the `find` line, and the following `CFLAGS_`
overrides) matches the current file. Later edits in this file only
changed the frame-size limit block above that section (`fbc988f236a60`,
2026-10-01).

**Step 6.3:** Record: `18bcc49d879c8` is already here and fixes the out-
of-tree case where `FULL_AMD_DISPLAY_PATH` made `find` look in the wrong
directory. It does not remove the `find` dependency. Including this
makefile from another directory with `find` on `PATH` still lists 56
files. With `find` removed from `PATH`, make prints `find: No such file
or directory` and `DML2_C_FILES` is empty (`FINDN=0`) even though
`DML2_ABS_PATH` is correct. That empty list is the bug this patch still
fixes in 7.3.6.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM amdgpu display core
(`drivers/gpu/drm/amd/display`). Criticality: IMPORTANT. `amdgpu` is the
in-tree driver for current AMD GPUs, and DC is default-on. Not core
mm/sched, and not a staging driver.

**Step 7.2:** Record: The makefile is actively changing through 2026
(DCN6 sources, FPU-flag rework, frame-limit fixes). The bug is in that
new discovery logic, not in long-stable code from years ago, but the
logic is already in this release.

## Phase 8: Impact and risk

**Step 8.1:** Record: Anyone building `CONFIG_DRM_AMD_DC_FP` (default
when amdgpu DC is enabled and the arch has kernel FPU support). Runtime
users are unaffected; the bug is compile-time.

**Step 8.2:** Record: Trigger is “`find` is not on `PATH` during
makefile parse”, or `find` returns no names. `findutils` is not listed
in `Documentation/process/changes.rst`. A normal distro has `find`, so
this is not every build. Hermetic or minimal `PATH` builds hit it every
time. It is not a userspace-triggerable runtime bug.

**Step 8.3:** Record: Build failure of `amdgpu.ko`. On soft-float arches
the mailing list shows modpost undefined references (`__eqdf2` and the
rest). On x86 the same missing flags leave objects under `-mno-sse`.
Severity for affected builders: the driver does not build. Not a runtime
oops.

**Step 8.4:** Record: Benefit is high for those builds and zero at
runtime. Risk is very low: two makefile lines, file list verified
identical to `find` on this tree (56 files, empty `diff`), no lock or
API change. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real build break of a default-on driver; mechanism
reproduced on this makefile (`find` missing → 0 files → no `CFLAGS_*`);
upstream maintainer sent it after the out-of-tree path fix and it landed
in 7.4; Google `Tested-by` on the same approach with a concrete modpost
failure; tiny and equivalent when `find` works; code and prerequisites
are in 7.3.6; clean context match.

Against: the May 2026 report predates `18bcc49d879c8`, so that
particular out-of-tree miss is already fixed here; systems with `find`
installed do not change behavior; no stable nomination and no second
test of the August rebase. Those do not remove the remaining `find`-not-
present failure.

Unresolved: Carlos’s environment was not reproduced, so it is not proven
that his May failure was “`find` missing” rather than the relative path.
That does not weaken the failure mode reproduced here.

**Step 9.2:**

1. Obviously correct and tested? PASS. Same 56 files as `find` on this
   tree. Carlos tested the April version; the August version is the same
   discovery function on the path anchor this tree already has.
2. Fixes a real bug that affects users? PASS. Empty discovery drops FPU
   flags and the amdgpu build fails.
3. Important issue? PASS as a build error (stable rules list build
   errors explicitly). Not a runtime crash.
4. Small and contained? PASS. One makefile, two lines of logic.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The pre-change lines are present.

**Step 9.3:** Record: Build fix. Not a device ID, quirk, DT update, or
documentation change.

**Step 9.4:** Backport it to this 7.3.6 tree. The out-of-tree path fix
already here does not cover a missing `find`, and that case still strips
FPU flags from every DML2 file.

Verification:

- [Phase 1] Commit text parsed: only two `Signed-off-by` lines; bug
  described as unset `CFLAGS_*` and `-mno-sse` build failure.
- [Phase 2] Diff is the `find` line in
  `drivers/gpu/drm/amd/display/dc/dml2_0/Makefile` replaced by
  `rwildcard`.
- [Phase 2] Local `make` comparison: `find` and `rwildcard` both list 56
  `.c` files, `diff` empty. No symlinks under `dml2_0/`.
- [Phase 3] `git blame`: discovery loop from `4bb2f0721ed8a2`; absolute
  path and current `find` line from `18bcc49d879c8`.
- [Phase 3] `git merge-base --is-ancestor` for both commits against
  `HEAD`: both are ancestors.
- [Phase 4] Lore v1: https://lore.kernel.org/all/20260416125412.29552-1-
  Hawking.Zhang@amd.com/
- [Phase 4] Lore rebase matching this diff: https://lore.kernel.org/all/
  20260821160207.751241-1-alexander.deucher@amd.com/
- [Phase 4] Carlos Llamas `Tested-by` and modpost symbols:
  https://lore.kernel.org/all/agx9uxrYxzXgcGuO@google.com/
- [Phase 4] Subject appears in the drm 7.4-rc1 pull (2026-10-22). No
  later lore fix for `rwildcard`. No stable-list hit.
- [Phase 5] `dc/Makefile` includes `dml2_0` only under
  `CONFIG_DRM_AMD_DC_FP`. `DRM_AMD_DC` defaults to `y` and selects
  `DRM_AMD_DC_FP` when the arch has kernel FPU support
  (`arch/x86/Kconfig` selects `ARCH_HAS_KERNEL_FPU_SUPPORT`).
- [Phase 6] `git describe HEAD` → `v7.3.6`. Current makefile line 65 is
  still `$(shell find ...)`.
- [Phase 6] Including that makefile from another directory with `find`
  on `PATH` yields `NFILES=56`. With `find` not on `PATH`: `make: find:
  No such file or directory` and `FINDN=0` while `DML2_ABS_PATH` is
  still the real source directory.
- [Phase 6] `Documentation/process/changes.rst` does not list `find` as
  a required tool. x86 `KBUILD_CFLAGS` adds `-mno-sse`; `CC_FLAGS_FPU`
  is `-msse -msse2`.
- [Phase 8] Failure mode is a build break, confirmed by the makefile
  experiment and by the mailing-list modpost errors. A full `amdgpu`
  rebuild with `find` removed was not run.
- UNVERIFIED: Whether Carlos’s May 2026 failure was specifically a
  missing `find` or the relative-path bug fixed later by
  `18bcc49d879c8`.

**YES**

 drivers/gpu/drm/amd/display/dc/dml2_0/Makefile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/Makefile b/drivers/gpu/drm/amd/display/dc/dml2_0/Makefile
index 289bac08c82c1..edacc15dfc2ee 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/Makefile
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/Makefile
@@ -62,7 +62,8 @@ subdir-ccflags-y += -I$(FULL_AMD_DISPLAY_PATH)/dc/dml2_0/dml21/src/dml2_cga/
 THIS_MAKEFILE_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
 DML2_ABS_PATH := $(patsubst %/,%,$(dir $(THIS_MAKEFILE_PATH)))
 
-DML2_C_FILES := $(shell find $(DML2_ABS_PATH) -name '*.c')
+rwildcard = $(foreach d,$(wildcard $1*),$(call rwildcard,$d/,$(2)) $(filter $(subst *,%,$(2)),$d))
+DML2_C_FILES := $(call rwildcard,$(DML2_ABS_PATH)/,*.c)
 
 # FPU flags step 2: Convert to .o and make paths relative to $(AMDDALPATH)/dc/dml2_0/
 DML2_RELATIVE_O_FILES := $(patsubst $(DML2_ABS_PATH)/%,dc/dml2_0/%,$(patsubst %.c,%.o,$(DML2_C_FILES)))
-- 
2.53.0

