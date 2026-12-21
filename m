Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875127;
	b=VAYuEV16OjgGQAc84Ib6pJ2QtlfT4tMy8Vlkk77MVnMav2LIC+cGLC+8/cqQoV/n7OQk
	 vg1f6hl3r2bAlUaEEyNplwposCb+YmdyQjDpbQPYQgvuVXbP/DZ1wFoneXLf5fncqyCfo
	 fjoE2nawW3c0q+HhnK7cWkGCFZdUWnjyTyNexT+lizyPKIc6Be5Nsem7ABhAnfwVP8aQu
	 ksFYboTX2JboiaHSDlqW4xuIGaNAUoqPET68qiJL1cNpjyezoku9WF+CRftgkob1JvEHe
	 Io8ZJqLM1nNXMFjMtA2nOaUiMdo3cRP2heaaswSRyiNfQ17zrypdsvCygSh6GVky6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=VhM8GU73Knv60+z8jCIROu2T0m3kbooSm6yMPW8Ns1Q=;
	b=EpRX6s+8VHV8Un2f/V1xsN25ZdqmW9vaHx5OWS7D3r0vjmydOjmeb6z5bdkI4hDiXAjK
	 qOIZEWUjFua/fDruPIpHPXXqqHksc0eccbAuPmsKow2B2oVMz7Vv2ffxL/EPRF5NVks9a
	 9sHaKPDK557iP+1tMV2W5AhBtU0p/T5YaDuwc0+MGDu+rBla6Nx3OLOA0Pv5UlQ1F7L/q
	 WQjsNk4N+ZZB0jkbv5WQo7Zc8b6pZGkeXquHyu+sIRFKEWk2v2rpQSNc72dqsemN80QTl
	 OoLVEovmCaZPZ6d0UEwH1GPYolaOGgcYBOUURXM2bYd/z1RvwMREveUwSfZP5z7z3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFalatmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABC66180664;
	Mon, 21 Dec 2026 17:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFalatmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60EEC1F000DA;
	Mon, 21 Dec 2026 17:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875127;
	bh=VhM8GU73Knv60+z8jCIROu2T0m3kbooSm6yMPW8Ns1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OFalatmEjp4p/Vp4MGX6Zx0LNU9OzaNsPBCi6FWxZi7Ai+ekvERW0GFXh8rp2/ept
	 9t4woMw01rtA1cNzqix+Zeu0a/iAYNGjf42QDzxereVbfNQ8iIkGn2zhGalc/M/Pg6
	 4t5/M38xwLXXeWfDXozopdRUFeNKy2+QOF22ZRq/mBjrkNGIV7c2KuPWB/LJqp9k5N
	 xoo3LW/gn1KOkXqJPLEz3656GyRG0ezoPepdOqxbHlUgwV6YIvxbU3XncZxLdHnPlN
	 dTNxpPmMtnWerDpM+ZrgfdwGSlhQ3wNE3VZWPSOjwWbet7sHeYvhMQrdCGPyjn+Ha3
	 //J19PKAdciAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Murat Bayraktar <bob65536@proton.me>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86/amd/pmc: Add HP Laptop 14-fq1xxx to s2idle quirk list
Date: Mon, 21 Dec 2026 12:06:12 -0500
Message-ID: <20261221171316.1184659-1057-sashal@kernel.org>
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

From: Murat Bayraktar <bob65536@proton.me>

[ Upstream commit 4981fb7fe9eb1af526236384e8e0505d8c18928e ]

The HP Laptop 14-fq1xxx (board 887C, BIOS F.38) takes about 10.2
seconds in noirq device resume from s2idle. Its firmware uses the NVMe
SMI path already handled by amd_pmc_skip_nvme_smi_handler().

Add the system to fwbug_list with the combined Cezanne quirk so the
existing spurious 8042 workaround remains enabled. This reduced noirq
device resume from 10195/10242 ms to 27 ms in testing.

Signed-off-by: Murat Bayraktar <bob65536@proton.me>
Link: https://patch.msgid.link/20260906-hp-887c-s2idle-quirk-v1-1-e470e36fb01d@proton.me
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "Add HP Laptop 14-fq1xxx to s2idle quirk list" go into 7.3.6?

This is a DMI quirk entry for an AMD laptop. It fixes a 10-second resume
stall from s2idle and applies cleanly to this tree, so it should be
backported.

## Phase 1: Commit message

- **1.1:** Subsystem `platform/x86/amd/pmc`. The verb is "Add": a
  hardware quirk entry that works around a firmware bug.
- **1.2 Tags:** Signed-off-by Murat Bayraktar (author). Link to the
  patch.msgid of the v1 posting. Reviewed-by and Signed-off-by Ilpo
  Järvinen, the pdx86 maintainer. There are no Reported-by, Tested-by,
  Fixes or Cc: stable tags.
