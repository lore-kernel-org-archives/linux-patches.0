Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873741;
	b=ypf4oNo4xMnnjpipzwwbW89JzQa/OJhODU1O4xZI3HySdTiej4BqJOurwCxNW+aFsLhQ
	 O1U/5YfsEH09H4enZLTWPsshZvfK1iOjIKvh8IkVUA689hOnmjv3WaB++G48+XwjD552f
	 uQPCBhC02Le/i/ofDACLyXV+kBgBR54WGrUt51VFmAwFr3dlVxbBtYaLIIoLosBeZvL/1
	 u/FrkltwbmWmlDvvlLIpHsVJjczMfYgvwjNJHgRY/ydM7RM7DTfGtSoSW7fqzXzW6x5N3
	 RbFonSwu55ZfOQW8jxsRJi55SpVM7Y714TkDGGnC1ZRLCiDrXK4GL0qaURyHebLaUbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=yW5MTPT8b7WkzsNY4ET25fTDfDAkrWTMxmkCpJQQrq4=;
	b=IOW7f41X+fF25kTrglNDOBL1Z+20rw7MJHp9MKetIYhQBoLp4xWv7+IGNuqyKQjWqcWX
	 Qx90DD6a7+6MDGko1ITqO1C3qanOVsDgQq6yhjv0XCejZzSlXp/yDJcogGoQJQSanmzxq
	 V8MG4sy+zC7aOPd7G0LZCEzyNFBS8aMPjenj9c9u8Rb3dgkn8jG+RLWHyHpcjrLoD7cYi
	 CvQsEAsN/l7cKVXhPCKMtPL7WunAwTaT3KW8kWpIHnUnoXYjsuhN01qoT1YtvdXGTK+6/
	 ippH03I0cGRxlwBKXqZB9vm+cV2j4ONwb0jAowNYV5X+OhnYoV6z8JCrkk+gbh7OhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMr6+FD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2162160B0253;
	Mon, 21 Dec 2026 17:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMr6+FD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931B11F000DB;
	Mon, 21 Dec 2026 17:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873740;
	bh=yW5MTPT8b7WkzsNY4ET25fTDfDAkrWTMxmkCpJQQrq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mMr6+FD12aK0XMK8N5Ersnn1l5DofQ1N67G1Xx7YiAsBHaE9nrEKjYjJ42tCs1pMw
	 sgj8m6INLxTW8BhmWlghkjlxD3e4Qp2O9b1BN/low8xLXu525VLZxefpPSaRju4zGF
	 CxxqRl0JaxWdNJqZgDBv+5JedXVNg7hMflHg+HcR+XtpvrDXD7LdclKP2mFNjndRYL
	 Iu6QE1CDP3HWRXqP5cneYK8GOeph/Xol/mvldINBa9VAtIiU0Oq2rF4065JEljoeqw
	 C9wpSRoCzSZ2fQuPgb7lw1ocSgMoaoszbtXzWcY4iOEyqsxtJ7RrLkfWCwUCM34X9l
	 HuYZl6UWFTu6A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Yeo <alexyeo362@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kenneth.t.chan@gmail.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: panasonic-laptop: register FN key up/down events
Date: Mon, 21 Dec 2026 11:53:32 -0500
Message-ID: <20261221171316.1184659-297-sashal@kernel.org>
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

From: Alex Yeo <alexyeo362@gmail.com>

[ Upstream commit c3e23729224dbf177185e99b61b4ca39046e9b12 ]

For Let's Note laptops, pressing the FN key sends a signal for both
keyup and keydown.

FN key down: 0x0030
FN key up: 0x0031

Currently, pressing the FN key causes the following output in dmesg:

[  +0.322901] Unknown hotkey event: 0x0030
[  +1.101006] Unknown hotkey event: 0x0031

This has a tendency to spam dmesg as this is printed every time
the FN key is pressed regardless of whether or not it was used
as a modifier to activate functions like brightness, etc.

