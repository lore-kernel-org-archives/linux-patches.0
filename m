Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874509;
	b=BD+fH2OsJFZh31yuojSzdWqxB3OH0T/Dttu2xDWykimtC5Z+vrqGEmm2Ts0Yn/wPxJ22
	 rnRxibE3idU3WX6KQ7eiRTZFuTFz+zefjecti0+8RjGLJJyaF7gM5TX00si2oEBUUXNW0
	 CDCvNd6vAZSLCK9EXul2eujFxLKKSOTElVBcncJAmjF6WQX/YuZ3UDkXso+Nb+z0GYoCu
	 9TJmJCr6CtIyFkWW6NWXd+rQPlhfHhkqZGghy9GKQjA9EAb2J20rVciezSKHn9FMjJ5He
	 F1GJ6dfDDpHk4gTJDiXMoU1FmPd2siqc8aqhlkMlhzCCJoV9l4sq4C1GMhuYQAms8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QeCPNLz+UBd5AaJQy6BIegPTaiF4HrLsNwsnLYDSm9U=;
	b=REbwEq16SZbbSr/8Y5zhFoVcHXaX1gg662eVmvpwAnmU0scfnzxo8D0Yvo1hDFNwh97t
	 KNCdcxIgkvIHwpG+HQnoxIL6woQykCcNdpESkwHHRWx0ZUAVcU+/q9u4WAs4INeAz+V2k
	 5g1UYJkmXoWNDUAlK5GkpQ9NaPzUTpSHJF9uqOlWylpVTkVGnv6/OQyk2XBFSoTz6vgT6
	 fT3GodR4K0TpXuz6+BtHvP7FT8U4De2LuCYt4F80NR4/MscRspEApAJ6vV9t/WCLHXtqt
	 xiWXYoZmMipXyLbfjaIuJ2QbJacfKNhaYQLqDncT2ea9JqiQjFyf/EGuDU6r0hsSZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZS2UKUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31697607EABE;
	Mon, 21 Dec 2026 17:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZS2UKUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980C51F000E7;
	Mon, 21 Dec 2026 17:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874508;
	bh=QeCPNLz+UBd5AaJQy6BIegPTaiF4HrLsNwsnLYDSm9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lZS2UKUn5FzEBak8wRdG+Xg2ZkhMo6ujhbZ6Ti7XJr/BoFhL05ouBVQONArRknRfi
	 qxrzS9j84ewH+wRxIKhOdTyqTKIj77/2Uuf0FC8wH11WZXqu4hqj1cXXsNfLLza5GN
	 wwnd7NS6qTickv9CEeEKc40PiwpmNY8muLPzu2ptCCKGv0IUEyLvq1HRJ3EKhFu0AW
	 zX1xZP/4fxg9RHX0TsWq0d2fJVYQsveI8qPtBpes+1tpz6RKZsELIiYm/3Ddp380uj
	 3Da2f3CFq/cZVP9GVIWYDmnya9YzRREHhgfJcEVOpMHvdDQVF6os+tnyYOQlcnyVrj
	 FkoXuaDxdYbNg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kivan <vaknins33@gmail.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] gpiolib: acpi: Add ignore_wake quirk for ASUS ZenBook UX425UA_UM425UA
Date: Mon, 21 Dec 2026 12:00:23 -0500
Message-ID: <20261221171316.1184659-708-sashal@kernel.org>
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

From: Kivan <vaknins33@gmail.com>

[ Upstream commit 1900b5a41493e7050c68c1e62780d6fb9a209457 ]

The ASUS ZenBook UX425UA_UM425UA (with AMD Ryzen 7 5700U SoC) fails
to stay suspended in s2idle (Modern Standby), prematurely waking
after 1-3 seconds with 0% hardware sleep achieved.

