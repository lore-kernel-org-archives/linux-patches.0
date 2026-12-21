Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873963;
	b=VA7J+O2slDxPg9CQ1WYV4SE6egGnnSWjtOeof7k8XXd8i5p0jQGC4rY8PWniTAK7ECiC
	 qcmpIkf3nFwGclCYB5l7mDQ+9fZzn8yr2onHKkkhR047u/G5DfRI7/Wep9+y8JssZseEX
	 spYJBbGx2VPLoKC5b9OweEMcZW5fdBmEXpM0lQRJKPnXJMWTe6j39duJs06sE/vSe3Isl
	 d9oqKUEA+S4o5l8lAyGdjd1aGnsHEJy7Rk8qH7xlaLPMGoJmidizJL1AVTEuGc6fqL9EF
	 mZB5eYbmwVJqVvg9ZDmJX4s5DFfiB/6LHKquMwl+MjmSaJ/0clNX8lV5x0DEyGdHKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZoIHaBCillh8TX2ork/BGSbpfCZRCMMCyRCd387iAi8=;
	b=kK28ems1s2im4oLOSSMjeYL+bkAp+2Tz76plH0pjNXh8kvmm5QZh6144qBXrmXJP8pM/
	 yBdpzdsQsL67+o2OU3Ux1oWubtYrMVhSIVy92FZXXqwsCmyXZUhVf2owHGOvKLrk3p6Hs
	 u3yStifBXUWXEiKBwT9vCe/jz4tUW1A84WJ/SbBr4AQGylR1NO2K3dG0FmxCAQ1CQyki/
	 jEzZWg7GPLzSQG56JniQ15DXERuYbPX1fRlVA9NSPtEgh+Ii0Rd5m5V3swhGVikbHmdC2
	 0JWymPjgHushudcN+2QVF8NIvcFGPAQ3J1ES22mAanHe2ZG9PzAR7zfH7Ncoy95hiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDtoD3k9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1540B608BA48;
	Mon, 21 Dec 2026 17:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDtoD3k9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5381F008B3;
	Mon, 21 Dec 2026 17:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873962;
	bh=ZoIHaBCillh8TX2ork/BGSbpfCZRCMMCyRCd387iAi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MDtoD3k9qtm1pv39tQmOLuquy7Bv2YA00UZXOy55VrLbOlvgTOpZt682PR761h42f
	 h+ZY+TXXzcpJJkWqAR1ydHPx5lT5ThpbTMHpDGPsSh0uDADak7U18R6z1f2tY0/HEu
	 TlDA1w1UTU8FmH6Io1hSXl7e5xMJR78uVP/OZ/MM3bto0/JbDFnxCQFWOyyVGiZdVF
	 dE7iCu0ThlVm+nyYpcKLLgJjZd9GQGow8SBarpas6MlscaPDlL7oKi3+SYHHANyysM
	 VjfBvPZT5w+nw4sIxCZlzoEYgCsKNgzetKy3kG8gVz6SPgIFMBGRIJrfljpe/qWyop
	 Ks7zutfs+UFNg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fbdev: sstfb: use managed PCI device enable
Date: Mon, 21 Dec 2026 11:55:24 -0500
Message-ID: <20261221171316.1184659-409-sashal@kernel.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit 92198ec63465f44fee641a70f32a57b73267e15c ]

sstfb_probe() enables the PCI device with pci_enable_device(), but
failure paths after that point return without disabling it. The successful
probe path has the same imbalance because sstfb_remove() releases the
framebuffer, mappings and memory regions, but never calls
pci_disable_device().

Use pcim_enable_device() so the PCI core disables the device automatically
after probe failure or driver removal. The driver still releases its
framebuffer, mappings and memory regions explicitly.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# fbdev: sstfb: use managed PCI device enable (mainline 92198ec63465f,
in v7.4-rc1), evaluated for the local v7.3.6 tree

My recommendation is a low-confidence YES. The patch is a two-line,
nearly risk-free fix for an imbalance that has been in the driver since
2.6.12. The bug does little visible harm. What tips it to YES is that
the same authors' identical fix for tdfxfb is already in 6.6, 6.12 and
6.18 stable.

## Phase 1: Commit message

**Step 1.1.** Subsystem `fbdev: sstfb:` (3Dfx Voodoo1/Voodoo2). The verb
is "use", which hides a fix.
Record: [fbdev/sstfb] [use] [balance pci_enable_device() on probe
failure and on remove]

**Step 1.2.** Tags in the commit:
- Co-developed-by and Signed-off-by: Ijae Kim
- Signed-off-by: Myeonghun Pak (the author)
- Signed-off-by: Helge Deller (fbdev maintainer)

