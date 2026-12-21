Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874148;
	b=LRSzhQvAu1rdyWO3JfUG6UQ+3hdGhz7UWRjWWqe00UR5+TRJN0VQxf7XEIYM6vU7gAlN
	 BFFpquv4WtmEqVIAaJ9dhMD4CjEVVEfM8eLt8RqK9GcswevO7EsbPiCaMHwE/I5l0rCBS
	 k0/aiVNSKqhVEbMTUC+Pe8psL+Aj5cxZP0UMCY4OsHRDiMPh7yvbIy9hQPdH5t2lcILIt
	 BC6mQDoCmFEimT/VvxC/GVbmYQrdXj/kKNq2uf/byIbvfh0IlaUv5oAYNg5Of2i0FhC2/
	 ZnYOg0q9Kn8yMrXhmH0rB/VY39CdCqiDlRB0URZl0RZ67fuj5I/w5VFJD1qmOzL8uLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2G5LgCEcXLjzd6jYJHXjv8XX3tMtH1UKq7AhDcrmD6A=;
	b=39/+DfGGwoXPH10D5Q5cSeIJ398HnW3DAoJSzm4wUaws+sgAwepGMbzbuFX90MzANABl
	 7AtL+PTS17oNWv9vs2KOgeKSXcDziqxR4IbBAbamxahhgNHNRpXV/DstBRFay0gzGd+UI
	 WQfZowggyRleGYW8bvG5mDu8rdBkJRDzwkKIZ/NE0CYGbxMHG03GCCfEhtfnAZaZyKIfB
	 Du2UD6EijZRaS9TNmaLw7eHZp13Ui5Eqy3JufTj86Of2k9M1PqHsnSzrAb3LX4pvVB5Id
	 mXZMXR9DJ4wUkPrDfj/OSnM5JPX+X2f6M+SnZj/jbV08KFhb5YOB11hGSF2TRgNKWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeUSZSLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C346093174;
	Mon, 21 Dec 2026 17:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeUSZSLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E70B1F000DD;
	Mon, 21 Dec 2026 17:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874148;
	bh=2G5LgCEcXLjzd6jYJHXjv8XX3tMtH1UKq7AhDcrmD6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BeUSZSLmq3Vrzx5O4/ZTqmo9/rUbAjzleBHyDqd9hhnewiccqPd8EPZQf/DiO+CRq
	 LgEZiKSA1MUx7d88tMwsqN+MstQw/bdeAMMRiTEZmv4nqew53KsDrD3cMUuOmKKaCV
	 svuG6d8flrGxGfuBXdPZbgS5TYL+TX4Whsslzex3bylJm1k5PjX+hbCwJsDY7g0nn2
	 uGTKQmzRch2eMbalnNvCqEfEW3KCd0kv5TXXzMorsIda4OB3IgYQ9gYpj1aykfvCbQ
	 mBotv+2MzZye434bFX382CoTfuckOs3FpM/XnFQvueNkvFUY/aKZdPbIkGWQuON+fZ
	 48B12rCEzeEDw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Cemin <dcemin@nvidia.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: asus: map Consumer brightness usages on I2C keyboards
Date: Mon, 21 Dec 2026 11:56:59 -0500
Message-ID: <20261221171316.1184659-504-sashal@kernel.org>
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

From: David Cemin <dcemin@nvidia.com>

[ Upstream commit 92cbe1442b0980dcc96f2d1d71049a18b044cb51 ]

Several ASUS laptops carry their keyboard on an I2C-HID device with ID
0B05:4B42, the same ID as the Zenbook A16 (UX3607OA), so they bind to
hid-asus with I2C_KEYBOARD_QUIRKS since
commit 206107536018 ("HID: asus: support the Zenbook A16 (UX3607OA) keyboard").

Unlike the A16, which reports its brightness hotkeys on the ASUS vendor
page, these keyboards report them as the standard Consumer usages
Display Brightness Decrement (0x70) and Display Brightness Increment
(0x6f) on report 3. I2C_KEYBOARD_QUIRKS includes QUIRK_NO_CONSUMER_USAGES,
whose input mapping ignores every Consumer usage except mute and volume,
so the brightness keys never produce input events. The keys work when
the keyboard happens to be bound to hid-generic, which maps those usages
by default, and stop working as soon as hid-asus claims the device.

