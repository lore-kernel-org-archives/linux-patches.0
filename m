Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875131;
	b=Gz7P9mpa0Vdhv1O46iBtxQud+IckxwGaSjALUHCMQozbH2QXiQdHo20Nmh4LgGNojpyl
	 wD+nPP8HhInTlANuPKhu4enx1v0ltlRGPOghQQN8ZzCabV8SkJI49VWkRu4z/21QOJ89x
	 NolhFu9qvOk0oHStsWCNis4B3D+g/wD9SxRs9aYxTya8W45oSc7TgpXl+jEsSYk6vqAxw
	 4Gva2DUPxEkKqiYpcptyJOEcIp7Ddrw0oAX7UVZxDFopa4hFSrrsVEyrp/zjdoQppgExz
	 DR5TFoAt4MfwI23oNfxcsBo2orpe9+CrX0fDj2nIze+A7Znu5pAaBHBV8pEwTq/l8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=e3XZYDNMmKwevzSxsybMXp2Dtt5f9Tjizp//81SOo+g=;
	b=Ve43pg9qg6ygeCGLgAd5xzLPNhSfCvhXLFjI5wdH6brFhdKAt4TX8zxwShLpyQfYqdWZ
	 dL2xuR7KF7fRNHN+SNwKfs2B2L75kD8CrxSww7gbvAgDWXCba0dGsK457uFe5qdjQ9YaV
	 zpBzfddu0HPi16eJRIHkwhqSo+omA1BNOaKV/6rNLoWLtjYeU4xPsa41ANDFYAjFaDJPk
	 xBKt/IATHQhlYlGyiqPGsNU3PhlNSLhrCTzYRbhEL1NfonCtmjeliOx8iD3ip45tsii1S
	 G+Js6uJPITYcm+EWFCqeoVDnPqsSdTcppdfGVg1dMFQUgw5HNR1nFKIj7s2TUlzCuNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRccFURd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EB860CD559;
	Mon, 21 Dec 2026 17:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRccFURd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A091F000DA;
	Mon, 21 Dec 2026 17:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875130;
	bh=e3XZYDNMmKwevzSxsybMXp2Dtt5f9Tjizp//81SOo+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dRccFURd25qGVAKCGfawzwE7oJuRttLq16XGaKea4/fkNOsAgMfzly5+MPmc/8gLV
	 zSLbp0YdNNfmYFIkhRYBXgvfrMr7oRtPhmeAWNZ2xBFtuM5QcqhmUpS+ssMLjU0h23
	 zd58WiLvjdyvKpRbvHArGG6xJoxo61seTi3V9H87+QX0gPLhesaoBw5/TTLIIRNGS9
	 nwx0yGA4KoUPRghtUXWsHFSZjZmjPenGOyxCCY6IVqS4QRWDgi8ad8tFQLWO3QeE1y
	 KDvx2Pp6qrSDAYBw3+8qn7QyihTpa1VfUX8IE+4Cj867qhBKwKx8PUjrjMbMQdXufm
	 vrbUJL34ziJiw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: fw: add Samsung to TAS and PPAG allow lists
Date: Mon, 21 Dec 2026 12:06:14 -0500
Message-ID: <20261221171316.1184659-1059-sashal@kernel.org>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

[ Upstream commit d57bd34a6d4ee7ced4c2f115396e20b2348d1076 ]

Allow platforms reporting the exact manufacturer string
"Samsung" to use TAS and PPAG, while retaining the existing
Samsung Electronics entry.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Link: https://patch.msgid.link/20260926201527.e2e2e1f720af.I18a7292b5a8bd878d074b114b45ce99e1309897e@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: wifi: iwlwifi: fw: add Samsung to TAS and PPAG allow lists
(upstream `d57bd34a6d4ee`)

### Phase 1: Commit message

- **1.1** Subsystem is `wifi: iwlwifi: fw`. The verb is "add". The
  commit adds a DMI vendor entry, the exact string "Samsung", to the
  PPAG and TAS OEM allow lists.
- **1.2** Tags: author Pagadala Yesu Anjaneyulu (Intel), committed by
  Miri Korenblit (iwlwifi maintainer), and a Link: to patch.msgid. There
  is no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3** Some Samsung platforms report `DMI_SYS_VENDOR` as exactly
  "Samsung" instead of "SAMSUNG ELECTRONICS CO., LTD". The existing
  entry does not match them, so those platforms lose PPAG (Per-Platform
  Antenna Gain) and TAS (Time-Averaged SAR). No crash, trace or version
  is mentioned.
