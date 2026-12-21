Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873806;
	b=m6Xk9oDMybJUq+CFITYoSJRyS5ITZ09DHTuKoI82/d+JdQoZ24/CYk0YLGc8LwdHNh0s
	 pHmpi86K5qq582PFK8DuMX1GW3PDP7wBz3OKVi+9jtE+hLd+OqKOCGpLnkuBScbB/REk4
	 cHMwOgmuV5k/LsYy950jhZRXrnwGv8jDNN66YGHGv7d2JzYz+b0lhadnYULMAw6wvU6p9
	 cJLByfRIUjAdTScXHb4FYn0sYk6m9vxf9Ji3zpyvvscwFGo3Siw2QlTtCZJTk6sd3wnTl
	 PE/pJWdSjWQapH7AcUQpR4DkpKo+TTiB5W2JM5d4n/beElQBFXTy0GdMoRUhjmEI9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tshCVNU0LotWqCIHvNG21kfY2XIwd/UWOaIbeR04gW0=;
	b=wrthWLL1scPB1A/7AdwWYLgsbT5KvhInQDSF2UQEOGkHw/4D88kJYGHrig/uUOgMYTLN
	 WV2Vq+maO0WldddqQD7XezOC5wH4bLRwaktULZ+VXqREG47hll/qhHwmdBFc7c9hIKSwg
	 bf/wnpIkAqjzSyGZpQvulwq8gqVKH9Ksqh5lLiRPj7WpQmmp0Gh2WislutQq51RO7RRBF
	 st8lk3lWPCqgh0DaBoUhylGGpgSdd8illiMrg/Km42qU5xGTybDT7me3Frs0C83/ydBjo
	 hPI4wtm8a+65kvve7fnWSLQVkCKNnAtKi4vLk61tNTj49okSOBi08ZdlcREpa5csYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPD7UnVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4271606CB69;
	Mon, 21 Dec 2026 17:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPD7UnVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC58D1F000DD;
	Mon, 21 Dec 2026 17:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873805;
	bh=tshCVNU0LotWqCIHvNG21kfY2XIwd/UWOaIbeR04gW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPD7UnVqfVSlCG9iP2PE5THXz5qX0LBzgXJ+l2S8tzhh3mtSGFyK60UCf0idr6Jsq
	 D8EwuNOHbnV+AIGzR5vaWir3tjZb0PmWlhpCjFNSvZOTMVkDGtScxtwy+d4lf8SgOl
	 qWtJnFbmJEzkCxjcm3nyJtaWW9N4f5ec5qgcHSsuomkcMqlpBt6iW0x6M+XncK4A1t
	 RtaSSNw0yDCKi4c0SfaaEJm2tyA5qLbI274v3lBqi2fd6Vj5vfLZ/DgDAh/h1VzACR
	 ilUTWBZAekOBZZrqdEv86n4SFG4hAhXQo/SMWKulwpHU/vxsXa7RMWe1V7RADeEzQw
	 kXhz5M+n+tWZw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Nikodem Sanecki <nikodemsanecki@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] gpiolib: acpi: Ignore GPIO 11 interrupt on ThinkPad L13 Gen 2a
Date: Mon, 21 Dec 2026 11:54:06 -0500
Message-ID: <20261221171316.1184659-331-sashal@kernel.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

[ Upstream commit ac46dac1613a7c971e28e16d3a7a6ad4b1ae6c5a ]

The ThinkPad L13 Gen 2a firmware declares GPIO 11 as an edge-triggered
interrupt in _AEI, but the EC uses the same GPIO as an output to drive the
Caps Lock LED.

When gpiolib registers the ACPI event, the pin is configured as an input and
firmware writes can no longer control the LED.

