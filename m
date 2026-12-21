Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874317;
	b=YnpR3om0g9A9z3pMKF+GdH0qQ+dtUrjzVfGwji+w+xyI/1OreQpU2PECbn+VmDLRzc37
	 69eZOu5RY4Uv+CMzmTstjXldA/AOUN+gtTFYuh3XmUwpeELjjL+t10krBMSHtRuuB4h7l
	 T2lpnpL14zqG1I/3COXz3SsiZLh3g9BcMN6DBjazIIF3bT+BTvew8BqBAsKnMwf3k2miB
	 CkBp1hpH0BX8yRXvcAXbKu5e6RHSMSAjfjpYEtX4lybHSaP5TL5779n2G+veV+DYp/eSZ
	 QVpUr8QMFhldaaX0CkfCx/yBl4Fdhbl9TqyYtp0tOCf0459+Sdi9nQ0k9HvyQCRptqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=zNABBhqUUFPXoILiCJRnsBB0EpN4ziK9VDk5lHkyUVw=;
	b=5StJH9W179b//aYbCo9e0r67lfWpM0vTMGi+UPZgyEOXZvub2nMgTarMP+d8ecNHphre
	 zz44hi7rfyXoQN7eyFmhKXWNpDAQLKsVgdzk8MOA9e1zb8xDA64oWCXILcKnVEuBu28wa
	 zeHi3FxGSdzfDHA+7nry65J+ngYzyfTb8XGza07E57CKxqPwKpJsRUlyGM7feN9pgQtUM
	 WKPSlgectHdbpkR0j58LiuphpxDuQDvS15eklDUfTiqMr0jcywTJnAEE/yM7gNeMohQD8
	 baFolzB9PwvgJiAONwzEcZZOGjoem5G33pp5+V6Uzd+NQkTSgnSAf1hLligoBabG7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Smdz+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B1A607A8EC;
	Mon, 21 Dec 2026 17:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+Smdz+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F111F000D9;
	Mon, 21 Dec 2026 17:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874316;
	bh=zNABBhqUUFPXoILiCJRnsBB0EpN4ziK9VDk5lHkyUVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+Smdz+M0GNFI0zSaRguzee+BmRL8PpV+b8qg7wOREJV2vbYaNiFB5Og2MWZCSYq7
	 AYBiDMqtuUN7/yEZy5PyFN44vtGmQSPPVmYFcaqCRHcrBfv5fWljgIIN7fs+kTDrEn
	 cQpqfafyus+/F0x+ePc7cpV7N8Is7ss7BYwyOrPLXuZuPMgjS6W966DX8Ok3qJ1ewI
	 35nF+nEnZ9+ISzpVsPjei2ZEWlufdzhXOdZgtB5mn7tsZpX4tz56nz7qVEXsmS4omK
	 4rWsqlL4aEae1PnrG8SktxI/veEpV0SncHWPjveiweVobSQumWtWV0LsecBpLjB/vg
	 x0fBzSoZkdM3w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nikolay Plastinin <plaztininikolai@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	corentin.chary@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	acpi4asus-user@lists.sourceforge.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] platform/x86: asus-nb-wmi: add tablet mode quirk for ROG Flow X13 GV302X
Date: Mon, 21 Dec 2026 11:58:32 -0500
Message-ID: <20261221171316.1184659-597-sashal@kernel.org>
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

From: Nikolay Plastinin <plaztininikolai@gmail.com>

[ Upstream commit df1e0e62030849c5929d0e0cc13f21864fbeefd4 ]

The 2023 ROG Flow X13 (GV302X*) is a 360-degree convertible like the
GV301, but the existing "GV301" DMI entry does not match it, so the
driver does not register SW_TABLET_MODE and the desktop does not switch
to tablet mode when the screen is folded back.

With asus_nb_wmi.tablet_mode_sw=3 (lid-flip-rog) the "Asus WMI hotkeys"
input device reports SW_TABLET_MODE on every fold and unfold, so apply
quirk_asus_tablet_mode to GV302X* too. Apart from the tablet switch this
quirk is the same as quirk_asus_unknown, which these models get today.

DMI product name of the tested machine: "ROG Flow X13 GV302XV_GV302XV".

Tested on GV302XV.

Signed-off-by: Nikolay Plastinin <plaztininikolai@gmail.com>
Link: https://patch.msgid.link/20260924-gv302-tablet-v1-1-a45dd3a383f1@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES for 7.3.6.** This is a 10-line DMI quirk entry for a
convertible laptop that the driver already supports. It is the same kind
of entry the stable trees have taken for this laptop family before. It
applies cleanly with a 4-line offset and has no dependencies.

