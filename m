Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874925;
	b=Uga+amZcUwR6SsEvM/6Bit3KZWBKATa9AkvbB2hgLF6yY+iUdWBOczH3fQMVNkXW5p4D
	 +59OV1RWfpP3kEckhBpIlAAPif+gt9jL7OJAIQG2Ad5y/+33sQk+JvQC5cVDtYfWVD38w
	 5e2qZk2XMGOBfPGpaKOENmAayb7wop6QG5F7aEBJZPgeg3WqjMddn8/WxF5LMjvl2gOT2
	 HIC86GFUAEHn6m9yB18VlKCaOh46p4/M9383ZbNjPCi0PfvkQRZnxOn1OuEDJgA8n9K40
	 SZVoFGpEuO55tw7SBI/Z3W0kRfZo6u9Gg0SuR612GE6D4K97FoOA/GyVzXfaQebanJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=roTjj2zP7dqt1y95CivHyxk2qufgZ6FqXcrApxhw1m0=;
	b=ZWgajc6B1hvFE9kvPghbvZFlc/E+83+AIoyMCEnDzMD0yMSYTd8VaV+6LG5ZqrrprIKQ
	 85nKYRS+N4ph02FgDVsbh/+D+yTPLINhfkZIWmtNVnqO2ulKAz0G+H+ATJPMIJhG2kOGp
	 vQyHU8YXLCU3QtalW7RRe8JetQvPBJfp9O8e+zre9HnJ4TkGPDhEpgnYhYEp74H+UiYu/
	 E+5zwZaoIOuTmP+iXScKRZWugzmotjnfU9wmGTadAwLZpG8fMoN6DkKshWWd/zvQVcDRa
	 s080c+1Y1lEaxieZUvZnpV2P4rt9meJBFNVT8vBRCvYJpMK6MxfMMIjuxg8w5hK3CXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF5VLC8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EF460C2181;
	Mon, 21 Dec 2026 17:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF5VLC8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58EC1F000DA;
	Mon, 21 Dec 2026 17:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874925;
	bh=roTjj2zP7dqt1y95CivHyxk2qufgZ6FqXcrApxhw1m0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dF5VLC8lfz6blUPYwk52gSrumb7FImjLWzlH5SuCdOpLCVFcJJWW3Y7dy8jfk3TSZ
	 ZUuPS+Q/TUCdP44ki6uTPju3tjae/X/Ywb4SLP/Fx1u2z5WCfq1U7lHumtVRhtzUbf
	 85DwurO6HYydHYWcOnR3o1/Us7kHrkFnNdQIv6c2bbhnCcSoAI7LXP0O6exi7YLY7y
	 HKys5qn1blvwjD/ZGxGO9xtr0KuIncif6UhjN4HmV23xngnlGj8qfk3wFTyAyUUY31
	 uL4KKrb+4+lP3M2RWHfjWKNbexSUIs7T3bsDpJnCfmpCdmVvtyoHTG5u/r3hSqGrsw
	 gUGf9aiez0Pig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: support for another device ID
Date: Mon, 21 Dec 2026 12:04:16 -0500
Message-ID: <20261221171316.1184659-941-sashal@kernel.org>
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

From: Miri Korenblit <miriam.rachel.korenblit@intel.com>

[ Upstream commit 80b4900412e06a7b28a196c850f522915aad5836 ]

Add support of another flavor of AX231.

Link: https://patch.msgid.link/20260923160318.af9e8f9c1548.I1fd3aa97da28065966952c36edcdb99acd5313cb@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a one-line entry that only
affects AX231 cards with PCI subsystem ID 0x4294. Without it, the driver
treats those cards as AX211 and turns on 6 GHz and 160 MHz, which AX231
hardware doesn't support.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `wifi: iwlwifi:`; action "support for
  another device ID"; it adds a second AX231 subsystem ID.
- **1.2 Tags.** There is only a Link: tag
  (`20260923160318.af9e8f9c1548...@changeid`) and the Signed-off-by of
  Miri Korenblit, the iwlwifi maintainer. There is no Fixes:, Reported-
  by:, Tested-by:, Reviewed-by: or Cc: stable.
