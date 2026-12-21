Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873890;
	b=SCHk/8E7fRK5J5cs8MhXBaqs/G40wZuf4Vk1Cr22+J1F3rGg6mR3Ys7a7sUfJZDoYCRK
	 b2uH0ixCeAB4Te+NzmH0iQlMxk+wcYP9R9co/bLEULLWqO9b+NGBSBHPfJ26oRLrxzhGV
	 5UMpLhuG0fKdqhgE6UDOIj1gnMtFDCRnqYugyzBO0CwhSn4Nbem7OdoDRZiO7OOoBA+eg
	 XDVVVBbH5PkozftR1UmZGB/lR9yD4wOSo1yVJZzRtK6eZMUaA8/+Z0bi8pJZf0plQsO8q
	 iLW9M5vPneaax8w7hCMZqwq/8z9tjVbvEo07zD8Q0AEPLfsV2wV42+lmrhvg5YTgL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vLKFCfVFEzPRuQoQ80zmqgk/NqCb2gqsuERXLeXQU8k=;
	b=IrW0M6GhYaxSMmIkYY37tpIg+0uLQV1nw70NI8zBqGkBInWyh0O7oLIf1vik2zQv/70i
	 ECtVcYEu7yM7ZYupot9okiXvDldogxn1uI1VzFvHMIR0FBgoczDGoctUaElnhs11KV+1L
	 GEGH9y7rK/5XwJvU3Gs2+VWRHvO+xcWm2mn1k1xX+OW4BBLsFG1tkNHMEJpBuDLKSst3f
	 Mheh8BDoyuJefQcNxyRyCLVaMHk2CHXobZKvya2vxKf0ZMzhtPTM2+a6YXOIyC3ElM967
	 3oJAAXOevQ94jfV1Rmm5nF2m3y1apcCeumtbhupBjFZrHwwxdepc1gWxe/t0aOOvjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PiEwEd/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D54606A683;
	Mon, 21 Dec 2026 17:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiEwEd/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AE51F000DB;
	Mon, 21 Dec 2026 17:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873890;
	bh=vLKFCfVFEzPRuQoQ80zmqgk/NqCb2gqsuERXLeXQU8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PiEwEd/HHshmelI7cCJUP8NuFO+4j5WG5SaFm7mn1FM9z9ZWsAGJRv7qC575ufXr4
	 Fs+JJ0aUF5TbjMf++RHWhzLST69uTzXZo+jdP+wA0UnjDHflEahJKyw26gauhP43X7
	 JHoAJRdxFdj9ZXr6svXK6NzIgmIsBsf4YBRQ5rSQw2BRhSjDIRCrQpm4JutjnSxrK6
	 jLnru26EbuhoDMrlAicWlhqhAry4eaCYKfMIbCUo8zSCVJ7gLzKtbQ1rXdMU1SPsk2
	 V57hfqvr7/raWgZ0OXNB31PqsaL+Iy/eM5ixHK4pH6GB112u6+AOL3pO3qbqEgcpY4
	 bMovOwhU2IsUg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: lenovo: suppress spurious F23 key events on ThinkPad T14s gen6/7 snapdragon
Date: Mon, 21 Dec 2026 11:54:50 -0500
Message-ID: <20261221171316.1184659-375-sashal@kernel.org>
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

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

[ Upstream commit 896143ce9368435c185e7d5a4f42380aeab01778 ]

The Lenovo ThinkPad T14s gen6/7 snapdragon version I2C-HID keyboard sends
spurirous F23 key-events when the Fn key is pressed/released. Leading to
e.g. garbage ESC-sequences in the terminal when doing FN key combos.

A hwdb entry was added to map these to KEY_UNKNOWN [1], but this also maps
the F23 part of the left-meta + left-shift + F23 combo send by the co-pilot
key to KEY_UNKNOWN making that key unusable.

Add a raw_event filter which removes any 0x72 codes from the 6 scancodes
reported in the standard HID keyboard boot protocol report, but only when
the report's modifier byte is not 0x0a to preserve the F23 press event
when the co-pilot key is pressed.