Let the two display brightness usages through the filter so hid-input
maps them to KEY_BRIGHTNESSUP and KEY_BRIGHTNESSDOWN. Keyboards that do
not report them are unaffected.

Tested on two ASUS laptop models with this keyboard: with the keyboard
bound to hid-asus, the brightness keys now adjust the panel brightness.

Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `92cbe1442b09` to the checked-out v7.3.6 tree.** This tree
binds the affected ASUS keyboard to `hid-asus`, which drops both
display-brightness keys. The two-line patch applies cleanly and restores
mappings that already exist in HID core. The author confirmed that the
keys adjusted panel brightness on two laptop models. [Upstream commit](h
ttps://linux.googlesource.com/linux/kernel/git/torvalds/linux.git/+/92cb
e1442b0980dcc96f2d1d71049a18b044cb51)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `HID: asus`. Action `map`. The stated intent
  is to restore standard Consumer-page brightness keys on affected I2C
  keyboards.
- **1.2 Record:** The complete trailers are `Signed-off-by: David Cemin
  <dcemin@nvidia.com>` and `Signed-off-by: Jiri Kosina
  <jkosina@suse.com>`. The two-model test is documented in the body.
  There are no other trailers.
- **1.3 Record:** The author reports that some keyboards sharing ID
  `0B05:4B42` send brightness on Consumer report 3. The keys work under
  `hid-generic` and stop generating input events when `hid-asus` binds.
  The message identifies `206107536018` as the change that brought these
  keyboards under the ASUS filter. It gives no release number.
- **1.4 Record:** This is a functional regression fix. Although the
  subject says “map,” the body documents working keys lost after a
  driver-binding change. [Original submission](https://patch.msgid.link/
  20261020220919.611287-1-dcemin@nvidia.com)

### Phase 2 — Diff

- **2.1 Record:** One file, one function, one hunk. `drivers/hid/hid-
  asus.c` gains two case labels in `asus_input_mapping()`, with zero
  deletions.
- **2.2 Record:** Before the patch, Consumer usages `0x6f` and `0x70`
  reach `default` and return `-1` during input configuration. Afterward,
  both return `0`, allowing HID core to map them to `KEY_BRIGHTNESSUP`
  and `KEY_BRIGHTNESSDOWN`, respectively. [ASUS
  filter](/home/sasha/linux-cve/drivers/hid/hid-asus.c:1332) · [Core
  mappings](/home/sasha/linux-cve/drivers/hid/hid-input.c:1158)
- **2.3 Record:** The bug is an overly restrictive filter. The original
  filter suppresses dummy descriptor usages that could make a keyboard
  appear to be a pointer. Both newly admitted usages map to `EV_KEY`.
- **2.4 Record:** The fix is surgical. An isolated comparison of the
  original and patched switches across all 65,536 Consumer usage IDs
  found exactly two changed results. The residual risk comes from other
  keyboards that share the quirk and declare those same usages.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the filter to `0485b1ec280c`, first
  present in the v4.12 development cycle. The regression for `0B05:4B42`
  began with `206107536018`, which is absent from v7.2, present in
  v7.3-rc1, and an ancestor of this checkout.
- **3.2 Record:** There is no `Fixes:` trailer. I followed the body’s
  reference instead. `206107536018` adds the `0x4b42` device ID and
  assigns `I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION`. The
  first flag set includes `QUIRK_NO_CONSUMER_USAGES`. [Local quirk
  definition](/home/sasha/linux-cve/drivers/hid/hid-asus.c:104) · [Local
  device match](/home/sasha/linux-cve/drivers/hid/hid-asus.c:1699)
- **3.3 Record:** The three subsequent changes to this file in the local
  history cover worker teardown, keyboard initialization on touchpads,
  and allocation conversion. The Consumer filter still matches the
  original blamed lines.
- **3.4 Record:** David Cemin authored the patch and reported the
  hardware tests. A path-limited upstream HID author search from 2018
  onward found only this commit. The local `MAINTAINERS` entry names
  Jiri Kosina and Benjamin Tissoires for HID core. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:11598)