There is no Reported-by, Tested-by, Reviewed-by or Link. The patch as
posted to the list carried `Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")`.
Helge dropped it when applying.

I checked whether that removal means "not for stable". It doesn't seem
to. In the same batch (same commit date) he applied the authors' nvidia
fix 8710af6a35201, whose submission had `Fixes: 1da177e4c3f4` plus `Cc:
stable`. He dropped the Fixes line there too and kept the Cc: stable. So
he removes Fixes tags that point at the initial git import. The sstfb
posting never had a Cc: stable to keep.
Record: no bug reporter and no testing tags. The finding came from
static analysis. The maintainer applied it.

**Step 1.3.** The message says `sstfb_probe()` enables the device, but
neither the failure paths nor `sstfb_remove()` ever call
`pci_disable_device()`. It gives no symptom and no reproducer.
Record: the PCI enable count is left unbalanced on probe failure and on
driver unbind.

**Step 1.4.** Record: this is a resource-imbalance fix (missing
disable), the same class as a missing put.

## Phase 2: Diff analysis

**Step 2.1.** One file, +2/-1, only in `sstfb_probe()`. Single-file
surgical change.

**Step 2.2.** Before: `pci_enable_device()`, and the device is never
disabled. After: `pcim_enable_device()`, which in this tree
(`drivers/pci/devres.c:370`) registers a devres action,
`pcim_disable_device()`. That action calls `pci_disable_device()` unless
the device is pinned. It runs after a failed probe returns, and after
`remove()` on unbind.

**Step 2.3.** Record: missing cleanup in the error path and the remove
path. The device stays enabled and `enable_cnt` keeps growing across
bind/unbind cycles and failed probes.

**Step 2.4.** The fix is obviously correct.
- sstfb uses `request_mem_region()`, not `pci_request_region*()`, so the
  managed-region behaviour doesn't come into play.
- It sets no MSI or INTx, so the `is_managed` checks in `msi.c` are
  irrelevant.
- The release runs after `sstfb_remove()` has already unmapped and
  released everything.
- `do_pci_disable_device()` only clears bus mastering, which sstfb never
  sets.

Record: regression risk is negligible.

## Phase 3: Git history

**Step 3.1.** Blame puts the `pci_enable_device()` line at
^1da177e4c3f41 (2.6.12-rc2). Record: the imbalance has been there since
the start of git history.

**Step 3.2.** There is no Fixes tag in the commit. The posted one
pointed at 1da177e4, which is in every tree.

**Step 3.3.** This tree's sstfb history tops out at 74c09634a52da
(MODULE_DEVICE_TABLE). Mainline after it has 92198ec63465f, then "fix
typos in comments" and "Error out if pixclock equals zero". None of them
is a prerequisite. Record: standalone.

**Step 3.4.** The authors produced a large batch of static-analysis
teardown fixes across many subsystems. In fbdev these include:
- 95a627143a696 "tdfxfb: fix PCI enable cleanup with
  pcim_enable_device()": the identical pattern. It is in v7.3 and in
  stable 6.18, 6.12 and 6.6.
- nvidia and kyro write-combining fixes, both tagged Cc: stable.

Record: the authors aren't regular fbdev contributors. The maintainer
applied all of these.

