Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875276;
	b=t8UaZrYQKy9zptwetzAIv5ikHbdZa1aI+OqryAvhdwaYjyZvdrnen33VFINdfPbaPbNa
	 dZLS312XPvipud2PI2TUv0JAI9EwRF3+BkT86gQ0jbMhfEgSrntLVn5GpesjM7e2SlSQU
	 smXq1caJq+r0rTFlzf0XrO5Cv+8jpLoB6wfwrhI4eMUjBadnNa/XZUlYKeX19LkHmBjfF
	 9ScUduxXzbX2bZ/ttULIsMeJONwRexKGBEytNKhAL3GKwjhqOCHxERod0F5EATpJ81j4A
	 XYe5YTu6/jIiUB7M4OUfS5A1dr2Eeo46Tf9V6ppjBs5/5+QjFCgAsR3FRrLSDnUMFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H8MHipaZO/TI5EpaGwViJr8KWToBexhbiexDEcA9SgM=;
	b=GFA0ktztSuGGhtxDYNX9a4SoceJnEvzFCeMCteQ7ZsyZUoTRf8XSmKyRrVGCwZT5Hwup
	 Q7d3TP0x3v8IzzAAIBNoZi4c29beP2wuIsoZ269oD10l1G6MNF6ZuQbCSYYSoughYgGfa
	 /3qMqm8BF7NrDmf33k7O29inDZORhBdEY6hQ5HuNbfgvkkPMnrjwnACJMmK0Eie5QMZK7
	 bnx9bNxpZluF+cOKUqucLry7sZ5FV2B9b61QaAMQcOxinR7VDzyYG2HwVvh6gVSi+ZClN
	 pqaKUjS5qXP+LQ9tWDVxVPH7kLiRx6KdJ9189eyLGL6Zsff1Yx4kle9APR3QY/+d4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ8RfYvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B31619845C;
	Mon, 21 Dec 2026 17:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQ8RfYvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6FF1F000DB;
	Mon, 21 Dec 2026 17:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875276;
	bh=H8MHipaZO/TI5EpaGwViJr8KWToBexhbiexDEcA9SgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQ8RfYvC4bNRi9VCgWQb5vwC3IpWm2mEbMvjSlCa1Ll5ZC48x6HEZXJRoQP0CSw9A
	 h+moLUfwoAXKw2rF8vIWyopPeFb+pda0+SpIwbHwuo8fRos5lkLq7rnBEuz0D1SAcY
	 0pI6ol0T7p2k/4kd+bRxHgKlbzIiVpNxkENHWD2RhdXQGKPUmlW2XBy4XyjQWxQ/Hp
	 3RVVX5Q1HjGLpGjSFM81c0+rGot28p2ykjtpV0nJ+XixbGkUKiGKeNgLex3zQg5/pY
	 WGNvs4nsLQEc4TID3N+sGmfoVcieaJdlYFNlBs+lBtQ7672cdy3RKnGVur0VRFIo1A
	 VZb7kcA3N0AFw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Abduvaliy Abdulazizov <abduvaliy.hbai@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] gpiolib: acpi: Ignore GPIO 11 interrupt on Acer Nitro V 16S AI
Date: Mon, 21 Dec 2026 12:07:27 -0500
Message-ID: <20261221171316.1184659-1132-sashal@kernel.org>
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

From: Abduvaliy Abdulazizov <abduvaliy.hbai@gmail.com>

[ Upstream commit 6da1f3437435c82eaa15b121022474bb358ffe20 ]

On the Acer Nitro V 16S AI (ANV16S-41) the internal USB camera
(0408:4035) works on Windows but never shows up on Linux.

The firmware drives GPIO 11 of AMDI0030 high to power the camera. The
same pin is listed in \_SB.GPIO._AEI as an edge-triggered, active-low
wake interrupt whose _EVT case only writes a debug code. gpiolib-acpi
requests _AEI pins as inputs, which clears the output enable bit, so
the camera loses power during boot.

After boot the pin register reads 0x00447a00 (output value 1, output
enable 0, line low). With the xHCI controller kept away from Linux
(pci-stub), the camera port shows CSC=1, CCS=0: the camera was
connected during boot and then dropped off.

Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@11 keeps the
camera powered; it enumerates and works with uvcvideo. Add a DMI quirk
so this works out of the box, like the existing one for the Acer
Nitro V 14 on the same pin.

Closes: https://lore.kernel.org/linux-usb/CAPGafdkBb49YFV+d0rYjbi4QjifCUr1Wos6C5TZtDQzN6-pn+g@mail.gmail.com/
Assisted-by: LLM
Signed-off-by: Abduvaliy Abdulazizov <abduvaliy.hbai@gmail.com>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES.** This is a hardware quirk (a DMI table entry) for an
existing mechanism. It fixes a laptop whose built-in camera never shows
up, it applies cleanly to this tree (v7.3.6), and the GPIO maintainer
sent it as a fix for the v7.3 release.

