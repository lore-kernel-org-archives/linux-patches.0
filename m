Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874862;
	b=YigV8lQuQZuFrSRiQW74D0sqvyjkEn+GjRAaO05VPvZMLVAACTU7qohLZFb/ZUXf9MOD
	 +PeqHv/MQz/mMYqHuC+pT5U2JY+tGQ7xrSnwaASIcJ+2QL/rQoiRBO1LBL//DooB7G7Lb
	 YmMJyu9PKOA5wURE7SpPjDQRN+Dh7l90b02iRmqXIdm6ienKVn5t4AwJv5163wbQFtXEE
	 UCLifxO7QqwxUGRRKNfBPYWgfxINO+fCaf4n3XbvHJQsGIwQLVadU44tphwvjL71a6Z/A
	 JMNTwB/wtqpMmG6vRBrDkPuPbCF0JP27epb5JDO9W//pLUClEuO0X9cshFCKIstxsOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=dzvtLfx6vpDL3zmoGkjaP1sEes0V+8pVDwcA5qAwHEQ=;
	b=e63eZtIVx0w2eko/5SQNCEmoqjHwHnBXGauRHR9MPWsI69T12tOROWqnHpV5oY9g9nSo
	 VoaBc2MmYGuKQv2LkB0FLyiEpYczphMjM8d1Vp8D7/SOGnjsLBCu8Nu9C8e8DL2SmgwxC
	 4U1UGruKKnGCuRcuXx4vmpLtrIu0cgWUvIB6Ia8I8Cm/nDZckJiqZhfpadxwJUlphV/U7
	 ewaX/i3QfUZAuEq7UEodJuxwxxcGS0QxLpvWUp/gbY8fy+k3y9gewtA6in0KxCrhJGnF9
	 TjICYU8dluoVKa4dODN/QM76pPhm3+0t/FtdfEWP/yyHp/iV8SoLGP63LFwZj/8egYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzi9VGQa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E176157C09;
	Mon, 21 Dec 2026 17:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzi9VGQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821101F000D9;
	Mon, 21 Dec 2026 17:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874862;
	bh=dzvtLfx6vpDL3zmoGkjaP1sEes0V+8pVDwcA5qAwHEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hzi9VGQaN+vazplRCqB+/2K1XIn/PQ1dMkCj5fcYojikiaMtCy7jhFJsIRjQMBdCV
	 8apJ5szNnm6ThPEhUCtXVEb6S7ADUeZ1Io908p6zfRxxBwK9mQHhpOg3mZRV+y2/BT
	 WWtzCR1aGdo1QFiY7O3tsybllIJIHCgKV09sd0HEusSTtvU5gg7U4yYR5YywZ4CAc8
	 wOrciOHF7KAGc45Adwen7x9cMM7YJj1i3x7P5Se8QI/SCk9TZ55uIV3tPXm3mJnPMv
	 EElR1pBtow1BXA7PIOsRnsnJfnp8FWaxbFFY9ycFsaeGPVIpfIKmvKkUJ8N9JqjqeF
	 5HJFfO6OhcDzQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ben Hoff <hoff.benjamin.k@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: hws: fix device info register field masks
Date: Mon, 21 Dec 2026 12:03:39 -0500
Message-ID: <20261221171316.1184659-904-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Ben Hoff <hoff.benjamin.k@gmail.com>

[ Upstream commit b157413c569b86de5da16479c3917c97c3d14b5d ]

The baseline driver decodes the device version from bits 15:8 and the
sub-version from bits 23:16 of HWS_REG_DEVICE_INFO. The current masks
decode both fields one byte too low, reading the device version from a
byte the baseline driver ignores and the sub-version from the device
version field.

hws_configure_hardware_capabilities() uses the device version to
classify the hardware generation. An incorrect version can classify
newer hardware as legacy, select the legacy capture path, and skip
HWS_REG_DMA_MAX_SIZE programming.

Correct both field masks and update the register layout documentation.