In the laptop's ACPI SSDT tables (SSDT15), GPIO Pin 24 (hex 0x18) is
defined in _AEI as ExclusiveAndWake targeting the PCIe bridge device
\_SB.PCI0.GPP3:

    GpioInt (Edge, ActiveLow, ExclusiveAndWake, PullNone, 0x0000,
             "\\_SB.GPIO", ...) { 0x0018 }

When the SoC powers down PCIe root ports into low-power states during
s2idle, an electrical edge transition triggers a spurious wake interrupt
on GPIO Pin 24. This signals the AMD GPIO controller (AMDI0030:00 / IRQ 7
via pinctrl_amd), aborting sleep across the system.

Booting with kernel parameter "gpiolib_acpi.ignore_wake=AMDI0030:00@24"
completely resolves the issue: amd_gpio reports ignoring the wakeup on
pin 24, and interrupt counts in /proc/interrupts remain at 0 during sleep
cycles, allowing uninterrupted s2idle until intentionally woken by the
user.

Add a DMI quirk entry to ignore wake events on AMDI0030:00@24 for this
system.

Signed-off-by: Kivan <vaknins33@gmail.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20260821070651.39763-1-vaknins33@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The ASUS ZenBook UX425UA_UM425UA s2idle wake quirk belongs in this 7.3.6
tree. The GPIO ACPI DMI table and `ignore_wake` path are already here,
and the new entry only changes that one product.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [gpiolib: acpi] [Add] [DMI `ignore_wake` quirk for
ASUS ZenBook UX425UA_UM425UA]. The verb is “Add”, and the change is a
hardware suspend quirk, the same class as the existing entries in this
file.

**Step 1.2.** Tags in the commit message:

- Signed-off-by: Kivan \<vaknins33@gmail.com\> (author)
- Reviewed-by: Mario Limonciello (AMD) \<superm1@kernel.org\>
- Link:
  https://patch.msgid.link/20260821070651.39763-1-vaknins33@gmail.com
- Signed-off-by: Bartosz Golaszewski
  \<bartosz.golaszewski@oss.qualcomm.com\> (GPIO maintainer;
  `MAINTAINERS` lists him on GPIO SUBSYSTEM)
- No `Fixes:` tag (expected for this review)
- No `Cc: stable`
- No `Reported-by:` / syzbot
- No `Tested-by:` tag, but the body describes a successful test of the
  existing module parameter
- Sasha Levin’s pipeline `Signed-off-by` is not present

**Step 1.3.** Record: On the UX425UA_UM425UA (Ryzen 7 5700U, BIOS
UX425UA.301), s2idle wakes itself after 1–3 seconds and reports 0%
hardware sleep. SSDT15 lists GPIO pin 24 (`0x18`) as `ExclusiveAndWake`
on `\_SB.GPIO` for `\_SB.PCI0.GPP3`. Powering down that PCIe root port
during s2idle produces a spurious edge on AMD GPIO `AMDI0030:00` IRQ 7.
Booting with `gpiolib_acpi.ignore_wake=AMDI0030:00@24` stops the wake;
`/proc/interrupts` stays at 0 for that line across sleep, and the
machine stays in s2idle until the user wakes it. The patch puts that
same string into the DMI table.

