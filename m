Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875024;
	b=wiWOJesISOtsQ+UeKGxltQmya7audbc4tCbWKKX+921j7GMO1pIu7MXTLjX4wzRUsd42
	 NYAwpX3x7Us0MF4KcXqz9wmvT9oGOVJUcVeq8DcgI1ehxumPfOHzbS4uikq3x8gESUC1K
	 Z399WnKLae0BggRYdBCfKbxl5Tt+MUGQJTexC2sQVnxm67fAeBocBNepNYyYzOL5RFhep
	 aO8lwJx5UOSAjnDozpC7+8gj0fLkSpWeI+uKzqiFysR7Yeede+IQURHVUs4K5zzzFtPfA
	 dCJXMIbf7piu1LwMrwULaVZBIUt8dliZHQ8dTQsxGDKydJWiNSbVT/lEEYSgCrWVqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MGnQBMixfaFQcCvefOkl3PwVJh7W0wx2HMDN9QiKRkQ=;
	b=w8oA/g3XJf962XF5UPnMJkzGEaGQzniCheNd7tS1bJetFQn0CIcZe4lC3BoLNMvtO/GA
	 P7PZdyxBCJ7ddtkCoqZcoZGUXGhrlNQi2bEo1zG8MKhbsQJ0NgpZ9cJ08+yMbEw3jqn6s
	 628WIktn/0M7ub3vgADS+yS8MjYgWj9CS+WAV9zRIM28uxxBaoJ3erAwnNDzxtKtW2OOp
	 BQhFdIRUKumZjNUEZiWI65v3gTl8xmEZvxGHeDB+H9yUAtvDJ52b96C1kKaZisx3xc116
	 N2TYXD8BSRArZ5jl3XXRYbdWjKYYfpFH14TkylFyGFwXvURH3Rbmd2EOe5LCYVJGedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izf9ahw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DE96170F8D;
	Mon, 21 Dec 2026 17:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izf9ahw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4823A1F000DC;
	Mon, 21 Dec 2026 17:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875024;
	bh=MGnQBMixfaFQcCvefOkl3PwVJh7W0wx2HMDN9QiKRkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izf9ahw6AlJ6IXRwXRsWf8JVd9VrNyU9fJvWH70XM5o+B9PglubAFPEFw0l53revj
	 2FP3x/SIN4wKZTtxlUNVnKQEigxtHo0l9wChE/FH1Qwi62CTCzadPm2HPb/fVJ6eet
	 RSo8p4LolEMa8Jq6/oKKhkBtYqNoErL9lZVIqQsfXIgFhtu7GmDUH6ewkEJi110E5L
	 UjGJfgQiiVl83Dg+qbqN4BkkwFk9aj8ZV1uOZWbh4xb7nK1Lg/fEO5n4VCZ4Zg89VV
	 EeoiiemN3hSpC7mw9DDWrTokllILnQKjWxXHObHaVKIG/XJAKp96Ul1tHM1lzi/BW0
	 YrTbMNOUgf4Kg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Oleg Keri <okerixx@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] HID: lenovo: suppress phantom radio control input on Yoga Slim 7x Gen 11
Date: Mon, 21 Dec 2026 12:05:13 -0500
Message-ID: <20261221171316.1184659-998-sashal@kernel.org>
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

From: Oleg Keri <okerixx@gmail.com>

[ Upstream commit 79aff9af185a96664218c2bad407046dccb4cf0a ]

The ITE keyboard controller (048d:83db) declares a Wireless Radio Controls
application collection, which hid-input registers as a second input device
advertising KEY_RFKILL. That collection never reports anything: the
airplane mode key is wired to the embedded controller and reaches the host
as EC event 0x19, where the platform driver emits the key.

Map the collection to nothing so hidinput_has_been_populated() discards it
and userspace is left with a single, real KEY_RFKILL source.