## Phase 1: Commit message

- **1.1** Record: subsystem `platform/x86: asus-nb-wmi`; verb "add"; it
  adds a tablet-mode quirk for the ROG Flow X13 GV302X.
- **1.2** Record: tags are Signed-off-by from the author (Nikolay
  Plastinin), Reviewed-by and Signed-off-by from Ilpo Järvinen
  (platform/x86 maintainer), and a Link to patch.msgid.link. There is no
  Fixes:, Reported-by:, Tested-by: tag or Cc: stable.
- **1.3** Record: the bug is that the existing `"GV301"` DMI substring
  doesn't match the 2023 GV302X. That model falls through to
  `quirk_asus_unknown`, so SW_TABLET_MODE is never registered and the
  desktop doesn't switch to tablet mode when the screen is folded back.
  The author confirmed the hardware works with `tablet_mode_sw=3` and
  tested on a GV302XV. No kernel versions are mentioned.
- **1.4** Record: this is not a hidden fix. It is openly a hardware
  quirk, one of the exception categories.

## Phase 2: Diff analysis

- **2.1** Record: one file, `drivers/platform/x86/asus-nb-wmi.c`,
  +10/−0, all in the `asus_quirks[]` table. Single-file, surgical.
- **2.2** Record: before, GV302X* machines get `quirk_asus_unknown`
  (`wapf=0`, `wmi_backlight_set_devstate=true`). After, they get
  `quirk_asus_tablet_mode` (`wmi_backlight_set_devstate=true`,
  `tablet_switch_mode=asus_wmi_lid_flip_rog_devid`). The only change in
  behaviour is the tablet switch.
- **2.3** Record: category (h), a DMI quirk table entry.
- **2.4** Record: obviously correct. `dmi_check_system()` stops at the
  first match whose callback returns 1. I checked every earlier
  `DMI_PRODUCT_NAME` string in the table and none is a substring of "ROG
  Flow X13 GV302XV_GV302XV", so the new entry is what matches. If the
  firmware ever lacked the dev-id, `asus_wmi_tablet_sw_init()` only logs
  `dev_err` and skips the switch; it does not fail probe. Regression
  risk is close to zero.

## Phase 3: Git history

- **3.1** Record: the neighbouring entries are e397c3c460bf38 (GV301,
  2022), e352d685fde427 (broadened to "GV301", v6.3) and 4106a70ddad57e
  (GV601V, v6.6). The `lid_flip_rog` support has been in the tree since
  2022.
- **3.2** Record: there is no Fixes: tag. The underlying gap is missing
  hardware support, not a regression.
- **3.3** Record: upstream it is df1e0e6203084 on origin/master. The
  nearby commits aa5e0d0fa3cce (ProArt PX13 quirk) and f1a7b185f9854
  (comment typo) are not in 7.3.6 and are not prerequisites; aa5e0d0
  only shifts the line numbers. It is standalone, not part of a series.
- **3.4** Record: the author is a first-time contributor. Ilpo, the
  maintainer, reviewed it and applied it.
- **3.5** Record: dependencies are `quirk_asus_tablet_mode`,
  `dmi_matched` and `asus_wmi_lid_flip_rog_devid`, all present in this
  tree. It applies standalone.

## Phase 4: Mailing list

- **4.1** Record: `b4 dig -a` shows a single v1 at https://patch.msgid.l
  ink/20260924-gv302-tablet-v1-1-a45dd3a383f1@gmail.com. The author
  followed up to say the patch was written with AI assistance and that
  they reviewed it and tested it on their GV302XV. Ilpo then applied it
  to review-ilpo-next. There were no NAKs or objections, and nobody
  nominated it for stable.
- **4.2** Record: Corentin Chary, Luke D. Jones, Denis Benato, Hans de
  Goede, Ilpo Järvinen, platform-driver-x86 and LKML were all on Cc.
- **4.3** Record: there is no separate bug report; the author is the
  affected user.
- **4.4** Record: a separate, unrelated HID patch from the same author
  exists ("HID: asus: report the airplane mode key on ROG Flow X13"). It
  is not a dependency.
- **4.5** Record: a lore search for GV302X found no stable-list
  discussion.

## Phase 5: Code semantics

- **5.1** Record: no functions change; only the table does.
- **5.2–5.4** Record: `asus_nb_wmi_quirks()` runs
  `dmi_check_system(asus_quirks)` at probe. The matched quirk reaches
  `asus_wmi_input_init()`, which calls
  `asus_wmi_tablet_sw_init(ASUS_WMI_DEVID_LID_FLIP_ROG,
  NOTIFY_LID_FLIP_ROG)`. This runs on every boot of a GV302X; it is not
  userspace-triggerable.
