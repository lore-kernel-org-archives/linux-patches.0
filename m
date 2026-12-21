Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873824;
	b=CRo1r4JoMwgVp3bBrLz7KDW5dKK1FdNQ8COZUB4T7/1KmzK4ff7GYDue0rxhqZEHkbcp
	 lPA/vbaG8m4XhTOWrYzvsdXwXssIg4GTRSqq1+RZMTOsv/kckG8sCcZ3/CSEChusjbNVm
	 8FFcSAC6vdyjIpdK5bPKwB4nRO7ZwbE02kSlxS2ntdq/KqRB82GE2kmezHhogDr8DBM8C
	 hphqn2Wdk74b7CjJ6JQyqgUfNiPcNeo1H3h+SvSBydByTHfszyL2tVat7znUmkdkyQlHs
	 X8NhBV4tiDafdB/y/N1c7xXDzcfvaMrRYXT6cDYWgy9/7abdhyMO+Nj2/AePqh55oKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=kVaIpCAK2KJrUasMgOs686OjHU4OVpuIAtV/Q23gqj0=;
	b=fQjxIy91O31nYcpucigHB/zmg8Y8h4CMP03f1eH7R4Njir9fUdWQ87EdUiCv7prwF5M0
	 KfvBxSzLBPzfdC+xM1UTwnONMmBgRGqyFsmfs9+xh+CGki909/P8JwiRL9a/XSl8nfn0u
	 LVTVWkjUSgv/fw6oOUoZ8RONAXchFTZqCjRICFaOrrL4x2O6wEEtes4IDnEmqIlNTawyM
	 lA/4IipOxEIoYmTjsi6amDaBhSdfD9f8OsUY3ImnX8DWspSMfUaju0B3uQlKwdFikiBa1
	 L//ahVOiuiIR2lQyfpaplhI/oFg4BjsUtUT0pfmvcxtMsPXh2JDTdb4Ic1mCHJZeCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pc5LobNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6606084269;
	Mon, 21 Dec 2026 17:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pc5LobNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1941F000D9;
	Mon, 21 Dec 2026 17:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873824;
	bh=kVaIpCAK2KJrUasMgOs686OjHU4OVpuIAtV/Q23gqj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pc5LobNJreJJAbA89CpJDXa3jakoUBD+qTRjc8cyjJLWCbSetWi99+k3Nu9m11if/
	 9RYjayP2EgC4/m4TZ4kIGFDTEGWcYn2vsV8ITAOy0PU5jMd8g3wRpVpKvDfvHgYFip
	 Pp9bFbciy9IazxQbJyUxpHmcDD1b2DoqS9w0NKOU+BsZCu8L1px9FWsDDoO7PO/Ya9
	 4iPnebnZVu+oIqywE2m18cXQ9IgERykmlHjAvYi7kzXUlmLtpzk23cml/TAXYKMs0+
	 wYxWjWanv8xHU01LN+VDyudPxpXZ5RoQyqSfh/Dz87FgA8DxjG4X1FVOtUcHnlNzq4
	 5nyYl0vYUn5OQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bruno BOI <bruno.boi@bobtopus.eu>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] platform/x86/amd/pmc: Add Thinkpad L14 Gen3 (21C5) to quirk_s2idle_bug
Date: Mon, 21 Dec 2026 11:54:16 -0500
Message-ID: <20261221171316.1184659-341-sashal@kernel.org>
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

From: Bruno BOI <bruno.boi@bobtopus.eu>

[ Upstream commit 91fd0e5a4efbcbbe37f0831a5ad32d6b029dfeb4 ]

The Thinkpad L14 Gen3 with DMI product name 21C5 is affected by the same
s2idle resume stall as the already listed 21C6 variant: resuming from
s2idle blocks for several seconds before the kernel resumes.

DMI_MATCH() performs substring matching, so a "21C5" entry also covers
SKUs such as 21C5S05800. Add the 21C5 model to the existing
quirk_s2idle_bug table.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222070
Link: https://bugzilla.kernel.org/show_bug.cgi?id=221273
Signed-off-by: Bruno BOI <bruno.boi@bobtopus.eu>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Link: https://patch.msgid.link/20260928160607.679319-1-bruno.boi@bobtopus.eu
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: platform/x86/amd/pmc, add ThinkPad L14 Gen3 (21C5) to
`quirk_s2idle_bug`

This is a one-entry DMI quirk addition. It fixes a 7–10 second resume
stall from s2idle on a common business laptop, and it applies cleanly to
this tree (v7.3.6). The recommendation is to backport it.

## Phase 1: Commit message

**Step 1.1. Subject**
- Subsystem: `platform/x86/amd/pmc`
- Verb: "Add". This is a hardware quirk, not a feature.
- Intent: apply the existing s2idle firmware-bug workaround to the 21C5
  variant of the ThinkPad L14 Gen3 AMD.