**Step 1.4.** Record: This is not a hidden bug fix. It is an explicit
machine quirk for a reproduced suspend failure.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/gpio/gpiolib-acpi-quirks.c`.
About +13 lines, one new `dmi_system_id` element inserted before the
table terminator. No function bodies change. Scope: single-file,
surgical.

**Step 2.2.** Record: Before, `gpiolib_acpi_quirks[]` ends with the Dell
Precision 7780 `VEN_0488:00@355` entry (this tree, lines 373–394) and
`{}`. After, an ASUS match is added:

- `DMI_SYS_VENDOR` = `ASUSTeK COMPUTER INC.`
- `DMI_PRODUCT_NAME` = `ZenBook UX425UA_UM425UA`
- `.ignore_wake` = `AMDI0030:00@24`

`acpi_gpio_setup_params()` is unchanged. It already copies
`quirk->ignore_wake` into the `ignore_wake` module parameter when the
user did not set one (`postcore_initcall`, lines 398–424).

**Step 2.3.** Record: Hardware workaround. Category (h).
`acpi_gpio_irq_is_wake()` (`drivers/gpio/gpiolib-acpi-core.c`) returns
false when `acpi_gpio_in_ignore_list(ACPI_GPIO_IGNORE_WAKE,
dev_name(parent), pin)` matches, and logs `Ignoring wakeup on pin %u`.
`acpi_gpiochip_request_irq()` then skips `enable_irq_wake()`. The IRQ
handler is still registered; only the wakeup arming is dropped. Pin 24
decimal is `0x18`, which matches the SSDT pin in the commit message. The
parser in `acpi_gpio_in_ignore_list()` uses base-10 `simple_strtoul`, so
`@24` is the right encoding. The same controller string is already used
in this file (`AMDI0030:00@18`, `@11`, `@8`).

**Step 2.4.** Record: The fix is the same pattern as every other
`ignore_wake` row. It does not touch locking, allocation, or shared
behavior. A wrong DMI string means the quirk does not match and the bug
stays. A correct match only affects this product name. Regression risk
for other machines is very low. `dmi_first_match()` returns only the
first hit; none of the earlier rows match this vendor plus product name
(the UX325UAZ row is a different product name; ProArt PX13 matches a
different family).

## Phase 3: Git history

**Step 3.1.** Record: The insertion point is the Dell Precision 7780
entry from `2d967310c49ed` (Askar Safin, 2025-12-06) and the terminator
from `92dc572852ddc` (Andy Shevchenko, 2025-05-13, “gpiolib: acpi: Move
quirks to a separate file”). There is no buggy line to blame. The
failure is firmware: a wake-capable GPIO that fires when the PCIe root
port powers down. The mechanism that honors `ignore_wake` has been in
this tree since `2ccb21f5516af` (2020-03-11, “Rework honor_wakeup option
into an ignore_wake option”); `git merge-base --is-ancestor
2ccb21f5516af HEAD` succeeds.

**Step 3.2.** Record: No `Fixes:` tag. Not applicable. This is not a
regression from a single commit.

**Step 3.3.** Record: Recent history of `drivers/gpio/gpiolib-acpi-
quirks.c` is a series of the same kind of quirk: Dell Precision 7780,
GPD G1619-05, ASUS ProArt PX13 (`23800ad1265f1`), Acer Nitro V15. No
prerequisite refactor is missing. The subject is not “patch X/Y”. The
message id ends in `-1`; nothing in the diff depends on a sibling patch.
Standalone.

**Step 3.4.** Record: `git log --author=Kivan -- drivers/gpio/` is empty
in this tree, so this is that author’s first GPIO change here. Bartosz
Golaszewski is a GPIO maintainer (`MAINTAINERS` GPIO SUBSYSTEM). Mario
Limonciello (AMD) is a maintainer of several AMD platform drivers in
this tree; the Reviewed-by address `superm1@kernel.org` matches the AMD
HALO LED entry. GPIO ACPI itself is maintained by Mika Westerberg and
Andy Shevchenko.

**Step 3.5.** Record: No referenced prerequisite commits. `struct
acpi_gpiolib_dmi_quirk` already has `ignore_wake`. The string format is
already parsed. The patch can apply on its own. `git log --grep=UX425 --
drivers/gpio/` finds nothing.

## Phase 4: Mailing list and external research

**Step 4.1.** Record: Lore, msgid.link, lkml.org, and yhbt.net all
returned an Anubis challenge or an error. `b4 dig` needs a commit
object, and this commit is not in the checkout, so there is no hash to
pass. Patchwork’s API for message id
`20260821070651.39763-1-vaknins33@gmail.com` returned `[]`. The review
thread, series revisions, and any stable nomination on the list are
**UNVERIFIED**. The tags that are in the commit message itself still
stand: Mario reviewed it, and Bartosz applied it.

**Step 4.2.** Record: `b4 dig -w` could not be run (no local commit).
Recipients are **UNVERIFIED**. From `MAINTAINERS`, the relevant lists
are `linux-gpio` and `linux-acpi`.

**Step 4.3.** Record: No bugzilla, syzbot, or GitLab link in the
message. The reproduction is the author’s: s2idle aborts in 1–3 seconds,
and the existing `ignore_wake` parameter fixes it. User count beyond
that report is **UNVERIFIED**.

**Step 4.4.** Record: No series context could be fetched. The diff is
one table row and does not need another patch.

**Step 4.5.** Record: The stable-list search could not be fetched (same
Anubis block). No local evidence that stable rejected this quirk.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: No function is modified or added. The only new
data is one `gpiolib_acpi_quirks[]` element, consumed by the existing
`acpi_gpio_setup_params()`.

**Step 5.2.** Callers of the affected behavior:

- `acpi_gpio_setup_params()` is a `postcore_initcall`, immediately after
  `dmi_setup()`.
- `acpi_gpio_irq_is_wake()` is called from `acpi_gpiochip_alloc_event()`
  (the `_AEI` path, `chip->parent` is the GPIO controller) and from
  `acpi_populate_gpio_lookup()` (consumer GPIO lookup; that parent is
  the consumer device, so `AMDI0030:00@24` does not match it).
- `acpi_gpiochip_request_interrupts()` is called from
  `gpiochip_add_irqchip()` in `drivers/gpio/gpiolib.c`.
- `pinctrl-amd` reaches that path through `gpiochip_add_data()`
  (`drivers/pinctrl/pinctrl-amd.c` around line 1240).

The `_AEI` registration path is the one this string targets. It runs
when the AMD GPIO controller is probed, which is a normal boot path on
this laptop.

**Step 5.3.** Record: On a match, `acpi_gpio_in_ignore_list()` returns
true, `acpi_gpio_irq_is_wake()` returns false, and
`acpi_gpiochip_request_irq()` does not call `enable_irq_wake()`. The
threaded IRQ is still requested. Freeing still checks `irq_is_wake`
before `disable_irq_wake()`, so the flag stays consistent.

**Step 5.4.** Record: Reachable on every boot of this DMI product when
`CONFIG_GPIO_ACPI` is built (`drivers/gpio/Makefile`: `gpiolib-acpi-y :=
gpiolib-acpi-core.o gpiolib-acpi-quirks.o`). The trigger during use is
s2idle: `pinctrl-amd` registers `acpi_s2idle_dev_ops`. An unprivileged
user can enter suspend if the system policy allows it. The wake itself
is firmware/hardware, not a userspace memory-safety bug.

**Step 5.5.** Record: The same table already ignores wake or interrupt
on other AMD and ASUS machines (ZenBook UX325UAZ `AMDI0030:00@18` is
`ignore_interrupt` for a storm; ProArt PX13, GPD, Acer Nitro, Dell, HP).
No second copy of `ZenBook UX425UA_UM425UA` exists.
`drivers/input/serio/i8042-acpipnpio.h` has a different i8042 reset
quirk for product names `Zenbook UX425QA_UM425QA` and `ZenBook UX425`.
Those strings do not match this GPIO entry, and they do not share code
with it.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`. `Makefile` is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `drivers/gpio/gpiolib-
acpi-quirks.c` exists. `ignore_wake` and the DMI table exist. The
UX425UA_UM425UA row is not in the file. The suspend bug is present for
that laptop on this tree because the wake-capable `_AEI` handler is
still armed.

