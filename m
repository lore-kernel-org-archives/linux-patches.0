Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873777;
	b=y7ATvG51vYaXzSOjNJJRQmvqNCibHyaJD0ARLYL1usIYAMsKXUpRzwPB0vtG0WE83OvP
	 Iwtd/VoRDoyXGZ/87roUBsJndMApe6uqdBmFqltgoj0OmWCkm2bXnGLrZilsDjTT+mZL1
	 ihYWmQMG+3vfNRjFPJtezjkWwwPKwLsbcu9AAQgtWGyGLMms9YK+NXV9H0tpd2zwMlLA1
	 NXrzOE9Npd8A5zJ34ihnoAo/H7mpYCk4h8qPpxS3eFMAsXXw5IpqnGLITix00kF5frgsU
	 QDe5eweod/7svdNpc3IngjEA7inFLVHxsVKgCFieU0LfKJzCvTAvK3GR9F89lVyD4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=HhUNfUJaacCSxK39w1D0rjlCDKi5KRH0AYInej/ICVU=;
	b=S4i3YxSZq8o5kn69tXQTZcqemw9XAh1qwoQvFa6pjulSG5KMLEpjqkSkzCpl0rLkfTx/
	 0IInLZ6t2Mw1ek2f/aMgtm4nwaE/JRk91Dc8gpaSWJYtCOs+Z1sy1FaHQYPRvsOPZTedS
	 JlQFjvwiZ/D+3ZLSBWlYkHW0So0uKWGX4+J+Ar1dOjVXnFQOiua/eA3mPuF3vAgFALq0G
	 OeNpEirfaOWiqtpXcsUk5CMjqzA5+b1pQycvBAO9+3HHLG/zCQzZrM2kqJgehM3CTT/m8
	 hUAPns50GtLYmh7ecoVGjvD3E8tEzC741xKj6goIPV8JBW8UW3HFh6lCaS3TkmPElyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt35rMdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C59606A6B1;
	Mon, 21 Dec 2026 17:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt35rMdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EAF1F000DB;
	Mon, 21 Dec 2026 17:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873777;
	bh=HhUNfUJaacCSxK39w1D0rjlCDKi5KRH0AYInej/ICVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wt35rMdQ/QKZOROoKVSiqdGFqbTskefvkzVcc/BHNpxFNfVJ68IpFAuNGn1l4NlU2
	 npU1GVXeM1nZq3yHRS3gIfsToYKdrE6S7v7GenUJqfFJkey1La1t97VsLK7nwbOF09
	 aHXETSaJUEkY3LbsEo7upjtACq5AwQeVv0DmsHQnlZnY7Z6rF3nHh3Es2bZ32l5U4N
	 jjizDI0eYvulRBzJrngu06QnCnj8sP5aCh18sVVLG2/3cKDUbqgIjcc2eBGxXg4GLa
	 zXFiUCVCxK3lmbSrRJJirT8tuKVNyXxY+irlBXgAlwXYW7Z4Vu0dlpr8Tvxqba2uvc
	 Mvf8mQ+vGx1Ww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: fw: add Google-ASUS TAS approved DMI match
Date: Mon, 21 Dec 2026 11:53:51 -0500
Message-ID: <20261221171316.1184659-316-sashal@kernel.org>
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

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

[ Upstream commit db96b53de2e04c67d8f28ab1c6fc67d53d1ea9cf ]

Some Google devices with ASUS board vendor need to be included in the
TAS approved DMI list so TAS policy is applied for this platform
combination.

Add a new GOOGLE-ASUS match entry using DMI_SYS_VENDOR=Google and
DMI_BOARD_VENDOR=ASUS in the approved list. This change only extends
platform coverage and does not alter existing matching behavior.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Assisted-by: GitHubCopilot:GPT-5.3-Codex
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260921233731.43ea7ba69e05.Ib2ec495e6dea3db1db783d43171505bd03d24cf6@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

All checks are done. This adds one DMI entry to iwlwifi's TAS approved
list. It applies cleanly to v7.3.6, and the same kind of change has been
taken into stable before.