Add a DMI quirk to ignore the erroneous interrupt declaration automatically.

Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
Reported-by: Nikodem Sanecki <nikodemsanecki@gmail.com>
Closes: https://lore.kernel.org/linux-gpio/CAAUQFRPW-rbcZV-=qV1NMjF_358sdJTiGvQuRxRqAsehY+J9Qg@mail.gmail.com/
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261015193924.4081906-1-mario.limonciello@amd.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "gpiolib: acpi: Ignore GPIO 11 interrupt on ThinkPad L13 Gen
2a" go to 7.3.y?

**Tree:** v7.3.6 (`git describe HEAD` = `v7.3.6`; Makefile 7.3.6).
**Upstream commit:** ac46dac1613a7, first in v7.4-rc1
(`v7.4-rc1~97^2~12`).

## Phase 1: commit message

- **1.1 Subject.** Record: [gpiolib: acpi] [Ignore] [DMI quirk so
  gpiolib skips GPIO 11 in `_AEI` on the ThinkPad L13 Gen 2a]
- **1.2 Tags.** Record:
  - Reported-by: Nikodem Sanecki (one real user)
  - Closes: a linux-gpio lore report
  - Cc: Mark Pearson (Lenovo)
  - Reviewed-by: Andy Shevchenko (gpiolib-acpi reviewer)
  - Signed-off-by: Mario Limonciello (AMD) and Bartosz Golaszewski (GPIO
    maintainer)
  - Link:
    patch.msgid.link/20261015193924.4081906-1-mario.limonciello@amd.com
  - No Fixes:, no Cc: stable, no syzbot.
- **1.3 Body.** Record: The firmware lists GPIO 11 as an edge-triggered
  `_AEI` interrupt, but the EC drives that pin as an output for the Caps
  Lock LED. When gpiolib registers the ACPI event, it requests the pin
  as an input. After that the firmware can no longer drive the LED. The
  in-code comment names BIOS R1QET54W (1.40).
- **1.4 Hidden fix?** Record: This is an open hardware-quirk fix, not a
  hidden one. It belongs to the "QUIRKS and WORKAROUNDS" exception.

## Phase 2: diff

- **2.1 Inventory.** Record: one file, `drivers/gpio/gpiolib-acpi-
  quirks.c`, +17/-0. It adds one entry to the `__initconst` table
  `gpiolib_acpi_quirks[]`. No functions change. It is a single-file,
  data-only change.
- **2.2 Flow.** Record:
  - Before: on a LENOVO system with "21AB" in the product name,
    `acpi_gpiochip_alloc_event()` requests pin 11 of AMDI0030:00 as an
    ACPI event input.
  - After: `acpi_gpio_setup_params()` matches the entry and sets
    `ignore_interrupt = "AMDI0030:00@11"`. `acpi_gpiochip_alloc_event()`
    (core.c:399) then logs "Ignoring interrupt on pin 11" and skips the
    request.
- **2.3 Category.** Record: (h) hardware workaround, a DMI quirk-table
  entry.
- **2.4 Quality.** Record: The entry has exactly the shape of the
  existing Acer Nitro V 14/15 entries next to it, which also use
  `AMDI0030:00@11` and `@8`.
  - If the command-line `gpiolib_acpi.ignore_interrupt=` is set, it
    still takes precedence, because the quirk only applies when that is
    NULL.
  - Regression risk is limited to machines matching LENOVO plus "21AB".
    Such a machine loses only an event that the firmware wrongly
    declares on an output pin.

## Phase 3: git history

- **3.1 Blame.** Record: The quirk infrastructure is present. It came
  via 92dc572852ddc ("Move quirks to a separate file"), and
  `ignore_interrupt` handling exists at quirks.c:30 and :136. The table
  neighbours (Acer Nitro V 14/15, ASUS ProArt PX13) are all in this
  tree. The underlying behaviour (requesting `_AEI` pins as inputs) is
  long-standing.
- **3.2 Fixes: target.** Record: none; not applicable to a quirk
  addition.