**Step 6.2.** Record: Clean apply. The hunk context is the Dell
Precision 7780 block that this file already has at lines 373–394, then
the terminator. No conflicting local edit.

**Step 6.3.** Record: `git log --grep` on `drivers/gpio/` does not
contain this product. No earlier fix for the same wake pin is in this
tree.

## Phase 7: Subsystem context

**Step 7.1.** Record: GPIO ACPI (`drivers/gpio/gpiolib-acpi-quirks.c`),
used by x86 ACPI laptops including AMD `pinctrl-amd`. Criticality:
IMPORTANT for suspend on the matched laptop, PERIPHERAL for everyone
else because the match is one DMI product.

**Step 7.2.** Record: The quirk file is actively extended (five quirk
commits in the recent history listed above). The table is the maintained
place for this kind of fix.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Only systems whose DMI vendor
is `ASUSTeK COMPUTER INC.` and whose product name is exactly `ZenBook
UX425UA_UM425UA`. Requires `CONFIG_GPIO_ACPI`, which is how this machine
describes the pin.

**Step 8.2.** Record: Every s2idle cycle on that laptop, as reported:
wake after 1–3 seconds when the PCIe root port drops power. Not a race.
The author states that the module parameter, which writes the same
`ignore_wake` string this quirk installs, stops it.