Signed-off-by: Oleg Keri <okerixx@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `79aff9af185a` to the checked-out v7.3.6 tree.** When the
Yoga Slim 7x Gen 11 keyboard enumerates, the local HID code advertises
an airplane-mode key that the keyboard never reports. The patch removes
that false capability. Its device-ID prerequisite is present, the patch
applies cleanly, and the patched driver compiles.

The benefit is limited to accurate input enumeration. v7.3.6 lacks both
the Gen 11 board device tree and the platform driver that delivers the
real airplane-mode key. Suppressing the unused HID source works
independently of that driver. This backport alone does not provide a
working airplane-mode key.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `HID: lenovo`. Action `suppress`. The claimed
intent is to remove a phantom radio-control input on the Yoga Slim 7x
Gen 11. |
| 1.2 Tags | `Signed-off-by: Oleg Keri <okerixx@gmail.com>` and `Signed-
off-by: Jiri Kosina <jkosina@suse.com>` are the complete trailers. There
is no reporter, tester, reviewer, `Fixes`, `Link`, or stable trailer. |
| 1.3 Body | The author reports that ITE `048d:83db` declares a Wireless
Radio Controls collection that never sends a key event. Userspace sees
`KEY_RFKILL` on that input. The physical key signals EC event `0x19`.
The message gives no affected release, crash trace, or report of
duplicate keypresses. [Original
submission](https://lore.kernel.org/linux-
input/20260910063051.4556-3-okerixx@gmail.com/) |
| 1.4 Hidden fix | This is an explicit hardware-correctness fix. The
defect is visible when userspace enumerates input capabilities, before
anyone presses the key. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/hid/hid-lenovo.c`, with 14
insertions and zero deletions. There are three changes: a new helper, a
case in `lenovo_input_mapping()`, and an entry in `lenovo_devices[]`. |
| 2.2 Before and after | The new table entry lets `hid-lenovo` bind the
generic-group I²C device `048d:83db`. The new switch case dispatches
that product to `lenovo_input_mapping_yoga7x_g11_kbd()`. The helper
returns `-1` for the radio application and `0` for every other
application. All three changes affect normal device setup. |
| 2.3 Mechanism | The HID core treats a negative mapping result as an
instruction to ignore the usage. This bypasses the generic mapping to
`KEY_RFKILL`. If an input has no remaining capabilities,
`hidinput_connect()` frees it before registration. [Mapping
callback](/home/sasha/linux-cve/drivers/hid/hid-input.c:771) · [Generic
radio mapping](/home/sasha/linux-cve/drivers/hid/hid-input.c:968) ·
[Registration check](/home/sasha/linux-cve/drivers/hid/hid-input.c:2417)
|
| 2.4 Quality and risk | The match restricts the quirk by bus, group,
vendor, and product. One regression consideration is that
`hid_generic_probe()` sets `HID_QUIRK_INPUT_PER_APP`, while
`lenovo_probe()` does not. Other collections on this controller can
therefore be grouped differently. The resulting hardware layout was not
measured here. [Generic probe](/home/sasha/linux-cve/drivers/hid/hid-
generic.c:60) · [Lenovo probe](/home/sasha/linux-cve/drivers/hid/hid-
lenovo.c:1383) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `61df56bef97e` introduced the generic radio-key mapping,
first released in v4.13. `f07b3c1da92d` introduced generic per-
application splitting, first released in v4.18. Neither establishes when
this particular laptop first exhibited the symptom. The Gen 11 ID
entered by v7.3-rc5 through `39e8e085710a`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Blame and ancestry
checks independently establish that the relevant HID behavior exists at
`HEAD`. |
| 3.3 File history | The prior Yoga change `a45f15808fb7` fixes a
descriptor on product `0x8987`. The Gen 11 controller has product
`0x83db`. Recent ThinkPad mapping changes also address other products. |
| 3.4 Author | Oleg Keri authored both Gen 11 HID patches. `MAINTAINERS`
lists Jiri Kosina and Benjamin Tissoires for HID core, and Derek J.
Clark and Mark Pearson for Lenovo HID. Kosina signed the candidate. |
| 3.5 Dependencies | The candidate’s immediate parent, `39e8e085710a`,
defines the Gen 11 ID and adds an I²C reset quirk. It is an ancestor of
local `HEAD`. The ID definition is the build dependency. The reset delay
and the radio mapping address separate behaviors. [Local ID
definition](/home/sasha/linux-cve/drivers/hid/hid-ids.h:770) |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the September 10 v2
patch 2/2 by patch ID. The September 8 standalone v1 failed to compile
because the Gen 11 ID was undefined. An ordered v2 was posted September
8 and resent September 10. The author confirmed identical code. Two
build-robot reports corroborate the v1 failure. The matched discussion
contains no human NAK or stable nomination. An automated review flagged
two pre-existing Lenovo paths for other products. [v1 discussion](https:
//lore.kernel.org/all/20260908091907.5653-1-okerixx@gmail.com/) · [v2
cover letter](https://lore.kernel.org/all/20260910063051.4556-1-
okerixx@gmail.com/) |
| 4.2 Review recipients | `b4 dig -w` identified Kosina, Tissoires,
Clark, Pearson, `linux-input`, and `linux-kernel`. The recipients
include both sets of maintainers. The commit records Kosina’s sign-off
and no `Reviewed-by` trailer. |
| 4.3 Bug and testing evidence | The author describes the silent
collection and reports compiling both driver objects at each step of the
ordered series. A separate EC series reports testing on a Gen 11, DMI
`83QR`, and implements `0x19` → `KEY_RFKILL`. That hardware test
concerns the EC series. I found no independent before-and-after input
capture for this HID patch or verified count of affected users. [HID
build report](https://lore.kernel.org/all/20260908111812.43837-1-
okerixx@gmail.com/) · [EC hardware test](https://lore.kernel.org/all/202
61014132315.4659-1-okerixx@gmail.com/) · [EC implementation](https://lor
e.kernel.org/all/20261014132315.4659-3-okerixx@gmail.com/) |
| 4.4 Series context | Patch 1/2 supplies the identifier used by 2/2.
The cover letter identifies ordering as the correction. Local ancestry
and compilation confirm that the dependency is satisfied. |
| 4.5 Stable discussion | Stable-list subject and hardware-ID searches
yielded no verified technical objection or independent nomination. Some
archive requests returned errors, so this is limited to the results
retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `lenovo_input_mapping()` is modified.
`lenovo_input_mapping_yoga7x_g11_kbd()` is added. The device-ID table is
the third changed location. |
| 5.2 Callers | `hidinput_configure_usage()` calls the driver’s
`.input_mapping` callback while constructing input capabilities. The
Lenovo dispatcher is the new helper’s only caller. |
| 5.3 Callees | The helper calls no functions. It compares
`field->application` with `HID_GD_WIRELESS_RADIO_CTLS`. On the ignore
path, HID core clears the usage type and code. [Ignore
path](/home/sasha/linux-cve/drivers/hid/hid-input.c:1520) |
| 5.4 Reachability | The path is I²C-HID probe → HID driver probe →
`hid_hw_start()` → `hid_connect()` → `hidinput_connect()` → usage
configuration. Registered inputs expose their key bitmap through evdev
`EVIOCGBIT`. Hardware enumeration triggers the issue without a keypress
or userspace ioctl. [I²C-HID registration](/home/sasha/linux-
cve/drivers/hid/i2c-hid/i2c-hid-core.c:1090) · [evdev capability
query](/home/sasha/linux-cve/drivers/input/evdev.c:1202) |
| 5.5 Similar patterns | The same Lenovo driver already returns `-1` to
suppress a spurious F23 usage on the ThinkPad 10 Ultrabook keyboard. The
negative return convention is established locally. [Existing
quirk](/home/sasha/linux-cve/drivers/hid/hid-lenovo.c:421) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Code present | `git describe HEAD` reports **v7.3.6**, commit
`1a0388846138`. The checkout contains the generic radio mapping, input
registration logic, I²C transport, and Gen 11 product ID. Its Lenovo
driver has no Gen 11 mapping. The separate Gen 11 EC driver
`f6f1e70a9d24` and board DTS `a741ecde8949` are absent. |
| 6.2 Backport difficulty | **Clean apply.** The local `hid-lenovo.c`
blob is byte-identical to the candidate’s preimage. `git apply --check`
passed, and the patched `hid-lenovo.o` compiled against this checkout’s
headers. No adjustment is needed. |
| 6.3 Equivalent fixes | The local `0x83db` I²C quirk changes reset
handling only. The existing `0x8987` Lenovo quirk repairs a different
descriptor. Neither suppresses the Gen 11 radio capability. [Local reset
quirk](/home/sasha/linux-cve/drivers/hid/i2c-hid/i2c-hid-core.c:129) ·
[Earlier Yoga descriptor fix](/home/sasha/linux-cve/drivers/hid/hid-
lenovo.c:189) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It modifies one
hardware-specific HID driver. The shared HID core is unchanged. |
| 7.2 Activity | The last 20 path-limited HID commits include driver
fixes through November 23. The Lenovo file history includes recent
ThinkPad changes, but its relevant source still matches the candidate’s
preimage exactly. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the Gen 11 ITE keyboard. The fix takes
effect when `CONFIG_HID_LENOVO` is available and the driver binds the
device. |
| 8.2 Trigger | Enumeration of the controller with the reported
descriptor. The failure is deterministic for that descriptor. No timing
race or unprivileged triggering action is required. Boot and enumeration
on a physical Gen 11 using this exact checkout were not verified. |
| 8.3 Severity | **LOW.** The verified defect is a falsely advertised
input capability. The evidence establishes neither a double radio toggle
nor a crash, security issue, or data loss. |
| 8.4 Trade-off | Modest benefit and low, device-specific risk. Removing
the false capability is worthwhile even where the EC hotkey source is
unavailable. The main residual risk is the input grouping change when
the Lenovo driver takes ownership. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** documented hardware behavior, exact
device match, existing driver convention, satisfied prerequisite, clean
application, successful object build, and passing mapping checks.
**Against:** low severity, limited hardware reach, and possible
regrouping of other collections. **Unresolved:** physical input layout
after binding on v7.3.6 and end-to-end enumeration with this tree’s
available board support. |
| 9.2 Stable criteria | **1. PASS** — code inspection, object
compilation, and four mapping checks support correctness, with hardware-
test limits stated above. **2. PASS** — userspace is offered a key
source that cannot produce the key. **3. FAIL** under the severe-failure
criterion — the demonstrated impact is low. **4. PASS** — 14 additions
in one driver. **5. PASS** — no new feature or API. **6. PASS** —
applies to v7.3.6 without modification. |
| 9.3 Exception | **Device-specific hardware quirk** in an existing
driver. The local stable rules explicitly include hardware quirks among
qualifying fixes. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 Decision | Include the HID quirk. Its standalone effect on this
tree is to suppress a false capability whenever the matching keyboard
enumerates. That effect needs no additional platform-driver backport. |

### Verification

- **Phase 1:** Located the exact subject on `origin/master` and read the
  commit object, body, and trailers. `git describe HEAD`, `git rev-parse
  HEAD`, and the top-level Makefile agreed on the target tree.
- **Phase 2:** Compared the preimage and postimage blobs, inspected all
  three zero-context hunks, and checked `--numstat` and `--check`.
  Confirmed one file, `+14/−0`, with no whitespace errors.
- **Phase 3:** Ran line-limited blame, path-limited file and author
  histories, release-tag ancestry checks, and `git merge-base --is-
  ancestor` against `HEAD`. These established the generic mapping’s
  history, the older Yoga’s different ID, and the presence of
  `39e8e085710a`.
- **Phase 4:** Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately
  after the tool rejected combining those modes. Read the standalone
  thread, both v2 postings, the build-robot replies, and the EC series.
  Direct web fetches failed, but `b4` recovered the primary threads.
  Stable-list searches did not establish an independent nomination or
  objection.
- **Phase 5:** Semcode was unavailable. Source searches and function-
  body reads traced device matching, probe, mapping, registration, and
  evdev capability queries. An isolated test of the exact new helper
  returned `-1` for radio and `0` for keyboard, consumer control, and
  system control.
- **Phase 6:** Compared the local driver blob with the candidate parent,
  ran `git apply --check`, and compiled the patched object with the
  local x86-64 build configuration in a temporary directory. Checked the
  Gen 11 DTS and EC paths and their introducing commits against `HEAD`.
  Neither is present. The repository driver source was left untouched.
- **Phase 7:** Checked `MAINTAINERS`, HID Kconfig and Makefile entries,
  and the latest 20 HID and Lenovo-file commits.
- **Phase 8:** Compared generic and Lenovo probe behavior, the per-
  application grouping condition, and the empty-input check. The target
  device was absent from the host HID inventory. There was no physical
  Gen 11 runtime test.
- **Phase 9:** Checked the recommendation against the local stable
  rules. It rests on the verified HID behavior and the hardware-quirk
  exception. Delivery of a working EC hotkey on this checkout is outside
  the demonstrated benefit.

**YES**

 drivers/hid/hid-lenovo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
index 3976d7b53b14b..617bba6626592 100644
--- a/drivers/hid/hid-lenovo.c
+++ b/drivers/hid/hid-lenovo.c
@@ -476,6 +476,16 @@ static int lenovo_input_mapping_x1_tab_kbd(struct hid_device *hdev,
 	return 0;
 }
 
+static int lenovo_input_mapping_yoga7x_g11_kbd(struct hid_device *hdev,
+		struct hid_input *hi, struct hid_field *field,
+		struct hid_usage *usage, unsigned long **bit, int *max)
+{
+	if (field->application == HID_GD_WIRELESS_RADIO_CTLS)
+		return -1;
+
+	return 0;
+}
+
 static int lenovo_input_mapping(struct hid_device *hdev,
 		struct hid_input *hi, struct hid_field *field,
 		struct hid_usage *usage, unsigned long **bit, int *max)
@@ -510,6 +520,8 @@ static int lenovo_input_mapping(struct hid_device *hdev,
 	case USB_DEVICE_ID_LENOVO_X1_TAB2:
 	case USB_DEVICE_ID_LENOVO_X1_TAB3:
 		return lenovo_input_mapping_x1_tab_kbd(hdev, hi, field, usage, bit, max);
+	case I2C_DEVICE_ID_ITE_LENOVO_YOGA_SLIM_7X_G11_KEYBOARD:
+		return lenovo_input_mapping_yoga7x_g11_kbd(hdev, hi, field, usage, bit, max);
 	default:
 		return 0;
 	}
@@ -1568,6 +1580,8 @@ static const struct hid_device_id lenovo_devices[] = {
 		     USB_VENDOR_ID_LENOVO, USB_DEVICE_ID_LENOVO_X13_TAB) },
 	{ HID_DEVICE(BUS_I2C, HID_GROUP_GENERIC,
 		     USB_VENDOR_ID_ITE, I2C_DEVICE_ID_ITE_LENOVO_YOGA_SLIM_7X_KEYBOARD) },
+	{ HID_DEVICE(BUS_I2C, HID_GROUP_GENERIC,
+		     USB_VENDOR_ID_ITE, I2C_DEVICE_ID_ITE_LENOVO_YOGA_SLIM_7X_G11_KEYBOARD) },
 	{ }
 };
 
-- 
2.53.0