- **3.3 File history.** Record: In v7.3..origin/master, the other
  changes to these files are:
  - 6da1f3437435c (Acer Nitro V 16S AI)
  - 5a088d1b72662 (Acer Nitro 16S AI)
  - 8d37f20173a27 (IdeaPad Slim 3 15ABR8)
  - 1900b5a41493e (ZenBook UX425UA)
  - 3fd4bf93d586c (relative-path lookup fix)

  All are independent. None is a prerequisite.
- **3.4 Author.** Record: Mario Limonciello (AMD) wrote most of the AMD-
  platform `gpiolib_acpi` quirks in this file.
- **3.5 Dependencies.** Record: none. `git apply --check` of the
  upstream diff on v7.3.6 succeeds cleanly.

## Phase 4: mailing list

- **4.1 Submission.** Record: `b4 dig` found v1 only, which is the
  version applied. Andy Shevchenko replied with Reviewed-by and asked
  Bartosz to "add this to your fixes branch". Bartosz said he had
  already sent his final fixes PR and would queue it with upcoming
  fixes. Both maintainers treated it as a fix. There were no NAKs or
  concerns.
- **4.2 Recipients.** Record: Mika Westerberg, Andy Shevchenko, Linus
  Walleij, Bartosz Golaszewski, linux-gpio, linux-acpi, plus Mark
  Pearson (Lenovo) and the reporter.
- **4.3 Bug report.** Record: UNVERIFIED. The Closes: thread returned
  404 from lore through both curl and lei. Its details rest on the
  commit text and the in-code comment.
- **4.4 Series.** Record: standalone single patch.
- **4.5 Stable discussion.** Record: none found. Nobody nominated it for
  stable in the thread.

## Phase 5: code semantics

- **5.1 Functions.** Record: no function is modified. The new table
  entry is consumed by `acpi_gpio_setup_params()` (postcore_initcall).
- **5.2 Callers.** Record: the result is used through
  `acpi_gpio_in_ignore_list(ACPI_GPIO_IGNORE_INTERRUPT, …)` in
  `acpi_gpiochip_alloc_event()`. That runs once at GPIO chip
  registration and boot.
- **5.3 Callees.** Record: `dmi_first_match()`, which is substring
  matching via `DMI_MATCH`.
- **5.4 Reachability.** Record: every boot on the affected laptop. A
  user cannot trigger it; it is boot-time hardware behaviour.
- **5.5 Similar patterns.** Record: same pin, same controller and same
  failure class as the Acer Nitro entries already in this file.

## Phase 6: this tree

- **6.1 Bug present?** Record: Yes. v7.3.6 has the `_AEI` request path
  and no entry for 21AB, so the Caps Lock LED is broken on this machine
  with this kernel.
- **6.2 Backport difficulty.** Record: applies cleanly.
- **6.3 Related fixes?** Record: none already here. The sibling quirks
  from v7.4-rc1 are also absent, but they are independent candidates.

## Phase 7: subsystem

- **7.1** Record: gpiolib ACPI quirks, PERIPHERAL (one laptop model).
- **7.2** Record: the quirk table is active and gets steady device
  additions.

## Phase 8: impact

- **8.1 Who is affected.** Record: ThinkPad L13 Gen 2a (machine type
  21AB) owners only.
- **8.2 Trigger.** Record: every boot on that hardware. No user action
  is needed.
- **8.3 Severity.** Record: the Caps Lock LED does not work, a
  functional hardware defect. Severity LOW to MEDIUM, with no crash or
  corruption.
- **8.4 Risk/benefit.** Record: small but real benefit for owners of the
  machine. Near-zero risk: data-only and confined by DMI. The worst case
  is that some other LENOVO product whose name contains "21AB" loses one
  GPIO 11 `_AEI` event. That is unlikely given Lenovo's machine-type
  naming, and the 82XM entry uses the same pattern.

## Phase 9: synthesis

- **For:**
  - It is a hardware quirk for a real user-reported defect on shipping
    hardware.
  - It is a 17-line data entry identical in shape to its neighbours.
  - It was reviewed by Andy Shevchenko and routed toward the GPIO fixes
    branch.
  - It applies cleanly and needs nothing else.
