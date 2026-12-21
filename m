Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873627;
	b=eZqwFxhLQvdnanTAByHOj4nvyDKsMmA7AoXrbSpHHmfPDDrrm3KoUJQIQW61PCVEyNid
	 9KAhDIDp/mZ9qG3Rx+Cll/GSq12mTZZPr6INH/KVDkBlmRWQ6oVv55QytewSPGrhA+VJk
	 69obZh2qbEeRepdQVqJVmxCPgXdsZkyyTTOVod0y7OLSxilziUv9QabDDXmE6Bwj/lHWj
	 0G+0dpPAWwhGL7tT1HfYgPUSLQk4M3HvfVppwMtcZIC3QzKYXR/d4e4UafDaQzD5RCJh2
	 BQCEXFtBifMEbf3xHoYL3kpCf/Hms48D7u0MhvUtmEYMm+8CTx7yQ4AZV9RNOeGYkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=YpQTpQoH7Jd3uU+QJn6FUkWYL1yOK6xDVGZDDChHWos=;
	b=wKyu7zAO5XPmEMooSJM0OcPdlp68OyNt9amJe6KeU/3ktsN6VJ4QP3BhxhaKKiNxUDrj
	 2w5ZgHI2ImurSXr4u2L8mVFS5wR/5C+D3+WrNS+KtqfRyZzUGqM22hkPWJtJ09xA+s4nA
	 u2j3hIVcuPoDslX82parcnLmFPgPL/3y46NkqfVxVJ379FB7/8Vw55S2RNW/rCB7YoFKB
	 hJ3VMh4WevYGr08oeYIS/lc110C7pdI0evsMYs6PuPhgtvntAXCpPxuMTuz+FaeHuqdYQ
	 ApZ5NUXRNmwc6wQRYo/8DAQ3Hx3VMxgwfgUaz1qLApUZHeC+2SrG6ZblmhbcXNw5Yfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmJ6AOX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C0D607A8C7;
	Mon, 21 Dec 2026 17:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmJ6AOX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9501F000D9;
	Mon, 21 Dec 2026 17:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873627;
	bh=YpQTpQoH7Jd3uU+QJn6FUkWYL1yOK6xDVGZDDChHWos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dmJ6AOX9TlhA4Sz5z9fSDC6YS4FToJx809H672rQ4DbG9WrPgWGQmX8ZmfjqLE1qo
	 LgDxN8Ub5M2+DpLG7exs2cty+HJ0KWUJfNUQVrCJFbjZ2Ejt/9/ryatn3CNfZMCCfP
	 /+M4TbDOVAOngVJCmgTTwpaveDZYATDIQr1Oyda0G/bHQNI92cs3wgyqX5rKWUs/ta
	 8mRUJxGNgUzvwv5eCrvTHfus75Mf8a+aDezWCdsE1l12lDzReFLL2DDSAJVBMxxZBl
	 STAsrUHVDBM3edtPdqLLFUAxfHyT0Qc/Obczox43sYYEUS1l6iVrqijpQY5qTewyAS
	 TJZjxWIZTElGQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: Add XBOX ROG Ally X 20 Tunables
Date: Mon, 21 Dec 2026 11:52:28 -0500
Message-ID: <20261221171316.1184659-233-sashal@kernel.org>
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

From: "Derek J. Clark" <derekjohn.clark@gmail.com>

[ Upstream commit 148794d9f0d29e25283978302c41533b81b20b8c ]

Adds Tunable table for XBOX ROG Ally X 20.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
Link: https://patch.msgid.link/20261018160603.65449-1-derekjohn.clark@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 148794d9f0d29 ("platform/x86: asus-armoury: Add XBOX ROG Ally X
20 Tunables") go to the local v7.3.6 tree?

**Short answer:** yes. It's a data-only DMI quirk entry for one device,
the driver and code it relies on are already in v7.3.6, and it applies
cleanly. One thing cuts the other way: no earlier asus-armoury power-
limit entry has ever gone to stable.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `platform/x86: asus-armoury`. Verb
  "Add". Adds the power-limit tunable table for the XBOX ROG Ally X 20
  handheld.
- **1.2 Tags.** Record:
  - Author SoB: Derek J. Clark.
  - `Link:` to the patch.msgid.link posting.
  - `Reviewed-by` and SoB from Ilpo Järvinen, the pdx86 maintainer.
  - No `Fixes:`, `Reported-by`, `Tested-by` or `Cc: stable`.
- **1.3 Body.** Record: a single line, "Adds Tunable table for XBOX ROG
  Ally X 20." It names no symptom, trace or affected version.
- **1.4 Hidden fix?** Record: not a hidden bug fix. It is a per-device
  DMI table entry, the same kind of entry upstream titles "Add power
  limits quirk for …".

## Phase 2: Diff

- **2.1 Inventory.** Record: one file, `drivers/platform/x86/asus-
  armoury.h`, +26/-0. It adds one entry before the `{}` terminator of
  `power_limits[]`. Data only, no code.
