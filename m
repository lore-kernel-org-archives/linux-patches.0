Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874191;
	b=xpf5WzrG/33woL1RilzxkfARYk6x0TCHetMYonuVGXyDWF1mE2ls9zYcdcENI8zTMTjc
	 t4hu2cgWYbml4ROZMf1z5XhtRfyPqeA6eOfFqJPKkdc0c34YHQa7N97Nw/7my0KPvmPwZ
	 lqLlwcIWTUAz5t0/ujwRV0NAP+5Zbg/6SUubXu/tbvpz0Fx+X94NZhTAQgojJZBNsbxv6
	 1sNRjHYlnYDuqmjRpF4ZrxogBzBNEW449aC0BdGfMuNv5T2F8+QM5g30xiUtoYg4AtBNP
	 h2s+Ijs5a60Nqnipw84BNB6p9qPuCYu8gYjDIlkOLoPS+1O6LEvcaRYfT1p5V4zOKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=xRdKJcCKe04KWwsZjoSDhFb3HvS6st6ax1RcCouPMt0=;
	b=JBawhc2Sc1cAF16/W1p3hq4XhjA3xIvsMZCMIHhc22flQ1v4SjtHVe2Hc8gOUkR8Jcn5
	 sZptMWDE+Ez8K03fAiPlb7pTggndpo73tE3LwPSWUBZnKVXrc+v1IcnbB7KPTc/2Vxj9Y
	 v2eGDRCZuoc5g8Auc5ceVXo/je8Rp3HPR9IeWIO7mj58PrUoAtCUTgs+puqsjiE6ub7wr
	 KDh8FPFn0YtjrnFHLQogucy2c/+KBQ1l4LgOvxCcpLomL9B1yw/99s3pd0eKggfnwfId6
	 fU8T+8PsPEtoI/WRhHy6h0Egw+5PM5CyXbil7bofFjm74homHLai6BpJ3qKcLbMY2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/fjVFna";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9748606DA78;
	Mon, 21 Dec 2026 17:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/fjVFna
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB24E1F000DA;
	Mon, 21 Dec 2026 17:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874190;
	bh=xRdKJcCKe04KWwsZjoSDhFb3HvS6st6ax1RcCouPMt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/fjVFnaUT/SFlO/QDihNYWkQjXYpLqNzbJ3aYImPobv5+eM3n01h0OYogFO9T8xF
	 ZPOGi49OthPLCF94GH9EbWlrJ3hdf+igi2E0MIC8d79vJI/zoidENgaVmynYmjowZY
	 vSnk7NBim8A8JHCuhJmM8wJonnGBzRm0ElzYrAfp7d2S9KPqf49nuhvh8ir9/rkZip
	 H+ZvhmP1LQPXLqjP5/gQN/QAob1wP6xPHDUfrSMvlgV7oyzUQ9E5E0bhmoLV5N5DIF
	 22+w8mt4wWVpqlUNWRWwXKR3n6jn+4U4Wi+5SKzsBybeN4JaC9QzfyIBehv4YODV05
	 ZkulzggEMgEsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexey Subbota <subbota-job@yandex.ru>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: msi-ec: Add MSI Creator Z16 A11UE EC firmware
Date: Mon, 21 Dec 2026 11:57:23 -0500
Message-ID: <20261221171316.1184659-528-sashal@kernel.org>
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

From: Alexey Subbota <subbota-job@yandex.ru>

[ Upstream commit 68f1b80d34d3a3d47d4de704485c071a6c29d023 ]

Add EC firmware version 1571EMS1.106 (MSI Creator Z16 A11UE) to the
list of firmwares handled by CONF14. The EC register layout matches
CONF14 field for field (verified against the out-of-tree msi-ec
configuration for this firmware, where it is part of CONF_G2_10).

Tested on a Creator Z16 A11UE with this driver built against
7.2.9: the module loads, charge_control_start_threshold and
charge_control_end_threshold read the values set by the EC, and
writing charge_control_end_threshold is applied and reads back.

Assisted-by: LLM
Signed-off-by: Alexey Subbota <subbota-job@yandex.ru>
Link: https://patch.msgid.link/20261013212228.17349-1-subbota-job@yandex.ru
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y (verdict YES). It is a one-line
firmware ID addition to a table that already exists in this tree.
Without it the driver refuses to load on the MSI Creator Z16 A11UE.

## Phase 1: Commit message
- **1.1 Subject:** `platform/x86: msi-ec:`. The verb is "Add": it adds
  firmware `1571EMS1.106` to the list that uses the existing CONF14
  register layout.
- **1.2 Tags:**
  - Signed-off-by: Alexey Subbota (author).
  - Reviewed-by and Signed-off-by: Ilpo Järvinen, the pdx86 maintainer.
  - Link: patch.msgid.link/20261013212228.17349-1-subbota-job@yandex.ru.
  - Assisted-by: LLM.
  - There is no Reported-by, Fixes or Cc: stable.
- **1.3 Body:** The author says the EC register layout matches CONF14
  field for field, checked against the out-of-tree msi-ec config
  (CONF_G2_10). They tested it on the real laptop with the driver built
  against 7.2.9: the module loads, the charge thresholds read back, and
  a written end threshold takes effect.
- **1.4 Hidden bug fix?** Not a bug fix in the usual sense. It belongs
  to the device-ID / hardware-enablement exception: without the entry
  the driver will not load on this machine.

## Phase 2: Diff
- **2.1:** One line added to `ALLOWED_FW_14[]` (a `__initconst` string
  array) in `drivers/platform/x86/msi-ec.c`. No function changes.