**Step 1.2. Tags**
- `Closes:` bugzilla 222070
- `Link:` bugzilla 221273 (the earlier 21C6 report)
- `Signed-off-by:` Bruno BOI (author) and Ilpo Järvinen (pdx86
  maintainer)
- `Reviewed-by:` Mario Limonciello (AMD, amd_pmc maintainer), Mark
  Pearson (Lenovo) and Ilpo Järvinen
- `Link:` patch.msgid
- There is no `Reported-by:` or `Tested-by:` tag, but the author is the
  reporter and tested it on the hardware (Phase 4).

**Step 1.3. Body**
- Symptom: resume from s2idle blocks for several seconds before the
  kernel resumes.
- Root cause: the same platform firmware bug as the 21C6 variant, which
  is already quirked.
- The body notes that `DMI_MATCH` is a substring match, so "21C5" also
  covers SKUs such as 21C5S05800.

**Step 1.4. Hidden fix?** No. It is openly a hardware workaround for a
user-visible bug.

## Phase 2: Diff

**Step 2.1. Scope**
- One file, `pmc-quirks.c`, +9/−0.
- The only change is one new entry in the `fwbug_list[]` data table. No
  code changes.

**Step 2.2. Behavior**
- Before: on a 21C5 machine, `dmi_first_match(fwbug_list)` finds nothing
  and `dev->quirks` stays NULL.
- After: it matches and `dev->quirks = &quirk_s2idle_bug`.
- `amd_pmc_process_restore_quirks()` then calls
  `amd_pmc_skip_nvme_smi_handler()`, which clears BIT(0) of `FCH_PM_BASE
  + FCH_PM_SCRATCH` so the buggy SMI handler is skipped.

**Step 2.3. Category:** (h) hardware workaround, a DMI quirk table
entry.

**Step 2.4. Quality**
- The entry copies the existing 21C6 entry with only the product string
  changed, so it is obviously correct.
- Regression risk is limited to machines whose DMI product name contains
  "21C5" and whose board vendor is LENOVO.
- No earlier table entry overlaps "21C5", so first-match ordering does
  not change for any other machine.

## Phase 3: Git history

**Step 3.1. Blame:** the neighboring 21C6 entry came from
`1a9452c428a6b` ("Add Thinkpad L14 Gen3 to quirk_s2idle_bug", Mario
Limonciello). It first appears in `platform-drivers-x86-v7.0-4` and is
an ancestor of HEAD.

**Step 3.2. Fixes: tag:** none. The quirk mechanism itself
(`s2idle_bug_mmio`, `amd_pmc_skip_nvme_smi_handler`) has been in the
tree for a long time.

**Step 3.3. File history:** a steady stream of standalone quirk
additions (e25fb2258bddb, 9b9e60dd31da0, f945afe01c676 and others). This
patch is standalone, not part of a series.

**Step 3.4. Author:** Bruno BOI is an outside contributor and the
affected user. The patch went through the amd_pmc maintainer (Mario) and
the pdx86 maintainer (Ilpo).

**Step 3.5. Dependencies:** it only needs `quirk_s2idle_bug` and the
21C6 entry as context. Both are present.

## Phase 4: Mailing list

**Step 4.1. Thread** (`b4 mbox
20260928160607.679319-1-bruno.boi@bobtopus.eu`, 7 messages)
- v2 is identical to v1. It was only resent with the correct sender
  address.
- Mario suggested widening the existing entry to "21C".
- Mark Pearson (Lenovo) objected: "21C" covers T14s/X13/T14/T16/P16s/K14
  Gen3 AMD platforms. He said "Adding 21C5 and 21C6 should cover all L14
  G3 AMD models."
- Mario and Mark then each gave `Reviewed-by:`.
- Ilpo applied it to review-ilpo-next as commit 0a88f9fb4c33.
- No NAKs, and no explicit stable nomination.

**Step 4.2. Reviewers:** the amd_pmc maintainer, the Lenovo platform
engineer and the pdx86 maintainer all reviewed it.

**Step 4.3. Bug report:** bugzilla 222070 (REST API) is titled "resume
from s2idle stalls 7-10 s… ThinkPad L14 Gen3 AMD (type 21C5)".
- Hardware: Ryzen 5 PRO 5675U, BIOS R1YET62W.
- Stock kernel: about 10.9 s from lid open to password prompt, and
  keystrokes during the black screen are lost.
- With only this entry added: the kernel resumes in 80–90 ms.
- The author reported the same results on list, A/B tested on kernel
  7.2.8.

**Step 4.4. Series:** single patch.

**Step 4.5. Stable list:** not searched separately. Nothing in the
thread argues against stable.

## Phase 5: Code semantics

**Step 5.1. Functions:** none modified. The change is data consumed by
`amd_pmc_quirks_init()`, `amd_pmc_process_restore_quirks()` and
`amd_pmc_skip_nvme_smi_handler()`.

**Step 5.2. Callers**
- `amd_pmc_quirks_init()` is called from probe (`pmc.c:925`).
- `amd_pmc_process_restore_quirks()` is called on the s2idle restore
  path (`pmc.c:836`).

