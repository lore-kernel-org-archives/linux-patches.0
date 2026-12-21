Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875269;
	b=VEKL8K9/xvxo69v4g4YV8czs6RvY4+3QxT5ZJSkKNIRBrsov05/9Vf4qyzC8hbMQ2uRk
	 kmxQULjunyofyQAaILMCVPaeGKh9B8GsxwI9CzX6EIS07deqcRK41Yl+wtwuAaioejBDg
	 LsLeTOHEvrk//wwnWy/HGw8qnIRla4AEwOD9FKRMQh30pmyKiDvhZT1s3DmwkfKsJWnEr
	 tbDRJ6x0MwX7iVQhFv1MiJI1msksFJjAHxtnXzRaH6jhkqLN9YDeinlAdnDSHMMA1JmLN
	 2LhyuGtVsr9RHudDRHfFhUr+ky2F3wOLoxrWorxae3vejG/yrjuPN+TkxpYqrZfZohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=KBEUcop30jTR0mEQ7XdFX9YDf8fxWP4fwQrC4O/EQwQ=;
	b=hzszsjhM1UaAuY1OrvDD0rWv2rlmqfBZsGlwdyTBWis7qA4Ku+COBwDQ9UEebZhWvuOg
	 qok1kMsFgbAc5b3iqAo4KdqoJFuF3TuMo714OARN89Z/1xB2/AFeJ+WTE1bn8/0yLjQ9M
	 9V/D3ud6BvqJOwJ0TM1QWImGid2apU67xBP2Y0A2dNIBvhgCX7nTTeXGWxEzZSSodBm/X
	 Q/lCW4jqkd7sPTbBKnvP1vbZSd8WtsIC7s9w28w+iDVhtHhmV0Ss7hP2Sgsz7smzVQkwc
	 LIuEXeA4tV1NN0QozekPoK6HuUwHuLqlp4pxzooc8Wka2SPsUVHRJPUu7F/qRIZOEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oa5ieVyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC9D608CACF;
	Mon, 21 Dec 2026 17:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oa5ieVyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CD501F008B5;
	Mon, 21 Dec 2026 17:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875269;
	bh=KBEUcop30jTR0mEQ7XdFX9YDf8fxWP4fwQrC4O/EQwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oa5ieVycBIOG/BVNli74140zLV55oxiwDQNjhn54wtwQiqzo6r33Qc69+/m2W0j1a
	 bRWL5h/iJuz6R2iUNPbKqqZIE81YU5n3Fgdj+csgJnw9Oi+SfLIIIduRNmP49+mYBr
	 JL3wmQEM/FAYopk8rRZmsZZ1LLqEOTJ7R5iL9GUTWJAdwab+lOXZ8KbHYVCpEiie8A
	 usLpbtv9lKzGnXQo0HKMWm14PCnMHT0D+hN1pG2fhHe8EPS8xWlegKFBJKe27zbgrs
	 Iddxd17+4F95bLX8ln8rPr/3FCTXESU3lPQ/RPxZuE1S4LpamMQomzXbrbWCCe3Uqp
	 KP2u8FWPjeB0Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Scardovi <scardracs@disroot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for G713QR
Date: Mon, 21 Dec 2026 12:07:24 -0500
Message-ID: <20261221171316.1184659-1129-sashal@kernel.org>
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

From: Marco Scardovi <scardracs@disroot.org>

[ Upstream commit 1d1efe639126366408c36adb72e063559bda9daa ]

Add a power limits quirk entry for the ASUS G713QR laptop. The limits
are extracted from the device's ThrottleGear XML configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20261021070948.19916-2-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: platform/x86: asus-armoury: add power limits quirk for
G713QR (upstream 1d1efe6391263), checked against the local v7.3.6 tree

**Phase 1: Commit message**
- Record 1.1: subsystem `platform/x86: asus-armoury`. Verb "add". It
  adds a power-limits DMI quirk entry for the ASUS G713QR (ROG Strix
  G17).
- Record 1.2: tags are author SoB (Marco Scardovi), `Link:` to the v4
  7-patch series, and Reviewed-by plus SoB from Ilpo Järvinen (pdx86
  maintainer). No Reported-by, Tested-by, Fixes: or Cc: stable.
