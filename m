Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873735;
	b=xuTVa6Aaa9sbHpDHtEz+lJcFye8VfVlvHCY1ZcAEFyJ2vFK04dnhYJNWjfuGCCUPfdcj
	 I9IKQ6AFlTG69V1i1OcF2KDuJcZ0MhsmhLEDgHKa8Qq7tVBjZkLeZmhlTwIDgr3wGC5g/
	 QlURpHH1BDQzX1goIrSALZ5lN2N9E9o3Em5BYtx786rSh21X+ZMOGB2E8TXhnQYOfN5tg
	 eomazek7pcIc1Z7BuxhS6lR9/JXpyQPwITAR+wLWAGgcDnm6De70ayMTpRj5w2CW3tdZi
	 AoPqWJoFipN2LS1WVHtu3+VxeSVzg/pdfG586beO55jwcmaKIvqJzS+hN0dXY5S20KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PcA8FrvED8SBj5ReTJoQVxjuz1yAbCISdsj7S0jAoT0=;
	b=mZCVtMaWkydWznGhbUL3uP3+7c8Dfl8R9cHElcwzUe4loEsThyjJoGzauQ1N8cd1KEEQ
	 6NwsTPkCPFeSLBBEokJBLQLAjJcYwKlhZwgqXffNOAGGFIc7GvfJBvC9Qs9qENaeDdz0y
	 Hf05JJWPjazjQjspEBRd5afZp9nqKVUNIz+blhXJZYc6qC4qNmKZVl+H1okrQsR9tRq2K
	 Fg/WYcF5YVIgBWd1bDSWGRg9ZpJXvK7fyGn5TfgfQYccmuQOt40P/KAT/XVCXkOeSyUD9
	 oGUsXhLSWX3ohnFrYVf/8TfEnAqZRWQ6o4YlSH3ixPs4JjaJZeL4DAPU2xrGppE6cjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRnqSifb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24C1607FD64;
	Mon, 21 Dec 2026 17:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRnqSifb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519661F00AE8;
	Mon, 21 Dec 2026 17:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873735;
	bh=PcA8FrvED8SBj5ReTJoQVxjuz1yAbCISdsj7S0jAoT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eRnqSifbuegeB7RRTO1ANv3nT5d9sRFCKPAiW9W/5qNfknL7HRCG1HrmK4o7atiBu
	 Zt7BMeSXv31DIqPlbELQ2KdqMmWGeKeM9KB6NK8+uPAtGe3v8oTIsD7pXni21KJp8J
	 VDWV+v2KZmomqh4CEdEhrrUhdf2hYbo4QnH6+q/GaQEOgK7oLdPcaage5Me83B/zoc
	 Yw+rLpSItyPuMaB4JlNemoXPnoC39Inmwfdaxx7yxvOG9vetjwSIYybwZHERISGHYs
	 KhmUlNUvPJQNSVA9Nj2xXR5Dos4GLq1lrLSgYXW+g8NeCHcdDls0pW/CoS51oXSknA
	 2togrFPiGtzhQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Candice Li <candice.li@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: declare MEC_1 and RLC firmware in gfx_v12_1
Date: Mon, 21 Dec 2026 11:53:29 -0500
Message-ID: <20261221171316.1184659-294-sashal@kernel.org>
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

From: Candice Li <candice.li@amd.com>

[ Upstream commit 27098e6d31bc8d5fdab50007b4acb51a92c4ff2f ]

Declare MEC_1 and RLC firmware in gfx_v12_1 with MODULE_FIRMWARE()
so modinfo and distro firmware packaging pick them up.

Signed-off-by: Candice Li <candice.li@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. This commit should be backported here: it
puts `amdgpu/gc_12_1_0_rlc.bin` back into the module firmware list after
an earlier change dropped it, while this tree still loads that file for
GFX 12.1 silicon other than revision 0.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amdgpu] [declare] Add `MODULE_FIRMWARE()` entries for MEC_1
and RLC in `gfx_v12_1` so modinfo and distro packaging see them.

**Step 1.2**
Record: Reviewed-by: Hawking Zhang. Signed-off-by: Candice Li (author),
Alex Deucher (amdgpu maintainer). No Fixes:, Reported-by:, Tested-by:,
Link:, or Cc: stable tag. Absence of those tags is expected for this
review.

**Step 1.3**
Record: The body states the declarations exist so modinfo and distro
firmware packaging pick the files up. No stack trace or version range.
The failure mode is implicit: tools that build an initramfs from
`MODULE_FIRMWARE()` omit a file the driver then requests.