**Step 3.5.** `pcim_enable_device()` exists here. Record: no
dependencies. `git apply --check` succeeds on 7.3.6.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` found a single revision: v1 at
https://patch.msgid.link/20260911000835.88909-1-mhun512@gmail.com.
- The sashiko-bot review raised three issues, all pre-existing and none
  against this change: unregistering after unmap, missing
  `sst_shutdown()` on error, and an unbounded wait loop.
- Helge replied "applied. Thanks!"
- No NAKs.

**Step 4.2.** The patch went to Helge, linux-fbdev, dri-devel and LKML.
The maintainer applied it.

**Step 4.3.** Not applicable: there is no bug report.

**Step 4.4.** Record: it belongs to the authors' wider batch of
standalone patches (no series dependency). The tdfxfb sibling is the
closest analogue.

**Step 4.5.** I didn't find any stable discussion of this sstfb patch.
The tdfxfb sibling went to 6.6, 6.12 and 6.18 through its Fixes tag.

## Phase 5: Code semantics

**Steps 5.1–5.3.** Only `sstfb_probe()` changes. The PCI core calls it
on driver registration (module load or builtin init through
`pci_register_driver`) and on sysfs bind. The devres release runs from
the driver core's probe-failure and unbind handling.

**Step 5.4.** Root triggers it with module load/unload or bind/unbind. A
failed probe (for example `sst_init()` failing, which returns -ENXIO)
also triggers it. Record: unprivileged users cannot reach it.

**Step 5.5.** The same imbalance existed in tdfxfb, and the same authors
fixed it the same way.

## Phase 6: Local tree

**Step 6.1.** The tree is v7.3.6. `sstfb.c` here has the plain
`pci_enable_device()` and no disable anywhere; grep finds no
`pci_disable_device` or `pcim_*` in the file. Record: the bug is
present.

**Step 6.2.** Record: applies cleanly (`git apply --check` passes).

**Step 6.3.** Record: no other fix for this is in the tree.

## Phase 7: Subsystem

**Step 7.1.** Legacy fbdev driver for 1990s Voodoo1/2 PCI cards. Record:
PERIPHERAL.

**Step 7.2.** Record: low churn. It is in maintenance mode, with a
recent burst of static-analysis fixes.

## Phase 8: Impact and risk

**Step 8.1.** Record: only sstfb users with Voodoo1/2 hardware are
affected.

**Step 8.2.** The trigger is unbind/rmmod or a failed probe. Record:
needs root or failing hardware.

**Step 8.3.** The device is left enabled and `enable_cnt` is wrong.
There is no crash, corruption or leak of memory. Record: LOW.

**Step 8.4.** Benefit is low and risk is very low (two lines, well-
established API, identical conversion already shipping in three stable
series). Record: a small net positive.

## Phase 9: Synthesis

**Step 9.1.**

For backporting:
- It is a genuine resource-imbalance fix.
- It is tiny, obviously correct, maintainer-applied, and applies
  cleanly.
- The identical tdfxfb fix is in 6.6, 6.12 and 6.18 stable, and in this
  tree through v7.3.
- The maintainer's dropping of the Fixes tag is explained by his habit
  of removing Fixes tags that point at 2.6.12-rc2.

Against:
- There is no user-visible failure mode.
- The hardware is obscure and old.
- Nobody reported it, and nobody tested it on hardware.

**Step 9.2.** Stable rules checklist:

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS (tested only by review) |
| 2. Real bug | PASS (enable count imbalance) |
| 3. Important | FAIL-ish (LOW severity) |
| 4. Small | PASS (+2/-1) |
| 5. No new features | PASS |
| 6. Applies | PASS |

**Step 9.3.** Record: no exception category applies.

**Step 9.4.** This is borderline. Severity is low, but the change
carries essentially no regression risk. Stable has historically taken
missing `pci_disable_device()` fixes. Taking this one also keeps sstfb
consistent with the same authors' tdfxfb fix, which three stable series
already carry.

## Verification
- [Phase 1] Read the commit message: no Reported-by, Tested-by or Link.
- [Phase 1] The lore mbox shows the posted patch carried `Fixes:
  1da177e4c3f4` and Helge removed it on apply.
- [Phase 1] The nvidia sibling 8710af6a35201 was posted with Fixes plus
  Cc: stable. Helge kept the Cc: stable and dropped the Fixes, so his
  edit to sstfb is not a stable veto.
- [Phase 2] Read `pcim_enable_device()` and `pcim_disable_device()` in
  `drivers/pci/devres.c`: devres action, then `pci_disable_device()`
  unless pinned.
- [Phase 2] `is_managed` only matters for MSI. sstfb uses no MSI and no
  `pci_request_region`.
- [Phase 3] `git blame`: the enable line is ^1da177e4c3f41.
- [Phase 3] `git log origin/master`: 92198ec63465f is in v7.4-rc1, and
  nothing in between is a prerequisite.
- [Phase 3] tdfxfb sibling 95a627143a696 is in v7.3. Its backports are
  in stable/linux-6.18.y (656e580c19ca1), stable/linux-6.12.y
  (8becd03d78e7c) and stable/linux-6.6.y (f3222a7a5e65c).
- [Phase 4] `b4 dig -a`: a single v1. In the thread, sashiko raised only
  pre-existing issues, and Helge replied "applied".
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of 92198ec63465f
  is clean. The file has no `pci_disable_device`.
- [Phase 8] Severity is assessed from the code. There is no crash path.
- UNVERIFIED: no hardware test was available, and I could not tell why
  the authors left Cc: stable off this one patch.

**YES**

 drivers/video/fbdev/sstfb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/sstfb.c b/drivers/video/fbdev/sstfb.c
index fb5aa71c6fc02..0cf3dc815131a 100644
--- a/drivers/video/fbdev/sstfb.c
+++ b/drivers/video/fbdev/sstfb.c
@@ -1335,7 +1335,8 @@ static int sstfb_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return err;
 
 	/* Enable device in PCI config. */
-	if ((err=pci_enable_device(pdev))) {
+	err = pcim_enable_device(pdev);
+	if (err) {
 		printk(KERN_ERR "cannot enable device\n");
 		return err;
 	}
-- 
2.53.0