Signed-off-by: Ben Hoff <hoff.benjamin.k@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The wrong `HWS_REG_DEVICE_INFO` masks are in this 7.3.6 tree, and the
two-line correction should be backported. Every probe and resume of an
AVMatrix HWS card reads the hardware generation from the wrong byte, so
newer cards stay on the legacy path and never get `HWS_REG_DMA_MAX_SIZE`
programmed.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [media: hws] [fix] [device-info register field masks are one
byte too low]

**Step 1.2**
Record: Tags present are only `Signed-off-by: Ben Hoff
<hoff.benjamin.k@gmail.com>` and `Signed-off-by: Hans Verkuil
<hverkuil+cisco@kernel.org>`. No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Reviewed-by:`, `Acked-by:`, `Link:`, or `Cc: stable`. Absence of those
tags is expected for this review and is not a reason to reject.

**Step 1.3**
Record: The in-tree driver reads the device version from bits 7:0 and
the sub-version from bits 15:8. The baseline driver uses bits 15:8 and
23:16. `hws_configure_hardware_capabilities()` classifies the generation
from the version. A low version forces the legacy capture path and skips
`HWS_REG_DMA_MAX_SIZE`. No stack trace, reproducer, or affected-version
range is in the message. Root cause, as stated by the author: both
fields are shifted down by one byte, so the version is taken from a byte
the baseline driver ignores and the sub-version is taken from the real
version field.

**Step 1.4**
Record: This is an explicit bug fix, not a cleanup disguised as one. The
comment edit only documents the corrected layout.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/media/pci/hws/hws_pci.c` changes two macros.
`drivers/media/pci/hws/hws_reg.h` updates the layout comment (about 6
insertions, 5 deletions). No functions are edited. Scope: single-driver,
surgical.

**Step 2.2**
Record: Before, `DEVINFO_VER` is `GENMASK(7, 0)` and `DEVINFO_SUBVER` is
`GENMASK(15, 8)`. After, they are `GENMASK(15, 8)` and `GENMASK(23,
16)`. `DEVINFO_YV12`, `DEVINFO_HWKEY`, and `DEVINFO_PORTID` are
unchanged. The new sub-version mask (bits 23:16) sits next to the
existing HW-key mask (bits 27:24) and does not overlap it. This runs on
the probe and resume path inside `read_chip_id()`, which feeds
`hws_configure_hardware_capabilities()`.

**Step 2.3**
Record: Logic/correctness bug. `read_chip_id()` does
`FIELD_GET(DEVINFO_VER, reg)` into `device_ver`. The capability function
then does:

```124:137:drivers/media/pci/hws/hws_pci.c
        if (hdev->device_ver > 121) {
                if (id == 0x8501 && hdev->device_ver == 122) {
                        hdev->hw_ver = 0;
                } else {
                        hdev->hw_ver = 1;
                        u32 dma_max = (u32)(MAX_VIDEO_SCALER_SIZE / 16);

                        writel(dma_max, hdev->bar0_base +
HWS_REG_DMA_MAX_SIZE);
                        /* readback to flush posted MMIO write */
                        (void)readl(hdev->bar0_base +
HWS_REG_DMA_MAX_SIZE);
                }
        } else {
                hdev->hw_ver = 0;
        }
```

`check_video_format()` uses `hw_ver > 0` to call `handle_hwv2_path()`;
otherwise it calls `handle_legacy_path()`, which is an empty stub.
`sub_ver` is only printed. The version mask is what changes device
behavior.