- Record 1.3: the limits come from the vendor's ThrottleGear XML. No
  crash or trace is described. The cover letter says the models were
  requested by users in asusctl issue #124.
- Record 1.4: this is not a hidden fix. It is per-model hardware data,
  the same kind of thing as a device-ID or quirk-table addition.

**Phase 2: Diff**
- Record 2.1: `asus-armoury.h`, +13/-0, a single new entry in the
  `power_limits[]` `dmi_system_id` table. No code changes.
- Record 2.2: without the entry, `init_rog_tunables()` finds no match,
  prints "No matching power limits found for this system" and leaves
  `rog_tunables[]` NULL. `asus_fw_attr_add()` still creates the PPT
  groups when the WMI devstate exists, because `should_create` defaults
  to true. Every `current_value` show/store and every
  `min_value`/`max_value`/`default_value` read then returns -ENODEV.
  With the entry, `ppt_pl1_spl` and `ppt_pl2_sppt` work on AC power,
  clamped to 15–80 W. On battery the attributes still return -ENODEV
  because there is no `dc_data`. The other power tunables are hidden,
  which matters little because they returned -ENODEV anyway.
- Record 2.3: category is hardware quirk/data (DMI match table, class
  h).
- Record 2.4: pure static data. `init_rog_tunables()` only caches values
  and does not write to firmware (no `set_devstate` in the init path).
  The entry can only affect boards whose DMI board name contains
  "G713QR". Regression risk is close to zero.