## Phase 1: Commit message

- **1.1 Subject:** `wifi: iwlwifi: fw:`, verb "add". It adds Google
  systems whose board vendor is ASUS to the TAS (Time-Average SAR)
  approved DMI list.
- **1.2 Tags:** Author Pagadala Yesu Anjaneyulu (Intel). Reviewed-by
  Emmanuel Grumbach (Intel iwlwifi). Signed-off-by Miri Korenblit, the
  iwlwifi maintainer. There is a Link: to the patch msgid and an
  Assisted-by: GitHubCopilot tag. It has no Reported-by, Tested-by,
  Fixes: or Cc: stable.
- **1.3 Body:** Some Google systems with an ASUS board vendor need the
  TAS policy applied. The commit says it "only extends platform coverage
  and does not alter existing matching behavior".
- **1.4 Hidden fix?** It is not a code bug fix. It is a platform
  approval quirk: without it, these machines get TAS blocked in the US
  and Canada.

## Phase 2: Diff

- **2.1** One file (`fw/regulatory.c`), +6/-0, one entry added to the
  `dmi_tas_approved_list[]` table. No function logic changes.
- **2.2** Before: on a machine with SYS_VENDOR "Google" and BOARD_VENDOR
  "ASUS", `iwl_is_tas_approved()` returns false. Both
  `iwl_mvm_tas_init()` (`mvm/fw.c:1257`) and the mld TAS init
  (`mld/regulatory.c:569`) then add US and Canada to the TAS block list.
  After: TAS stays enabled in US/CA on that platform, using the BIOS TAS
  table.
- **2.3** Category: hardware/platform quirk (a DMI match table entry).
  It follows the existing "GOOGLE-HP" entry exactly: SYS_VENDOR "Google"
  plus BOARD_VENDOR "HP".
- **2.4** Obviously correct. Both fields must match, so only Google-
  branded ASUS boards are affected. There is no regression risk on other
  systems.

## Phase 3: Git history

- **3.1** The neighbouring GOOGLE-HP entry and the table itself come
  from ad5a85d8fdd34 ("prepare for reading TAS table from UEFI", v6.9
  cycle). The table has existed in this tree for many releases.
- **3.2** There is no Fixes: tag to follow.
- **3.3** The file's recent history has similar list additions:
  c5318e6e1c643 ("Add ASUS to PPAG and TAS list") and 71027eac55feb
  ("add XIAOMI to PPAG approved list"). This commit stands alone and
  does not depend on either.
- **3.4** The author regularly contributes regulatory/LARI/TAS code to
  iwlwifi (01f41f5fd823f, 974cbad4c86d6 and others).
- **3.5** No prerequisites. It is pure table data.

## Phase 4: Mailing list

- **4.1** Posted as `[PATCH iwlwifi-next 14/15]` on 2026-09-21 in the
  "iwlwifi: updates - 2026-09-21" batch. Lore shows no replies to patch
  14/15: no objections and no stable nomination.
- **4.2** Sent to linux-wireless, Cc the author and Emmanuel Grumbach.
  It was merged through iwlwifi, wireless-next, net-next and the
  "Networking for 7.4" pull.
- **4.3** No bug report linked.
- **4.4** The other 14 patches in the batch are unrelated. This entry
  does not depend on them.
- **4.5** Stable precedent: c5318e6e1c643 (the ASUS entry added to the
  same table) shipped in 6.12.58 and 6.17.8 (`stable-queue/releases/`).
  Nothing found for this specific commit.

## Phase 5: Code semantics

- **5.1/5.2** `iwl_is_tas_approved()` calls
  `dmi_check_system(dmi_tas_approved_list)`. Callers: `mvm/fw.c:1257`
  and `mld/regulatory.c:569`, both TAS init during firmware
  configuration, plus two debugfs readouts.
- **5.3/5.4** It runs at every firmware start or restart on Intel WiFi
  with TAS-capable firmware and a BIOS TAS table. No userspace trigger
  is involved; only the platform identity matters.
