Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874673;
	b=YxEpnysN0nzj4IQCsFyvOB6HHlEBnfrNRuo9vUZ2O3/gn0H1BfV+usz6HWuxuZJOdFpx
	 cDCjO41XqS7ecFOQYvDTCV7fD+LV9NslmKMV1FWl+Ub+tKZ9xoNvgW21mFLUzGM/XrF/o
	 ftoG1OAhMyEEid/US0+IElJvL3Uh2VuM1epjcCVXiNTegdTykE7NcXqMfYC7Q/LxqbCi+
	 4xaUqwHOtwgIU7YdFPwptkqjs/oafQRn0pDfZs00xIrRgFcV/w3AYDx1pzMObYPNLJQUB
	 Yr+ZFOaQrb6ZVcOj4147UlHeVWhXIEAdVQ7ohRmC05v3N+KTLOfuMAUKqyUmUrhz6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MLsYFLUIj42ZfxEvBcEjpFirTeJu7cW0M4vXef0/5Lk=;
	b=lj6IdRGRwOcD168y/NP5oI6jba3e+NHgpq47+YuGCNBmLIGV2Taa9jWlUrjgr1AfoHBL
	 E55agLxbMtNGGh6YOGh16TknFbpD+GxKzyoZpP3yVEdjYr4nAjDPJsF9uXaAKFyHb/62U
	 /MA9No9Ie9MACfWxBIYmm3xycA6Olhu1tDhRvMiJXlqvxCHbgqVRmFn9wYR3zn+j5fAU6
	 QJTQeye6GJFYEYOfNCjFOCggKZQFsQRoVx0bLWhDnZX/BJBt3WTAKS02IwTm96uogYXYh
	 s+ALi+8DbteOocTnugPsGu/yz6DWjYyBqCvtw1ro6YPNSW9byGCCa+A+UpLTPzhiTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBAQSM6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBA606A333;
	Mon, 21 Dec 2026 17:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBAQSM6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718721F000DD;
	Mon, 21 Dec 2026 17:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874673;
	bh=MLsYFLUIj42ZfxEvBcEjpFirTeJu7cW0M4vXef0/5Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DBAQSM6huPs2nN+7+ndgCW+8VJ3rcBXCb3Er+USFQHB9GJItszN2VUo5ZPHfcoqH9
	 zOIi+ZyHs4H+/KdstxEIVbJrJYMQq+sI9IvYWEvslUJWKlkY1BEUCXbX9Sso3BMuIz
	 PWmjtfkHAN7UWhWXFfFN7kHcNv1vzEXVGNHcDFzUwT4iF9ymAFwQmXQ1mFX9jMJg9O
	 juUc5QwwrXU2ib843KGxw7I/+SG6CaBd+iXZaSBrOACTNDiaznr+Cpqi/W6f0alXMu
	 ozp6l3MhTOCrFKLrCddCpuuqBA4ktSlefQZs6nRxgzSVCO3LIgaX20sgqbb4zpLj9l
	 ONlh1sU8tQiag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: amd: yc: Add DMI quirk for MSI Alpha 17 C7VF
Date: Mon, 21 Dec 2026 12:01:54 -0500
Message-ID: <20261221171316.1184659-799-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit fcea06d4598ed7072dc201bd659a2f253a514fb6 ]

The DMIC does not work on the MSI Alpha 17 C7VF because the ACP6x
machine driver lacks a matching DMI quirk. Add the DMI entry so the
driver binds correctly and the DMIC is functional.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222112
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261016124030.664895-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ASoC: amd: yc: Add DMI quirk for MSI Alpha 17 C7VF
(upstream fcea06d4598ed)

### Phase 1: Commit message
- **1.1** Subsystem `ASoC: amd: yc`. Verb "Add". The patch adds a DMI
  quirk so the internal digital microphone (DMIC) works on the MSI Alpha
  17 C7VF.
- **1.2** Tags:
  - `Closes:` bugzilla.kernel.org #222112, a user-filed report.
  - Author Zhang Heng (Kylin), with a Signed-off-by.
  - Applied by Mark Brown, the ASoC maintainer.
  - `Link:` to patch.msgid.
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable tags (missing
    Fixes:/Cc: stable is expected for these candidates).
- **1.3** Bug: the laptop's internal microphone does not work, because
  the ACP6x machine driver only binds through a DMI match on this
  machine. Symptom: no internal mic.
- **1.4** This is a hardware quirk addition, not a hidden fix.

### Phase 2: Diff
- **2.1** One file, +7/-0, one new entry in the `yc_acp_quirk_table[]`
  initializer.
- **2.2** Before: `dmi_first_match()` finds nothing for this machine. If
  ACPI does not set the driver data either, `acp6x_probe()` returns
  -ENODEV. After: the entry sets `acp6x_card` as driver data and the
  card registers.
