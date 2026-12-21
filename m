Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873210;
	b=gZeGKgcMbUR/yf5Nx3KWte5cSPOHdwfOC1TAWlJm95L9eXus0/kzg5sTEnXaWw4m/j3O
	 plQ/3i3U6JeqLVcAk0xd+nFGmlJ8zztiDMIDUPSf4/zV7GAfccTR7ZPgM7YShHF1gW/Na
	 n4869VDPsk/KrVhDiTYVwLUeWE7DDbIrenE/6LL13F6p99nfHaLozrKl3k/Af1SceIdsH
	 Iqf6rpMA+qfBYKQJR7uVniKLAokwfEGe9vyT1cMhK4p//ms0j942X+rD2/pZWHhp2IPpi
	 SWod4BJ//pMAT93b9u9ykfXkqhQgOaEJhgTXHgHpoglGnnPgf2i4/z77edcrM+64QwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=ebOQuegyEGegWtf55n8UgDVLNogYp1m95O8BLSK9Q50=;
	b=WGGauVU2Yl6a1kMD27Qjj/52l9st+tY15l1njxF6Hf46WYRJS2KOYNcVMDLFxJtCNZpe
	 zO/qDfL9mp6ZezomS5oy24ADXC5/Q3I3Cr15Hj6EIsFMP/yzx/6ziLd652O2njDsCkjDb
	 LuyTqNABMGrdrTLxBgn0H+CuYKUY1QuTY/d3iJNImMfnFs6ksFPD5Wc88wIo0pfJOXD4h
	 QhvsYaZ3/lQoanv8qZy5Vkj79fogL3AUnAYYRtpI0CJDAX5drImQRfOHwIhI05jfUoVzR
	 wOcaAabEHzm2qfuGhhTqWk5voD0g3YaRZAykn3a+eDgs2YqnWXW0XUOACxpbnwbdOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPUU4yuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E1F606A6B5;
	Mon, 21 Dec 2026 17:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPUU4yuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34A11F000DA;
	Mon, 21 Dec 2026 17:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873210;
	bh=ebOQuegyEGegWtf55n8UgDVLNogYp1m95O8BLSK9Q50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cPUU4yuDVjuByUdliE9gVDn5aCtjEQlj1wRNZ5f4yA49lwYFqXsnCimyxmovF211q
	 DO5Qht/8HlAlqPNLoelgwWLvTqEX4w8nODFC1p7qfDN3rUTRy9XgrkPEp3CbtDGUpa
	 lVSdAcZLVlqWFwLbaYo3KC4ZF8MVvKZnh0xAxaaYgMyKQNU2TFqYo2fx+LIrXhFtox
	 IBZR8x+Pm8i0NefycIIZPFfs32bLemn6JTCJahXnDQ1DuAeE48oCykjKMUah7Y+TXn
	 xD+uE9rsPQGefffp+uE+hiKnztAnE0tQEPKG8X9/wkkBfDzb9ZxeJsVix6RPvUiJgM
	 sFgv4QBpQRwQw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matt Atwood <matthew.s.atwood@intel.com>,
	Violet Monti <violet.monti@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/xe/ptl: Add a new PTL PCI ID
Date: Mon, 21 Dec 2026 11:48:43 -0500
Message-ID: <20261221171316.1184659-8-sashal@kernel.org>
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

From: Matt Atwood <matthew.s.atwood@intel.com>

[ Upstream commit aee2d33da882d2349ae1d69e4f81f0f341e2ded7 ]

A new PCI ID for PTL.

Bspec: 72574

Signed-off-by: Matt Atwood <matthew.s.atwood@intel.com>
Signed-off-by: Violet Monti <violet.monti@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20260922165607.129560-2-violet.monti@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should go into 7.3.y. It adds one device ID, 0xB0A1, to a Panther
Lake (PTL) driver that is already fully supported in this tree. Without
it, machines with that GPU variant have no xe graphics and no i915
display on 7.3.y.

## Phase 1: Commit message
- **1.1** Subsystem `drm/xe/ptl`. Verb "Add". Claimed intent: add one
  new PTL PCI ID.
- **1.2** Tags:
  - SoB: Matt Atwood, Violet Monti, Rodrigo Vivi.
  - Reviewed-by: Rodrigo Vivi, who is the xe maintainer who merged it.
  - Link:
    patch.msgid.link/20260922165607.129560-2-violet.monti@intel.com
  - Bspec: 72574
  - There are no Reported-by, Fixes, or Cc: stable tags, and none were
    expected.
- **1.3** The body says only "A new PCI ID for PTL". Without the ID, a
  PTL part with device 0xB0A1 does not bind to the driver.
- **1.4** This is not a hidden bug fix. It falls under the device-ID
  exception.

## Phase 2: Diff
- **2.1** One file, `include/drm/intel/pciids.h`, +1/-0, inside the
  `INTEL_PTL_IDS()` macro.
- **2.2** Before the patch, 0xB0A1 is in no ID table. After it, the
  macro expands 0xB0A1 into every table that uses `INTEL_PTL_IDS`:
  - `xe_pci.c:533` (`ptl_desc`)
  - `intel_display_device.c:1514` (i915/xe display, `ptl_desc`)
  - `vfio/pci/xe/main.c:580`
- **2.3** Category: hardware enablement (h), a device ID addition.
- **2.4** The change is obviously correct and minimal. It can only
  change behaviour on a system that has a 0x8086:0xB0A1 device.

## Phase 3: Git history
- **3.1** Blame shows the PTL list came from 7e6c0cb33f7c2a (2024-10),
  16016ade13f691 (2025-01) and 32620e176443bf (2025-09, the WCL split).
  The list matches upstream exactly.
