Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874024;
	b=h94kSXKdZFDrYi2+4t0pEFEysJbGd0WrxiM31VD31VG5Sa4SRgv51kLgYlijYgVCJ0lB
	 MpiQe6XsYJhVJI5SKbQA/qARF6wB+Kzf6IwltzNsFiNAd+m4jmVHHyTmbR3mV6371YtAh
	 PZaIRLRynHUHgWtM/5FC9w/mNeFPiuGY0Y4soh9aSdLwQ9qEDnknI9/odcvrYApo8IRJP
	 SO6+gWZArdx0L4+O96Y2/pFZCsZPTfyRsOFlsG0OS+/VyIYx2JYiTrUY/g2ilPCptyDSv
	 S+mICHeM0+ITRECU/Z4xaH/ceDm2oGH/GPMrl+onIaF+rgRW2spFjINMptOHRo3lXDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=e429i266faAAh0oEUOas4HUr9DZpK1WdPT2s3vAg7+o=;
	b=QDstjaO5gcMfiXch/lJbWowWMd6h9Bgp/iSogkDF3/HwnnkG4HmqYKF+QmxLmBz9+mU4
	 NLP5j8NmhV+/N8dGYKl7IiY0n528EGW09UHNs5efNU2OME2+O4FQdCm8WGhqd8l3D9nbO
	 MDu7IXVMJLLR1pCKZnn/Huvm5waScpsRQQP1bs6JauakA1CN/7WkaicMWplwCy3zU5fOj
	 0eTlguGqoNRkSvR+FDpCkTet3fIeK4xvokUNA1wbeucjxOKIxBD7RJIxdwRLqnAKr/ylq
	 NSo5fDe4sZONkaKExYybfytP4wOJ+bqVz/8Qplp/W/meN4w3yOMpXWBcri3NIpwAsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpVqoBX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE5360D8AD3;
	Mon, 21 Dec 2026 17:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpVqoBX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B831F000DD;
	Mon, 21 Dec 2026 17:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874023;
	bh=e429i266faAAh0oEUOas4HUr9DZpK1WdPT2s3vAg7+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JpVqoBX7bzvqQCE6TCEUiTNq62/EUJlkM6494hPuqCOdCHx7rv1GialRRZk1RaoM0
	 wOjeKsSUxOt/DNMNdyZv7TDkSl7Tb/SLblH9pJMrWP90Gd3HAYcLMTKdKiaSLhtVSQ
	 7uhj9m0+pc0cdvG14nW/K5jE5OGCC3Eu1P2xXvL9/NXGYvf8gq3PAwLZa3msv7gJT6
	 NquTE8ghWwXcD51HF7vV997TVZ7uMZbP+L9LwcUAFqMUxxGn/JNcG8Wg+qjFW0+jh9
	 eKVOL/3YWe1WzAfv9zyv/cwBgcMgMUA+HzuOMzhPK/I9V7U6ODNadzWZjMz4xduxrc
	 tUFeV33YV6xVw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jianjun Lang <jianjun.lang@ntu.edu.sg>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: steelseries: Add MSI Raider A18 HX A7VHG to RGB DMI table
Date: Mon, 21 Dec 2026 11:55:52 -0500
Message-ID: <20261221171316.1184659-437-sashal@kernel.org>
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

From: Jianjun Lang <jianjun.lang@ntu.edu.sg>

[ Upstream commit c77a6be2ec23afe969046cbee63fa5a4945b58c1 ]

The MSI Raider A18 HX A7VHG (board MS-182K) uses the same internal
SteelSeries KLC (1038:1122) and ALC (1038:1161) RGB controllers as the
A9WJG, with the same 524-byte feature report layout and the same ALC
LED IDs (0x00-0x02 lightbar segments, 0x03 lid logo).

Add it to the DMI allow-list so the keyboard backlight and lightbar
LED class devices are registered on this model as well.

