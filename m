Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873581;
	b=YNAR2MxPdmTrp6T6ef7fNElps8E1DGVyDy3EAk5iRqjwLX2GuyXoboo3g34go98qn5ir
	 UwTOLQYXnjR1pt1qBleO8z33v1z+e79YW3QI1dqbnxeGsV3y0mn77UQOQG6/JIAbnnG2H
	 cwScX67N+gvcGXkIGz2SFo6dfTtoNySGhR2rLALEJHfsJ49Y63Rad4O0GyFHIAqdkmx4G
	 g1jLlngUn5fDVFYjzkrUD1Bs/K5sNEJHGGadw4jaRYrxdI8M86nPORMMgyiZLuWisof4f
	 clp8tJAnFt8+z3upUwvT4/VKewCNV/50Rvp+jFjCqVnmTRUBDwz3yohHR/iPHN9fGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DOXAOfzIkmuDponGbUSdi17uFuTpo+8R5Qdmadhylos=;
	b=CeZy/9K/Z8YnqGfy8lTkkeCt3Y0fPhu/BVRcATqKH+yOmZpoTLR6sgosJ91W0NxiJNgB
	 LbkpDB94M4haW1ziGjiExbt+L4c/vS1JKTAPBC4S2uJFllzPFl36veYPfn7W2IcD8I0WG
	 7HMOrKoOQMn09xYL98O/ZGK0zLHIaGjFebxeU81stGzGCVVPvukcIRh1vcz9bIDXFjGuX
	 Hlaz2S39965TKuTs1MZcP4ss9w7GmyhnxGNO8OAuSyPj5zWaz0lMfoUbiX1CGBJyBPSzS
	 YdEtrGPNsXVsPnkrJWmalbdIySO65TSHbHWxD4EaHJqOgQkIWQ4nQ9dYzgZxWHr9mEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn2GWVGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10882607840F;
	Mon, 21 Dec 2026 17:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn2GWVGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365551F000DD;
	Mon, 21 Dec 2026 17:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873580;
	bh=DOXAOfzIkmuDponGbUSdi17uFuTpo+8R5Qdmadhylos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gn2GWVGjAlQnvK2Hk8jV0lpoAqKiVaCg2gmGNPtkPcqnQzUzdr+YIiH7zAHyNr58k
	 qgWzcWBJAxd6r/+5WdsLYXHynUbwxicteLoHiQdiWsU83PWFOV4f9sWm9KyWaie+P3
	 /hVOuPyg+zfn9mUWnMC7eZQ53b3qivwx6lQyGVhVZwI4+gDFed6nGXt/Mi6OgenIbY
	 sdGpLxMdpaiT1tOnMzQBSnmPkFhnKXGJIWO/k2Ryj6F7/mf3+tJfiB0+mXsUdGUo5S
	 5nYS0a5HdsIO2XTqhQw9pVQA/1RuTIv0tt/4N+Meq2Wsqr6CO3jYWYhUx4AeWSiQaF
	 OLlxlvg+jpFhg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Denys Romaniuk <chiffathefoxx@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] mfd: max77705: Mark PASS2 revision as supported
Date: Mon, 21 Dec 2026 11:52:01 -0500
Message-ID: <20261221171316.1184659-206-sashal@kernel.org>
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

From: Denys Romaniuk <chiffathefoxx@gmail.com>

[ Upstream commit 42a947779e7d04f11c61abedb25799b1366a1b9d ]

The existing driver takes a safe approach and only probes on tested
MAX77705 revisions. The only tested revision at the time was
PASS3. PASS2 chips are present in the Samsung Galaxy S10/S10+/S10e
devices.

Testing on the S10 and S10+ shows the driver operates correctly on
PASS2: interrupts are registered and fire, bind and unbind release the
I2C device cleanly, and the charger and fuel gauge report plausible
values, charging the battery to the same voltage as the vendor kernel,
haptic feedback works.

Link: https://lore.kernel.org/all/20251023131732.GN475031@google.com/
Signed-off-by: Denys Romaniuk <chiffathefoxx@gmail.com>
Link: https://patch.msgid.link/20260928-max77705-pass2-supported-v2-1-c04f3932c182@gmail.com
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The verdict is YES: backport this to 7.3.y. It works like a new device
ID. It is one line, it lets an existing driver bind to a second chip
revision that it currently refuses, and boards with the already-
supported revision are unaffected.