**Phase 3: Git history**
- Record 3.1: the table and driver come from f99eb098090e4 ("move
  existing tunings to asus-armoury module"), first in v6.19 (`platform-
  drivers-x86-v6.19-1`), so they exist in this tree.
- Record 3.2: there is no Fixes: tag to follow.
- Record 3.3: the commit is patch 1/7 of a series. Each patch adds one
  independent model entry (FA608PM, FA608UH, FA608UP, GA402NV, G533QS,
  GU605CM). None depends on another, and there are no later fixups to
  the G713QR entry on origin/master (v7.4-rc5) or linux-next.
- Record 3.4: the author is a community contributor working through
  batches of user requests. The patch went through the subsystem
  maintainer.
- Record 3.5: no code prerequisites. The only conflict is context: the
  trailing GA401IHR entry (f03ec815842c4) is not in 7.3.y.

**Phase 4: Mailing list**
- Record 4.1: `b4 dig` lists v1 (2026-09-19), v3 and v4 (2026-10-21).
  The applied version is the latest. The v3→v4 change was only an
  indentation fix in other patches plus adding GU605CM.
- Record 4.2: Ilpo reviewed and applied it to review-ilpo-next (v7.4
  merge window, `platform-drivers-x86-v7.4-1`). His reply contains only
  the standard routing note. There are no objections or NAKs.
- Record 4.3: the user request is asusctl issue #124, per the cover
  letter. I did not fetch the issue.
- Record 4.4: the other six patches are independent per-model entries.
- Record 4.5: there is no stable discussion in the thread. Also, no
  asus-armoury power-limit entry has gone into 6.19.y, 7.0.y, 7.1.y,
  7.2.y or 7.3.y so far; `git log v<X>..stable-push/linux-<X>.y -- asus-
  armoury.h` is empty for all of them.

**Phase 5: Code semantics**
- Records 5.1–5.4: data only. It is used by `init_rog_tunables()` via
  `dmi_first_match()` at module init, and by the sysfs tunable handlers
  through `get_current_tunables()`. Users reach it through
  `/sys/class/firmware-attributes/asus-armoury/attributes/ppt_*`, which
  tools such as asusctl use.
- Record 5.5: no existing board-name string in the 7.3.6 table is a
  substring of "G713QR", so G713QR has no entry today and the new entry
  cannot shadow or be shadowed by another one.

**Phase 6: Local tree**
- Record 6.1: v7.3.6. The driver, the table, `struct power_data` and
  `struct power_limits` all exist with the same fields.
- Record 6.2: `git apply --check` fails. `patch --dry-run` applies with
  fuzz 1 but puts the entry between GA402R and GA402X. That works but is
  out of order. The correct spot is after FX608JPR and before GA401Q.
  This is a trivial context backport.
- Record 6.3: no G713QR entry is present.

**Phase 7: Subsystem**
- Record 7.1: x86 platform driver for ASUS ROG laptops. PERIPHERAL,
  limited to specific hardware.
- Record 7.2: the subsystem is very active; most changes are model-table
  additions.

**Phase 8: Impact and risk**
- Record 8.1: affects only G713QR owners.
- Record 8.2: hit on every boot of that laptop, whenever userspace uses
  the armoury firmware-attributes interface.
- Record 8.3: without the entry, PPT tuning through asus-armoury fails
  with -ENODEV. The deprecated asus-wmi sysfs attributes
  (`ASUS_WMI_DEPRECATED_ATTRS`, default y) still work, without limits.
  Severity is LOW-MEDIUM functional: no crash and no corruption.
- Record 8.4: benefit is low-moderate (hardware enablement on one model,
  requested by users). Risk is very low (13 lines of data, single-board
  DMI match).

**Phase 9: Synthesis**
- For backporting:
  - It is a per-model DMI quirk entry in an existing driver, the same
    category as device-ID and quirk-table additions.
  - It is 13 lines of static data, reviewed by the maintainer and
    requested by users.
  - It cannot affect other machines.
  - It makes a stable-tree interface that currently fails with -ENODEV
    work on this laptop.
- Against backporting:
  - It doesn't fix a crash or corruption, and a legacy interface still
    works.
  - Similar armoury table entries have not historically gone into
    stable.
  - It needs a trivial context adjustment.
- Unresolved: I did not read asusctl issue #124 itself.

Stable rules checklist:

| Rule | Result |
|---|---|
| Obviously correct | PASS: data only; values from vendor XML;
maintainer-reviewed |
| Fixes a real issue | PASS (weak): PPT tunables return -ENODEV on this
model |
| Important | FAIL-ish: functional enablement, not a crash; covered by
the device-ID/quirk exception |
| Small and contained | PASS: +13 lines, one table |
| No new API | PASS: the interface already exists; only per-model data
is added |
| Applies to this tree | PASS with trivial context adjustment |

Exception category: hardware quirk / device-data table entry for an
existing driver.

**Recommendation:** backport, placing the entry after FX608JPR and
before GA401Q.

### Verification
- [Phase 1] `git show 1d1efe6391263`: tags and +13 lines in a single
  file match the candidate. `git describe --contains` gives `platform-
  drivers-x86-v7.4-1~9`.
- [Phase 2] Read `init_rog_tunables()`, `asus_fw_attr_add()`,
  `has_valid_limit()`, the `__ROG_TUNABLE_*` macros and
  `get_current_tunables()`. The no-match path leaves the tunables NULL,
  giving -ENODEV. No `set_devstate` call appears in the init path.
- [Phase 3] The driver was added by f99eb098090e4 (v6.19 merge). There
  are no G713QR follow-ups in origin/master (v7.4-rc5) or linux-
  next/master.
- [Phase 3] `v7.3..HEAD` has only 100c0e14fdbb2 touching the armoury
  files. GA401IHR, G614FM and GX651AR are not in 7.3.y.
- [Phase 4] `b4 dig -a`: v1, v3 and v4 found; v4 was applied. The mbox
  shows the cover letter citing asusctl #124 and Ilpo's apply note, with
  no objections.
- [Phase 4] The stable-push 6.19.y–7.2.y branches carry no asus-
  armoury.h changes; ~/stable-queue has only two armoury patches
  (7.0.11, 7.3.6), both fixes.
- [Phase 5] Scripted check: no 7.3.6 DMI board-name string is a
  substring of "G713QR".
- [Phase 6] HEAD is v7.3.6. `git apply --check` fails. `patch --dry-run`
  succeeds with fuzz 1 at the wrong (but harmless) table position.
- [Phase 8] `ASUS_WMI_DEPRECATED_ATTRS` is default y and the legacy
  `ppt_pl1_spl_store` exists in asus-wmi.c.
- UNVERIFIED: the contents of asusctl issue #124 and how many users are
  affected.

**YES**

 drivers/platform/x86/asus-armoury.h | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 9e96c651420a5..16718eb5af6d4 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -1120,6 +1120,19 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "G713QR"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_max = 80,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_max = 80,
+				.ppt_pl2_sppt_min = 15,
+			},
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "GA401IHR"),
-- 
2.53.0