- **1.3 Body.** "Add support of another flavor of AX231." It names no
  symptom. The AX231 commit it builds on (1821c068aa5ea) explains why it
  matters: AX231 is an AX211 variant without 6E and limited to 80 MHz.
  The subsystem ID is the only way the driver can tell the two apart.
- **1.4 Hidden fix?** Yes. Without the entry, 0x4294 cards get the wrong
  configuration (details in Phase 2).
- Record: hardware identification fix; it adds a device ID to an
  existing driver.

## Phase 2: Diff

- **2.1 Scope.** One file,
  `drivers/net/wireless/intel/iwlwifi/pcie/drv.c`, +1/-0, a new row in
  `iwl_dev_info_table[]`.
- **2.2 Before and after.** `iwl_pci_find_dev_info()` searches the table
  from the last entry to the first. The match must be exact on all 16
  bits of the subdevice, because `SUBDEV()` sets `subdevice_m_h = 15`
  and `m_l = 0`.
  - Before: a GF radio with subdevice 0x4294 skips the AX231 0x0294
    entry, the AX411 (CDB) entry and the AX210 entry (device 0x2725). It
    then matches the generic `IWL_DEV_INFO(iwl_rf_gf, iwl_ax211_name,
    RF_TYPE(GF))` entry.
  - After: it matches `iwl_rf_ot` / `iwl_ax231_name`.
- **2.3 Mechanism.** `iwl_rf_ot` is defined as `iwl_rf_hr_80mhz`, which
  sets `.bw_limit = 80` and leaves 6 GHz support off. `iwl_rf_gf` sets
  `.uhb_supported = true` and has no bandwidth limit. So today a 0x4294
  AX231 is driven with 6 GHz and 160 MHz turned on and shows up as
  "AX211 160MHz". Both configurations use firmware API 100, so firmware
  loading is not affected.
- **2.4 Quality.** It is obviously correct and copies the 0x0294 line
  one row above. The same two-ID pattern already exists for AX221
  (0x0514 and 0x4514). Only subdevice 0x4294 is affected, so regression
  risk is close to zero.

## Phase 3: Git history