- **1.4** This is not a hidden bug fix in the usual sense. It is a
  platform enablement entry, closest to the quirk/ID exception class: an
  existing gate wrongly excludes some real hardware.

### Phase 2: Diff

- **2.1** One file, `fw/regulatory.c`, +12/−2. It touches only the
  static tables `dmi_ppag_approved_list[]` and
  `dmi_tas_approved_list[]`. Scope: a single-file table change.
- **2.2** In both tables the old `.ident = "SAMSUNG"` entry becomes
  `"SAMSUNG_ELECTRONICS"`. Its match string is unchanged. A new entry is
  added: `.ident = "SAMSUNG"` with `DMI_EXACT_MATCH(DMI_SYS_VENDOR,
  "Samsung")`. There is no `.callback`, so `.ident` is a label only.
- **2.3** Category (h), a hardware/platform allow-list entry. In
  `drivers/firmware/dmi_scan.c`, `DMI_MATCH` uses case-sensitive
  `strstr()`, so "Samsung" can never match "SAMSUNG ELECTRONICS CO.,
  LTD". `DMI_EXACT_MATCH` uses `strcmp()`, so the new entry matches only
  that exact string and does not widen to other vendors.
- **2.4** The change is obviously correct. Its only runtime effect:
  systems whose vendor string is exactly "Samsung" now pass
  `iwl_is_ppag_approved()` and `iwl_is_tas_approved()`.

### Phase 3: Git history

- **3.1** Both lists, including the uppercase Samsung entry, have been
  in the file for many releases. Similar entries keep being added: HONOR
  `80b0c88033ff8`, WIKO `9621358038eae`, ASUS `c5318e6e1c643`, XIAOMI
  `71027eac55feb`.
- **3.2** There is no Fixes: tag, so there is nothing to follow.
- **3.3** The commit is patch 07/15 of the "iwlwifi updates 2026-09-24"
  v2 pull. The other patches in the series cover pcie, NMI and UEFI
  hardening and are unrelated. The commit stands alone.
- **3.4** The author is an Intel iwlwifi developer and also wrote the
  XIAOMI entry. It was committed by the iwlwifi maintainer.
- **3.5** No dependencies: `git apply --check` on v7.3.6 is clean. The
  nearby upstream `db96b53de2e04` (Google-ASUS TAS entry) is not in this
  tree, but it does not affect the patch context.

### Phase 4: Mailing list

- **4.1** `b4 dig -a` finds only v2: `[PATCH v2 iwlwifi-next 07/15]`.
  The fetched thread has 17 messages. The only reply is to patch 06.
  Patch 07 got no comments and no NAKs.
- **4.2** Sent to Miri Korenblit, Cc linux-wireless.
- **4.3** No bug report is linked.
- **4.4** No other patch in the series is needed.
- **4.5** Precedent in `~/stable-queue/releases`: "fw: Add ASUS to PPAG
  and TAS list" shipped in 6.12.58 and 6.17.8. "fix OEM's name in the
  PPAG approved list" shipped in 6.1.30 and 6.3.4, and the matching TAS
  fix also shipped. The XIAOMI, WIKO and HONOR entries were not
  backported.

### Phase 5: Semantics

- **5.1** No functions change, only static data used by
  `iwl_is_ppag_approved()` and `iwl_is_tas_approved()`.
- **5.2** Callers:
  - `mld/regulatory.c:323` `iwl_mld_init_ppag()` and `:569` (TAS config)
  - `mvm/fw.c:1215` and `:1257`
  - both debugfs files
  - All of these run during firmware init and restart.
- **5.3** If the vendor is not approved: PPAG gets `ppag_flags = 0` and
  no PPAG command is sent. TAS gets US and Canada added to the TAS block
  list, so TAS is off there.
- **5.4** The path runs on every firmware load on affected Samsung
  laptops with Intel Wi-Fi. It is not reachable by userspace as an
  attack.
- **5.5** The same entry is added to both lists, matching how the ASUS
  commit was done.

### Phase 6: This tree

- **6.1** The tree is v7.3.6. Both lists and both consumers exist, and
  the "Samsung" entry is missing from both. So the gap exists here.
- **6.2** Applies cleanly (verified).
- **6.3** No equivalent entry is already in the tree.

### Phase 7: Subsystem

- **7.1** iwlwifi is IMPORTANT: Intel Wi-Fi is in most x86 laptops.
- **7.2** Active subsystem; these allow lists are updated routinely.

