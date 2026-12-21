Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873816;
	b=FI32gCjwPp5apTsB+EcLXlP6+sJ6h8FA1Y1m0ap7mfTq9rXqyjVYBSLUd5hi0uEhChxU
	 CAKkOZ5Bz6FsRnm8aL4Z3tm9PbgYp4WVe831y0z0u49dHDjF2oPt/PBNUTb2V67dSmt1e
	 uIgWjNY8/bgnOW8ueF5JDfhcJ+9k29EU3PtfxzCOFYkBFzeEQe1c+gptWfKa04ewTd/6U
	 Tr9C1qQTKGjKGdYQFkzuBECB7Fgd+dTRCG6EPb0uEj4SbxBJO1LrHUc5GSPaUdMNnU0JH
	 4djukA9oekqtk2SBIBAeZ9Hnc6fO6AhSjjjf5Y55W6uM3wST7AcnTubZdF1pI0mOWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=COdaWya+e+4WrSSrPCnXwCN4xJh5dT6tFUYsBtr28M8=;
	b=gn6qySyUpmStLqNZYi6TNVKWQNkWp55PdsPwrl21d1Rii2Y3zj6Pv7ID2c76nE3xwNqP
	 A+Wbo1wDnKclbdOtXN75J57ZOm2YKhr//3A0qfv3Q9rOyQ+h4GLOGq7PNuWTSvNka2oxd
	 uajbJHKvP0JJjXf3KJEPCHFMM/UDgYyAL/mqxixt6ic3k5EzxTCHapr3DCNRWHihow7k2
	 j45rRuXBjoroIXBx4rClst7+6u0KhRDpyta6Qt/ScZLtJZwNEDbuKNKF8q/WMjQ+sn6TU
	 MFFLR3+9WswyuT8P+wP0DIshgyA9S1Rm7VE4s3yy4+Q33of092RlRrJiXk5iyADkObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+L3zWWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D32606F649;
	Mon, 21 Dec 2026 17:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+L3zWWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B01E1F000DC;
	Mon, 21 Dec 2026 17:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873816;
	bh=COdaWya+e+4WrSSrPCnXwCN4xJh5dT6tFUYsBtr28M8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+L3zWWax02ELMJHUWpjl0xFf3WtI7cu7alYY1L80baAqwWKUvDiyeZm2dPBxCam1
	 uSMg38iM5M4Qh+g73N3xdv3W1m7iqkI5yg5xBtXlpDu56xWVboRf5miqd6lS3v/mUJ
	 zArqqfWjDxGS9ZyDesEvR5N1/MJkUC7uaKk0n7hxP4dyBmJ8owJGiebwoHTrTt2K6o
	 NG7VAmJ3eUjfkboQfcZQQPp/fRBo7s6g3oxGe7vHFRX26K2uQdq7Hjf6Fx5Iu/osX/
	 EqCP6IazIqfaYlngGHIFnYPweChuyZdDze4KQ2+yWzENAMORbZ7XB1whP1Qa/DOyV+
	 yBI+WyoBuBLGw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Suryansh Singh <technosfan14@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-wmi: Add Victus 15-fb3xxx support
Date: Mon, 21 Dec 2026 11:54:12 -0500
Message-ID: <20261221171316.1184659-337-sashal@kernel.org>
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

From: Suryansh Singh <technosfan14@gmail.com>

[ Upstream commit 955d32f51373828a6034a6d76eaef1857ff331d1 ]

The HP Victus 15-fb3xxx (board ID: 8DD0) uses the existing
OMEN v1 WMI interface (despite being a Victus model) but does not use
the standard EC thermal profile parameters.

Add the DMI board name to hp_wmi_feature_boards[] and map it to
omen_v1_no_ec_board_params.

This enables the existing board-specific handling for 8DD0,
including platform profile and fan control support.

Link: https://github.com/yunusemreyl/omen-space/issues/206
Signed-off-by: Suryansh Singh <technosfan14@gmail.com>
Link: https://patch.msgid.link/20260927095701.185772-1-technosfan14@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It adds one hardware ID to an
existing driver: a single DMI board-name entry ("8DD0", HP Victus
15-fb3xxx) that reuses a settings struct v7.3 already has.

## Phase 1: Commit message
- **1.1** Subsystem is `platform/x86: hp-wmi`. The verb is "Add":
  support for the HP Victus 15-fb3xxx (board 8DD0).
- **1.2** Tags: a Link to GitHub issue yunusemreyl/omen-space#206, the
  author's Signed-off-by (Suryansh Singh), a Link to the patch on lore,
  and Reviewed-by plus Signed-off-by from Ilpo Järvinen (the pdx86
  maintainer). There is no Reported-by, no Tested-by and no Fixes:.
- **1.3** The board uses the OMEN v1 WMI interface but has no EC
  thermal-profile offset. It is mapped to `omen_v1_no_ec_board_params`,
  which turns on platform profile and fan control.
- **1.4** This is not a hidden bug fix. It is a hardware-enablement
  table entry, the same kind of change as a device-ID addition.

## Phase 2: Diff
- **2.1** One file, `drivers/platform/x86/hp/hp-wmi.c`, with 4 lines
  added to the `hp_wmi_feature_boards[]` initializer. No code logic
  changes.
- **2.2** Before: 8DD0 matches nothing in the table, so
  `active_board_params` stays NULL. The board then gets no
  victus_s/omen-v1 platform profile and no fan control. After:
  `dmi_first_match()` returns the new entry and
  `setup_active_board_params()` sets `is_victus_s_board`.
- **2.3** Category (h), hardware enablement through a DMI match entry.
- **2.4** The change is obviously correct and can only affect machines
  whose DMI board name is "8DD0". The no-EC path is already handled:
  `platform_profile_victus_s_get_ec()` returns the cached profile when
  `ec_tp_offset == HP_NO_THERMAL_PROFILE_OFFSET`, so no EC register is
  read.