## Phase 1: Commit message

- **1.1 Subject:** subsystem `gpiolib: acpi`; verb "Ignore"; it adds a
  DMI quirk so the GPIO 11 `_AEI` interrupt is ignored on the Acer Nitro
  V 16S AI.
- **1.2 Tags:**
  - `Closes:` points to a linux-usb lore report from the author.
  - `Assisted-by: LLM`.
  - Signed-off-by the author and Andy Shevchenko (Intel GPIO/ACPI
    maintainer).
  - No `Fixes:`, `Cc: stable`, `Reported-by:` or `Tested-by:`.
  - Mika Westerberg acked it on the list, but the ack is not in the
    committed tags.
- **1.3 Body:**
  - The firmware drives AMDI0030 GPIO 11 high to power the internal USB
    camera (0408:4035).
  - The same pin is also listed in `_AEI` with an `_EVT` handler that
    only writes a debug code.
  - gpiolib-acpi requests `_AEI` pins as inputs. That clears output-
    enable, so the camera loses power during boot and never enumerates.
  - The author gives register evidence (0x00447a00) and xHCI port status
    (CSC=1, CCS=0).
  - Booting with `gpiolib_acpi.ignore_interrupt=AMDI0030:00@11` fixes
    it.
- **1.4 Hidden fix?** Not hidden. It is an explicit hardware quirk for a
  device that does not work.

## Phase 2: Diff

- **2.1 Scope:** one file, `drivers/gpio/gpiolib-acpi-quirks.c`, +16
  lines. It adds one entry to the `gpiolib_acpi_quirks[]` table, with no
  code changes.
- **2.2 Before/after:** before, the `_AEI` pin 11 is requested as an
  input and the camera loses power. After, on systems matching DMI
  vendor "Acer" and family "Acer Nitro V 16S AI", the pin is skipped and
  the camera stays powered.