- **3.2** There is no Fixes: tag, so there was nothing to follow.
- **3.3** The patch is standalone and not part of a series. b4 shows
  only one posting, Matt's v1 from 2026-09-18. Violet resent the same
  patch on 2026-09-22 to re-run CI.
- **3.4** Matt Atwood is a regular xe/PTL contributor and wrote the
  earlier PTL ID table update, 16016ade13f69.
- **3.5** There are no prerequisites. `ptl_desc` and all three tables
  that use the macro already exist in this tree.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found a single revision. The applied version
  (msgid ...-2-violet.monti) has the same diff as Matt's 2026-09-18
  posting.
  - Rodrigo first objected to the resend, not to the content. He then
    gave his Reviewed-by and pushed it.
  - He later fixed the authorship back to Matt and force-pushed.
  - Nobody raised a technical concern, and there was no NAK.
- **4.2** Rodrigo Vivi (xe maintainer) reviewed and merged it.
- **4.3** There is no bug report. This is hardware enablement.
- **4.4** The patch is standalone.
- **4.5** The thread has no stable discussion.
- CI notes: the "CI.FULL failure" on the resend was unrelated to the ID.
  Violet said the earlier KUnit failure was also unrelated.

## Phase 5: Code semantics
- **5.1** No functions change, only a macro list.
- **5.2** The macro is used by the xe PCI driver probe table, the
  display device-ID table and the xe-vfio-pci table.
- **5.3/5.4** It is reached through PCI enumeration (`xe_pci_probe`) on
  a system that has the device.
- **5.5** Other single-ID additions in this header follow the same
  pattern, for example ccfb15b8158c1 "drm/xe/bmg: Add one additional PCI
  ID".

## Phase 6: The local tree
- **6.1** The tree is v7.3.6.
  - `ptl_desc` is at `drivers/gpu/drm/xe/xe_pci.c:439`. It has no
    `.require_force_probe`, so PTL is officially supported here and
    needs no `force_probe`.
  - 0xB0A1 appears nowhere in the tree.
- **6.2** `git apply --check` of aee2d33da882d against this tree applies
  cleanly. The context lines are identical.
- **6.3** No equivalent change is already present.

## Phase 7: Subsystem
- **7.1** DRM xe/i915 Intel GPU driver. Criticality is IMPORTANT: PTL is
  a current mainstream laptop platform.
- **7.2** The subsystem is very active, and the PTL ID table has changed
  several times.

## Phase 8: Impact and risk
- **8.1** Only systems with the 0xB0A1 PTL variant are affected.
- **8.2** The effect shows at every boot on that hardware.
- **8.3** Without the ID, xe does not bind, so there is no GPU
  acceleration or display through xe. Severity is MEDIUM-HIGH: the
  hardware is unusable.
- **8.4** Benefit is high for owners of that hardware. Risk is close to
  zero: one line in a match table for an already-supported platform.

## Phase 9: Synthesis
- **For:**
  - It is a pure device-ID addition to a driver and platform that are
    already supported, not under `force_probe`.
  - The maintainer reviewed it.
  - It applies cleanly here.
  - It is one line.
- **Against:** none found.
- **Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS |
| 2. Real user impact (hardware enablement) | PASS |
| 3. Important (device-ID exception) | PASS |
| 4. Small: 1 line | PASS |
| 5. No new feature or API | PASS |
| 6. Applies to this tree | PASS |

- **Exception category:** device ID added to an existing driver.

## Verification
- [Phase 1] Read the tags in upstream commit aee2d33da882d (in
  origin/master and linux-next): Reviewed-by and SoB from Rodrigo Vivi,
  Link to the violet.monti msgid, no Reported-by.
- [Phase 2] The diff is +1 line in `INTEL_PTL_IDS`. `grep INTEL_PTL_IDS`
  found 3 users: xe_pci.c:533, intel_display_device.c:1514,
  vfio/pci/xe/main.c:580.
- [Phase 3] `git blame` on lines 880-883 shows the PTL list from
  7e6c0cb33f7c2a, 16016ade13f691 and 32620e176443bf. `git describe
  --contains` gives drm-next-2026-10-21.
- [Phase 4] `b4 dig -a`: one revision, v1 from 2026-09-18. I fetched the
  thread with lei (9 messages) and read every human reply: Rodrigo's
  Reviewed-by, his push, and the authorship correction. There was no NAK
  and no stable discussion.
- [Phase 6] `git describe HEAD` gives v7.3.6. `ptl_desc` has no
  `require_force_probe`. `grep 0xB0A1` finds nothing in include/,
  drivers/gpu or drivers/vfio. `git apply --check` succeeds.
- UNVERIFIED: which SKU 0xB0A1 is and how many shipping systems use it.
  Bspec 72574 is Intel-internal. This does not change the decision,
  because device-ID additions qualify under the exception regardless.

**YES**

 include/drm/intel/pciids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/drm/intel/pciids.h b/include/drm/intel/pciids.h
index dff389b56eb3b..32c88a690ad82 100644
--- a/include/drm/intel/pciids.h
+++ b/include/drm/intel/pciids.h
@@ -880,6 +880,7 @@
 	MACRO__(0xB08F, ## __VA_ARGS__), \
 	MACRO__(0xB090, ## __VA_ARGS__), \
 	MACRO__(0xB0A0, ## __VA_ARGS__), \
+	MACRO__(0xB0A1, ## __VA_ARGS__), \
 	MACRO__(0xB0B0, ## __VA_ARGS__)
 
 /* WCL */
-- 
2.53.0