- **5.5** Record: GV301, GV601R and GV601V use the identical pattern.

## Phase 6: Local tree

- **6.1** Record: the tree is v7.3.6. The table, the quirk struct and
  the lid-flip-rog support are all present, and there is no GV302 entry,
  so the gap exists here.
- **6.2** Record: `git apply --check` succeeds with "Hunk #1 succeeded
  at 499 (offset -4 lines)".
- **6.3** Record: no other fix for GV302X exists in this tree.

## Phase 7: Subsystem

- **7.1** Record: platform/x86 ASUS laptop driver; PERIPHERAL, limited
  to one laptop model.
- **7.2** Record: actively maintained, with steady quirk additions.

## Phase 8: Impact and risk

- **8.1** Record: only ASUS ROG Flow X13 2023 (GV302X*) owners are
  affected.
- **8.2** Record: it affects every boot of that machine.
- **8.3** Record: the failure is functional: a convertible laptop never
  enters tablet mode (no on-screen keyboard, no auto-rotate or input
  changes). Severity is MEDIUM, but this is exactly what hardware quirks
  exist to fix.
- **8.4** Record: benefit is moderate for owners of this laptop; risk is
  close to zero (a DMI-gated table entry, nothing else matches it, and a
  missing dev-id fails gracefully).

## Phase 9: Synthesis

- **9.1 For:** a DMI quirk entry following the existing GV301/GV601
  pattern, tested on real hardware, reviewed by the maintainer, applies
  cleanly, no dependencies. Earlier Flow tablet-mode quirks were taken
  into stable: the GV301 broadening in 6.1.26 and 6.2.13, and GV601V in
  6.1.56 and 6.5.6.
  **Against:** no crash or corruption; the effect is only functional.
  **Unresolved:** none that matter.
- **9.2** Stable rules checklist:
  1. Obviously correct and tested: PASS.
  2. Real bug: PASS.
  3. Important issue: PASS via the hardware-quirk exception.
  4. Small: PASS (10 lines).
  5. No new feature or API: PASS.
  6. Applies here: PASS.
- **9.3** Exception category: hardware quirk / DMI match for an existing
  driver.
- **9.4** Decision: YES.

## Verification

- [Phase 1] Read the upstream commit df1e0e6203084: tags as listed, no
  Fixes:/Reported-by:.
- [Phase 2] `sed` of asus-nb-wmi.c: confirmed that
  `quirk_asus_tablet_mode` differs from `quirk_asus_unknown` only in
  `tablet_switch_mode`, and that `asus_nb_wmi_quirks()` defaults to
  `quirk_asus_unknown`.
- [Phase 2] grep of every `DMI_PRODUCT_NAME` in the table: none is a
  substring of "ROG Flow X13 GV302XV_GV302XV".
- [Phase 2] Read `asus_wmi_tablet_sw_init()` (asus-wmi.c:722): failure
  only logs `dev_err`.
- [Phase 3] `git blame` of lines 490–520: GV301/GV601 entries from
  e397c3c460bf38, e352d685fde427 (v6.3) and 4106a70ddad57e (v6.6).
- [Phase 3] `git log origin/master -- asus-nb-wmi.c`: aa5e0d0fa3cce and
  f1a7b185f9854 sit between this tree and the commit; neither is needed.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -w`: maintainers and lists
  Cc'd. Thread mbox: author's AI-assist and tested note, Ilpo's applied
  message, no objections.
- [Phase 4] `lei q 's:GV302X'`: only this patch and the unrelated HID
  patch; no stable discussion.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds at offset −4.
- [Phase 9] stable-queue `releases/`: GV301 quirk patches in 6.1.26 and
  6.2.13, GV601V in 6.1.56 and 6.5.6 (precedent).

**YES**

 drivers/platform/x86/asus-nb-wmi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/asus-nb-wmi.c b/drivers/platform/x86/asus-nb-wmi.c
index 5f8cdd92aa59d..2d29530564dd2 100644
--- a/drivers/platform/x86/asus-nb-wmi.c
+++ b/drivers/platform/x86/asus-nb-wmi.c
@@ -503,6 +503,16 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_tablet_mode,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ROG FLOW X13",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			/* Match GV302X* */
+			DMI_MATCH(DMI_PRODUCT_NAME, "GV302X"),
+		},
+		.driver_data = &quirk_asus_tablet_mode,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "ASUS ROG FLOW X16",
-- 
2.53.0