Tested on MSI Raider A18 HX A7VHG (BIOS E182KAMS.10D). Both devices
bind on interface 0 and create steelseries::kbd_backlight and
steelseries::lightbar. Writing multi_intensity and brightness changes
the keyboard, lightbar and logo colors and brightness as expected.

Signed-off-by: Jianjun Lang <jianjun.lang@ntu.edu.sg>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c77a6be2ec23` to the checked-out v7.3.6 tree.** This tree
already supports both SteelSeries RGB controllers in the MSI Raider A18
HX A7VHG. The missing DMI entry causes probe to skip registration of the
keyboard-backlight and lightbar controls. The seven-line patch applies
cleanly, and the author verified both controls on the named laptop.
[Local probe path](/home/sasha/linux-cve/drivers/hid/hid-
steelseries.c:588) · [Hardware test
report](https://lore.kernel.org/linux-input/20261103-b4-a7vhg-
dmi-v1-1-f57c90da16a9@ntu.edu.sg/)

### Phase 1 — Commit message

| Step | Record: findings |
|---|---|
| 1.1 | Subsystem `HID: steelseries`. Action `Add`. The patch identifies
the Raider A18 HX A7VHG, board `MS-182K`, as compatible with the
existing RGB driver. |
| 1.2 | The complete trailers are `Signed-off-by: Jianjun Lang
<jianjun.lang@ntu.edu.sg>` and `Signed-off-by: Jiri Kosina
<jkosina@suse.com>`. The hardware test is described in the body. |
| 1.3 | The author reports that the A7VHG uses the same keyboard
controller (`1038:1122`), lightbar/logo controller (`1038:1161`),
524-byte report, and four lighting-zone IDs as the supported A9WJG. On
BIOS `E182KAMS.10D`, both controllers bound on interface 0. Writes to
`multi_intensity` and `brightness` changed the keyboard, lightbar, and
logo as expected. The message specifies no affected kernel version. |
| 1.4 | The subject describes the change directly. Its user-visible
purpose is to expose two existing LED class devices on compatible
hardware. |

### Phase 2 — Diff and behavior

| Step | Record: findings |
|---|---|
| 2.1 | One file, `drivers/hid/hid-steelseries.c`, **+7/−0**. The sole
hunk adds one initializer to `steelseries_msi_rgb_dmi_table`. It
modifies no function. |
| 2.2 | Before the patch, the table contains only A9WJG/MS-182L. On
A7VHG, `steelseries_probe()` clears `STEELSERIES_MSI_RGB`, continues
generic HID setup, and skips LED registration. With the new entry, a
matching controller on interface 0 keeps the flag and reaches RGB
registration after successful HID setup. |
| 2.3 | The mechanism is a missing hardware identifier. The new entry
requires the MSI vendor, A7VHG product, and MS-182K board strings
together. |
| 2.4 | Regression risk is low. `DMI_MATCH` uses substring matching, so
the scope is bounded by the conjunction of three DMI fields, the
existing USB IDs, and the interface-0 check. The tested report encoder
and USB transfer code are reused verbatim. |

### Phase 3 — Git history

| Step | Record: findings |
|---|---|
| 3.1 | `git blame` attributes the original single-model table to
`2346d6997b70`, David Glushkov’s A9WJG RGB support. Ancestry checks
place its first mainline release at v7.3, present by v7.3-rc1. The A7VHG
omission dates to that table’s introduction. |
| 3.2 | There is no `Fixes:` target. Independently inspecting
`2346d6997b70` confirmed the original author deliberately gated support
by model because the keyboard controller ID is shared across laptops
with different key layouts. That commit is an ancestor of local `HEAD`.
|
| 3.3 | The two subsequent local file commits concern an Arctis device
label (`44300576b5bc`) and the headset-driver split (`3d569aafe310`).
The local driver file and the candidate’s parent have the identical Git
blob `7292da0313e1`. |
| 3.4 | The scoped author search found this candidate as Jianjun Lang’s
only `drivers/hid` commit through the candidate revision. The submission
establishes the author as the A7VHG hardware tester. `MAINTAINERS`
identifies signatory Jiri Kosina as a HID maintainer. |
| 3.5 | The existing A9WJG implementation supplies the table, USB IDs,
interface check, registration, and report encoder. All are present
locally. The candidate needs no companion patch. |

### Phase 4 — Mailing-list investigation

| Step | Record: findings |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. `-a` found
one revision, v1, submitted November 3. The retrieved thread contains
the patch and Kosina’s November 19 acceptance, with no objection, change
request, or stable nomination. [Original
submission](https://lore.kernel.org/linux-input/20261103-b4-a7vhg-
dmi-v1-1-f57c90da16a9@ntu.edu.sg/) · [Maintainer
reply](https://lore.kernel.org/linux-
input/81n25q38-45oq-3q6q-prq3-244qo78n15o9@xreary.bet/) |
| 4.2 | `b4 dig -w` identified both HID maintainers, Jiri Kosina and
Benjamin Tissoires, original RGB-support author David Glushkov, and the
`linux-input` and `linux-kernel` lists. Kosina replied. |
| 4.3 | The submission contains a first-hand test on one named machine.
The model and board searches found no separate bug report or
independently tested second machine. |
| 4.4 | The archive identifies a standalone `[PATCH]`. The submission
describes its dependency on the existing A9WJG implementation. |
| 4.5 | Stable-list searches for `A7VHG` and `MS-182K` returned no
matches. A control query returned messages from the same archive. I
found no stable-specific technical objection or nomination. |

### Phase 5 — Code semantics and reachability

| Step | Record: findings |
|---|---|
| 5.1 | The only changed symbol is the static DMI table. |
| 5.2 | Its only driver reference is in `steelseries_probe()`, the
registered HID probe callback. HID core invokes that callback during
device binding. |
| 5.3 | Probe calls `dmi_check_system()` and
`steelseries_msi_rgb_is_interface0()`. With the quirk active,
`steelseries_msi_rgb_register()` selects `steelseries::kbd_backlight` or
`steelseries::lightbar` by controller and calls
`devm_led_classdev_multicolor_register()`. |
| 5.4 | The missing controls are observable from userspace after probe.
Once registered, the two sysfs store handlers call
`led_set_brightness()`. The LED core can dispatch the driver’s blocking
callback, which encodes the color values and sends the 524-byte USB
feature report. |
| 5.5 | The adjacent A9WJG entry uses the same three-field DMI pattern.
Both models use the same existing controller IDs and report
implementation. |

### Phase 6 — Applicability to the checkout

| Step | Record: findings |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`** at `1a0388846138`. Its
checked-in table ends immediately after A9WJG/MS-182L. [Local DMI
table](/home/sasha/linux-cve/drivers/hid/hid-steelseries.c:351) |
| 6.2 | `git apply --check --index` succeeded against this checkout. The
preimage is byte-identical. No backport adjustment is needed. |
| 6.3 | Local HID source and path-limited history searches found neither
an A7VHG/MS-182K entry nor an alternative fix for this omission. |