**Step 2.4**
Record: The change is obviously the one-byte shift the message
describes, and it matches the masks already used for the adjacent HW-key
and YV12 fields. Regression risk is low: only those two extractions
change. If the baseline layout were wrong, generation detection would
flip the other way; the driver author and the media maintainer both
treated the baseline layout as the source of truth.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` attributes both masks and the old comment to
`ba07fd2f5742e` ("media: pci: add AVMatrix HWS capture driver", Ben
Hoff, committed 2026-05-12). That commit is an ancestor of `v7.3` and of
`HEAD`. `git log -S DEVINFO_VER -- drivers/media/pci/hws/hws_pci.c`
shows no later edit of the macros.

**Step 3.2**
Record: No `Fixes:` tag. The introducing commit is `ba07fd2f5742e`, and
it is in this tree. The driver message says it was derived from a GPL
out-of-tree driver. The old comment's "bits 23:24" range is already an
invalid bit range, which matches a bad layout transcription.

**Step 3.3**
Record: History of `drivers/media/pci/hws/` from `HEAD`:
`079615bb524a3`, `9be75b4b0b37f`, `ce6b17de65f81` (all 2026-11-10, in
`HEAD` but not in `v7.3`), `23b8b4cbd8861`, `ba07fd2f5742e`. None of
them change these masks. Standalone patch, not "patch X/Y".

**Step 3.4**
Record: Ben Hoff is listed in `MAINTAINERS` as the maintainer of
`drivers/media/pci/hws/`. His other commits here are the driver import,
a prototype cleanup, and colorimetry reporting. Hans Verkuil, who
applied the patch, is the media maintainer.

**Step 3.5**
Record: No prerequisite commit. The macros and the comment block in this
tree match the patch context. It can be applied on its own.

## Phase 4: Mailing list

**Step 4.1**
Record: lore.kernel.org is behind Anubis and could not be fetched. The
submission is Message-ID
`20260801053741.805829-1-hoff.benjamin.k@gmail.com` (1 Aug 2026), one
revision, not a series. media-ci on 10 Sep 2026 records Hans Verkuil
committing that same diff to `media.git/next` with "Patch committed.
Thanks, Hans Verkuil." No NAK and no stable nomination appear in the
copies that were retrieved.

**Step 4.2**
Record: To `linux-media@vger.kernel.org`. Cc `linux-
kernel@vger.kernel.org`, Mauro Carvalho Chehab, and Hans Verkuil.

**Step 4.3**
Record: No `Reported-by:` and no bug-tracker link. Severity is the
author's description of wrong generation selection, not a published
oops.

**Step 4.4**
Record: Single patch. The committed diff matches the submitted diff.

**Step 4.5**
Record: No stable-list discussion was found in the retrieved copies. `b4
dig -c` could not be run because this commit is not an object in the
local repository.

## Phase 5: Code semantics

**Step 5.1**
Record: No function bodies change. The consumers are `read_chip_id()`
and `hws_configure_hardware_capabilities()`.

**Step 5.2**
Record: `read_chip_id()` is called from probe (`hws_pci.c:438`) and from
`hws_pm_resume()` (`hws_pci.c:779`). Probe then starts
`kthread_run(main_ks_thread_handle, ...)`, and that thread calls
`check_video_format()` about once a second. That function branches on
`hw_ver`.

**Step 5.3**
Record: The version value is compared with 121 and, for PCI ID `0x8501`,
with 122. The modern branch writes `MAX_VIDEO_SCALER_SIZE / 16` to
`HWS_REG_DMA_MAX_SIZE` and sets `hw_ver = 1`. `handle_hwv2_path()`
reprograms output resolution and brightness/contrast/hue/saturation.
`handle_legacy_path()` returns immediately. Ioctl and mode-change paths
also write BCHS and `HWS_REG_OUT_RES`, so those are not exclusively
owned by the modern path. The DMA max-size write exists only in the
version branch.

**Step 5.4**
Record: Reachable whenever the module is bound to an HWS PCI device:
probe, resume, and the monitor thread. Not a syscall-wide path.
Userspace opens the V4L2 nodes the probe registers. An unprivileged user
cannot hit this without the device and the module loaded.

**Step 5.5**
Record: No second copy of these masks. `support_yv12` is stored and
logged; `set_video_format_size()` is mentioned in a comment and does not
exist in this tree. That field is not part of this patch.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy macros are at
`hws_pci.c:36-37` and the old comment is at `hws_reg.h:124-128`. The bug
arrived with the driver in `v7.3` (released 2026-10-18), not after this
branch point.

**Step 6.2**
Record: Clean apply. The two `#define` lines and the comment block are
still the pre-fix text. Later November commits in this tree do not touch
them.