## Phase 1: Commit message

- **1.1 Subject:** `mfd: max77705:`, verb "Mark … as supported". It lets
  the existing MAX77705 PMIC driver probe on the PASS2 silicon revision.
- **1.2 Tags:**
  - Author's `Signed-off-by: Denys Romaniuk`, then `Signed-off-by: Lee
    Jones`, who is the MFD maintainer and applied it.
  - Two `Link:` tags: Lee's 2025 review of an earlier attempt, and the
    v2 submission.
  - No Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3 Body:** The driver refuses to probe unless the chip is PASS3.
  PASS2 is the revision in the Galaxy S10, S10+ and S10e. The author
  tested the S10 and S10+ and lists what works: interrupts, bind/unbind,
  charger, fuel gauge, charging voltage and haptics.
- **1.4 Hidden fix?** It is not a bug fix in the crash sense. The effect
  for users is that the driver fails with -ENODEV on real PASS2
  hardware, so there is no charger, fuel gauge or haptics. That puts it
  in the device-ID/quirk category.

## Phase 2: Diff

- **2.1 Scope:** One file, `drivers/mfd/max77705.c`. One line changes in
  `max77705_i2c_probe()`.
- **2.2 Before/after:** Before, `pmic_rev != PASS3` returned -ENODEV.
  After, both PASS2 and PASS3 are accepted. PASS1 and undefined values
  0, 4–7 are still rejected.
- **2.3 Category:** (h) hardware enablement, an allow-list entry.
- **2.4 Quality:** Obviously correct. `MAX77705_PASS2` already exists in
  `include/linux/mfd/max77705-private.h:56`. PASS3 hardware runs exactly
  the same code as before. Only PASS2 hardware, which currently cannot
  use the driver at all, changes behavior.

## Phase 3: Git history

- **3.1 Blame:** The PASS3-only check dates from c8d50f029748b ("mfd:
  Add new driver for MAX77705 PMIC"). `git describe --contains` puts it
  in the v6.15 merge window, so the driver is in this tree.
- **3.2 Fixes:** There is no Fixes: tag. The strict check came in with
  the original driver.
- **3.3 File history in this tree:** a59a56cc4fb1f, c24928ac69be2,
  605c9820e44de, f385ec3259b38. None of them touch the revision check.
- **3.4 Author:** No other commits in this subsystem; a device owner who
  tested on the hardware. The maintainer applied it.
- **3.5 Dependencies:** None. Upstream it is 42a947779e7d0 (v7.4 merge
  window).

## Phase 4: Mailing list

- **4.1 Revisions** (from `b4 dig -a`):
  - Eric Gonçalves, 2025-10-14, "support revision 0x2", tested on the
    Galaxy S22 (r0q). Lee rejected the "allow anything but PASS1" form
    because a future untested PASS4 would slip through.
  - Denys Romaniuk v1, 2026-09-14, used a bitmask. Lee asked for the
    author's real name and a plain `&&`/`||` condition instead.
  - v2, 2026-09-28, is exactly what Lee asked for. He applied it on
    2026-10-15.
- **4.2 Reviewers:** Lee Jones (MFD maintainer), Krzysztof Kozlowski and
  Chanwoo Choi were addressed, with the mfd list and LKML on Cc. The
  kernel.org AI review bot (sashiko) found no issues on v1 or v2.
- **4.3 Users:** Two separate people with PASS2 hardware: S10/S10+
  (Denys) and S22 (Eric). The v1/v2 cover letters include
  /proc/interrupts, bind/unbind and sensor logs.
- **4.4 Series:** A standalone single patch.
- **4.5 Stable list:** My `lei` searches returned nothing, so this is
  unverified.

## Phase 5: Code semantics

- **5.1–5.3:** The only function changed is `max77705_i2c_probe()`. It
  is called by the I2C core when a `maxim,max77705` node matches. After
  the check it sets up regmap, the IRQ chip and the MFD children
  (charger, fuel gauge, haptic, LEDs).
- **5.4 Reachability:** Runs at boot on devices whose DT has the node.
- **5.5 Similar code:** No other place in the tree reads the PASSx
  revision, so no sub-driver has revision-specific logic that PASS2
  could trip.

## Phase 6: This tree (v7.3.6)

- **6.1:** The driver and the PASS3-only check are present at
  `drivers/mfd/max77705.c:108`.
- **6.2:** `git format-patch -1 42a947779e7d0 | git apply --check`
  passes, so it applies cleanly.
- **6.3:** No earlier version of this change is in the tree.
- **In-tree device trees:** The only one using `maxim,max77705` is
  `sdm845-samsung-starqltechn` (Galaxy S9, PASS3). There is no Exynos
  9820 (S10) DT in this tree, and the S22 DT (`sm8450-samsung-r0q.dts`)
  has no max77705 node. So PASS2 users here run out-of-tree DTs, as
  postmarketOS-style ports do.

## Phase 7: Subsystem

MFD driver for a PMIC used in Samsung phones. Peripheral, with modest
churn.

## Phase 8: Impact and risk

- **Affected:** Owners of PASS2 MAX77705 phones (S10 family, S22).
- **Without the patch:** Probe fails with "Rev.0x2 is not tested", so
  there is no charging control, fuel gauge, haptics or LEDs.
- **Risk:** Very low. One condition; nothing changes for PASS3 or any
  other revision.
- **Benefit:** Moderate for that user group.

## Phase 9: Synthesis

**For:**
- A one-line allow-list addition, the same kind of change as a device
  ID.
- The maintainer shaped and applied it.
- It was tested on real hardware by two independent people on three
  phone models.
- It applies cleanly and does not change behavior on existing supported
  hardware.

**Against:**
- It fixes no crash or data corruption.
- No in-tree DT in 7.3.y uses PASS2 hardware, so only out-of-tree DT
  users benefit.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (trivial condition; hardware
tests in cover letter) |
| 2 | Real issue for users | PASS (driver refuses real hardware) |
| 3 | Important issue | Hardware enablement of an existing driver, not a
crash; covered by the device-ID exception |
| 4 | Small and contained | PASS (1 line) |
| 5 | No new features or APIs | PASS (no new API; uses the existing
enum) |
| 6 | Applies to this tree | PASS (`git apply --check` clean) |

**Exception category:** Device ID / hardware revision support for an
existing driver.

## Verification

- [Phase 1] Read the full upstream commit 42a947779e7d0: the tags are as
  listed above.
- [Phase 2] Read the probe code in this tree. `MAX77705_PASS2` exists in
  the private header; the only change is the condition at
  `drivers/mfd/max77705.c:108`.
- [Phase 3] `git describe --contains c8d50f029748b` puts the driver in
  the v6.15 merge window. `git log` shows no conflicting changes to the
  check in this tree.
- [Phase 4] `b4 dig -a` found three postings. I downloaded all threads
  with `b4 mbox` and read Lee's objections (PASS4 future-proofing,
  bitmask, real name) and his "Applied" reply on v2. Sashiko found no
  issues on either version.
- [Phase 5] `git grep MAX77705_PASS\|pmic_rev` shows the only use of the
  revision is in the probe function.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds. `git grep maxim,max77705 arch/` finds only starqltechn.
  There is no Exynos 9820 DT, and r0q has no max77705 node.
- UNVERIFIED: whether this was already discussed on the stable list (the
  `lei` searches returned no results).
- UNVERIFIED: which PASS revision is in every S9 unit. The driver was
  originally developed on PASS3 hardware.

**YES**

 drivers/mfd/max77705.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/max77705.c b/drivers/mfd/max77705.c
index e98c76d6b6990..2e9b81f264145 100644
--- a/drivers/mfd/max77705.c
+++ b/drivers/mfd/max77705.c
@@ -105,7 +105,7 @@ static int max77705_i2c_probe(struct i2c_client *i2c)
 		return -ENODEV;
 
 	pmic_rev = pmic_rev_value & MAX77705_REVISION_MASK;
-	if (pmic_rev != MAX77705_PASS3)
+	if (pmic_rev != MAX77705_PASS2 && pmic_rev != MAX77705_PASS3)
 		return dev_err_probe(dev, -ENODEV, "Rev.0x%x is not tested\n", pmic_rev);
 
 	/* Active Discharge Enable */
-- 
2.53.0