Map both the keyup/down events so it is no longer reported as
unknown hotkeys.

Once the patch has been applied, evtest shows the following when
the FN key is pressed (and released):

Event: time 1787875023.918171, type 4 (EV_MSC), code 4 (MSC_SCAN), value 30
Event: time 1787875023.918171, type 1 (EV_KEY), code 464 (KEY_FN), value 1
Event: time 1787875023.918171, -------------- SYN_REPORT ------------
Event: time 1787875024.038462, type 4 (EV_MSC), code 4 (MSC_SCAN), value 30
Event: time 1787875024.038462, type 1 (EV_KEY), code 464 (KEY_FN), value 0
Event: time 1787875024.038462, -------------- SYN_REPORT ------------

Tested on the following Let's Note models:
 - CF-SX1
 - CF-RZ6
 - CF-SV8
 - CF-QV9
 - CF-SR4

Signed-off-by: Alex Yeo <alexyeo362@gmail.com>
Link: https://patch.msgid.link/20260828003432.88748-1-alexyeo362@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c3e23729224d` to the checked-out Linux v7.3.6 tree.** On the
five tested Panasonic Let’s Note models, an ordinary Fn press and
release produces two kernel errors and the Panasonic input device fails
to report `KEY_FN`. The fix handles the firmware’s two scancodes in the
existing driver. It applies cleanly, the patched driver object compiles
against v7.3.6, and the author’s `evtest` trace confirms the press and
release reach userspace correctly. [Original submission and hardware
results](https://lists.openwall.net/linux-kernel/2026/08/28/20)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `platform/x86: panasonic-laptop`. The verb is
**register**. The intent is to recognize both transitions of the
physical Fn key. |
| 1.2 Tags | `Signed-off-by: Alex Yeo <alexyeo362@gmail.com>` · `Link:`
[original submission](https://patch.msgid.link/20260828003432.88748-1-
alexyeo362@gmail.com) · `Reviewed-by: Ilpo Järvinen
<ilpo.jarvinen@linux.intel.com>` · `Signed-off-by: Ilpo Järvinen
<ilpo.jarvinen@linux.intel.com>`. These are all four trailers. The test
evidence is in the body. |
| 1.3 Reported failure | Firmware sends `0x0030` on press and `0x0031`
on release. Both produce `Unknown hotkey event` errors, including when
Fn is held as a modifier. The message gives before-and-after output and
names CF-SX1, CF-RZ6, CF-SV8, CF-QV9 and CF-SR4 as tested. It gives no
affected kernel version. [Author’s
report](https://lists.openwall.net/linux-kernel/2026/08/28/20) |
| 1.4 Bug behind the subject | The subject sounds like input enablement.
The body demonstrates an existing decoding error on an ordinary hardware
operation. The patch corrects both the input event and the false
diagnostic. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/platform/x86/panasonic-laptop.c`,
**12 insertions, 0 deletions**. The two hunks affect the static
`panasonic_keymap[]` and the existing `acpi_pcc_generate_keyinput()`
function. |
| 2.2 Before and after | The first hunk adds scancode 48 to the keymap
as `KEY_FN`. The second handles the normal notification path.
Previously, bit 7 was clear in both firmware values, so both decoded
with state zero and both missed the keymap. The new code reports `0x30`
as scancode 48, state 1, and `0x31` as the same scancode, state 0. |
| 2.3 Mechanism | Firmware identifies the transition through two
distinct scancodes. The driver ordinarily expects one scancode and a
separate direction bit. Mapping only `0x30` would still lose the press
and leave the release unrecognized. |
| 2.4 Quality and risk | The patch reuses the existing keymap and event-
reporting path. The main compatibility consideration is precise: it
tests the low seven bits, so raw `0xb0` and `0xb1` also acquire the new
meanings on any model bound to this driver. A local comparison confirmed
that all other byte values retain their prior behavior. Actual firmware
use of those two high-bit values is unverified. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `709ee531c153` introduced the original
driver and its bit-7 direction convention in v2.6.28. `cb1f7d49736e`
restored general unknown-key reporting. The decisive change for **this
exact pair of errors** was `b522dd730b96`, first in v6.12: it widened
the scancode mask from four to seven bits. Previously `0x30` and `0x31`
decoded as existing entries 0 and 1. Afterward they decoded as unmapped
entries 48 and 49. |
| 3.2 `Fixes:` target | No `Fixes:` trailer to follow. Direct inspection
of `b522dd730b96` and an ancestry check establish that the seven-bit
decoder is in local `HEAD`. |
| 3.3 File history | Recent changes include the ACPI notification and
platform-driver conversions and a `sinf[]` bounds fix. The candidate’s
immediate predecessor in this file, `70245ce9ecde`, corrects a spelling
error in a historical comment. None supplies Fn handling. |
| 3.4 Author | The path-limited author history through the candidate
returned this commit for Alex Yeo. `MAINTAINERS` lists Kenneth Chan for
the Panasonic driver and Ilpo Järvinen and Hans de Goede for x86
platform drivers. Ilpo reviewed and signed the commit. |
| 3.5 Prerequisites | The seven-bit decoder, sparse keymap and `KEY_FN`
definition all exist locally. The candidate parent’s driver differs from
the local file only in the historical comment. The fix stands alone. |

### Phase 4 — Mailing lists and reports

| Step | Record: |
|---|---|
| 4.1 Original thread | `b4 dig` matched by exact patch ID. It found one
revision, v1, posted August 28, 2026. The saved thread contains the
submission and Ilpo’s September 16 response. The reply records upstream
acceptance and contains no change request, objection or stable
nomination. [Original thread](https://lore.kernel.org/platform-
driver-x86/20260828003432.88748-1-alexyeo362@gmail.com/) |
| 4.2 Recipients and review | `b4 dig -w` identified Alex Yeo, Kenneth
Chan, Hans de Goede, Ilpo Järvinen, `platform-driver-x86` and `linux-
kernel`. The commit credits Ilpo with review. The recipient list also
confirms the Panasonic driver maintainer received the patch. [Original
headers](https://lists.openwall.net/linux-kernel/2026/08/28/20) |
| 4.3 Bug evidence | The author supplies the direct Fn test on five
models. Independently, a Debian user’s CF-C2 log contains three pairs of
the same errors. That report concerns hibernation and corroborates only
the log symptom. The total affected population is unknown. [Fn
test](https://lists.openwall.net/linux-kernel/2026/08/28/20) · [Debian
kernel log](https://lists.debian.org/debian-
kernel/2026/08/msg00016.html) |
| 4.4 Series context | The maintainer’s reply identifies a single patch,
`1/1`. The author’s later `pr_fmt` submission concerns log prefixes and
supplies no prerequisite for Fn decoding. [Later
submission](https://lore-kernel.gnuweeb.org/platform-
driver-x86/179545800191.12968.9993492573550834945.b4-ty%40b4/T/) |
| 4.5 Stable discussion | No stable-specific nomination or objection
surfaced. The stable-list-filtered archive query returned HTTP 404, so
archive-wide absence is unverified. This carries no weight in the
decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed code | The only modified function is
`acpi_pcc_generate_keyinput()`. The other change is the keymap entry
consumed during input-device setup. [Local driver]( /home/sasha/linux-
cve/drivers/platform/x86/panasonic-laptop.c:839) |
| 5.2 Callers | `acpi_pcc_hotkey_probe()` initializes the input device
and installs `acpi_pcc_hotkey_notify()`. That callback is the sole
caller of `acpi_pcc_generate_keyinput()`, on `HKEY_NOTIFY` (`0x80`).
ACPI dispatches notifications through its notify workqueue. [Probe
registration](/home/sasha/linux-cve/drivers/platform/x86/panasonic-
laptop.c:1075) · [ACPI workqueue](/home/sasha/linux-
cve/drivers/acpi/osl.c:1140) |
| 5.3 Callees | The function reads the ACPI `HINF` method and calls
`sparse_keymap_report_event()`. A keymap miss takes the `KEY_UNKNOWN`
fallback and returns false, causing the driver’s `pr_err`. A mapped
`KE_KEY` emits the scan code, key state and input sync, and returns
true. [Sparse-keymap implementation](/home/sasha/linux-
cve/drivers/input/sparse-keymap.c:234) |
| 5.4 Reachability | A person pressing Fn on affected hardware triggers
the firmware notification and driver callback. No privileged software
operation is needed for the physical trigger. The author observed the
resulting input events with `evtest`. [Hardware
trace](https://lists.openwall.net/linux-kernel/2026/08/28/20) |
| 5.5 Similar handling | The same Panasonic function already compensates
for firmware omitting a sleep or hibernate key-down. The Toshiba ACPI
driver also maps a scancode to the existing `KEY_FN` code. [Panasonic
workaround](/home/sasha/linux-cve/drivers/platform/x86/panasonic-
laptop.c:857) · [Toshiba keymap](/home/sasha/linux-
cve/drivers/platform/x86/toshiba_acpi.c:266) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. The checked-out driver has the
seven-bit mask, bit-7 direction test, missing mappings and unconditional
error on a keymap miss. [Local decoder](/home/sasha/linux-
cve/drivers/platform/x86/panasonic-laptop.c:854) |
| 6.2 Backport difficulty | **Clean application.** `git apply --check
--index --verbose` passed for the upstream diff. I then applied it to a
temporary copy of the local driver and compiled `panasonic-laptop.o`
against the checkout’s v7.3.6 build tree. No adjustment was needed. |
| 6.3 Equivalent fix | Inspection of the complete local keymap and
handler found no equivalent. The driver’s path-limited `KEY_FN` history
search also returned no match. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the Panasonic platform ACPI
hotkey driver. Kconfig identifies it as Let’s Note support, and the
driver binds through its Panasonic ACPI ID table.
[Kconfig](/home/sasha/linux-cve/drivers/platform/x86/Kconfig:816) ·
[Device IDs](/home/sasha/linux-cve/drivers/platform/x86/panasonic-
laptop.c:188) |
| 7.2 Activity | The latest 20 local `drivers/platform/x86/` commits
include hotkey, firmware and device-specific repairs. Panasonic’s own
recent history includes probe and bounds fixes. Blame dates the relevant
decoder independently of that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of machines that emit this firmware pair
with `CONFIG_PANASONIC_LAPTOP` built in or loaded. Five Let’s Note
models have author-reported tests. |
| 8.2 Trigger | A normal physical Fn press and release, including use as
a modifier. On the reported machines the error occurs on each
transition. It requires neither a race nor error recovery. |
| 8.3 Severity | **LOW**, but recurring and user-visible. The driver
loses the Fn press/release pair and logs two errors for one ordinary key
operation. The evidence establishes this input and logging failure. |
| 8.4 Trade-off | **Moderate benefit on affected hardware, low
regression risk.** The fix corrects an everyday input operation with one
keymap entry and a short decoder change. The residual uncertainty is the
interpretation of those scancodes on untested firmware. |

### Phase 9 — Decision

**9.1 Record:** Evidence for backporting includes the reproduced
failure, five reported hardware tests, subsystem-maintainer review, a
clean local application and a successful object build. The
considerations against are the limited severity and driver-wide
interpretation of the two scancodes. Hardware behavior beyond the
reported tests remains unverified.

**9.2 Record:** The local stable rules explicitly include hardware
quirks that fix a real problem for users. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The decoding matches the
observed firmware pair and `evtest` output. The author reports five
hardware tests. |
| Fixes a real user bug | PASS | A single Fn cycle produces two false
errors and no correct `KEY_FN` pair in the Panasonic input device. |
| Important enough for stable | PASS | Reproducible hardware-input quirk
during ordinary use. Its severity is low, but it meets the documented
hardware-quirk criterion. |
| Small and contained | PASS | 12 added lines in one existing driver. |
| No new feature or API | PASS | It reports an existing physical key
using the established input code `KEY_FN` (`0x1d0`). [Input
UAPI](/home/sasha/linux-cve/include/uapi/linux/input-event-codes.h:530)
|
| Applies to the local tree | PASS | Exact patch passes the indexed
application check and the patched object compiles. |

**9.3 Record:** The applicable exception is a hardware-specific firmware
workaround in an existing driver.

**9.4 Record:** The local tree has the demonstrated fault, and the
tested correction needs no prerequisite or backport adaptation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history and
read the full commit message and trailers with `git show`. Verified the
candidate is in `origin/master`. |
| 2 | Read both hunks, `--numstat`, the local decoder and the sparse-
keymap implementation. Confirmed 12 insertions, zero deletions, the two
event states and the keymap-miss return path. |
| 3 | Ran line-limited `git blame`, path-limited file and author
histories, and `git show` on the relevant historical commits. Release-
tag ancestry and the v6.11/v6.12 file contents confirmed when the mask
widened. `git merge-base --is-ancestor` confirmed the relevant decoder
history reaches `HEAD`. Compared the local driver blob with the
candidate parent. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`, then read both messages from
the saved thread. Searched the archive by subject, author, symptom and
stable list. Direct Lore web access failed, but `b4` recovered the
thread and the mailing-list mirror independently exposed the original
submission. The Debian report’s indexed log shows the same error pair. |
| 5 | Traced probe registration, notification dispatch, the single
generator call site, keymap setup and event delivery with `git grep` and
source reads. Checked the adjacent sleep workaround, Toshiba keymap and
input UAPI. |
| 6 | Verified `HEAD`, the release tag, Makefile version, local driver
contents and recent file history. Ran the indexed patch check and
compiled the patched x86-64 object from a temporary copy. The tracked
driver still matches `HEAD`. |
| 7 | Read the Panasonic and x86 platform `MAINTAINERS` entries,
Kconfig, Makefile, device table and the latest 20 local subsystem
commits. |
| 8 | Compared the actual before-and-after keymap and decoder in a
harness with mocked ACPI and input reporting. All **512 comparisons**
passed: 256 raw byte values under both brightness-handling settings.
Only `0x30`, `0x31`, `0xb0` and `0xb1` changed. Physical runtime
evidence comes from the author’s tests. |
| 9 | Checked the findings against the local stable rules. Independent
hardware execution, behavior on untested firmware and exhaustive stable-
list coverage remain unverified. |

**YES**

 drivers/platform/x86/panasonic-laptop.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/platform/x86/panasonic-laptop.c b/drivers/platform/x86/panasonic-laptop.c
index 19d194ff37ca9..cfc2c79da5540 100644
--- a/drivers/platform/x86/panasonic-laptop.c
+++ b/drivers/platform/x86/panasonic-laptop.c
@@ -232,6 +232,7 @@ static const struct key_entry panasonic_keymap[] = {
 	{ KE_KEY, 41, { KEY_MACRO9 } },
 	{ KE_KEY, 42, { KEY_MACRO10 } },
 	{ KE_KEY, 43, { KEY_MACRO11 } },
+	{ KE_KEY, 48, { KEY_FN } },
 	{ KE_END, 0 }
 };
 
@@ -863,6 +864,17 @@ static void acpi_pcc_generate_keyinput(struct pcc_acpi *pcc)
 					key, 0x80, false);
 	}
 
+	/*
+	 * Let's Note models report both FN key down and key up
+	 * without the expected 0x80 key up/down bit
+	 */
+	if (key == 48) {
+		updown = 1;
+	} else if (key == 49) {
+		key = 48;
+		updown = 0;
+	}
+
 	/*
 	 * Don't report brightness key-presses if they are also reported
 	 * by the ACPI video bus.
-- 
2.53.0