- **5.5** The same two-field pattern already exists as GOOGLE-HP in both
  the PPAG and TAS lists.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. The table and its consumers are present,
  and GOOGLE-HP is at line 164.
- **6.2** `git apply --check` succeeds with a -3 line offset. It applies
  cleanly.
- **6.3** No Google-ASUS entry exists in this tree.

## Phase 7: Subsystem

- **7.1** Intel WiFi driver (iwlwifi). IMPORTANT tier: widely used on
  laptops and Chromebooks.
- **7.2** Very active subsystem. This table is updated periodically as
  OEMs get certified.

## Phase 8: Impact and risk

- **8.1** Affects Google-branded systems with an ASUS board
  (Chromebooks) and Intel WiFi.
- **8.2** On those machines in the US or Canada, TAS is always disabled,
  on every boot.
- **8.3** Failure mode: TX power falls back to static SAR limits instead
  of the time-averaged policy the platform was certified for. That means
  reduced range and throughput. It is not a crash. Severity MEDIUM/LOW,
  but it is a functional difference users see.
- **8.4** Benefit: the platform behaves as certified. Risk: essentially
  zero, since it is a table entry that matches only this platform pair.

## Phase 9: Synthesis

**For backporting:**
- It is a DMI quirk entry in an existing driver table, the same kind as
  device ID and quirk additions.
- It is 6 lines of data and applies cleanly here.
- The same kind of change (ASUS in this table) was taken into 6.12.y and
  6.17.y.
- It was reviewed by the iwlwifi team and merged by the maintainer.

**Against:**
- No crash or security impact; the benefit is better TX power policy on
  one platform family.
- No bug report.

**Stable rules:**
1. Obviously correct: PASS, a pure table entry.
2. Real issue for users: PASS. TAS is blocked in US/CA on these
   platforms (from the code path in `mvm/fw.c` and `mld/regulatory.c`).
3. Important: borderline on its own, but it falls under the quirk
   exception.
4. Small and contained: PASS, +6 lines.
5. No new features or APIs: PASS. It is a platform allowlist entry for
   existing functionality.
6. Applies to the local tree: PASS.

**9.3 Exception category:** hardware/platform quirk (DMI match table
entry).

**9.4 Decision:** It qualifies under the quirk exception, carries no
regression risk, and matches what stable has already taken for this
table.

## Verification

- [Phase 1] Read the commit message: author Pagadala Yesu Anjaneyulu,
  Reviewed-by Emmanuel Grumbach, SoB Miri Korenblit, no Reported-by or
  Tested-by.
- [Phase 2] Read the diff and the local table (`regulatory.c:123-189`):
  one entry, same shape as GOOGLE-HP.
- [Phase 2/5] Read `iwl_is_tas_approved()` (`regulatory.c:347`) and its
  callers in `mld/regulatory.c:569` and `mvm/fw.c:1257`: when not
  approved, US and CA go on the TAS block list.
- [Phase 3] `git blame`: GOOGLE-HP and the table come from ad5a85d8fdd34
  (v6.9 cycle).
- [Phase 3] `git log` on the file: c5318e6e1c643 (ASUS) and
  71027eac55feb (XIAOMI) are similar list additions, both already in
  v7.3.
- [Phase 4] Lore (lei): patch 14/15 of the iwlwifi-next batch dated
  2026-09-21. No replies. Merged in "[GIT PULL] Networking for 7.4".
- [Phase 4] stable-queue: c5318e6e1c643 was released in 6.12.58 and
  6.17.8.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds (offset -3). No existing Google-ASUS entry.
- UNVERIFIED: which Chromebook models carry this DMI combination, and
  how large the real TX power difference is.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
index 1d6d38ee55b49..3ab383b569bc9 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/regulatory.c
@@ -167,6 +167,12 @@ static const struct dmi_system_id dmi_tas_approved_list[] = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
 		},
 	},
+	{ .ident = "GOOGLE-ASUS",
+	  .matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Google"),
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUS"),
+		},
+	},
 	{ .ident = "MSI",
 	  .matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
-- 
2.53.0