- **1.3 What the message says:**
  - The HP Laptop 14-fq1xxx (board 887C, BIOS F.38) spends about 10.2 s
    in noirq device resume after s2idle.
  - The cause is the firmware's NVMe SMI handler, which
    `amd_pmc_skip_nvme_smi_handler()` already works around on other
    machines.
  - With the quirk, resume time dropped from 10195/10242 ms to 27 ms on
    the author's hardware.
- **1.4:** This is a real-hardware workaround for broken firmware: a
  quirk, not a feature.

## Phase 2: Diff

- **2.1:** One file, `pmc-quirks.c`, +9/-0. Only the `fwbug_list[]`
  table changes; no function is touched.
- **2.2 Effect of the change:**
  - Before: the machine matches nothing in `fwbug_list`, so
    `dev->quirks` is NULL and no SMI skip happens on restore.
  - After: `dmi_first_match()` matches the new entry, so `dev->quirks`
    points to `quirk_s2idle_spurious_8042`.
  - As a result, `amd_pmc_process_restore_quirks()` clears bit 0 of
    FCH_PM_SCRATCH, which skips the NVMe SMI on resume.
  - `disable_8042_wakeup` stays true. Without that, a DMI match on a
    Cezanne CPU would overwrite the default from
    `amd_pmc_quirks_init()`.
- **2.3:** Hardware workaround in category (h): a DMI quirk table entry.
- **2.4:** The fix is obviously correct.
  - The match uses SYS_VENDOR, PRODUCT_NAME and BOARD_NAME, so it is
    tight.
  - "HP Laptop 15s-eq2xxx" is not a substring of "HP Laptop 14-fq1xxx",
    so the existing HP entry cannot shadow it or be shadowed by it.
  - The quirk struct it points to already serves about 20 other
    machines.
  - The only risk is to this one laptop model, where the author tested
    it.

## Phase 3: Git history

- **3.1 Blame:** The neighbouring table entries come from f945afe01c676
  (Legion Go 2) and d194803325150 (HP 15s-eq2xxx). The SMI-skip
  mechanism came from e8ef8dd28c4c4 and d194803325150, both in platform-
  drivers-x86-v6.5-2. It is long-standing code.
- **3.2:** No Fixes: tag. This is a new quirk entry, not a regression
  fix.
- **3.3 File history:** The file is a stream of similar quirk additions:
  e25fb2258bddb (T14 Gen2 20XL), 1a9452c428a6b (L14 Gen3), f945afe01c676
  (Legion Go 2), 4ff3aeb664f7d (Yoga 6). This commit stands alone.
- **3.4 Author:** A one-off contributor. The pdx86 maintainer reviewed
  and applied the patch.
- **3.5 Dependencies:** None. `quirk_s2idle_spurious_8042`,
  `DMI_BOARD_NAME` matching and the restore hook all exist in this tree.

## Phase 4: Mailing list

- **4.1–4.2:** b4 dig found only v1, which matches the applied version.
  - Recipients: Shyam Sundar S K (AMD), Hans de Goede, Ilpo Järvinen,
    platform-driver-x86 and LKML.
  - The thread has just two messages: the patch and Ilpo's b4 "applied"
    notice (2026-09-18).
  - There were no objections and no stable discussion.
- **4.3:** No external bug report is linked. The evidence is the
  author's own measurements.
- **4.4:** Single patch, not part of a series.
- **4.5:** I did not search lore/stable separately. Precedent in the
  stable branches is strong:
  - The sibling quirk commits (Yoga 6 13ALC6, Legion Go 2, L14 Gen3) are
    in `stable/linux-6.12.y` and `stable/linux-6.18.y`.
  - None of those carried Cc: stable either.

## Phase 5: Code reach

- **5.1:** No function is modified; the change is table data only.
- **5.2 Callers:**
  - `amd_pmc_quirks_init()` runs from probe, gated by `CONFIG_SUSPEND`
    and `!disable_workarounds` (`pmc.c:925`).
  - `amd_pmc_process_restore_quirks()` runs from
    `amd_pmc_s2idle_restore()`, the LPS0 `.restore` hook (`pmc.c:836`).
  - `disable_8042_wakeup` is used in `amd_pmc_suspend_handler()`
    (`pmc.c:854`).
- **5.3 What the quirk does on restore:** `request_mem_region_muxed`,
  `ioremap`, then clearing bit 0 of FCH_PM_SCRATCH.
- **5.4 Reach:** Every s2idle resume on this laptop goes through this
  path. That is ordinary laptop use: lid close and suspend.
- **5.5:** Same pattern as the about 20 other `quirk_s2idle_*` entries.

