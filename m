Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875167;
	b=Hh7CQsuBzOSh3M7Zytds1vLlZ6IpPeu+4pLadqNE6kYNhaJiJjIrN+LqGcngpO3h+MzL
	 6Xs7iHoWmgsLpPvrAk5CsNVnDUYn8Bbm5UipnBNZ0Xv9WV26poECbBFGyyl/MfNBhfibI
	 kxPOADG7O6PZCs1Nv+Zi/73P5fb1ZWePqtscs86kwWP89nPWUiIer9UcIcf0/wGX3yqXm
	 ra8EHwy0kkV8uKpZ+587netNFzT8gFKdOhSmVu7LLf/0SfgiqFdFrqXwSS8KNUCo9NV1/
	 M+Zo7M0z4HmAdKw6Y0NKQQSVoaButjgrvaFj/4yKgZjndDHHo38hRhfL+HM08jBsveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dgUL5vFJarkF3CYg4r5ypZKHvmw/i1iBNVfUT4DgjsE=;
	b=IcpAYR1KWDwh7Xx8f5OTD2HXqRUav3xdne9urs8P7AXhrJQ6rjEHUFlZgUzH9FwxfJ47
	 IaEFOgYc2yfQcZvlzle1YZukmbvbbYZ8WHIGoZtxqZWxrQTTkwZKUUAS9u/W0+SiGrN0H
	 ZDzooiCN9bXwcU+/c2u617bAdi/PKPdamzyDnS3OPas6qYUEZz1ZjGAyZIWE7ruzMMWIF
	 TbRRyzUs2LflNDWyWJe08d9I4y0osL2bWtikGaGzYhYXnEvZuQCCykA2mFA8/jO/FTTu8
	 LHil4VBmCim7Vxc6FFcucx1gPEC+sqy2yLFRKLDlEboeHTTLaJOj6Zl8wjH1X2fZ4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+4hVdVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ED9608A8C6;
	Mon, 21 Dec 2026 17:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+4hVdVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031DC1F008B5;
	Mon, 21 Dec 2026 17:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875167;
	bh=dgUL5vFJarkF3CYg4r5ypZKHvmw/i1iBNVfUT4DgjsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+4hVdVbDVvS1CWTQtl08FIwanAHArtGcBvIUtRk+VKFPMIngUHcHfVIsnOaH8zJj
	 E6NBP9XJdMm7q9oquXG5fDdT6/vRoJigONyqIyI2X9E0cQOM3xMDB+lrHxntqn644X
	 XjfRb8oMPGETsQAj3qCFugzo3LkUkyROX+fHTzSuc4M53lsujAIyjlhZ33YZ4xXVDl
	 hlCes0G34La6SkILna9uByiAZ56jH/o3LHkfkqgGZzMmWpBTnifMLs448cM0+pWFEF
	 mZJbAt588aP9XYaZJeKfCxjuAqKopizn0k7O7DsSsfBW0RovKPtIq+8tNsoYSudACc
	 MwrSIMFx4ym0Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/radeon: restore eDP panel power sequencer on Apple DCE3.2 iMacs
Date: Mon, 21 Dec 2026 12:06:33 -0500
Message-ID: <20261221171316.1184659-1078-sashal@kernel.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

[ Upstream commit 1b7f848c1d9ddf639e7f2c7163fae594909fc04f ]

The Apple iMac10,1 and iMac11,2 (RV730/DCE3.2) drive their internal eDP
panel through an LVTMA power sequencer whose enable bit (PWRSEQ_EN in
LVTMA_PWRSEQ_CNTL) is programmed exactly once, by EFI at cold boot.
Apple's minimal ATOM tables never touch it afterwards, so any GPU
re-initialisation - S3 resume or a GPU-lockup reset - clears PWRSEQ_EN
and the panel comes back dark while the rest of the GPU resumes fine.