### Phase 7 — Subsystem context

| Step | Record: findings |
|---|---|
| 7.1 | **PERIPHERAL** for this change. It affects model identification
in the SteelSeries USB HID lighting driver. [Driver ID
table](/home/sasha/linux-cve/drivers/hid/hid-steelseries.c:655) |
| 7.2 | HID is actively maintained. The 20 most recent local
`drivers/hid` commits include device support and fixes across several
drivers. |

### Phase 8 — Impact and risk

| Step | Record: findings |
|---|---|
| 8.1 | The affected population is A7VHG owners using the SteelSeries
USB HID driver with reachable multicolor LED class support and DMI
matching. |
| 8.2 | The omission occurs deterministically at normal device probe on
that configuration. No user action or race is required. Subsequent
userspace control requires write access to the LED attributes, whose
default mode is `0644`. |
| 8.3 | **LOW system severity.** The concrete failure is loss of both
driver-provided RGB controls. Generic HID setup continues. The patch and
report identify no crash, corruption, or security consequence. |
| 8.4 | The benefit is concrete for affected owners: working keyboard,
lightbar, and logo control. Regression risk is low because the candidate
adds only a tested identification entry behind the existing device and
interface checks. |

### Phase 9 — Stable decision

| Step | Record: findings |
|---|---|
| 9.1 | **For backporting:** demonstrated hardware benefit, author
testing on the exact model, existing local implementation, narrow
matching, and a clean apply. **Against:** limited affected population
and low failure severity. **Unverified:** behavior on other BIOS
revisions and independent hardware testing. Neither is needed to
establish the benefit on the reported configuration. |
| 9.2 | The requested criteria are scored below against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). |
| 9.3 | The existing-driver hardware-ID exception applies. This is a DMI
identification entry for controllers the driver already supports. |
| 9.4 | Backport the patch unchanged to v7.3.6. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | One model entry and
successful on-device tests of both controllers. |
| 2. Real user-visible problem | PASS | Probe skips both LED class
devices without the match. |
| 3. Serious failure | FAIL | Loss of lighting control has low system
severity. The hardware-ID exception independently qualifies it. |
| 4. Small and contained | PASS | Seven added lines in one static table.
|
| 5. No new feature or API | PASS | Reuses the local multicolor LED
interface and report implementation. |
| 6. Applies to this tree | PASS | Identical driver preimage and
successful indexed apply check. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the exact non-merge subject in `origin/master` and read
the full Git message. Confirmed commit identity, both trailers, hardware
identifiers, BIOS, and the author’s reported test. |
| 2 | Inspected the full diff and `--numstat`, the local probe and
registration bodies, and the DMI matching implementation. Confirmed one
table hunk, three conjunctive substring checks, and generic HID
fallback. [DMI matcher](/home/sasha/linux-
cve/drivers/firmware/dmi_scan.c:847) |
| 3 | Ran line-limited blame, inspected the introducing commit, checked
release and `HEAD` ancestry, searched file and author history, compared
blob IDs, and consulted `MAINTAINERS`. These established provenance, the
local prerequisite, and maintainer roles. [HID maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:11598) |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes and
read both messages. Direct HTML access failed. The mbox and public-inbox
searches succeeded, including a positive control for the stable archive.
|
| 5 | Traced the table reference, HID callback, registration, both sysfs
stores, LED work dispatch, and USB transfer. Compared the existing A9WJG
match. [HID callback](/home/sasha/linux-cve/drivers/hid/hid-core.c:2838)
· [RGB registration](/home/sasha/linux-cve/drivers/hid/hid-
steelseries.c:540) · [USB transfer](/home/sasha/linux-
cve/drivers/hid/hid-steelseries.c:481) |
| 6 | Checked `git describe HEAD`, the Makefile version, driver source,
path-limited history, and model-string searches. The indexed apply check
exited successfully. |
| 7 | Read the HID maintainer entry and the latest 20 local HID commits
to establish scope and activity. |
| 8 | Checked Kconfig, driver build guards, USB IDs, interface
selection, LED attribute modes, and the author’s hardware report.
Severity and risk are assessments of those verified effects. |
| 9 | Compared the evidence with the checked-in stable rules and
verified upstream ancestry. I did not independently build the patch or
repeat the physical hardware test. |

**YES**

 drivers/hid/hid-steelseries.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-steelseries.c b/drivers/hid/hid-steelseries.c
index 7292da0313e11..116d5a01e6194 100644
--- a/drivers/hid/hid-steelseries.c
+++ b/drivers/hid/hid-steelseries.c
@@ -356,6 +356,13 @@ static const struct dmi_system_id steelseries_msi_rgb_dmi_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "MS-182L"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
+			DMI_MATCH(DMI_BOARD_NAME, "MS-182K"),
+		},
+	},
 	{ }
 };
 
-- 
2.53.0