- **3.1 Blame.** The 0x0294 line comes from 1821c068aa5ea ("wifi:
  iwlwifi: add support for AX231"). That commit is in v7.2 and v7.3 and
  not in v7.1.
- **3.2 Fixes: tag.** None to follow.
- **3.3 File history.** Upstream this is 80b4900412e06, first in
  v7.4-rc1. Later commits touching these files do not change this area.
- **3.4 Author.** Miri Korenblit, iwlwifi maintainer.
- **3.5 Dependencies.** It uses `iwl_rf_ot` and `iwl_ax231_name`, both
  present in v7.3.6 (`iwl-config.h:674`, `cfg/rf-gf.c:63`). `git apply
  --check` on v7.3.6 succeeds.

## Phase 4: Mailing list

- **4.1 and 4.4.** b4 dig finds it as `[PATCH iwlwifi-next 13/15]` in
  the "iwlwifi: updates - 2026-09-23" series. The mbox has 16 messages:
  the cover letter plus 15 patches, with no replies. The other patches
  are unrelated (debugfs, UEFI, UHR), so this one stands alone.
- **4.2 Reviewers.** Posted by the maintainer, through the iwlwifi-next
  tree.
- **4.3 Bug report.** None.
- **4.5 Stable discussion.** Nothing in the thread mentions stable.

## Phase 5: Code semantics

- `iwl_pci_find_dev_info()` is called from `iwl_pci_probe()`, so every
  iwlwifi PCIe probe goes through it.
- The selected `rf_cfg` decides which bands and channel widths are
  advertised.
- The KUnit `devinfo_table_order` test requires every row to be
  reachable. The new row is reachable for the same reason the existing
  AX221 0x4514 row is.

## Phase 6: This tree (v7.3.6)

- **6.1** The AX231 support and its 0x0294 entry are present
  (`drv.c:1020`), so the gap exists in this tree.
- **6.2** The patch applies cleanly, and the context is identical to
  upstream.
- **6.3** No 0x4294 entry or equivalent fix is in the tree.

## Phase 7: Subsystem

Intel WiFi (iwlwifi) is a widely used laptop wireless driver and is
actively developed.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Laptops with an AX231 whose subsystem ID is
  0x4294.
- **8.2 Trigger.** Every boot or probe on that hardware.
- **8.3 Severity.** Wrong capabilities are advertised (6 GHz and 160 MHz
  on hardware without them), and the name is wrong. I could not confirm
  whether this causes connection failures or firmware errors; firmware
  or NVM may mask part of it. Rated MEDIUM.
- **8.4 Benefit and risk.** The benefit is correct support for real
  hardware. The risk is near zero: one table row that only that
  subsystem ID can match.

## Phase 9: Synthesis

- **For backporting:** this is a device ID addition to a driver already
  in the tree. It is one line, applies cleanly, has no dependencies,
  follows a pattern already in the table, and comes from the maintainer.
- **Against:** no reported failure, and how badly the wrong
  configuration behaves on real hardware is unverified.
- **Stable rules checklist:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (the hardware gets the wrong configuration).
  3. Important issue: PASS through the device ID exception.
  4. Small and contained: PASS (one line).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (clean apply verified).
- **Exception category:** device ID or subsystem-ID addition to an
  existing driver.

## Verification

- [Phase 1] Read the commit message of 80b4900412e06: only a Link: tag
  and the maintainer's Signed-off-by.
- [Phase 2] `iwl_pci_find_dev_info()` at `drv.c:1104` searches backwards
  with a 16-bit subdevice mask (`drv.c:564` and `:571`). Without the new
  row, 0x4294 with a GF radio falls to the AX211 `iwl_rf_gf` entry.
- [Phase 2] `iwl_rf_ot` is `iwl_rf_hr_80mhz` (from 1821c068aa5ea). `rf-
  hr.c:49` sets `.bw_limit = 80`, and `rf-gf.c:31` sets `.uhb_supported
  = true`. Both use firmware API 100.
- [Phase 3] `git log -L` blames the 0x0294 line on 1821c068aa5ea;
  `merge-base` shows it is in v7.2 and v7.3, not v7.1.
- [Phase 3] The upstream commit 80b4900412e06 was found in origin/master
  and is in v7.4-rc1.
- [Phase 3] `git apply --check` of the format-patch on v7.3.6 succeeds.
- [Phase 4] `b4 dig` places it as patch 13/15 of iwlwifi-next
  2026-09-23; the thread mbox has no replies and no stable mention.
- [Phase 5] The KUnit `devinfo_table_order` test exists. The AX221
  0x0514/0x4514 pair, which is in v7.3, uses the same pattern.
- [Phase 6] `git describe` gives v7.3.6; no iwlwifi change since v7.3
  touches this table.
- UNVERIFIED: whether 0x4294 AX231 hardware actually fails, or only
  shows the wrong name and capabilities, with the AX211 configuration.

**YES**

 drivers/net/wireless/intel/iwlwifi/pcie/drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/drv.c b/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
index a3e6c9e09a3be..a117c378b1f1e 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/drv.c
@@ -1018,6 +1018,7 @@ VISIBLE_IF_IWLWIFI_KUNIT const struct iwl_dev_info iwl_dev_info_table[] = {
 /* GF RF */
 	IWL_DEV_INFO(iwl_rf_gf, iwl_ax211_name, RF_TYPE(GF)),
 	IWL_DEV_INFO(iwl_rf_ot, iwl_ax231_name, RF_TYPE(GF), SUBDEV(0x0294)),
+	IWL_DEV_INFO(iwl_rf_ot, iwl_ax231_name, RF_TYPE(GF), SUBDEV(0x4294)),
 	IWL_DEV_INFO(iwl_rf_gf, iwl_ax411_name, RF_TYPE(GF), CDB),
 	IWL_DEV_INFO(iwl_rf_gf, iwl_ax210_name, DEVICE(0x2725)),
 
-- 
2.53.0