**Step 6.3**
Record: `git log --grep` style history on these files shows no other fix
for this register layout. The fix is not in `HEAD`.

## Phase 7: Subsystem

**Step 7.1**
Record: Media PCI capture driver (`CONFIG_VIDEO_HWS`,
`drivers/media/pci/hws/`). Criticality: peripheral. It matters to users
of these cards, not to every system.

**Step 7.2**
Record: The driver was added in May 2026 and still received fixes in
this tree on 10 Nov 2026. Young, but already released in 7.3.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. PCI IDs in `hws_pci_table[]` are AVMatrix HWS
family devices (`0x8888` / `0x1f33`). Only `CONFIG_VIDEO_HWS` builds.

**Step 8.2**
Record: Every successful probe and every resume reads the wrong byte. If
that byte is the unused byte the baseline driver ignores, `device_ver`
is not the real version, the `> 121` test fails for newer cards,
`hw_ver` stays 0, and the DMA max-size register is never written. Legacy
cards (`version <= 121`) still end on `hw_ver = 0`, so they are not
moved off their path by a zero low byte. Not triggerable by an
unprivileged user without the device.

**Step 8.3**
Record: Failure mode is wrong hardware generation and a skipped MMIO
init, plus the monitor thread staying in the no-op legacy path.
Severity: HIGH for newer HWS cards (device programmed incorrectly for
its whole lifetime in this stable series). Not a verified oops, hang, or
memory-safety bug. What the unprogrammed DMA max-size register does on
silicon is not specified in the tree.

**Step 8.4**
Record: Benefit is high for the cards this branch was written for:
generation detection and the only DMA max-size write start using the
byte the baseline driver uses. Risk is very low: two masks and a
comment, no API, no locking, no structure-layout change.

## Phase 9: Synthesis

**Step 9.1**
For: wrong bitfield on a real init path; verified effect on `hw_ver` and
`HWS_REG_DMA_MAX_SIZE`; code has been in 7.3 since the driver landed;
patch is tiny and matches this tree; author maintains the driver; Hans
Verkuil applied it.

Against: no user report or sanitizer trace; `sub_ver` is log-only; BCHS
and output resolution also have other writers; DMA-register symptom on
real boards was not re-measured here; niche driver.

Unresolved: no register dump in-tree proving bits 15:8 on shipping
cards; lore thread itself was not readable; upstream commit SHA was not
in the local object store.

**Step 9.2**
1. Obviously correct and tested? PASS. The shift is the layout the
   maintainer committed; the in-tree control flow matches the claimed
   failure. Independent hardware retest was not found.
2. Fixes a real bug that affects users? PASS. Probe and resume decode
   the generation from the wrong byte on every bind of this driver.
3. Important? PASS. Wrong generation skips the only
   `HWS_REG_DMA_MAX_SIZE` programming and keeps newer cards on the stub
   capture path. That is an "oh, that's not good" hardware-init failure,
   not a cosmetic comment fix.
4. Small and contained? PASS. Two masks and a comment, well under 100
   lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The pre-fix lines are present and
   unchanged since `ba07fd2f5742e`.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build, or docs-only exception.
It is a register-decode fix. The comment update is incidental.

**Step 9.4**
This tree is 7.3.6, the buggy driver is in it, and the fix does not
depend on commits that are missing here. Newer HWS cards in this series
never take the generation path the driver already contains.

Verification:
- [Phase 1] Parsed the supplied message: subject `media: hws: fix device
  info register field masks`; only the two Signed-off-by tags; no Fixes,
  Reported-by, or Cc stable.
- [Phase 2] Local `hws_pci.c:36-37` is `GENMASK(7, 0)` and `GENMASK(15,
  8)`. `hws_pci.c:124-137` uses `device_ver > 121` to set `hw_ver` and
  write `HWS_REG_DMA_MAX_SIZE`. `hws_video.c:687-691` selects
  `handle_hwv2_path()` vs the empty `handle_legacy_path()`. `sub_ver` is
  only logged (`hws_pci.c:200-203`).