### Phase 8: Impact and risk

- **8.1** Affected: Samsung laptops with Intel Wi-Fi whose DMI vendor is
  exactly "Samsung".
- **8.2** Triggered on every boot and firmware restart on those
  machines. It is deterministic, not a race.
- **8.3** Failure mode: the OEM's certified PPAG antenna-gain tables are
  ignored, and TAS is disabled in US and Canada. The result is lower TX
  power, range and throughput than the platform was designed for.
  Severity is MEDIUM: functional degradation, no crash.
- **8.4** Benefit: correct radio behaviour on real shipping hardware.
  Risk: very low. It is 12 lines of table data, an exact-match string,
  and no effect on any other system.

### Phase 9: Synthesis

**For backporting:**
- It is a platform-enablement entry in an existing allow list, the same
  class as device IDs and quirks.
- The patch is tiny and exact-match only.
- It applies cleanly to 7.3.6 and has no dependencies.
- It was committed by the maintainer.
- There is direct precedent: the ASUS PPAG/TAS entry was taken into
  6.12.y and 6.17.y.

**Against:**
- No crash or security impact.
- No reporter or Tested-by.
- Some earlier vendor additions (XIAOMI, WIKO, HONOR) were not
  backported.
- For affected users, enabling PPAG/TAS changes radio power behaviour.
  That is intended: the OEM's own BIOS tables become active.

**Unresolved:** I could not find which Samsung models report "Samsung"
as the vendor.

**Stable rules:**
1. Obviously correct: PASS (table data with exact match).
2. Real issue: PASS (feature wrongly gated off on real hardware).
3. Importance: borderline, but covered by the quirk/ID exception.
4. Small: PASS (+12/−2).
5. No new API: PASS.
6. Applies: PASS.

**Exception category:** hardware/platform quirk or allow-list entry for
an existing driver.

**Decision:** The rules allow this class of change, the risk is
negligible, and the ASUS precedent is close.

### Verification
- [Phase 1] Read the commit message from upstream `d57bd34a6d4ee`: tags
  are only SoB and Link.
- [Phase 2] Read `fw/regulatory.c` in the local tree: lists at lines 46
  and 123, consumers at 314 and 349. Checked `dmi_matches()`:
  `DMI_MATCH` is `strstr`, `DMI_EXACT_MATCH` is `strcmp`.
- [Phase 3] `git log` on the file: list additions `80b0c88033ff8`,
  `9621358038eae`, `c5318e6e1c643` and `71027eac55feb`. The last two are
  in this tree. `db96b53de2e04` is not.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6: clean.
- [Phase 4] `b4 dig -a`: only v2, patch 07/15. In the thread mbox, the
  only reply is to patch 06.
- [Phase 4] `~/stable-queue/releases`: the ASUS entry shipped in 6.12.58
  and 6.17.8. The OEM-name fixes for the PPAG/TAS lists shipped in
  6.1.30 and 6.3.4. No XIAOMI, WIKO or HONOR backports.
- [Phase 5] Callers found in `mld/regulatory.c`, `mvm/fw.c` and both
  debugfs files. Read the "not approved" branch in mld: PPAG is skipped,
  and TAS gets US and Canada block-listed.
- [Phase 6] `git describe`: v7.3.6. The "Samsung" entry is absent from
  both lists.
- UNVERIFIED: which Samsung models report vendor "Samsung", and how much
  throughput they lose in practice.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
index 3ab383b569bc9..f262548834e4d 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
@@ -49,11 +49,16 @@ static const struct dmi_system_id dmi_ppag_approved_list[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
 		},
 	},
-	{ .ident = "SAMSUNG",
+	{ .ident = "SAMSUNG_ELECTRONICS",
 	  .matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD"),
 		},
 	},
+	{ .ident = "SAMSUNG",
+	  .matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Samsung"),
+		},
+	},
 	{ .ident = "MSFT",
 	  .matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
@@ -126,10 +131,15 @@ static const struct dmi_system_id dmi_tas_approved_list[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
 		},
 	},
-	{ .ident = "SAMSUNG",
+	{ .ident = "SAMSUNG_ELECTRONICS",
 	  .matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD"),
 		},
+	},
+	{ .ident = "SAMSUNG",
+	  .matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Samsung"),
+		},
 	},
 		{ .ident = "LENOVO",
 	  .matches = {
-- 
2.53.0