- **2.3 Category:** (h), a hardware quirk / DMI match table entry.
- **2.4 Quality:**
  - The entry is identical in form to the existing Nitro V 14 entry for
    the same pin (`AMDI0030:00@11`).
  - `DMI_MATCH` is a substring match. "Acer Nitro V 16S AI" does not
    overlap the other Acer family strings in this tree ("Acer Nitro V
    14", "Acer Nitro V 15").
  - Risk is limited to this one laptop family.

## Phase 3: Git history

- **3.1 Blame:** the neighbouring Nitro V 14 entry with the same pin
  dates from 92dc572852ddc ("Move quirks to a separate file"). The quirk
  infrastructure is already in this tree.
- **3.2 Fixes: tag:** none, so there is nothing to follow.
- **3.3 Related commits:**
  - Follow-up 5a088d1b72662 ("Ignore GPIO 11 interrupt on Acer Nitro 16S
    AI") adds a sibling entry whose comment refers to "the Acer Nitro V
    16S AI above". It is independent in code but is a natural companion.
  - Other new quirks from the same cycle are also absent here:
    8d37f20173a27, 1900b5a41493e, ac46dac1613a7.
  - None of these are prerequisites for this patch.
- **3.4 Author:** an outside contributor who owns the hardware. It was
  applied by the Intel GPIO maintainer (Andy Shevchenko).
- **3.5 Dependencies:** none. It uses only the existing
  `acpi_gpiolib_dmi_quirk.ignore_interrupt` field and
  `acpi_gpio_in_ignore_list()`.

## Phase 4: Mailing list

- **4.1 Original submission:** `b4 dig -a` found a single version, v1,
  at 20261002101800.51506-1-abduvaliy.hbai@gmail.com.
  - Andy worried that the pin might be used for something else and asked
    for an acpidump.
  - The author supplied the dump and explained it: pin 0x0B appears only
    in `_AEI`, there is no `GpioIo` for it, and it is not one of the
    NVMe reset pins.
  - Andy waited for Mika, who replied "No objections, Acked-by". Andy
    then applied it.
- **4.2 Reviewers:** linux-gpio, linux-acpi, Mika Westerberg, Linus
  Walleij and Bartosz Golaszewski were all on Cc.
- **4.3 Bug report:** the reporter is the author on their own laptop;
  the effect is that the camera does not work.
- **4.4 Pull request:** Andy's pull "intel-gpio for 7.3-1" said:
  "Please, pull and send as a fix set for current, v7.3, release". It
  was merged for v7.4-rc1 instead. So the maintainer considered it a fix
  for the 7.3 release, which is this tree.
- **4.5 Stable list:** lei search found no stable-specific discussion or
  objection.

## Phase 5: Code semantics

- `acpi_gpiochip_alloc_event()` in `gpiolib-acpi-core.c:399` checks
  `acpi_gpio_in_ignore_list(ACPI_GPIO_IGNORE_INTERRUPT, ...)` before
  `acpi_request_own_gpiod()`.
- The quirk list is applied through
  `dmi_first_match(gpiolib_acpi_quirks)` at `gpiolib-acpi-quirks.c:403`,
  and only when the module parameter is not set.
- This runs at boot on every ACPI GPIO controller, but only the matching
  DMI system is affected.
- Similar pattern: the existing Nitro V 14 entry handles the same pin.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. The quirk file, the `ignore_interrupt`
  plumbing and the Nitro V 14 entry are all present. The commit is not
  in HEAD; it first appears in mainline at v7.4-rc1.
- **6.2** `git apply --check` of the upstream diff succeeds cleanly.
- **6.3** There is no existing "Nitro V 16S" entry in the tree.

## Phase 7: Subsystem

- The subsystem is gpiolib ACPI quirks, an important subsystem but this
  change is a platform-specific table entry.
- The quirk table is active, with several new laptop entries each cycle.

## Phase 8: Impact and risk

- **8.1 Who is affected:** owners of the Acer Nitro V 16S AI
  (ANV16S-41).
- **8.2 Trigger:** every boot on that hardware.
- **8.3 Severity:** MEDIUM–HIGH. A piece of built-in hardware (the
  camera) never works.
- **8.4 Risk vs benefit:** very low risk, since it is a DMI-scoped table
  entry with no code change. The benefit is real hardware enablement.

## Phase 9: Synthesis

**Evidence for:**
- It is a hardware quirk exception category.
- The mechanism and register evidence are concrete, and the author
  confirmed the fix with the module parameter.
- The maintainer asked for the acpidump and analysed it, and Mika acked.
- The maintainer intended it as a v7.3 fix.
- It is 16 lines and applies cleanly, with no follow-up fixes.

**Evidence against:** none of substance. The only open point is that
there is no independent `Tested-by` beyond the author.

**Stable rules checklist:**

| # | Criterion | Result |
|---|-----------|--------|
| 1 | Obviously correct and tested | PASS (copy of an existing entry;
author-tested via the parameter) |
| 2 | Fixes a real bug | PASS |
| 3 | Important issue | PASS (non-working built-in device; quirk class)
|
| 4 | Small and contained | PASS (+16 lines) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS |

**Exception category:** hardware quirk / DMI quirk table entry.

The companion 5a088d1b72662 (Acer Nitro 16S AI, which also restores the
microphones) is worth taking alongside this one. It is independent,
though.

## Verification
- [Phase 1] Read the commit via `git show 6da1f3437435c`: tags as
  listed, no Fixes:/Cc: stable.
- [Phase 2] Diff: a single +16-line table entry, with the same pin and
  form as the Nitro V 14 entry.
- [Phase 3] `git blame`: the Nitro V 14 entry is from 92dc572852ddc and
  present in this tree.
- [Phase 3] `git describe --contains`: 6da1f3437435c first appears in
  v7.4-rc1 and is not an ancestor of HEAD.
- [Phase 3] `git log 6da1f3437435c..origin/master` on the quirk and core
  files: no follow-up fixes to this commit.
- [Phase 4] `b4 dig -a`: single v1. The mbox shows Andy's acpidump
  request, the author's analysis, Mika's Acked-by and Andy's "Applied".
- [Phase 4] Lei search: the intel-gpio-v7.3-1 pull asked for this to go
  in as a fix for the v7.3 release. A linux-next conflict with
  5a088d1b72662 was trivial. Nothing found on the stable list.
- [Phase 5] `gpiolib-acpi-core.c:399`: the ignore-list check happens
  before `acpi_request_own_gpiod`. `gpiolib-acpi-quirks.c:403` uses
  `dmi_first_match`.
- [Phase 6] `git describe HEAD`: v7.3.6. `git apply --check` is clean.
  There is no "Nitro V 16S" string in the tree.
- UNVERIFIED: the DSDT details and the register readings are the
  author's claims. I did not examine the acpidump myself.

**YES**

 drivers/gpio/gpiolib-acpi-quirks.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index dd4db58d36ad0..3fe05221ba53c 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -343,6 +343,22 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_interrupt = "AMDI0030:00@11",
 		},
 	},
+	{
+		/*
+		 * GPIO 11 is the power enable of the internal USB camera.
+		 * The firmware drives it high but also lists it in _AEI with
+		 * an empty handler. Requesting it as an input turns the camera
+		 * off, so it never enumerates.
+		 * Found in BIOS V1.14
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Acer Nitro V 16S AI"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@11",
+		},
+	},
 	{
 		/*
 		 * Wakeup only works when keyboard backlight is turned off
-- 
2.53.0