- **Against:** the impact is cosmetic-ish (an LED) and limited to one
  model.
- **Unresolved:** I could not read the original report thread (lore
  404). I did not compile it; it is a pure table entry using existing
  struct fields.

**Stable rules checklist:**
1. Obviously correct: PASS
2. Fixes a real bug: PASS (reported by a user)
3. Important issue: FAIL on strict severity, but quirks are an explicit
   exception
4. Small and contained: PASS (+17 lines, one table)
5. No new features or APIs: PASS
6. Applies to this tree: PASS (clean)

**Exception category:** hardware quirk/workaround (DMI quirk table).

The commit makes the Caps Lock LED work on ThinkPad L13 Gen 2a machines
under 7.3.6. The firmware wrongly lists the LED's output pin as an
interrupt, and gpiolib grabs it as an input. The fix is the same kind of
DMI quirk entry this table already carries for Acer machines with the
same AMD GPIO 11 problem. It is data-only, confined to matching
hardware, reviewed, and applies cleanly to this tree. That puts it
squarely in the hardware-quirk exception.

## Verification

- [Phase 1] Read the full upstream commit message (`git show
  ac46dac1613a7`). Tags are as listed above, with no syzbot, Fixes: or
  stable tag.
- [Phase 2] Diff: +17/-0 in `gpiolib-acpi-quirks.c`, one `dmi_system_id`
  entry with `.ignore_interrupt = "AMDI0030:00@11"`.
- [Phase 2] Read `acpi_gpio_setup_params()` (quirks.c:400-421) and
  `acpi_gpio_in_ignore_list()`. The quirk applies only when the module
  parameter is unset.
- [Phase 2] Read `acpi_gpiochip_alloc_event()`. The ignore check at
  core.c:399 skips `acpi_request_own_gpiod()` for the pin.
- [Phase 3] `git log` on the quirk file: infrastructure from
  92dc572852ddc and neighbouring quirks are present in v7.3.6.
- [Phase 3] `git log v7.3..origin/master` on gpiolib-acpi files: the
  sibling quirks are all absent locally and none is a prerequisite.
- [Phase 3] `git describe --contains ac46dac1613a7` gives
  v7.4-rc1~97^2~12. `git merge-base --is-ancestor` shows it is not in
  HEAD.
- [Phase 4] `b4 dig -a`: v1 only. In the saved thread, Andy gave
  Reviewed-by and asked for the fixes branch, and Bartosz said he would
  queue it with upcoming fixes.
- [Phase 4] UNVERIFIED: the Closes: report thread returned 404 from lore
  through curl and lei.
- [Phase 5] `git grep` for "21AB" and "L13 Gen 2" in drivers/ and sound/
  found no other quirk referencing this machine.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream diff gives APPLY-OK.
- UNVERIFIED: I did not compile it. It is a table entry using existing
  fields of `struct acpi_gpiolib_dmi_quirk` (quirks.c:133-137).
- UNVERIFIED: that "21AB" maps only to the L13 Gen 2a. This relies on
  the commit and on Lenovo being Cc'd.

**YES**

 drivers/gpio/gpiolib-acpi-quirks.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 3fe05221ba53c..c91d7a07e3977 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -372,6 +372,23 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_interrupt = "AMDI0030:00@8",
 		},
 	},
+	{
+		/*
+		 * ACPI incorrectly declares GPIO 11 as an interrupt in _AEI,
+		 * although the EC uses the pin to control the Caps Lock LED.
+		 * Requesting the interrupt configures the pin as an input and
+		 * prevents the LED from working.
+		 * Found in BIOS R1QET54W (1.40).
+		 * https://lore.kernel.org/linux-gpio/CAAUQFRPW-rbcZV-=qV1NMjF_358sdJTiGvQuRxRqAsehY+J9Qg@mail.gmail.com/
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "21AB"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@11",
+		},
+	},
 	{
 		/*
 		 * Spurious wakeups from TP_ATTN# pin
-- 
2.53.0