## Phase 6: This tree

- **6.1:** The tree is v7.3.6. The file, the quirk struct, the handler
  and the exact context lines are all present.
- **6.2:** `git apply --check` of upstream 4981fb7fe9eb1 succeeds
  cleanly.
- **6.3:** No HP 14-fq1xxx entry exists yet. The upstream commit is in
  origin/master (next-20261016) and not in this tree.

## Phase 7: Subsystem

- **7.1:** AMD PMC platform driver. Peripheral but widely used: it runs
  on every AMD laptop that suspends to idle.
- **7.2:** The file is active, with frequent quirk additions that
  routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected:** Owners of the HP Laptop 14-fq1xxx (board
  887C) only.
- **8.2 Trigger:** Every s2idle resume. A user can trigger it without
  privileges, but it is not a security issue.
- **8.3 Severity:** A 10 s stall on every resume is a severe, user-
  visible usability problem: MEDIUM-HIGH.
- **8.4 Benefit vs. risk:** High benefit for affected users. Risk is
  very low: 9 lines of data, scoped to one board, using a quirk proven
  since v6.5.

## Phase 9: Synthesis

**For backporting:**
- Hardware quirk exception.
- Measured 10.2 s to 27 ms improvement.
- Reviewed by the maintainer.
- Applies cleanly.
- Identical sibling quirks are already backported to the 6.12.y and
  6.18.y stable branches.

**Against backporting:** Nothing substantive. The only gap is that there
is no independent Tested-by.

**Stable rules checklist:**

| Rule | Result | Basis |
|---|---|---|
| 1. Obviously correct and tested | PASS | Trivial table entry; the
author measured the result on the hardware |
| 2. Fixes a real bug | PASS | 10 s resume stall |
| 3. Important issue | PASS | Falls under the hardware quirk exception |
| 4. Small and contained | PASS | 9 lines |
| 5. No new features or APIs | PASS | |
| 6. Applies to this tree | PASS | Clean apply |

**Exception category:** Hardware quirk / DMI workaround for broken
firmware.

## Verification

- [Phase 1] Read the commit message of 4981fb7fe9eb1. Tags are as listed
  above; no Reported-by or Tested-by.
- [Phase 2] Read `pmc-quirks.c` in this tree:
  - `quirk_s2idle_spurious_8042` sets `s2idle_bug_mmio` and
    `spurious_8042`.
  - `amd_pmc_quirks_init()` overwrites `disable_8042_wakeup` from the
    quirk on a DMI match.
  - This confirms the commit's reasoning about keeping the 8042
    workaround.
- [Phase 2] Checked the DMI entries: the only other HP entry is "HP
  Laptop 15s-eq2xxx", so there is no overlap.
- [Phase 3] `git blame`: the quirk mechanism came from e8ef8dd28c4c4 and
  d194803325150 (platform-drivers-x86-v6.5-2).
- [Phase 3] `git log` on the file: a sequence of standalone quirk
  additions; no prerequisites.
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -w`: the AMD and pdx86
  maintainers were included. Thread mbox: the only reply is Ilpo's
  "applied" notice; no NAKs.
- [Phase 4] `git log stable/linux-6.12.y` and `stable/linux-6.18.y`: the
  Yoga 6, Legion Go 2 and L14 Gen3 quirks are present there.
- [Phase 5] grep in `pmc.c`: `amd_pmc_quirks_init` is called at probe
  (`pmc.c:925`); `amd_pmc_process_restore_quirks` in the s2idle restore
  hook (`pmc.c:836`); `disable_8042_wakeup` is used in the suspend
  handler (`pmc.c:854`).
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch succeeded. The upstream commit is in origin/master
  (next-20261016), not in this tree.
- UNVERIFIED: the SoC in this laptop (Cezanne or Lucienne); the commit
  says Cezanne. Either way, the quirk sets `spurious_8042` explicitly,
  so behaviour on the machine is as tested.
- UNVERIFIED: no lore or stable-list search was run beyond b4 dig.

**YES**

 drivers/platform/x86/amd/pmc/pmc-quirks.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86/amd/pmc/pmc-quirks.c
index 09a30f3337596..e662b123ecee5 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -280,6 +280,15 @@ static const struct dmi_system_id fwbug_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "83N1"),
 		}
 	},
+	{
+		.ident = "HP Laptop 14-fq1xxx",
+		.driver_data = &quirk_s2idle_spurious_8042,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 14-fq1xxx"),
+			DMI_MATCH(DMI_BOARD_NAME, "887C"),
+		}
+	},
 	/* https://gitlab.freedesktop.org/drm/amd/-/issues/2684 */
 	{
 		.ident = "HP Laptop 15s-eq2xxx",
-- 
2.53.0