**Step 5.3. Callees:** `request_mem_region_muxed`, `ioremap`,
`ioread8`/`iowrite8`. This is the same proven path that 20+ other
ThinkPad entries already use.

**Step 5.4. Reachability:** any user who suspends this laptop hits the
bug. With the BIOS in "Windows" sleep mode, s2idle is the only option.

**Step 5.5. Similar patterns:** many identical Lenovo entries in the
table use `quirk_s2idle_bug`.

## Phase 6: Local tree

**Step 6.1. Code present:** yes. `git describe` gives v7.3.6, the 21C6
entry is at `pmc-quirks.c:248-255`, and the quirk machinery is intact.

**Step 6.2. Apply:** `git apply --check` succeeds; hunk #1 applies at an
offset of 8 lines.

**Step 6.3. Related fixes:** 21C5 is not in the table yet, and no
alternative fix is present.

## Phase 7: Subsystem

**Step 7.1. Subsystem:** AMD PMC platform driver, which controls s0i3 on
AMD laptops. Criticality is IMPORTANT for that hardware class.

**Step 7.2. Activity:** active, with regular quirk additions that
routinely go to stable.

## Phase 8: Impact and risk

**Step 8.1. Affected users:** owners of the ThinkPad L14 Gen3 AMD, type
21C5, a widely deployed business laptop.

**Step 8.2. Trigger:** every resume from s2idle. It is deterministic.

**Step 8.3. Severity:** MEDIUM-HIGH. There is a 7–10 s stall on every
resume and keystrokes are lost. It is not a crash.

**Step 8.4. Benefit vs risk**
- Benefit: high for affected users.
- Risk: near zero. It is data only, gated by DMI, and reuses a long-
  proven workaround.

## Phase 9: Synthesis

**Step 9.1. Evidence**
- For:
  - A real, reproducible, user-reported bug, tested on hardware with
    before/after numbers.
  - Reviewed by the AMD and Lenovo engineers and the pdx86 maintainer.
  - The sibling 21C6 entry is already in this tree, so 21C5 users of the
    same model would otherwise be left out.
  - Clean apply.
- Against: none.
- Unresolved: none of substance.

**Step 9.2. Stable rules**
1. Obviously correct and tested: PASS (A/B tested on 21C5S05800).
2. Fixes a real bug that affects users: PASS (bugzilla 222070).
3. Important issue: PASS. This is the hardware-quirk exception, and it
   fixes a resume stall with lost input.
4. Small and contained: PASS (+9 lines in one table).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

**Step 9.3. Exception category:** hardware quirk/workaround for an
existing driver.

**Step 9.4. Decision:** backport.

## Verification
- [Phase 1] Read all the tags. Two reviewers and the maintainer SoB;
  `Closes:` bz 222070.
- [Phase 2] Diff: one 9-line `fwbug_list[]` entry. Confirmed that
  `quirk_s2idle_bug` sets `s2idle_bug_mmio`, which drives
  `amd_pmc_skip_nvme_smi_handler()` (`pmc-quirks.c:375-399`).
- [Phase 2] `grep DMI_PRODUCT_NAME "2..."`: no existing entry overlaps
  "21C5".
- [Phase 3] `git log -S'"21C6"'`: the entry came from 1a9452c428a6b,
  first in v7.0. `git merge-base --is-ancestor` confirms it is in HEAD.
- [Phase 3] `git log -15` on the file: these are all standalone quirk
  additions, so there is no prerequisite series.
- [Phase 4] Read the 7-message thread from `b4 mbox`: the Mario/Mark
  discussion, both R-b tags, and Ilpo applying it as 0a88f9fb4c33. No
  NAK.
- [Phase 4] Bugzilla 222070 via the REST API: 7–10 s stall on stock,
  80–90 ms with the entry.
- [Phase 5] `git grep`: the quirk functions are called from probe
  (`pmc.c:925`) and the restore path (`pmc.c:836`).
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds
  (offset 8).
- UNVERIFIED: commit 0a88f9fb4c33 is not in the local object store, so I
  checked the lore patch (identical diff) rather than the upstream
  commit object. I did not search the stable list archives separately.

**YES**

 drivers/platform/x86/amd/pmc/pmc-quirks.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86/amd/pmc/pmc-quirks.c
index e662b123ecee5..1592a45315cb9 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -254,6 +254,15 @@ static const struct dmi_system_id fwbug_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "21C6"),
 		}
 	},
+	/* https://bugzilla.kernel.org/show_bug.cgi?id=221273 */
+	{
+		.ident = "Thinkpad L14 Gen3",
+		.driver_data = &quirk_s2idle_bug,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "21C5"),
+		}
+	},
 	/* https://gitlab.freedesktop.org/drm/amd/-/issues/4434 */
 	{
 		.ident = "Lenovo Yoga 6 13ALC6",
-- 
2.53.0