- **2.2:** `load_configuration()` (`msi-ec.c:1399`) checks the EC
  firmware string against each `CONFIGS[i]->allowed_fw` with
  `match_string()`. If nothing matches it returns `-EOPNOTSUPP` and
  `msi_ec_init()` fails. After the change, this firmware selects CONF14
  and the module loads.
- **2.3:** Category (h): a hardware ID table entry.
- **2.4:** Obviously correct. The only machines affected are ones whose
  EC reports exactly `1571EMS1.106`. Every other machine behaves as
  before.

## Phase 3: Git history
- **3.1:** CONF14 and `ALLOWED_FW_14` are present in v7.3.6 (`msi-
  ec.c:1134` and `:1142`). The Raider A18 entry (27ef0cdcdc208) is
  already in the list, and that commit is in v7.3.
- **3.2:** There is no Fixes: tag, so there is no original buggy commit
  to trace.
- **3.3:** Recent mainline commits to this file are similar firmware
  additions (c61adb22fef8a Katana 15 B13VFK to FW_10, 81eb2b361ebf8 GL65
  to FW_1) plus a71b8f... (charge-threshold fix, already here as
  df9025ae12811). Each is independent; this commit is standalone.
- **3.4:** The author is a one-off contributor. The patch went through
  the subsystem maintainer.
- **3.5:** No dependencies. `git apply --check` against this tree
  succeeds, with hunk #1 at offset -2.

## Phase 4: Mailing list
- **4.1:** `b4 dig -a` finds a single version, v1 (2026-10-14). The
  thread has exactly two messages: the patch and Ilpo's reply (b4-ty
  "applied" message). No NAKs and no concerns raised.
- **4.2:** Ilpo, the pdx86 maintainer, reviewed and applied it.
- **4.3:** There is no separate bug report; the author's own hardware
  test is the evidence.
- **4.4:** Not part of a series.
- **4.5:** The thread contains no mention of stable.

## Phase 5: Code semantics
- **5.1–5.3:** The only consumer is `load_configuration()`, called once
  from `msi_ec_init()` at module init. The whole array is `__initconst`
  and is freed after init.
- **5.4:** It is reached on module load. The module autoloads through
  `MODULE_DEVICE_TABLE(dmi, msi_dmi_table)` on MSI machines.
- **5.5:** The pattern is the same as the other `ALLOWED_FW_*`
  additions.

## Phase 6: Local tree
- **6.1:** The tree is v7.3.6 (Makefile 7.3.6). The CONF14 table exists
  here.
- **6.2:** It applies cleanly (offset -2 lines).
- **6.3:** `1571EMS1.106` is not in the tree yet.

## Phase 7: Subsystem
- **7.1:** `drivers/platform/x86` laptop EC driver. Peripheral: it only
  affects MSI laptops.
- **7.2:** The file is active, but most changes are table additions.

## Phase 8: Impact and risk
- **8.1:** Only Creator Z16 A11UE owners with EC firmware
  `1571EMS1.106`.
- **8.2:** Triggered on every boot on that laptop.
- **8.3:** Without the entry, the driver refuses to load. Charge
  thresholds, fan and shift modes, webcam block, cooler boost and the
  LEDs are all unavailable. Severity is MEDIUM: missing hardware
  support, not a crash.
- **8.4:** Benefit is moderate for affected users. Risk is close to
  zero: one string in an init-only table. The trade-off clearly favours
  backporting.

## Phase 9: Synthesis
- **9.1 For:** classic hardware-ID table addition; tested on the real
  hardware; reviewed by the maintainer; one line; applies cleanly;
  sibling firmware additions to the same file were in v7.3. **Against:**
  none of substance. **Unresolved:** I have not independently checked
  the register-layout claim; the author's hardware test supports it.
- **9.2 Stable rules:**
  1. Correct and tested: PASS (hardware tested).
  2. Real user issue: PASS (driver does not load on this laptop).
  3. Importance: PASS through the device-ID exception.
  4. Small: PASS (one line).
  5. No new features or APIs: PASS (existing config).
  6. Applies here: PASS.
- **9.3 Exception:** Device ID / quirk table addition to an existing
  driver.

## Verification
- [Phase 1] Read the commit message from `git show 68f1b80d34d3a`: tags
  are author SoB, Reviewed-by and SoB from Ilpo Järvinen, and a Link. No
  Reported-by or Fixes.
- [Phase 2] Read `load_configuration()` at `msi-ec.c:1399-1430`: an
  unmatched firmware returns `-EOPNOTSUPP` and `msi_ec_init()` fails.
- [Phase 3] `git merge-base --is-ancestor`: 27ef0cdcdc208 and
  0b30e6e583b29 (earlier firmware additions) are in v7.3. df9025ae12811
  is in v7.3..v7.3.6.
- [Phase 3] `git log master -- drivers/platform/x86/msi-ec.c`: upstream
  commit is 68f1b80d34d3a; the sibling commits c61adb22fef8a and
  81eb2b361ebf8 are independent.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -m`: two messages (patch and
  Ilpo's reply), no stable mention, no objections.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git format-patch | git
  apply --check`: applies, hunk at offset -2.
- UNVERIFIED: that the Z16 A11UE EC layout matches CONF14 exactly. I
  relied on the author's statement and their test report.

**YES**

 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 86d4880474ad6..5247c25fcdf69 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1134,6 +1134,7 @@ static struct msi_ec_conf CONF13 __initdata = {
 };
 
 static const char * const ALLOWED_FW_14[] __initconst = {
+	"1571EMS1.106", // Creator Z16 A11UE
 	"1824EMS1.108", // Raider 18 HX AI A2XWJG (MS-1824)
 	"182LIMS1.108", // Vector A18 HX A9WHG
 	"182LIMS1.111", // MSI Raider A18 HX A9WJG / Vector A18 HX A9WHG
-- 
2.53.0