- **2.2 Flow.** Record: on a system whose `DMI_BOARD_NAME` contains
  "RC74XA":
  - **Before:** `init_rog_tunables()` finds no match, prints "No
    matching power limits found for this system" and returns 0, leaving
    `rog_tunables[AC/DC]` NULL.
    - `asus_fw_attr_add()` still creates the `ppt_*` attribute groups,
      because `ac_rog_tunables` is NULL and `should_create` stays true.
    - Every show/store handler (`__ROG_TUNABLE_RW`,
      `__ROG_TUNABLE_SHOW`, `__ROG_TUNABLE_SHOW_DEFAULT`) then returns
      `-ENODEV`.
  - **After:** the AC/DC tunables are allocated with bounded limits: PL1
    7–35 W, PL2 13–45 W, PL3 19–55 W, with DC defaults 17/21/26.
- **2.3 Mechanism.** Record: category (h), hardware workaround/DMI match
  table entry. It enables an existing driver feature (TDP/PPT control)
  on a new board.
- **2.4 Quality.** Record:
  - Init only sets in-memory defaults; nothing is written to firmware at
    boot (checked in `init_rog_tunables()` and `asus_fw_init()`).
  - The entry is appended last, so `dmi_first_match()` cannot pick it
    over any existing entry.
  - None of the existing strings ("RC71", "RC72", "RC73XA") is a
    substring of "RC74XA", so no other board changes behaviour.
  - Regression risk is essentially nil.

## Phase 3: Git history

- **3.1 Blame.** Record: the neighbouring Ally entries
  (RC71/RC72/RC73XA) and the table infrastructure come from
  39ae6c50e599a ("add ppt_* and nv_* tuning knobs", 2025-11) and
  f99eb098090e4. Both are in v6.19, so they are present in 7.3.
- **3.2 Fixes: tag.** Record: none, so there is nothing to follow.
- **3.3 File history.** Record: since v6.19 the file has had dozens of
  standalone per-model entries (FX517ZR, FA608WV, G635LX, …). In
  v7.4-rc1 this commit sits among seven other standalone "power limits
  quirk" entries. It is not part of a series and has no prerequisites.
- **3.4 Author.** Record: Derek J. Clark is a regular contributor in the
  handheld/OGC area. Applied by Ilpo Järvinen, the pdx86 maintainer.
- **3.5 Dependencies.** Record: none. It uses only fields that already
  exist in 7.3's `struct power_data` and `struct power_limits`. It is
  standalone.

## Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 dig -a` finds only v1 (2026-10-18). The
  thread has two messages: the patch, and Ilpo's "applied to review-
  ilpo-next" reply. No review comments, no NAKs, no stable discussion.
- **4.2 Recipients.** Record: Ilpo, Hans de Goede, Corentin Chary, Denis
  Benato, platform-driver-x86, LKML and the OGC list.
- **4.3 Bug report.** Record: none; there is no `Reported-by` or
  bugzilla.
- **4.4 Series.** Record: a standalone patch.
- **4.5 Stable history.** Record: `~/stable-queue` has only ever carried
  two asus-armoury patches: the mini-LED fix (7.0.11) and the dGPU fix
  (7.3.6). None of the roughly 40 earlier per-model power-limit entries
  went to any stable tree.
  - The closest analog in the same subsystem, hp-wmi board-ID additions
    for Omen thermal profiles (8D26, 8DD6, 8A17), was accepted into
    7.1.y–7.3.y. Those carried `Cc: stable`.

## Phase 5: Code semantics

- **5.1 Functions.** Record: none modified; only the data consumed by
  `init_rog_tunables()` changes.
- **5.2 Callers.** Record: `init_rog_tunables()` is called once, from
  `asus_fw_init()` at module init.
- **5.3 Callees.** Record: `dmi_first_match`, `kzalloc_obj`. There is no
  hardware I/O at init.
- **5.4 Reachability.** Record: userspace TDP tools read and write the
  `/sys/class/firmware-attributes/asus-armoury/attributes/ppt_*` files.
  Without the entry they get `-ENODEV` on this device.
- **5.5 Pattern.** Record: the same pattern exists for every model in
  the table. The RC74XA values match RC73XA except the AC PL2 minimum
  (13 here vs 14).

## Phase 6: Local tree

- **6.1 Code present?** Record: the tree is v7.3.6. The driver, the
  `power_limits[]` table and the RC73XA neighbour entry are all present.
  The RC74XA entry is absent.
- **6.2 Apply.** Record: `git apply --check` of the upstream patch
  succeeds, with hunk #1 at offset -147. The context lines are
  identical.
- **6.3 Already here?** Record: no RC74XA entry exists anywhere in the
  tree.

## Phase 7: Subsystem

- **7.1 Criticality.** Record: `drivers/platform/x86`, ASUS-specific.
  Peripheral, but handheld Linux gaming is a sizeable user group, and
  TDP control is the main thing it needs from this driver.
- **7.2 Activity.** Record: very active, with frequent per-model table
  additions.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: only owners of RC74XA (XBOX ROG Ally
  X 20) hardware.