The driver never programs this register itself; on every other radeon
board the platform firmware maintains it across a re-POST, which is why
this only bites the Apple machines. Re-assert PWRSEQ_EN in the eDP
DPMS-on path when it is found cleared; the hardware then runs the
DIGON->DE->VARY_BL->BLON power-on sequence on its own. Both failure
paths pass through here, as radeon_gpu_reset() restores the modeset
state via radeon_resume_kms(), so a single site covers resume and reset.

The write is gated to Apple parts and to exactly DCE3.2 (ASIC_IS_DCE32
is >= RV730, so DCE4+ must be excluded - Apple also shipped DCE5, e.g.
the 2011 MacBook Pro, where the register lives at a different offset).
It is skipped when the sequencer is already enabled, so lit panels,
DCE4+ boards and non-Apple boards are untouched. DCE3.2 places the
register 0x18 above the documented R600 offset.

Only iMac11,2 is verified on hardware; iMac10,1 shares the same RV730
design and Apple EFI behaviour.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5719
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Link: https://patch.msgid.link/20260914022002.2005150-1-mario.limonciello@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1b7f848c1d9d` to the checked-out v7.3.6 tree.** An iMac11,2
owner isolated the dark display after resume to one register. A second
owner confirmed that the exact patch worked on another RV730-equipped
iMac. The affected source file in v7.3.6 is byte-for-byte identical to
the patch’s preimage, and the patched file compiles against this
checkout. [Hardware
report](https://gitlab.freedesktop.org/drm/amd/-/issues/5719) ·
[Independent patch test](https://gitlab.freedesktop.org/drm/amd/-
/work_items/5719#note_3659697)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/radeon`, action `restore`. The intent
  is to power the built-in display back on after GPU reinitialization
  clears the Apple-programmed panel sequencer.
- **1.2 Record:** The complete trailers are `Closes:
  https://gitlab.freedesktop.org/drm/amd/-/issues/5719`, `Acked-by: Alex
  Deucher <alexander.deucher@amd.com>`, `Link: https://patch.msgid.link/
  20260914022002.2005150-1-mario.limonciello@amd.com`, `Signed-off-by:
  Mario Limonciello <mario.limonciello@amd.com>`, and `Signed-off-by:
  Alex Deucher <alexander.deucher@amd.com>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, or `Cc` trailers. The
  hardware test is documented in the issue.
- **1.3 Record:** The author attributes the failure to Apple EFI
  initializing the sequencer at cold boot and the ATOM firmware leaving
  it disabled after S3 resume or GPU reset. The user sees a dark
  internal panel even though the machine resumes. The message names
  iMac10,1 and iMac11,2, identifies only iMac11,2 as hardware-verified,
  and gives no first affected kernel release. It contains no crash
  trace. [Original submission](https://patch.msgid.link/20260914022002.2
  005150-1-mario.limonciello@amd.com)
- **1.4 Record:** This is an explicit hardware bug fix. It restores a
  display users could use before suspend.

## Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/gpu/drm/radeon/atombios_encoders.c`, changes by **+36/−0**
  across two hunks. The patch adds
  `radeon_atom_apple_edp_pwrseq_restore()` and calls it from
  `radeon_atom_encoder_dpms_dig()`. The first hunk’s context names
  `radeon_atom_encoder_dpms_avivo()` because the new helper follows it.
  The AVIVO function body is unchanged. [Patch](https://www.mail-
  archive.com/amd-gfx@lists.freedesktop.org/msg151228.html)
- **2.2 Record:** Hunk 1 adds the Apple subsystem-vendor and display-
  generation checks, reads `0x7b0c`, and writes `0x00010201` if
  `PWRSEQ_EN` is clear. Hunk 2 places that operation in digital-encoder
  DPMS-on, after any DP link training and immediately before the
  existing LCD backlight operation. Previously the driver went straight
  to the backlight operation. [Local power-on path](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:1698)
- **2.3 Record:** The bug is missing hardware-state restoration. The
  existing eDP power helper exits before programming hardware on pre-
  DCE4 chips. The new value combines `PWRSEQ_EN`, `SYNCEN_OVRD`, and
  `DIGON`, matching the value measured on the lit iMac11,2. [Existing
  eDP helper](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:1383) · [Register
  definitions](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/r500_reg.h:708)
- **2.4 Record:** Two details bound the regression risk. First, the read
  tests the enable bit, but the write supplies a **complete register
  value**. Other writable settings could be cleared on a board with
  different firmware defaults. Second, the call tests the encoder’s LCD
  capability. It has no current-connector eDP check or iMac model check.
  The Apple and ASIC guards execute before any register access, and an
  enabled sequencer receives no write. [ASIC
  predicates](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/radeon.h:2628) · [LCD capability
  mask](/home/sasha/linux-cve/drivers/gpu/drm/radeon/atombios.h:3109)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the existing eDP block to
  `3f03ced88087`, a file move present by v3.2. The current LCD/backlight
  branch comes from `ae93580ee59c`, first present in v4.3. Those commits
  date the code around the omission. Neither establishes the first
  release affected by the firmware behavior.
- **3.2 Record:** There is no `Fixes:` target to investigate.
- **3.3 Record:** `564d8a2cf3ab` and `05eacc198c68` address encoder
  routing for single-display iMac10,1 and iMac11,2 systems.
  `275c3332585b` handles the neighboring DCE3.1 iMac11,1 case. Those
  changes explain nearby Apple-specific code and address different
  hardware operations. [Local encoder-routing quirk](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:2126)
- **3.4 Record:** Mario Limonciello has prior Radeon fixes in local
  history, including VFCT handling and a Radeon HD 5430 fix. Alex
  Deucher, who acknowledged this patch, is listed as a Radeon DRM
  maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** The function-name history search also found
  `4281f46ef839`, an earlier backlight-level restore. The candidate uses
  existing register definitions, MMIO accessors, and ASIC predicates. I
  found no prerequisite patch or follow-up correction to this file
  through the upstream revision inspected.

## Phase 4 — Mailing list and hardware evidence

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found one standalone v1. The saved thread contains the
  submission and Alex Deucher’s acknowledgment. It contains no
  objection, change request, or stable nomination. [Submission](https://
  patch.msgid.link/20260914022002.2005150-1-mario.limonciello@amd.com) ·
  [Maintainer reply](https://lore.kernel.org/amd-
  gfx/CADnq5_MTPUWZ9n0iEnUT_07bfO2wpNHskvMLRY-
  cQDZWboP8og@mail.gmail.com/)
- **4.2 Record:** `b4 dig -w` and the mail headers identify `amd-
  gfx@lists.freedesktop.org` as the original recipient and Mario as
  copied. Alex’s reply establishes his participation directly.
- **4.3 Record:** Kevin Pierce reported the failure on iMac11,2 with
  Ubuntu kernel `7.0.0-30-generic`. His attached dumps show `0x7b0c =
  0x00010201` at cold boot, before suspend, and even during ordinary
  DPMS-off. After failed S3 resume it reads `0x00100200`. He isolated
  that register experimentally and reported recovery after restoring the
  cold-boot value. The reset log independently records successful GPU
  reset followed by DP link-training errors. Graham Allott then tested
  the proposed patch successfully on a 2011 27-inch iMac fitted with an
  RV730, running Gentoo 7.2.3. The tested attachment and candidate have
  identical patch IDs. [Issue and register
  dumps](https://gitlab.freedesktop.org/drm/amd/-/issues/5719) · [Patch
  test](https://gitlab.freedesktop.org/drm/amd/-
  /work_items/5719#note_3659697)
- **4.4 Record:** The author/subject archive search returned the
  standalone patch. A 2017 iMac10,1 report documents a similar black
  screen after suspend on kernel 4.8. It establishes the symptom on that
  model. The register cause and this patch’s effectiveness there remain
  unverified. [2017 amd-gfx discussion](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg08927.html)
- **4.5 Record:** The stable archive returned no match for the patch
  subject. A broader model/register search returned release replies and
  yielded no relevant technical objection or nomination.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** The two relevant functions are the new register-
  restore helper and the existing digital-encoder DPMS function.
- **5.2 Record:** The new helper has one caller.
  `radeon_atom_encoder_dpms()` dispatches to the digital function for
  the UNIPHY and KLDSCP LVTMA encoders, and conditionally for KLDSCP
  DVO1. The encoder commit callback explicitly requests DPMS-on. These
  are display modeset and power-management paths. [Encoder
  dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:1791) · [Encoder
  commit](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:2477)
- **5.3 Record:** The helper adds one `RREG32` and at most one `WREG32`,
  with no allocation, lock, or delay. The surrounding code performs
  transmitter setup, DP link training where applicable, and backlight
  programming. [MMIO accessors](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/radeon.h:2505)
- **5.4 Record:** The commit message misstates one call edge. System
  resume calls `radeon_resume_kms()`, while `radeon_gpu_reset()` calls
  `drm_helper_resume_force_mode()` **directly**. Both routes converge at
  that DRM helper. For an enabled CRTC, a successful modeset invokes the
  encoder commit callback and reaches the new DPMS-on call. Userspace
  can also reach the modeset path through `DRM_IOCTL_MODE_SETCRTC`,
  which requires DRM master. [System resume](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/radeon_device.c:1727) · [GPU
  reset](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/radeon_device.c:1839) · [DRM mode
  restoration](/home/sasha/linux-
  cve/drivers/gpu/drm/drm_crtc_helper.c:992) · [Ioctl
  permissions](/home/sasha/linux-cve/drivers/gpu/drm/drm_ioctl.c:687)
- **5.5 Record:** A Radeon source search found the LVTMA register
  definitions and the neighboring Apple encoder-routing quirks. It found
  no existing write restoring this DCE3.2 register.

## Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The checkout contains the
  affected digital LCD power-on path and lacks the sequencer restore.
  [Kernel version](/home/sasha/linux-cve/Makefile:2) · [Local insertion
  site](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/atombios_encoders.c:1713)
- **6.2 Record:** **Clean apply.** The local encoder file and the
  candidate’s parent both have blob ID
  `8b3f8303a967e86f8e44cc2c2f687870977cc3f5`. `git apply --check`
  passed. The patched translation unit also compiled as an x86-64 object
  against this checkout’s prepared headers. The local `.config` disables
  Radeon, so this was a focused object build. I did not run a complete
  Radeon-enabled kernel on hardware.
- **6.3 Record:** The file history and register search found no
  equivalent local fix. The existing iMac quirks select encoder routing,
  issue a video-on command on iMac11,1, or handle backlight behavior.
  None restores `0x7b0c` on this path.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide reach. This is the
  Radeon KMS display driver, with the new register access gated to Apple
  subsystem hardware in the DCE3.2 family range. The local enum and
  predicates include RV730, RV710, and RV740. [Family
  ordering](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/radeon_family.h:75)
- **7.2 Record:** The last 20 local Radeon changes show ongoing
  maintenance, including 2026 display, autosuspend, fence, and VBIOS
  fixes. The particular LCD power-on branch is longstanding.

## Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is users of the
  matching Apple/RV730 hardware running Radeon KMS. `CONFIG_DRM_RADEON`
  controls whether that driver is built. The independent test also shows
  why the PCI/ASIC match can help an iMac fitted with a replacement
  graphics card. [Driver configuration](/home/sasha/linux-
  cve/drivers/gpu/drm/radeon/Kconfig:3) · [Replacement-card test](https:
  //gitlab.freedesktop.org/drm/amd/-/work_items/5719#note_3659697)
- **8.2 Record:** S3 resume and GPU reset are both documented triggers.
  The reporter distinguished them from ordinary display blanking, which
  preserved the register value. A desktop user can experience the
  failure during normal suspend/resume. Arbitrary unprivileged control
  of GPU reset was not established.
- **8.3 Record:** **HIGH functional impact.** The built-in display stays
  dark on an otherwise responsive computer. The reporter found that
  ordinary display and brightness operations failed to recover it. The
  demonstrated harm is loss of the local display. [Hardware
  report](https://gitlab.freedesktop.org/drm/amd/-/issues/5719)
- **8.4 Record:** **High benefit for affected users, low overall
  regression risk.** The cold-boot value is measured, the same diff has
  an independent hardware success, and the guard skips writes when the
  sequencer is already enabled. Residual uncertainty concerns other
  matching LCD encoders with different control-register settings and
  reset recovery when link training has already failed. The independent
  tester did not specify which recovery paths were exercised.

## Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes measured register
  loss, a repeatable display failure, an independent test of the exact
  patch, maintainer acknowledgment, identical local source context, and
  successful compilation. The main reservations are the full-register
  write, the broader capability-based match, and limited hardware
  coverage. The first affected release and a patched iMac10,1 test
  remain unknown.
- **9.2 Record:** The six requested criteria are assessed against the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Restores the measured working
value. An independent owner tested the same diff. |
| Fixes a real user bug | PASS | Register dumps and a user report
document the dark panel after resume. |
| Important issue | PASS | The machine loses its built-in display during
normal use. |
| Small and contained | PASS | Two hunks, one driver file, 36 added
lines. |
| No new features or APIs | PASS | Adds a private hardware-state restore
to an existing power-on path. |
| Applies to this tree | PASS | Identical preimage, clean apply check,
successful object compilation. |

- **9.3 Record:** The applicable stable category is a **hardware quirk**
  for a verified firmware-dependent display failure.
- **9.4 Record:** The evidence supports taking the candidate as written
  for v7.3.6. The verdict does not depend on assuming it fixes iMac10,1
  or every GPU-reset case.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile. Located the upstream commit by a path-limited
subject search and read its full message and trailers. The matching
project-memory directory had no memory index. |
| 2 | Inspected `git show --numstat --patch`, both hunks, local LCD and
ASIC definitions, family ordering, and MMIO definitions. Confirmed the
counts, address, bit values, guard scope, and full-register write. |
| 3 | Ran line-limited `git blame`, path-limited file and author
history, function-name searches, `git show` on related commits, and
targeted ancestry checks against release tags and `HEAD`. Read
`MAINTAINERS`. These checks date the surrounding code and distinguish
the prior display fixes. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately after b4
rejected combining the options. Read both saved messages. Direct archive
HTML access failed, so I used the archive’s mailbox search and the
mailing-list mirror. GitLab’s REST issue and public GraphQL notes
supplied the report and test after the HTML page and REST notes endpoint
failed. Retrieved the patch, four register dumps, PCI identification,
and resume/reset logs from the project attachment URLs. `git patch-id
--stable` returned `89e2d9a579c19f5b690ac2ec610a9aad471fd0a8` for both
the tested attachment and the candidate. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and function-body
inspection to trace PM resume, GPU reset, DRM mode restoration, encoder
callbacks, userspace modesetting, and neighboring quirks. Verified the
direct reset-to-DRM call. |
| 6 | Compared Git blob IDs, checked relevant working-tree diffs,
searched local history for equivalent fixes, and ran `git apply --check`
and `git diff --check`. Compiled the patched file in a temporary
directory. `file` and `nm` confirmed an x86-64 object containing the
digital DPMS function. |
| 7 | Read the Radeon Kconfig and Makefiles, inspected `.config`, and
reviewed the last 20 path-limited Radeon commits. |
| 8 | Cross-checked the reported hardware against `lspci`, the register
values against the raw dumps, and reset/link-training behavior against
the attached kernel log. Checked DRM master enforcement in the local
ioctl implementation. |
| 9 | Compared the verified impact, test evidence, patch scope, and
applicability with `Documentation/process/stable-kernel-rules.rst`.
**Unverified:** first affected release, patched iMac10,1 behavior,
recovery from each trigger on the independent tester’s machine, and
hardware runtime behavior on this exact v7.3.6 build. |

**YES**

 drivers/gpu/drm/radeon/atombios_encoders.c | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/radeon/atombios_encoders.c b/drivers/gpu/drm/radeon/atombios_encoders.c
index 8b3f8303a967e..5b9c72bf40994 100644
--- a/drivers/gpu/drm/radeon/atombios_encoders.c
+++ b/drivers/gpu/drm/radeon/atombios_encoders.c
@@ -1646,6 +1646,38 @@ radeon_atom_encoder_dpms_avivo(struct drm_encoder *encoder, int mode)
 	}
 }
 
+/*
+ * Apple's EFI enables the internal eDP panel power sequencer
+ * (LVTMA_PWRSEQ_CNTL) exactly once, at cold boot, and its minimal ATOM tables
+ * never touch it afterwards.  Any GPU re-initialisation - S3 resume or a GPU
+ * reset - clears PWRSEQ_EN, so the panel comes back dark on the DCE3.2 iMacs
+ * (iMac10,1 / iMac11,2, RV730).  Re-assert PWRSEQ_EN when we find it cleared;
+ * the hardware then runs the DIGON->DE->VARY_BL->BLON power-on sequence itself.
+ * DCE3.2 places the register 0x18 above the R600 offset.
+ *
+ * This is restricted to Apple DCE3.2 parts: the register lives at a different
+ * offset on DCE4+ (which Apple also shipped, e.g. the 2011 MacBook Pro), and
+ * non-Apple boards program the sequencer from their own firmware.  The
+ * read-modify-write only fires when the sequencer is actually disabled, so a
+ * lit panel is never disturbed.
+ *
+ * https://gitlab.freedesktop.org/drm/amd/-/issues/5719
+ */
+static void radeon_atom_apple_edp_pwrseq_restore(struct radeon_device *rdev)
+{
+	u32 pwrseq_cntl = R600_LVTMA_PWRSEQ_CNTL + 0x18;
+
+	if (rdev->pdev->subsystem_vendor != PCI_VENDOR_ID_APPLE)
+		return;
+	if (!ASIC_IS_DCE32(rdev) || ASIC_IS_DCE4(rdev))
+		return;
+
+	if (!(RREG32(pwrseq_cntl) & AVIVO_LVTMA_PWRSEQ_EN))
+		WREG32(pwrseq_cntl, AVIVO_LVTMA_PWRSEQ_EN |
+				    AVIVO_LVTMA_SYNCEN_OVRD |
+				    AVIVO_LVTMA_DIGON);
+}
+
 static void
 radeon_atom_encoder_dpms_dig(struct drm_encoder *encoder, int mode)
 {
@@ -1711,6 +1743,10 @@ radeon_atom_encoder_dpms_dig(struct drm_encoder *encoder, int mode)
 				atombios_dig_encoder_setup(encoder, ATOM_ENCODER_CMD_DP_VIDEO_ON, 0);
 		}
 		if (radeon_encoder->devices & (ATOM_DEVICE_LCD_SUPPORT)) {
+			/* restore the panel power sequencer on Apple eDP iMacs
+			 * that lose it across resume/reset (see helper above)
+			 */
+			radeon_atom_apple_edp_pwrseq_restore(rdev);
 			if (rdev->mode_info.bl_encoder)
 				atombios_set_backlight_level(radeon_encoder, dig->backlight_level);
 			else
-- 
2.53.0