- **2.3** Category (h): DMI quirk table entry.
- **2.4** The change is obviously correct. It is the same shape as the
  dozens of entries around it, and the same as the sibling "Bravo 15
  C7VF" entry. It only takes effect when both the board vendor and the
  product name match. Regression risk is close to zero.

### Phase 3: Git history
- **3.1** The quirk table and probe logic have been in the tree since
  v5.x. The neighbouring MSI entries come from c6dce23ec993f (Bravo 15
  C7VF, v6.8) and 0e60d96616640 (Bravo 15 C7VE, in this tree).
- **3.2** No Fixes: tag. This is a quirk addition.
- **3.3** The file sees steady quirk additions, and many are already in
  7.3.y (b2249e3dd6050, d0cb7a7b2a490, d395e1b62d969, …). The patch is
  standalone.
- **3.4** The same author also wrote the sibling quirks 5195b34346115
  (Crosshair A17), 9080b18ad561a and dfab155ecc7b2. None of them is a
  prerequisite.
- **3.5** No dependencies. `git apply --check` of the upstream patch on
  v7.3.6 succeeds cleanly. The context in the shown diff includes the
  Crosshair A17 entry, which this tree lacks, but that is outside the
  3-line patch context.

### Phase 4: Mailing list
- **4.1** `b4 dig -a`: a single v1 posted on 2026-10-16. A b4-ty
  "applied" reply from the maintainer was found. No NAKs were seen.
- **4.2** Applied by Mark Brown, the ASoC maintainer.
- **4.3** The bug is in bugzilla #222112. I did not fetch it
  (UNVERIFIED), and the verdict does not depend on it.
- **4.4/4.5** Standalone single patch. No stable-specific discussion was
  checked.

### Phase 5: Semantics
- **5.1–5.4** `acp6x_probe()` calls
  `dmi_first_match(yc_acp_quirk_table)` (line 979). If it gets a match,
  it sets driver data and calls `devm_snd_soc_register_card()`. If not,
  and ACPI did not provide a card, it returns -ENODEV. This runs once at
  platform device probe.
- **5.5** There is no existing "Alpha" entry, so no substring match
  already covers this machine. The same pattern is used for many other
  MSI Ryzen 7000-series laptops.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The table and probe code are present.
- **6.2** The patch applies cleanly (verified).
- **6.3** The quirk is not already here.

### Phase 7: Subsystem
The AMD ACP6x (Yellow Carp/Rembrandt) audio machine driver is a
peripheral, laptop-specific driver. It is under active maintenance,
mostly through quirk additions.

### Phase 8: Impact and risk
- **Affected users:** owners of the MSI Alpha 17 C7VF.
- **Trigger:** every boot on that laptop.
- **Failure:** the internal mic does not work at all. That is a
  functional hardware failure with medium severity.
- **Benefit:** high for the affected users.
- **Risk:** essentially zero. The change is a 7-line data-only table
  entry matched on an exact vendor and product name.

### Phase 9: Synthesis
- **For:** this is a standard hardware quirk (an exception category), it
  has a user bug report, the maintainer applied it, it applies cleanly,
  and similar entries are routinely backported to 7.3.y.
- **Against:** none.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (bugzilla report).
  3. Important: PASS, under the hardware-quirk exception (a broken mic).
  4. Small: PASS (+7 lines).
  5. No new API: PASS.
  6. Applies: PASS.

### Verification
- [Phase 1] Read the upstream commit fcea06d4598ed. Tags are Closes:
  bugzilla 222112 and the SoBs of Zhang Heng and Mark Brown.
- [Phase 2] The diff adds one DMI entry to `yc_acp_quirk_table`, +7
  lines.
- [Phase 3] `git blame` shows the adjacent MSI entries come from
  c6dce23ec993f (v6.8) and 0e60d96616640 (in tree). `git log` shows
  frequent quirk additions to this file in 7.3.y.
- [Phase 3] 5195b34346115 and cadc502ad7ec4 are not in the tree, and
  neither is needed.
- [Phase 4] `b4 dig -c fcea06d4598ed -a` found a single v1 with a b4-ty
  applied reply.
- [Phase 5] Read `acp6x_probe()`. The DMI match decides whether the card
  registers when ACPI does not provide it.
- [Phase 5] `grep` finds no existing "Alpha" or matching entry in the
  table.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` of the
  upstream patch: clean.
- UNVERIFIED: the contents of bugzilla #222112 (not fetched).

This is a trivial, data-only DMI quirk that makes the internal mic work
on an existing laptop supported by an existing driver. It falls in the
hardware-quirk exception and applies cleanly to this tree.

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 81124d0a0e5aa..4a5a05877ce67 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -535,6 +535,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VF"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Alpha 17 C7VF"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