- [Phase 3] `git blame` and `git log -S DEVINFO_VER --
  drivers/media/pci/hws/hws_pci.c` both point at `ba07fd2f5742e`. `git
  merge-base --is-ancestor ba07fd2f5742e v7.3` and `HEAD` both succeed.
- [Phase 3] No Fixes SHA to show. Later hws commits `079615bb524a3`,
  `9be75b4b0b37f`, and `ce6b17de65f81` are in `HEAD` and not in `v7.3`,
  and they do not touch these masks.
- [Phase 4] Web search found the 1 Aug 2026 submission and the 10 Sep
  2026 media.git/next commit notice. Fetched
  `https://lists.openwall.net/linux-kernel/2026/08/01/179` and
  `https://www.mail-archive.com/linuxtv-
  commits@linuxtv.org/msg49570.html`. Diff there matches this tree.
  lore.kernel.org returned an Anubis challenge. `b4 dig -c` was not run:
  the fix commit is not in this repo.
- [Phase 5] `git grep` callers: `read_chip_id()` at probe line 438 and
  resume line 779; `kthread_run(main_ks_thread_handle)` at line 505;
  that thread calls `check_video_format()`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile `7.3.6`. Buggy
  macros still present. `v7.3.0` is not a tag; `v7.3` is 2026-10-18 and
  already contains the driver.
- [Phase 7] `MAINTAINERS` entry "AVMATRIX HWS CAPTURE DRIVER", Ben Hoff,
  `drivers/media/pci/hws/`. Kconfig `VIDEO_HWS` depends on `PCI &&
  VIDEO_DEV`.
- [Phase 8] Failure mode verified in code: wrong `device_ver` keeps
  `hw_ver` at 0 and skips the DMA max-size write. Kernel oops or memory
  corruption from that register was not established.
- UNVERIFIED: silicon value of bits 7:0; exact userspace symptom of an
  unprogrammed `HWS_REG_DMA_MAX_SIZE`; upstream git SHA; any review mail
  that was not copied to openwall or linuxtv-commits.

**YES**

 drivers/media/pci/hws/hws_pci.c | 4 ++--
 drivers/media/pci/hws/hws_reg.h | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/media/pci/hws/hws_pci.c b/drivers/media/pci/hws/hws_pci.c
index 87ba27877f29a..f06e60dc2ee61 100644
--- a/drivers/media/pci/hws/hws_pci.c
+++ b/drivers/media/pci/hws/hws_pci.c
@@ -33,8 +33,8 @@ static unsigned long long hws_elapsed_us(u64 start_ns)
 }
 
 /* register layout inside HWS_REG_DEVICE_INFO */
-#define DEVINFO_VER GENMASK(7, 0)
-#define DEVINFO_SUBVER GENMASK(15, 8)
+#define DEVINFO_VER GENMASK(15, 8)
+#define DEVINFO_SUBVER GENMASK(23, 16)
 #define DEVINFO_YV12 GENMASK(31, 28)
 #define DEVINFO_HWKEY GENMASK(27, 24)
 #define DEVINFO_PORTID GENMASK(25, 24) /* low 2 bits of HW-key */
diff --git a/drivers/media/pci/hws/hws_reg.h b/drivers/media/pci/hws/hws_reg.h
index f6027a16a1938..ba1d22f4376c1 100644
--- a/drivers/media/pci/hws/hws_reg.h
+++ b/drivers/media/pci/hws/hws_reg.h
@@ -122,9 +122,10 @@
 #define HWS_REG_DEVICE_INFO   (CVBS_IN_BASE +  88 * PCIE_BARADDROFSIZE)
 /*
  * Reading this 32-bit word returns:
- *   bits 7:0   = "device version"
- *   bits 15:8  = "device sub-version"
- *   bits 23:24 = "HW key / port ID" etc.
+ *   bits 7:0   = unused by the baseline driver
+ *   bits 15:8  = device version
+ *   bits 23:16 = device sub-version
+ *   bits 27:24 = HW key (port ID in bits 25:24)
  *   bits 31:28 = "support YV12" flags
  */
 
-- 
2.53.0