- **8.2 Trigger.** Record: every boot on that device. The power-limit
  interface is unusable without the entry.
- **8.3 Severity.** Record: MEDIUM-LOW. The interface fails with
  `-ENODEV`; there is no crash and no data loss.
- **8.4 Risk/benefit.** Record:
  - **Benefit:** moderate, for one device class: working TDP control on
    a handheld.
  - **Risk:** close to zero: 26 lines of data, scoped by DMI, with no
    runtime effect anywhere else.

## Phase 9: Synthesis

### Evidence

**For backporting:**
- It is a DMI quirk entry for one device, in a driver that already
  exists in this tree.
- It makes the existing PPT tunables work on that device; without it
  they return `-ENODEV`.
- It is data only and can't affect other machines.
- It applies cleanly and needs nothing else.
- The pdx86 maintainer reviewed it.
- The same subsystem's board-ID additions (hp-wmi) are routinely taken
  into these stable trees.

**Against:**
- It fixes no crash or corruption; the device runs fine on firmware-
  default limits.
- None of the ~40 sibling asus-armoury power-limit entries has gone to
  stable.
- 7.3.y is a short-lived non-LTS series.

**Unresolved:** I could not verify how many 7.3.y users own this device,
or that the limit values match ASUS's own (Armoury Crate) limits.

### Stable rules checklist

1. Obviously correct and tested: PASS. Data only, maintainer-reviewed,
   mirrors the neighbouring RC73XA entry.
2. Fixes a real issue for users: PASS. The PPT interface is unusable
   (`-ENODEV`) on this device without it.
3. Important issue: FAIL as a severity bug. It is covered instead by the
   quirk/device-ID exception.
4. Small and contained: PASS. +26 lines, one table.
5. No new features or APIs: PASS. No new interface; an existing one
   becomes usable on one more board.
6. Applies to the local tree: PASS. Clean apply verified.

**9.3 Exception category:** hardware quirk / DMI-table device entry for
an existing driver.

**9.4 Decision:** the only argument against is that past siblings were
not taken, and that is about consistency, not risk. The stable rules
explicitly allow device IDs and quirks, and the risk of this entry is
essentially zero. On balance, yes.

## Verification

- [Phase 1] Read the full message (`git show 148794d9f0d29`). Tags: Ilpo
  `Reviewed-by` and SoB, `Link:`. No `Fixes:`, `Reported-by` or `Cc:
  stable`.
- [Phase 2] Read `init_rog_tunables()` (asus-armoury.c ~1023–1142): with
  no match it warns and returns 0, and init writes nothing to firmware.
- [Phase 2] Read `asus_fw_attr_add()` (~968–985): attributes are still
  created when `ac_rog_tunables` is NULL.
- [Phase 2] Read the `__ROG_TUNABLE_*` macros (asus-armoury.h:222–282):
  every handler returns `-ENODEV` when tunables are NULL.
- [Phase 2] Checked existing DMI strings: only RC71, RC72 and RC73XA are
  Ally entries, and none is a substring of RC74XA.
- [Phase 3] `git log -S'"RC73XA"'`: the Ally entries came in
  39ae6c50e599a (v6.19), so they are in this tree.
- [Phase 3] `git log v7.3..origin/master`: found the upstream SHA
  148794d9f0d29, standalone among other per-model entries.
- [Phase 4] `b4 dig -a`: v1 only.
- [Phase 4] `b4 dig -w`: recipient list as listed in 4.2.
- [Phase 4] `b4 dig -m`: two-message thread with no review comments and
  no stable mention.
- [Phase 4] `~/stable-queue` history: only two asus-armoury patches ever
  queued, and no power-limit entries. hp-wmi board-ID additions are in
  releases 7.1.5, 7.2.4 and 7.3.6, all with `Cc: stable`.
- [Phase 6] `git describe`: v7.3.6.
- [Phase 6] `git apply --check`: succeeds at offset -147.
- UNVERIFIED: the size of the RC74XA user base on 7.3.y, and whether the
  limit values match ASUS's own (Armoury Crate) limits.

**YES**

 drivers/platform/x86/asus-armoury.h | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 7134f80c0c427..c1e45adc718c8 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -2623,6 +2623,32 @@ static const struct dmi_system_id power_limits[] = {
 			},
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "RC74XA"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 7,
+				.ppt_pl1_spl_max = 35,
+				.ppt_pl2_sppt_min = 13,
+				.ppt_pl2_sppt_max = 45,
+				.ppt_pl3_fppt_min = 19,
+				.ppt_pl3_fppt_max = 55,
+			},
+			.dc_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 7,
+				.ppt_pl1_spl_def = 17,
+				.ppt_pl1_spl_max = 35,
+				.ppt_pl2_sppt_min = 13,
+				.ppt_pl2_sppt_def = 21,
+				.ppt_pl2_sppt_max = 45,
+				.ppt_pl3_fppt_min = 19,
+				.ppt_pl3_fppt_def = 26,
+				.ppt_pl3_fppt_max = 55,
+			},
+		},
+	},
 	{}
 };
 
-- 
2.53.0