Link: https://github.com/systemd/systemd/pull/44733 [1]
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `896143ce9368435c` to the checked-out v7.3.6 tree.** The tree
supports the affected ThinkPad keyboard and passes its unwanted Fn-
generated F23 input through to userspace. The patch applies cleanly, the
patched driver compiles, and the report filter passed local tests. One
limitation matters for distributions: an installed hwdb rule that still
maps F23 to `KEY_UNKNOWN` will continue to mask the Copilot key even
after the kernel fix. [Upstream commit](https://git.kernel.org/linus/896
143ce9368435c185e7d5a4f42380aeab01778) · [systemd hwdb
change](https://github.com/systemd/systemd/pull/44733/files)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `HID: lenovo:` is the subsystem prefix. The action is
**suppress**. The stated intent is to discard unwanted F23 events on
Snapdragon ThinkPad T14s Gen 6 and Gen 7 keyboards. |
| 1.2 Tags | `Link: https://github.com/systemd/systemd/pull/44733 [1]` ·
`Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>` ·
`Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>` · `Signed-off-
by: Jiri Kosina <jkosina@suse.com>`. These are all the trailers. |
| 1.3 Body | The author reports that pressing or releasing Fn generates
F23, producing stray escape sequences during terminal use. The Copilot
key uses Left Meta + Left Shift + F23, so globally remapping F23 also
disables that chord. The message identifies the hardware generations and
gives no affected kernel release. |
| 1.4 Hidden fix | The user-visible bug is explicit. The less obvious
part is the probe change, which preserves the generic driver's existing
keyboard and TrackPoint input-device grouping when `hid-lenovo` takes
over. [Author’s review explanation](https://lore.kernel.org/linux-
input/032eb56b-89b8-4b5e-b291-4d4955e87009@oss.qualcomm.com/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/hid/hid-ids.h` gains one line.
`drivers/hid/hid-lenovo.c` gains 21. There are four hunks, 22 insertions
and zero deletions. Two functions change, `lenovo_raw_event()` and
`lenovo_probe()`, along with the device table and one ID definition. |
| 2.2 Hunk behavior | **ID definition:** adds ELAN product `0x000d`.
**Raw event:** for that product, on nine-byte report ID 8 with modifier
byte other than `0x0a`, scans slots 3–8, removes the first `0x72`,
shifts later keys left and zeroes the last slot. **Probe:** enables
`HID_QUIRK_INPUT_PER_APP` before `hid_parse()`. **Device table:** binds
the existing Lenovo driver to I²C `04f3:000d`. |
| 2.3 Mechanism | This is a hardware input-report quirk. The filter runs
before HID translates usages into key events, where the report still
contains the modifier byte that distinguishes the ordinary Copilot
chord. |
| 2.4 Quality and risk | The length check and loop bounds cover all six
slots, including F23 in the final slot. Other keys retain their order.
The modifier comparison is exact: `0x0a` passes F23, while `0x0b`
suppresses it. The `break` removes one occurrence. Both boundaries were
verified in the compiled callback. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f3d4ff0e04cc` introduced the existing Lenovo raw-event
callback in 2014. The relevant hardware history begins with
`7d1cbe2f4985`, which added the Gen 6 `keyboard@3a` HID-over-I²C node.
Ancestry places that board support first in v6.12 and confirms it is in
this checkout. The first firmware revision that emitted F23 is
unverified. |
| 3.2 Fixes target | No `Fixes:` trailer is present. The evidence
attributes the unwanted report to the keyboard. Blame establishes when
Linux supported the device, without attributing the firmware behavior to
a kernel commit. |
| 3.3 Related changes | Local Lenovo history includes `c7ee0b73c8c4`, an
X12 raw-report fix, and `df72cacda33f`, X13 Folio support. The upstream
file also contains `79aff9af185a`, a Yoga Slim 7x quirk absent locally.
The T14s patch applies and compiles without it. |
| 3.4 Author | Hans de Goede is a recurring contributor to this driver.
His history includes ThinkPad X1 keyboard support and the earlier
Ultrabook F23 workaround. Local `MAINTAINERS` lists reviewer Mark
Pearson as a Lenovo HID maintainer and committer Jiri Kosina as a HID
core maintainer. |
| 3.5 Dependencies | The local tree supplies `HID_I2C_DEVICE`,
`HID_QUIRK_INPUT_PER_APP`, and both driver callbacks. The change is
standalone. |

### Phase 4 — Mailing lists and bug reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified one standalone v1,
dated November 9, 2026. Pearson asked whether the TrackPoint change
belonged in a separate commit. De Goede explained that `hid-generic`
already sets the flag. Pearson accepted the explanation and gave his
review. Kosina subsequently confirmed application upstream. The five-
message thread contains no NAK or stable nomination. [Submission and
discussion](https://lore.kernel.org/linux-
input/20261109214349.391853-1-johannes.goede@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` identified Derek J. Clark and Mark
Pearson, Lenovo HID maintainers, Jiri Kosina and Benjamin Tissoires, HID
core maintainers, author Hans de Goede, and `linux-
input@vger.kernel.org`. Pearson supplied the recorded `Reviewed-by`. |
| 4.3 Bug reports | The original systemd report documents Fn emitting
F23 on Gen 6. De Goede’s later report documents the same behavior on Gen
7. Both identify the keyboard through the hwdb match for `04F3:000D`.
The reports establish two affected generations. The number of affected
users is unknown. [Gen 6
report](https://github.com/systemd/systemd/pull/41442) · [Gen 7
report](https://github.com/systemd/systemd/pull/44733) |
| 4.4 Series | `b4 dig -a` found one patch and one revision. The thread
contains no companion kernel patch or requested code revision. |
| 4.5 Stable discussion | Scoped `lei` searches of the stable archive
for the subject and for T14s with F23 or Fn returned no matching
messages. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `lenovo_probe()` and `lenovo_raw_event()` are the only
modified functions. |
| 5.2 Callers | The Lenovo `hid_driver` registers both callbacks. HID
core calls `.probe` from `__hid_device_probe()` during binding and
`.raw_event` from `__hid_input_report()` during report processing. |
| 5.3 Callees | Probe uses `hid_parse()` and `hid_hw_start()`. The new
raw-event branch uses only a bounded `memmove()` and a zero store. It
returns to normal HID processing without allocating, locking, or
dropping the whole report. |
| 5.4 Reachability | An ordinary keypress reaches the threaded I²C IRQ
handler, `i2c_hid_get_input()`, `hid_safe_input_report()`, then
`__hid_input_report()`. HID core runs the raw callback before
`hid_report_raw_event()` decodes the report and HID input emits key
events. No privilege is needed to trigger the physical keyboard
behavior. |
| 5.5 Similar patterns | The same callback already corrects a different
Lenovo keyboard’s Fn report in place. Commit `49429428381b` suppresses
F23 unconditionally for a different Ultrabook keyboard on resume. Its
product-specific mapping leaves the T14s issue unresolved. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Gen 6 keyboard node exists, the local HID keyboard
map translates `0x72` to `KEY_F23`, and the local Lenovo table lacks the
T14s match. Gen 6 alone establishes applicability to this tree. [Local
keyboard node](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi:855) |
| 6.2 Backport difficulty | `git apply --check --index --verbose` passed
all four hunks with line offsets only. The unchanged upstream diff also
applied to temporary copies of the two `HEAD` files. Kbuild compiled the
resulting `hid-lenovo.o` against the checkout’s x86-64 build
configuration. |
| 6.3 Equivalent fixes | Searches of local HID code and path-limited
history found no equivalent T14s filter. The existing Ultrabook F23
suppression has a different device match. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The patch changes the Lenovo HID
driver and its device-ID header. The report correction applies to one
I²C vendor/product match. |
| 7.2 Activity | The latest 20 local HID changes include device quirks,
transport fixes and driver changes. The Lenovo driver’s own history
shows active maintenance of keyboard mappings and raw-report handling. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the matching ELAN keyboard on the reported
Snapdragon T14s systems. The fix operates when `CONFIG_HID_LENOVO` is
built in or its module is loaded. |
| 8.2 Trigger | Ordinary Fn press/release and Fn combinations during
interactive use. The reports describe normal keyboard use, with no
timing race or exceptional system state required. |
| 8.3 Severity | **MEDIUM.** Stray terminal input is a real functional
defect, and the unconditional userspace workaround sacrifices a usable
key chord. The reports describe input malfunction without a crash or
data-loss claim. |
| 8.4 Risk and benefit | **High benefit on affected machines, low
regression risk.** The filter has narrow report guards and preserves
other simultaneous keys. Two limits are concrete: an extra modifier
changes the Copilot report’s treatment, and distributions that retain
the matching hwdb override still remap the surviving F23. [systemd
mapping](https://github.com/systemd/systemd/pull/44733/files) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** hardware reports for both generations, an
affected local device path, maintainer review, a clean apply, a
successful object build, and passing report tests. **Limitations:**
exact modifier matching and downstream keymap overrides. **Unverified:**
end-to-end operation on physical T14s hardware, Gen 7 enumeration on
this checkout, and the number of affected users. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** Bounds and
report transformations were checked in the compiled callback. **2. Real
bug — PASS.** The two hardware reports document it. **3. Important issue
— PASS.** It disrupts ordinary keyboard use and qualifies under the
documented hardware-quirk rule. **4. Small and contained — PASS.** Two
files, 22 additions. **5. No new feature or API — PASS.** It corrects
input through the existing driver. **6. Applies locally — PASS.** All
hunks applied and the patched object compiled. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7) |
| 9.3 Exception | Hardware workaround with a device-ID addition to an
existing driver. |
| 9.4 Decision | Backport the upstream patch unchanged to this checkout.
The kernel can suppress the unwanted Fn usage while preserving the
documented Copilot report for userspace. |

### Verification

- **Phase 1.** Checked the Makefile, `git describe HEAD`, commit
  identity, full message and trailers with `git show`. Matched the
  supplied subject and diff to `896143ce9368`.
- **Phase 2.** Inspected all four hunks and `--numstat`. Compiled the
  actual patched raw callback in a userspace harness with
  AddressSanitizer and UndefinedBehaviorSanitizer. All **118,272**
  combinations passed across modifier values, F23 positions or absence,
  report IDs, lengths and product matches. Six additional explicit
  reports passed, including Fn alone, release, a simultaneous key, the
  Copilot chord, an extra modifier and duplicate F23.
- **Phase 3.** Blamed both driver insertion sites and the ID header.
  Followed the Gen 6 keyboard node across the DTS-to-DTSI move. Used
  `git merge-base --is-ancestor` to verify its original board commit
  against release tags and `HEAD`. Inspected file, author and function
  history with path-limited queries and checked the maintainer entries.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w` and `-m` and read the five-
  message mbox. Initial lore requests returned HTTP 503, and direct
  browser/archive fetches failed. `b4` recovered the thread, and `lei`
  independently returned its five messages. Stable-list searches
  returned zero matches. Both systemd PRs and their actual hwdb diffs
  were verified through GitHub, using its API where the page fetch
  failed.
- **Phase 5.** Semcode was unavailable. Traced callback registration,
  I²C IRQ delivery, HID report dispatch, key translation and input
  emission directly in the checkout. Compared the generic probe flag and
  the older Lenovo F23 mapping. [I²C input path](/home/sasha/linux-
  cve/drivers/hid/i2c-hid/i2c-hid-core.c:530) · [HID callback
  dispatch](/home/sasha/linux-cve/drivers/hid/hid-core.c:2174) ·
  [Generic probe](/home/sasha/linux-cve/drivers/hid/hid-generic.c:59)
- **Phase 6.** Checked candidate ancestry and searched local source and
  history for an equivalent fix. Ran the index-aware dry run, applied
  the diff to temporary copies, built the patched object and verified
  its ELF architecture. The two checkout source files remained clean.
- **Phase 7.** Checked local `MAINTAINERS`, HID Kconfig, the driver
  Makefile and the latest 20 path-limited HID commits.
- **Phase 8.** Cross-checked the trigger and impact against both
  hardware reports. Checked the live systemd hwdb rule, its keycode-
  setting ioctl, and the kernel setter that updates the usage mapping.
  The test host has no HID device matching `04f3:000d`, so the build and
  callback tests establish software behavior only. [HID keycode
  setter](/home/sasha/linux-cve/drivers/hid/hid-input.c:198)
- **Phase 9.** Checked the six requested criteria against the local
  stable rules. The decision rests on demonstrated Gen 6 applicability,
  the hardware reports and the verified patch behavior.

**YES**

 drivers/hid/hid-ids.h    |  1 +
 drivers/hid/hid-lenovo.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index eaef8322c4635..988a0e8e5dcad 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -464,6 +464,7 @@
 #define USB_DEVICE_ID_EDIFIER_QR30	0xa101	/* EDIFIER Hal0 2.0 SE */
 
 #define USB_VENDOR_ID_ELAN		0x04f3
+#define I2C_DEVICE_ID_ELAN_LENOVO_T14S_KEYBOARD	0x000d
 #define USB_DEVICE_ID_SB974D            0x0400
 #define USB_DEVICE_ID_TOSHIBA_CLICK_L9W	0x0401
 #define USB_DEVICE_ID_HP_X2		0x074d
diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index 617bba6626592..26422a9d1cfa6 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -812,6 +812,22 @@ static int lenovo_raw_event(struct hid_device *hdev,
 		      size >= 4 && report->id == 0x03))
 		return lenovo_raw_event_TP_X12_tab(hdev, get_unaligned_le32(data));
 
+	/*
+	 * Lenovo ThinkPad T14s gen6/7 snapdragon version filter out spurious
+	 * F23 events when Fn key is pressed. F23 cannot be unmapped because of
+	 * the copilot key sending left-meta + left-shift + F23. Filter report 8
+	 * (keyboard) scancode 0x72 (F23) when the modifier byte is not 0x0a.
+	 */
+	if (unlikely(hdev->product == I2C_DEVICE_ID_ELAN_LENOVO_T14S_KEYBOARD &&
+		     size == 9 && data[0] == 8 && data[1] != 0x0a)) {
+		for (int i = 3; i < 9; i++)
+			if (data[i] == 0x72) {
+				memmove(&data[i], &data[i + 1], 8 - i);
+				data[8] = 0;
+				break;
+			}
+	}
+
 	return 0;
 }
 
@@ -1397,6 +1413,10 @@ static int lenovo_probe(struct hid_device *hdev,
 {
 	int ret;
 
+	/* Make the T14s  keyboard trackpoint a separate input-device */
+	if (hdev->product == I2C_DEVICE_ID_ELAN_LENOVO_T14S_KEYBOARD)
+		hdev->quirks |= HID_QUIRK_INPUT_PER_APP;
+
 	ret = hid_parse(hdev);
 	if (ret) {
 		hid_err(hdev, "hid_parse failed\n");
@@ -1562,6 +1582,7 @@ static const struct hid_device_id lenovo_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_IBM, USB_DEVICE_ID_IBM_SCROLLPOINT_800DPI_OPTICAL_PRO) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LENOVO, USB_DEVICE_ID_LENOVO_SCROLLPOINT_OPTICAL) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LENOVO, USB_DEVICE_ID_LENOVO_TP10UBKBD) },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_ELAN_LENOVO_T14S_KEYBOARD) },
 	/*
 	 * Note bind to the HID_GROUP_GENERIC group, so that we only bind to the keyboard
 	 * part, while letting hid-multitouch.c handle the touchpad and trackpoint.
-- 
2.53.0