## Phase 3: Git history
- **3.1** The table and `omen_v1_no_ec_board_params` came in with
  08ecf6d131f38, 0687673b1aa02 and a7320d6eb9c42. All three are
  ancestors of v7.3.
- **3.2** No Fixes: tag, so there is nothing to follow.
- **3.3** This is a standalone v1 patch. Upstream the file has many
  sibling board additions (8D40, 8D42, 8A18, 8D3F, 8DE1, 8E41 and
  others).
- **3.4** The same author wrote 5848eb9130ed0 (the 8D88 board entry),
  which is in v7.3.
- **3.5** No prerequisites. The only difference from upstream is one
  context line. In the upstream parent, the next entry (8DD6) still
  carried the `omen_v1_no_ec_thermal_params` typo. This tree has the
  corrected value because ee02ed6308fbb is in v7.3.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds a single v1 posting
  (patch.msgid.link/20260927095701.185772-1-technosfan14@gmail.com).
  Ilpo applied it as-is, with no objections or NAKs.
- **4.2** It went to platform-driver-x86, with Hans de Goede and LKML on
  Cc, and was reviewed by the maintainer.
- **4.3** GitHub issue #206 shows a real 8DD0 owner (Victus 15-fb3xxx,
  Ryzen 7445HS) running mainline kernel 7.2.5. The issue itself is about
  the omen-space tool's RGB/ACPI errors, so it shows the hardware is in
  use but does not test this patch.
- **4.4** Standalone patch, not part of a series.
- **4.5** I did not search the stable list (see Verification).

## Phase 5: Code semantics
- **5.1–5.3** Only the table changes. It is read in
  `setup_active_board_params()`, which `hp_wmi_init()` calls once at
  module init. That selects which platform_profile and fan-control paths
  are used.
- **5.4** The effect is limited to boot or module load on 8DD0 machines.
- **5.5** The table already has five `omen_v1_no_ec_board_params`
  entries (8D41, 8D87, 8D88, 8DD6, plus the one at line 277), so this
  follows an established pattern.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. All the infrastructure is present, and
  8DD0 appears nowhere in `drivers/platform/x86/`.
- **6.2** `git apply` with full context fails on the 8DD6 context line.
  `git apply -C1` and `patch` succeed with fuzz 1, and the entry lands
  correctly between 8D88 and 8DD6.
- **6.3** 7.3.y already took the same kind of board addition:
  b49027f170171 ("Add OMEN board 8A17 thermal profile support").

## Phase 7: Subsystem
- Platform driver for HP laptops: peripheral criticality, but actively
  maintained with frequent board additions.

## Phase 8: Impact and risk
- **8.1–8.2** Only owners of the HP Victus 15-fb3xxx (board 8DD0) are
  affected.
- **8.3** Without the entry, those owners get no kernel platform-profile
  or fan control. That is missing hardware support, not a crash.
- **8.4** The benefit is moderate: a consumer gaming laptop that has a
  real user. The risk is close to zero, since the change is one DMI-
  gated entry using a params struct that already works on other boards.

## Phase 9: Synthesis
- **For:** it fits the device-ID / hardware-quirk exception, it is 4
  lines, it was reviewed by the maintainer, all infrastructure is in
  v7.3, and 7.3.y has already taken a sibling board addition.
- **Against:** it is enablement rather than a bug fix, it has no Tested-
  by, and it needs a one-line context adjustment to apply.
- **Stable rules checklist:**
  1. Obviously correct: PASS.
  2. Real user need: PASS (an 8DD0 owner exists).
  3. Important issue: PASS under the hardware-enablement exception.
  4. Small: PASS (4 lines).
  5. No new APIs: PASS.
  6. Applies here: PASS, with fuzz 1.
- **Exception category:** hardware ID / DMI entry added to an existing
  driver.

## Verification
- [Phase 1] Read the commit message and tags: no Fixes:, Reported-by or
  Tested-by; maintainer Reviewed-by present.
- [Phase 2] Read the diff: 4 added lines in `hp_wmi_feature_boards[]`.
  Read `setup_active_board_params()` and
  `platform_profile_victus_s_get_ec()`, which confirmed the no-EC offset
  is handled.
- [Phase 3] Found the upstream commit with `git log --grep` on
  origin/master: 955d32f51373 (in next-20261016). Confirmed with `merge-
  base --is-ancestor` that 08ecf6d131f38, 0687673b1aa02, a7320d6eb9c42,
  dcabd63cd12c1 and ee02ed6308fbb are all in v7.3.
- [Phase 3] `git log v7.3..HEAD` shows b49027f170171 (8A17 board entry)
  already in 7.3.y.
- [Phase 4] `b4 dig -a` found one v1 revision. Read the `b4 dig -m`
  thread: only the maintainer's "applied" reply, no concerns.
- [Phase 4] `gh issue view 206`: confirmed an 8DD0 owner on kernel
  7.2.5. The issue is about a userspace tool, not this patch.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git grep 8DD0` finds
  nothing. `git apply --check` fails, `-C1` succeeds, and `patch` on a
  scratch copy applied with fuzz 1 at the correct position.
- UNVERIFIED: I did not search the stable mailing list for earlier
  requests for this patch, and I did not compile-test the backport. It
  is a pure initializer entry using an existing symbol.

**YES**

 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 8c4706c261a65..1a597ad1478ae 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -344,6 +344,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D88") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DD0") },
+		.driver_data = (void *)&omen_v1_no_ec_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DD6") },
 		.driver_data = (void *)&omen_v1_no_ec_board_params,
-- 
2.53.0