**Step 8.3.** Record: Failure mode is failed suspend (immediate resume,
no hardware sleep, battery drain). Severity HIGH for owners of this
laptop. It is not an oops, UAF, or data corruption.
`Documentation/process/stable-kernel-rules.rst` lists a hardware quirk
as a problem that bothers people and is eligible for stable.

**Step 8.4.** Record: Benefit is high for that model (s2idle works).
Risk is very low: one DMI row, existing mechanism, no API change, no
effect on other DMI ids. The tested workaround and the quirk are the
same assignment.

## Phase 9: Synthesis

Evidence for backporting:

- Reproduced s2idle failure on shipping hardware, with a tested
  workaround that this tree already implements as
  `gpiolib_acpi.ignore_wake`.
- Stable rules explicitly accept hardware quirks. This tree already
  carries the same kind of GPIO ACPI wake/interrupt quirks.
- About 13 lines, one file, obviously correct, no new API, clean context
  match against v7.3.6.
- Reviewed by an AMD platform maintainer and applied by a GPIO
  maintainer, according to the commit tags.
- Wake is dropped only for pin 24 on that DMI id. The IRQ is still
  requested, so runtime ACPI events on that pin are unchanged. The
  author reports intentional wake still works.

Evidence against:

- Not a crash, leak, or security bug. Impact is one laptop model.
- The lore thread could not be fetched, so list discussion, NAKs, and an
  explicit stable nomination were not confirmed.
- If pin 24 were also a required wake source, this would drop it. The
  commit describes it as the GPP3 bridge `ExclusiveAndWake` line, and
  the parameter test is reported to leave user-initiated wake working.

Unresolved: mailing-list thread body; how many users beyond the author;
the SSDT bytes themselves (taken from the commit message).

Stable checklist:

1. Obviously correct and tested? **PASS** — same string the author
   already booted with; identical to neighboring quirk entries.
2. Fixes a real bug that affects users? **PASS** — s2idle does not stay
   down on this ZenBook.
3. Important issue? **PASS** — hardware quirk / broken suspend, which
   the stable rules name directly. Severity HIGH for that platform, not
   a universal crash.
4. Small and contained? **PASS** — one table element, well under 100
   lines.
5. No new features or APIs? **PASS** — no new parameter, struct field,
   or exported symbol.
6. Applies to this tree? **PASS** — the table, `ignore_wake`, and the
   Dell 7780 context are in v7.3.6; the new row is not.

Exception category: hardware quirk / workaround for broken suspend on a
specific DMI id.

This should be backported to the checked-out 7.3.6 tree.

Verification:

- [Phase 1] Parsed subject and tags from the supplied commit message:
  author Kivan, Reviewed-by Mario Limonciello (AMD), Link msgid
  `20260821070651.39763-1-vaknins33@gmail.com`, SOB Bartosz Golaszewski.
  No `Fixes:`, no syzbot, no `Cc: stable`.
- [Phase 2] Read `drivers/gpio/gpiolib-acpi-quirks.c` lines 24–28,
  73–117, 133–137, 373–424. The new row is absent;
  `acpi_gpio_setup_params()` already applies `.ignore_wake`.
- [Phase 2] Read `acpi_gpio_irq_is_wake()` (lines 340–358) and
  `acpi_gpiochip_request_irq()` (lines 214–228): a match logs `Ignoring
  wakeup on pin %u` and skips `enable_irq_wake()`.
- [Phase 3] `git blame -L 373,424 -- drivers/gpio/gpiolib-acpi-
  quirks.c`: Dell entry `2d967310c49ed`, setup function `92dc572852ddc`
  (2025-05-21). `git merge-base --is-ancestor 2ccb21f5516af HEAD` exit
  0. `git merge-base --is-ancestor 0e3b175f07924 HEAD` exit 0.
- [Phase 3] `git log --oneline -30 -- drivers/gpio/gpiolib-acpi-
  quirks.c`: quirk-only history, no UX425 commit. `git log
  --author=Kivan -- drivers/gpio/` empty.
- [Phase 4] WebFetch and curl of lore, msgid.link, and lkml returned
  Anubis HTTP 200 challenge pages. yhbt.net HTTP 503. Patchwork mbox
  HTTP 404. Patchwork API `[]`. `b4` is installed but `b4 dig` requires
  a commitish that is not in this repo.
- [Phase 5] `gpiochip_add_data()` calls `gpiochip_add_irqchip()`
  (`gpiolib.c` 1346), which calls `acpi_gpiochip_request_interrupts()`
  (`gpiolib.c` 2294). `pinctrl-amd.c` 1240 calls `gpiochip_add_data()`.
  Second caller `acpi_populate_gpio_lookup()` line 742 uses the consumer
  device, not `AMDI0030:00`.
- [Phase 5] `drivers/gpio/Makefile` builds the quirk file under
  `CONFIG_GPIO_ACPI`. Tree grep for `UX425` / `UM425` hits only
  `i8042-acpipnpio.h` product names `Zenbook UX425QA_UM425QA` and
  `ZenBook UX425`, which are different strings and a different
  subsystem.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `make kernelversion` =
  `7.3.6`. HEAD commit `1a0388846138e` “Linux 7.3.6”. Quirk row not
  present. Diff context matches lines 375–395.
- [Phase 7] `MAINTAINERS`: GPIO SUBSYSTEM maintainers include Bartosz
  Golaszewski \<brgl@kernel.org\>; GPIO ACPI maintainers Mika Westerberg
  and Andy Shevchenko; Mario Limonciello (AMD) \<superm1@kernel.org\> is
  a listed AMD driver maintainer.
- [Phase 8] `Documentation/process/stable-kernel-rules.rst` lines 9–20:
  patches must exist upstream, be obviously correct and tested, stay
  within 100 lines, and may fix a hardware quirk.
- UNVERIFIED: lore review comments, whether anyone else hit the bug, and
  the raw SSDT bytes. Those gaps do not change the code match in this
  tree.

**YES**

 drivers/gpio/gpiolib-acpi-quirks.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index a0116f004975a..dd4db58d36ad0 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -392,6 +392,19 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_wake = "VEN_0488:00@355",
 		},
 	},
+	{
+		/*
+		 * Spurious wakeups from GPP3 PCIe bridge interrupt
+		 * Found in BIOS UX425UA.301
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "ZenBook UX425UA_UM425UA"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_wake = "AMDI0030:00@24",
+		},
+	},
 	{} /* Terminating entry */
 };
 
-- 
2.53.0