**Step 1.4**
Record: This is a hidden bug fix. `MODULE_FIRMWARE()` is module metadata
(`MODULE_INFO(firmware, ...)`), and missing entries are a known initrd
failure in this driver. The same tree already has `drm/amdgpu: Add
missing firmware entry for HAINAN` (`8d4d7c5899475`, Cc: stable, initrd
breakage) and `drm/amdgpu: declare ta firmware for navy_flounder`
(`24b763d0fb05e`, dracut omits the file and boot-time `request_firmware`
fails).

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c`, +2 lines. No
function body changes. Scope: single-file metadata fix.

**Step 2.2**
Before, the file declares `gc_12_1_0_mec.bin` and `gc_12_1_0_rlc_1.bin`.
After, it also declares `gc_12_1_0_rlc.bin` and `gc_12_1_0_mec_1.bin`.
Execution of firmware loading is unchanged. Only the module info section
grows.

**Step 2.3**
Record: Hardware firmware-list fix. In this tree,
`gfx_v12_1_init_microcode()` requests `amdgpu/%s_rlc.bin` whenever the
device is not GC 12.1.0 revision 0, and that path is required
(`AMDGPU_UCODE_REQUIRED`). `amdgpu_ucode_request()` maps a failed
`request_firmware()` to `-ENODEV`. `gfx_v12_1_early_init()` returns that
error, `amdgpu_device_ip_early_init()` logs `early_init of IP block
failed` and returns `-ENODEV`, and GPU init stops. The `rlc.bin` line
restores the name that commit `524a85491660a` removed while leaving the
request in the `else` branch. The `mec_1.bin` line matches a filename
this tree never requests.

**Step 2.4**
Record: The two lines are obviously correct and match the macro already
used beside them. No locks, no API, no behavior change on the request
path. Regression risk is limited to an extra modinfo string. `mec_1.bin`
is unused metadata on 7.3.6; it does not cause a load of that file.

## Phase 3: Git history

**Step 3.1**
Record: `MODULE_FIRMWARE("amdgpu/gc_12_1_0_mec.bin")` comes from
`ad5f1ee0a9b03` (Likun Gao, 2025-02-17), the initial GFX 12.1 driver,
which also declared and requested `gc_12_1_0_rlc.bin`. `524a85491660a`
(Likun Gao, committed 2026-04-17, ancestor of HEAD) replaced the
`rlc.bin` declaration with `rlc_1.bin` and requests `rlc_1.bin` only
when `IP_VERSION(12, 1, 0) && rev_id == 0`. The `else` branch still
requests `rlc.bin`.

**Step 3.2**
Record: No Fixes: tag. The regression is `524a85491660a` ("drm/amdgpu:
support rlc_1 fw load for gc 12_1"), which is in this tree.

**Step 3.3**
Record: Recent `gfx_v12_1.c` history is GFX 12.1 enablement and fixes.
This declaration patch is standalone. A sibling in the same mailing-list
series, "drm/amdgpu: add mec FW support for silicon rev 0", teaches the
loader to request `mec_1.bin` for revision 0. That loader change is
absent here (`git log -S mec_1.bin` is empty; the tree has no `mec_1`
string).

**Step 3.4**
Record: Candice Li has other amdgpu commits in this tree (GEM/RAS
validation). This patch was reviewed by Hawking Zhang and applied by
Alex Deucher.

**Step 3.5**
Record: The `rlc.bin` declaration needs no prerequisite. The request has
been in `gfx_v12_1_init_microcode()` since the file was added. The patch
context is the two existing `MODULE_FIRMWARE()` lines, which match this
tree, so it applies on its own. The `mec_1.bin` string becomes
meaningful only after the separate revision-0 MEC loader patch, which is
not required for the `rlc.bin` fix.

## Phase 4: Mailing list

`b4 dig` needs a commit hash, and this commit is not in the checkout.
The August 2026 amd-gfx archive has the submission.

**Step 4.1**
Record: Sent by Alex Deucher on 21 Aug 2026 as `[PATCH 13/15]`, Message-
ID `20260821160710.752459-13-alexander.deucher@amd.com`, from Candice
Li. The diff is identical to the candidate (+2 `MODULE_FIRMWARE` lines,
index `beb7d55e14771`). No NAK and no review replies on that message id
in the August or September archives. It is listed in the 10 Sep 2026
`amd-drm-next-7.4` pull. No stable nomination in the mail.

**Step 4.2**
Record: The series went out from Alex Deucher to amd-gfx, with Hawking
Zhang's Reviewed-by already on the patch.

**Step 4.3**
Record: No bugzilla or syzbot report on this patch. The failure mode is
the same one documented by the HAINAN and navy_flounder commits already
in this tree.

**Step 4.4**
Record: Patch 13/15 sits in a 15-patch GFX 12.1 series. Patch 09/15
("add mec FW support for silicon rev 0") adds the `mec_1.bin` request
for `rev_id == 0`. The two patches do not touch the same lines. Patch 13
applies without patch 09.

**Step 4.5**
Record: No stable-list discussion found. Lore search was blocked by the
site's bot check. Upstream presence was checked on torvalds/linux
`master` instead: both new `MODULE_FIRMWARE()` lines are there, and
master also requests `mec_1.bin` for revision 0. Linux 7.3 was tagged
2026-10-18, so this landed in the 7.4 cycle after this branch.

## Phase 5: Call chain

**Step 5.1**
Record: No function is modified. The affected code is the file-scope
firmware list read by `gfx_v12_1_init_microcode()`.

**Step 5.2**
Record: `gfx_v12_1_init_microcode()` is called only from
`gfx_v12_1_early_init()` (`gfx_v12_1.c:3290`). That is the `.early_init`
hook of `gfx_v12_1_ip_block`. `amdgpu_discovery_set_gc_ip_blocks()`
registers that block only for `IP_VERSION(12, 1, 0)`.

**Step 5.3**
Record: The loader calls `amdgpu_ucode_ip_version_decode()` (prefix
`gc_12_1_0` for this IP) and `amdgpu_ucode_request()`. For a non-VF,
revision 0 requests `gc_12_1_0_rlc_1.bin`; every other revision requests
`gc_12_1_0_rlc.bin`. MEC is always `gc_12_1_0_mec.bin` in this tree. SR-
IOV VFs skip the RLC request.

**Step 5.4**
Record: Reachable on bare-metal probe of a GC 12.1.0 GPU.
`amdgpu_device_ip_early_init()` is called from device init. A failed
required firmware request fails early init and returns `-ENODEV`, so the
GPU does not come up. This is not a userspace syscall. GFX 12.1 B0 is a
real stepping in this tree: `amdgpu_gmc_noretry_set()` special-cases
`rev_id & 0xf == 0x1` (commit `bfeb7b28e9f8`, 2025-12-09). That stepping
takes the `rlc.bin` branch.

**Step 5.5**
Record: `gfx_v12_0.c` and `gfx_v11_0.c` declare every `rlc.bin` /
`rlc_1.bin` name they request. GFX 12.1 is the file that dropped
`rlc.bin` while still requesting it.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (Makefile `7.3.6`).
`gfx_v12_1.c` exists. It declares `mec.bin` and `rlc_1.bin` and still
requests `rlc.bin` for `rev_id != 0`. The bug introduced by
`524a85491660a` is present. The original driver landed in 2025, well
before 7.3 (tagged 2026-10-18).

**Step 6.2**
Record: Clean apply. The pre-image context in the submitted patch
matches lines 63–64 of this file.

**Step 6.3**
Record: No later commit in this file restores `gc_12_1_0_rlc.bin`.
Nothing in the tree references `mec_1.bin`.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM amdgpu, a production GPU driver. Criticality IMPORTANT for
GC 12.1.0 owners, peripheral for everyone else.

**Step 7.2**
Record: `gfx_v12_1.c` is actively fixed on this branch (clockgating,
MQD, interrupt, firmware selection). The firmware split is recent (April
2026) and the missing declaration is a leftover of that change.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Bare-metal GC 12.1.0 with `rev_id != 0`,
including the B0 stepping this tree already handles. Revision 0 already
has `rlc_1.bin` declared. SR-IOV VFs do not request RLC firmware.

**Step 8.2**
Record: Trigger is driver probe when the initramfs was built from
modinfo and `gc_12_1_0_rlc.bin` was left out. That is every boot of an
affected GPU when amdgpu is in the initramfs. An unprivileged user
cannot trigger it.

**Step 8.3**
Record: `request_firmware()` failure becomes `-ENODEV` from GFX early
init, and device init fails. The GPU does not initialize. Severity HIGH
for that hardware. The same class was accepted to stable for HAINAN.

**Step 8.4**
Record: Benefit is high for GFX 12.1 non-rev0 systems: the firmware name
the driver requires is visible to dracut and distro packaging again.
Risk is very low: two metadata lines, no control-flow change. The extra
`mec_1.bin` string is unused until a loader patch that is not in 7.3.6;
it does not change what this kernel requests.

## Phase 9: Synthesis

**Step 9.1**
For: `524a85491660a` is in 7.3.6 and deleted the `rlc.bin` declaration
while the non-rev0 path still requires that file. B0 (`rev_id` 1) is
explicitly supported. Missing `MODULE_FIRMWARE()` is an established
initrd failure, with an in-tree stable precedent. The patch is two
lines, maintainer-applied, already in mainline, and matches this file.
Against: `mec_1.bin` is not requested on 7.3.6, so half of the patch is
inert here. No user report is attached to this specific commit.
Unresolved: Lore itself could not be fetched through the bot wall; the
freedesktop archive and torvalds `master` were used instead.

**Step 9.2**
1. Obviously correct and tested? PASS. Two macros next to the existing
   ones; Reviewed-by and maintainer sign-off; present on mainline.
2. Fixes a real bug that affects users? PASS. Non-rev0 GC 12.1 still
   requests `gc_12_1_0_rlc.bin`, and initramfs tools will not ship it
   without the tag.
3. Important? PASS. Required firmware missing at probe fails GFX early
   init with `-ENODEV` and the GPU does not come up. Same bar as the
   HAINAN stable fix.
4. Small and contained? PASS. +2 lines, one file.
5. No new features or APIs? PASS. Metadata only.
6. Applies to this tree? PASS. Context matches `gfx_v12_1.c` in 7.3.6.

**Step 9.3**
Record: Not a device ID, quirk table, DT, or build fix. It is the
firmware-list equivalent of those hardware-enablement exceptions: the
driver already supports the chip and already requests the file.

**Step 9.4**
Backport it. On 7.3.6 the `rlc.bin` line repairs a real packaging hole
for GFX 12.1 revision other than 0, including B0. The `mec_1.bin` line
is idle metadata until the separate revision-0 MEC loader is backported,
and it does not change runtime behavior.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: declare
  MEC_1 and RLC via `MODULE_FIRMWARE()`; Reviewed-by Hawking Zhang; SOB
  Candice Li and Alex Deucher; no Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is +2 lines in `gfx_v12_1.c`. Local file lines 63–64
  are `mec.bin` and `rlc_1.bin` only.
- [Phase 2] `gfx_v12_1_init_microcode()` requests `rlc_1.bin` for GC
  12.1.0 `rev_id == 0` and `rlc.bin` otherwise; MEC request is always
  `mec.bin`.
- [Phase 2] `MODULE_FIRMWARE` is `MODULE_INFO(firmware, ...)` in
  `include/linux/module.h`. `amdgpu_ucode_request()` returns `-ENODEV`
  when a required firmware load fails.
- [Phase 3] `git blame` and `git show 524a85491660a`: that commit
  replaced the `rlc.bin` declaration with `rlc_1.bin` and left the
  `else` request. `git merge-base --is-ancestor 524a85491660a HEAD`
  succeeded.
- [Phase 3] `git log -S mec_1.bin --
  drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c` is empty. Tree-wide search
  found no `mec_1.bin`.
- [Phase 4] August 2026 amd-gfx archive: patch 13/15, Message-ID
  `20260821160710.752459-13-alexander.deucher@amd.com`, diff identical
  to the candidate. Patch 09/15 adds the `mec_1.bin` request and is not
  in this tree. September pull `amd-drm-next-7.4` lists the commit. No
  reply to the patch message id.
- [Phase 4] `b4 dig` not run: the commit is not in this checkout, so
  there is no local hash. Lore HTML search returned the site's bot
  challenge.
- [Phase 4]
  `raw.githubusercontent.com/torvalds/linux/master/.../gfx_v12_1.c` has
  all four `MODULE_FIRMWARE` lines and requests `mec_1.bin` for `rev_id
  == 0`.
- [Phase 5] Caller is `gfx_v12_1_early_init` only. IP block is added
  solely for `IP_VERSION(12, 1, 0)` in `amdgpu_discovery.c`.
  `early_init` failure sets `total = false` and
  `amdgpu_device_ip_early_init()` returns `-ENODEV`.
- [Phase 5] B0 is `rev_id & 0xf == 1` in `amdgpu_gmc_noretry_set()`
  (`bfeb7b28e9f8`).
- [Phase 6] `git describe HEAD` is `v7.3.6`. Linux 7.3 tag date is
  2026-10-18. Patch context matches this file.
- [Phase 8] Precedent: `8d4d7c5899475` (Cc: stable, initrd) and
  `24b763d0fb05e` (dracut / boot-time firmware failure) are in this
  tree.
- UNVERIFIED: No bugzilla count for this exact GC 12.1 omission. The
  initrd failure mode is taken from the same driver's documented
  `MODULE_FIRMWARE` fixes, not from a new report on this patch.

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 1fd4db3116051..d7ce1f6a73cd4 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -61,6 +61,8 @@
 #define regCP_HQD_IB_CONTROL_DEFAULT                                              0x00100000
 
 MODULE_FIRMWARE("amdgpu/gc_12_1_0_mec.bin");
+MODULE_FIRMWARE("amdgpu/gc_12_1_0_rlc.bin");
+MODULE_FIRMWARE("amdgpu/gc_12_1_0_mec_1.bin");
 MODULE_FIRMWARE("amdgpu/gc_12_1_0_rlc_1.bin");
 
 #define SH_MEM_ALIGNMENT_MODE_UNALIGNED_GFX12_1_0	0x00000001
-- 
2.53.0