- **3.5 Record:** The patch adds no symbols and requires no companion
  change. The local driver has the filter, and the local core has both
  key mappings.

### Phase 4 — Mailing lists and bug report

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, v1, posted October 20, 2026. The saved thread contains
  the submission and Jiri Kosina’s November 19 reply accepting it. There
  was no change request, objection, or stable nomination in that thread.
  [Submission](https://patch.msgid.link/20261020220919.611287-1-
  dcemin@nvidia.com) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/11/19/3441)
- **4.2 Record:** `b4 dig -w` identified Cemin, both HID maintainers,
  Konrad Dybcio, and the `linux-input`, `linux-kernel`, and `linux-
  tegra` lists. Kosina’s reply confirms his acceptance. Recipient status
  alone does not establish review by the others.
- **4.3 Record:** Ubuntu bug 2171100 reports that F5/F6 produce no input
  events with `hid-asus` bound. It also explains why the symptom can
  vary across boots with driver binding. Launchpad records one affected
  account. The upstream author reports tests on two models. The total
  affected population is unknown. [Ubuntu bug
  2171100](https://bugs.launchpad.net/bugs/2171100)
- **4.4 Record:** The archived submission is a single `[PATCH]`. The
  revision search found no companion patches.
- **4.5 Record:** Searches scoped to the stable list by subject, device
  ID and symptom, and stable-list recipient found no matching
  discussion. A control query returned other stable-list messages. This
  establishes the search result only.

### Phase 5 — Code semantics

- **5.1 Record:** `asus_input_mapping()` is the only modified function.
  [Callback definition](/home/sasha/linux-cve/drivers/hid/hid-
  asus.c:1231)
- **5.2 Record:** The ASUS driver registers it as `.input_mapping`.
  During probe, `asus_probe()` starts the HID device. The path through
  `hid_connect()`, `hidinput_connect()`, and
  `hidinput_configure_usages()` reaches `hidinput_configure_usage()`,
  which invokes the callback for each eligible usage. [ASUS
  registration](/home/sasha/linux-cve/drivers/hid/hid-asus.c:1768) ·
  [Core callback invocation](/home/sasha/linux-cve/drivers/hid/hid-
  input.c:771)
- **5.3 Record:** The callback reads the device quirks through
  `hid_get_drvdata()`. The changed branch calls no function. HID core
  interprets its return value, and the existing `map_key_clear()` cases
  assign the key codes.
- **5.4 Record:** At runtime, `i2c_hid_irq()` reads the keyboard report
  and passes it to HID core through `hid_safe_input_report()`.
  `hidinput_hid_event()` skips usages whose type was cleared by the
  ignore path. A mapped key can reach `input_event()`. An ordinary
  physical keypress exposes the regression. [I2C report
  delivery](/home/sasha/linux-cve/drivers/hid/i2c-hid/i2c-hid-
  core.c:583) · [Ignored-usage check](/home/sasha/linux-
  cve/drivers/hid/hid-input.c:1585)
- **5.5 Record:** The ASUS vendor-page brightness usages already map to
  the same two key codes. That explains why the A16’s vendor-page keys
  and the affected models’ Consumer-page keys behave differently despite
  sharing a device ID. [Vendor-page mappings](/home/sasha/linux-
  cve/drivers/hid/hid-asus.c:1259)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The ID match, quirk assignment, and rejecting switch
  are all present.
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff at local line 1335 with a 36-line offset. No adjustment is
  required.
- **6.3 Record:** The local filter still admits only mute and volume.
  The path-limited history search found the A16 binding change and no
  equivalent brightness fix.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  changed code belongs to the ASUS HID driver, built under
  `CONFIG_HID_ASUS`. The generic HID mappings it uses already exist.
  [Driver configuration](/home/sasha/linux-cve/drivers/hid/Kconfig:187)
- **7.2 Record:** HID is actively maintained. The latest 20 local HID
  changes include ASUS worker teardown, I2C-HID shutdown handling, and
  input fixes in other drivers.

### Phase 8 — Impact and risk

- **8.1 Record:** The confirmed affected population is users of ASUS
  laptops whose `0B05:4B42` keyboard sends Consumer-page brightness
  reports while bound to `hid-asus`. The filter also serves I2C ID
  `0x8585` and the T100TA/T100TAF USB keyboard entries. [I2C
  entries](/home/sasha/linux-cve/drivers/hid/hid-asus.c:1696) · [USB
  entries](/home/sasha/linux-cve/drivers/hid/hid-asus.c:1740)
- **8.2 Record:** On an affected binding, pressing either brightness key
  exposes the failure without privileges. The author’s comparison and
  the Ubuntu report both identify driver binding as the relevant
  condition. [Bug report](https://bugs.launchpad.net/bugs/2171100)
- **8.3 Record:** **MEDIUM.** Both keyboard controls for panel
  brightness cease to function. This is a reproducible loss of hardware
  functionality.
- **8.4 Record:** **High benefit on affected machines, low regression
  risk.** The patch restores both controls. On another device sharing
  the quirk, a descriptor that declares either usage could now advertise
  the corresponding key capability. The evidence covers two tested
  models, and the switch comparison bounds the change to those two
  usages.

### Phase 9 — Synthesis

- **9.1 Record:** The local tree contains the regression, the author
  demonstrated recovery on hardware, and the patch applies cleanly. The
  consideration against backporting is the shared quirk. Hardware
  behavior on its other device IDs remains unverified.
- **9.2 Record:** The requested stable criteria are assessed below
  against the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing core mappings,
exhaustive switch comparison, author’s two-model hardware test |
| Fixes a real user-visible bug | PASS | Lost brightness events
documented upstream and in Ubuntu bug 2171100 |
| Important issue | PASS | Both brightness controls are lost on affected
hardware. The rules explicitly include hardware quirks. |
| Small and contained | PASS | Two additions in one switch |
| No new feature or API | PASS | Reuses existing input events and key
codes |
| Applies to the local tree | PASS | Upstream diff passes `git apply
--check` on v7.3.6 |

- **9.3 Record:** The hardware-quirk exception applies. This corrects a
  quirk for keyboards the driver already claims.
- **9.4 Record:** The verified loss of both brightness controls and the
  narrow, tested fix justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the non-merge commit by subject and file on
`origin/master`. `git show` confirmed the author, body, two sign-offs,
and hardware-test statement. |
| 2 | Compared the supplied diff with the upstream blobs and
`--numstat`. Applied the patch to a temporary copy of the local source,
compiled the before/after Consumer switches, and compared every usage
ID. Only `0x6f` and `0x70` changed, both from `-1` to `0`. |
| 3 | Used range-limited blame, inspected both introducing commits, ran
release and `HEAD` ancestry checks, and searched file history, author
history, and references to `asus_input_mapping`. Verified maintainer
roles in the checkout. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m` and read both
archived messages. Direct lore web requests failed, including an HTTP
403 on retry. The b4 archive returned the thread and answered the
stable-list control query. Launchpad’s API supplied the bug description
and affected-account count. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
verified callback registration, probe and report paths, return-value
handling, generic key codes, and vendor-page mappings. |
| 6 | Checked the Makefile, exact tag, `HEAD`, relevant file contents
and history, and clean application of the upstream patch. |
| 7 | Inspected HID `Kconfig`, `Makefile`, `MAINTAINERS`, and the latest
20 path-limited HID commits. |
| 8 | Cross-checked the device table and shared-quirk users against the
author’s test and the distribution report. **Unverified:** hardware
behavior on additional models and total prevalence. I did not run a
local hardware test. |
| 9 | Compared the verified behavior, patch size, hardware evidence, and
applicability with `Documentation/process/stable-kernel-rules.rst`. |

**YES**

 drivers/hid/hid-asus.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 2610bc5222540..bec86c0e59508 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1343,6 +1343,8 @@ static int asus_input_mapping(struct hid_device *hdev,
 		case 0xe2: /* Mute */
 		case 0xe9: /* Volume up */
 		case 0xea: /* Volume down */
+		case 0x6f: /* Display brightness increment */
+		case 0x70: /* Display brightness decrement */
 			return 0;
 		default:
 			/* Ignore dummy Consumer usages which make the
-- 
2.53.0

