Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875397;
	b=KCJ+0iW5V2c8KYOy8DOeueI63LaycWa5VmIHOWyNvzCoyXO1kqKHaZdWRYd9btSwXqRS
	 9YCHVVrPuYKuT2EPOSFTcdLE5olDvh9GplIaePnrTRThb/mOK34bmKec+XwvLth7clt2P
	 8CL5IeshXsBjNwBru3Pb2lh5hxjVCdbCHV7b/r64FrRVIMOOtLDdfSTAR9PYv3yHNZJJu
	 h1jXhx/Mqo1haLmN3np9lPMBdhXUouRU102vysFvDs9/ymOeP6tFRECPQrT0OgWA6bKwl
	 CB69gtbEy/FldZfLibvuYlSS/H7orrrIDfx7+RsC+CDlnslD/styiUg+ylgrpcapa7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=r6yDIPicy181kq073bm7hArgJA2dlHiZXPaGxnfpnBM=;
	b=PWDbqmXmFbBrFDjgVDfolEC70lcC8MtvhkVdyiasr74IhR0ZG9j6jxqrEmI3VlWsWjc2
	 2RgVS68QObRZUJbLS2ppkXGdn7ZhCqN4YMlHdJ+TRHlV5xMe2eFaIsLl/8FD2w/AsIAHW
	 dxI8Aq8ZMY3VnrlEcNa9qwbVi+7Cu3zYD0qv4emAn6ckqEZ4xio9E5i/946V8S+C8HhQm
	 MvCWgUR06QkuY79L7x7QIT091gpL2OXmAKCfS5zgD8+Et7uqqUmQDgQ89a5nlpbeWShzK
	 PZxYEvAeMsoBVCkUncyOASYl2Z5X5w/z52RBFdlDTVDnnY+SU+q8O0sSNyBDEnYc+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbqD3ju9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA806608EBC4;
	Mon, 21 Dec 2026 17:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbqD3ju9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634E41F000DC;
	Mon, 21 Dec 2026 17:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875397;
	bh=r6yDIPicy181kq073bm7hArgJA2dlHiZXPaGxnfpnBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AbqD3ju9sNoBzGMDAJKecsWJ2/YC5UiYFdY+XZMkVGUp201pbzdqQ3VcRdAKtbvwv
	 0sUCphUG7wckh1J9g/hN2ZD5Uqr1B5T7LeTzXNbu3ETa02IOQqb7mWHyEHl/oS1KeL
	 AIRFt5FzFw46APbyESu2NyKsoNBZCiFNkY1aQ/UVSvfQW+t4JfNmFJVV8ZHbtjUdch
	 A4m2qMDFbKVRBIt1kb8B2Gj4dNOASSgWcLVsYQtGdC2ayL8C+cJRsv4W7fitLE287c
	 0wLnu961cgkxTXro4h7eOd4wqJRFIWtwBvDbP0NI59UlIj9OhNKoRGVzOSIz6k6+/F
	 nfVfGiXxoDhTQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andre Eikmeyer <dev@deq.rocks>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] HID: apple-touchbar: avoid nested runtime PM in PM callbacks
Date: Mon, 21 Dec 2026 12:08:32 -0500
Message-ID: <20261221171316.1184659-1197-sashal@kernel.org>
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

From: Andre Eikmeyer <dev@deq.rocks>

[ Upstream commit 2dc4e4317684b541f89e77da06de59bdf508f362 ]

Runtime suspend of the Touch Bar display stalls because its HID suspend
callback requests a runtime PM resume while already running as part of the
same USB PM transition. The nested request waits for the transition that
invoked the callback to finish.

The matching resume callback has the same problem. It can stall after the
virtual host controller has successfully resumed the port.

The mode update is therefore split into an active-device helper and a
runtime-PM-managed wrapper. Both PM callbacks call the active-device
helper and no longer acquire a nested runtime PM reference.

We maintain the apple-bce/t2bce virtual host controller used on these
systems. Although that module is not yet upstream, its runtime PM path has
already been adjusted so the complete suspend and resume cycle works with
this change.

Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2dc4e4317684` to the checked-out v7.3.6 tree.** Its Touch
Bar driver can synchronously request a USB resume from inside the very
power transition that must finish to satisfy that request. The patch
removes that circular wait from suspend, resume, and reset-resume while
preserving power management for ordinary mode changes. The upstream diff
applies cleanly, and the patched driver object compiled against this
checkout.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | `HID: apple-touchbar`, action `avoid`. The stated intent
is to remove nested runtime PM requests from the Touch Bar’s PM
callbacks. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Andre Eikmeyer
<dev@deq.rocks>` and `Signed-off-by: Jiri Kosina <jkosina@suse.com>`.
There are no reporter, tester, reviewer, acknowledgement, link, fixes,
or stable trailers. |
| 1.3 Body | Eikmeyer reports that runtime suspend stalls and that
resume can stall even after the virtual host controller resumes the
port. He reports a working suspend/resume cycle with the HID change and
an adjusted `apple-bce`/`t2bce` controller. The message gives no
affected kernel version, stack trace, or reproduction procedure. |
| 1.4 Hidden fix | The helper split fixes an explicitly described
deadlock. Its purpose is to let callbacks update the mode without
synchronously reacquiring power. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/hid/hid-appletb-kbd.c`, with **23
insertions and 14 deletions**. The patch changes
`appletb_kbd_set_mode()`, `appletb_kbd_suspend()`, and
`appletb_kbd_resume()`, and adds the static helper
`appletb_kbd_set_mode_active()`. |
| 2.2 Before and after | **First hunk:** the old setter acquired
`PM_HINT_FULLON`, set the HID field, requested the report, updated
`current_mode`, and released power. The wrapper still balances a
successful power acquisition even if setting the field fails. The new
helper performs only the mode update. **Second hunk:** suspend still
saves the current mode and requests OFF. Resume still requests the saved
mode. Both callbacks now use the helper directly and return its status.
|
| 2.3 Mechanism | This is a synchronous PM self-deadlock. On USB HID,
`PM_HINT_FULLON` requests an interface resume. That can require resuming
the parent USB device, whose current transition is waiting for the HID
callback to return. |
| 2.4 Quality and risk | The change removes the synchronous acquisition
at the affected call sites. Two details matter for review: USB HID can
defer the OFF report until resume, and a `hid_set_field()` failure can
now reject runtime suspend. USB core explicitly ignores interface
suspend errors during system sleep. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `8e9b9152cfbdc` introduced the powered setter and calls
from suspend and reset-resume. It first appears in the v6.15 release
cycle. `1965445e13c09` subsequently wired the same restore path to
ordinary resume. Both commits are ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Inspecting the
introducing commit independently confirmed the original callback bodies.
|
| 3.3 File history | `1965445e13c09` is the relevant intervening PM
change. More recent local changes moved inactivity work to workqueues
and changed the workqueue used. The candidate’s parent and local `HEAD`
have the identical driver file. |
| 3.4 Author | Eikmeyer identifies himself as a maintainer of the
external controller. Local HID history also credits him with
`2b5d1495bd101`, preserving the T2 keyboard backlight across resume, and
`42b31c80e4bee`, changing its LED name. `MAINTAINERS` lists Kosina and
Benjamin Tissoires for HID. |
| 3.5 Prerequisites | The helper uses interfaces already called by the
local driver. No companion kernel patch is required to apply or compile
it. The author’s end-to-end result used the adjusted external
controller. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID and
found one revision, v1. Sashiko-bot raised three concerns: deferred OFF
delivery, callback error propagation, and the pre-existing Fn input
handler calling a potentially sleeping function. Kosina’s reply records
a changelog edit and acceptance. The thread contains no NAK or stable
nomination. [Original submission](https://patch.msgid.link/2026081014035
2.35866-1-dev@deq.rocks) · [Full review thread](https://lore-
kernel.gnuweeb.org/linux-
input/20260810144325.58EF01F000E9@smtp.kernel.org/T/) |
| 4.2 Recipients | `b4 dig -w` confirmed both HID maintainers received
the submission, with `linux-input` and `linux-kernel` copied. Kosina
replied. The record establishes receipt by Tissoires, without an
individual review from him. |
| 4.3 Bug report | The author’s submission is the first-hand report. The
archive search found no separate report establishing a user count or
independent hardware test. [Author’s
report](https://lists.openwall.net/linux-kernel/2026/08/10/1454) |
| 4.4 Series | `b4 dig -a` and the archived subject show a single
standalone patch. The thread identifies the external controller
adjustment but gives no revision for it. |
| 4.5 Stable discussion | The stable archive mirror returned no exact-
subject match. A broader search returned an unrelated review cover
letter. I found no stable-specific technical objection or nomination in
those results. [Stable archive search](https://lore-kernel.gnuweeb.org/s
table/?q=s%3A%22avoid+nested+runtime+PM+in+PM+callbacks%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The affected functions are the powered mode setter,
the new active-device setter, suspend, and the resume function shared by
`.resume` and `.reset_resume`. |
| 5.2 Callers | The sysfs mode store, Fn input handler, probe, and
remove continue through the powered wrapper. USB HID dispatches suspend
and both resume variants through the registered HID callbacks. The Fn
handler’s power acquisition predates this patch. |
| 5.3 Callees | The new helper calls `hid_set_field()` and then
`hid_hw_request(HID_REQ_SET_REPORT)`. The latter returns `void`, so
helper success does not establish USB delivery. During autosuspend, USB
HID sets `HID_SUSPENDED` before calling the driver. Both output and
control queue restart functions check that flag, and resume restarts the
queues. [USB HID queue handling](/home/sasha/linux-
cve/drivers/hid/usbhid/hid-core.c:193) · [Suspend
ordering](/home/sasha/linux-cve/drivers/hid/usbhid/hid-core.c:1605) |
| 5.4 Call chain | USB runtime suspend/resume enters
`usb_suspend_both()` or `usb_resume_both()`, which dispatches to the
interface driver and then the Touch Bar callback. The old return path
into PM was `hid_hw_power()` → `usbhid_power()` →
`usb_autopm_get_interface()` → `pm_runtime_resume_and_get()`. The PM
core can synchronously resume the parent and wait while it is
`RPM_SUSPENDING` or `RPM_RESUMING`. This establishes the circular wait
on the local tree. [USB interface power acquisition](/home/sasha/linux-
cve/drivers/usb/core/driver.c:1866) · [Runtime PM
wait](/home/sasha/linux-cve/drivers/base/power/runtime.c:829) |
| 5.5 Similar code | The sibling Touch Bar backlight driver uses
`hid_hw_power()` in its brightness path. Its HID driver has no
corresponding suspend/resume callbacks. The specific callback recursion
is present in the keyboard-mode driver. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and bug presence | Local `HEAD` is `1a0388846138e`, tagged
**v7.3.6**. `make -s kernelversion` returned `7.3.6`. The powered call
and both affected callback bodies are present. [Local
setter](/home/sasha/linux-cve/drivers/hid/hid-appletb-kbd.c:90) · [Local
callbacks](/home/sasha/linux-cve/drivers/hid/hid-appletb-kbd.c:485) |
| 6.2 Backport difficulty | **Clean apply.** Local `HEAD` and the
upstream parent both use driver blob `5cc27066f6026`. `git apply
--check` passed. An isolated Kbuild compile of the patched file produced
an x86-64 object containing the PM callbacks. |
| 6.3 Equivalent fixes | The path-limited history search found the
earlier resume registration. Inspection of the current callback bodies
and the exact preimage match establish that the nested acquisition
remains. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in breadth. The change is confined to
the Apple Touch Bar HID keyboard-mode driver. USB core, HID core, and
runtime PM core are callers or callees under investigation. The patch
changes none of them. |
| 7.2 Activity | The latest 20 local `drivers/hid/` commits show active
maintenance, including November 2026 device-specific crash and teardown
fixes. File-specific blame independently dates this defect to the
original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hardware- and configuration-specific. The driver
matches Apple USB `05ac:8302`, identified in its match table as the T2
iBridge display on 2018/2019 MacBook Pros. Exposure requires the
keyboard-mode driver and PM. [HID match and
callbacks](/home/sasha/linux-cve/drivers/hid/hid-appletb-kbd.c:504) ·
[Kconfig](/home/sasha/linux-cve/drivers/hid/Kconfig:171) |
| 8.2 Trigger | The device must reach an eligible runtime PM transition.
USB HID checks for conditions including idle output/control queues and
no pressed keys before autosuspend. Once eligible, the failure follows
from callback ordering without a timing race. Userspace can influence
runtime PM policy through `power/control`. Trigger frequency and a
direct unprivileged trigger were unverified. |
| 8.3 Severity | **CRITICAL for the affected device transition:** the
callback can wait indefinitely, preventing Touch Bar suspend or resume
from completing. The evidence establishes a device PM hang. A machine-
wide lockup was unverified. |
| 8.4 Trade-off | **High benefit on affected hardware, low and localized
backport risk.** The concrete trade-off is that OFF can remain queued
until resume. A field-validation error can also reject autosuspend. On
this tree, USB core discards interface errors during system suspend, and
ordinary USB HID resume returns success after recording the driver
status. No hardware-visible flicker was established. [System-sleep error
handling](/home/sasha/linux-cve/drivers/usb/core/driver.c:1449) · [USB
HID resume handling](/home/sasha/linux-cve/drivers/hid/usbhid/hid-
core.c:1662) |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reported stall, the
locally verified circular wait, the author-reported working cycle, the
exact preimage match, and the successful object build. The
countervailing evidence is the deferred OFF report and the changed
field-error handling. Independent hardware testing, the exact external-
controller revision, and any visible effect of deferred delivery remain
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The change removes the
synchronous wait from both callbacks. The author reports a working full
cycle with the adjusted controller. The patched object compiled locally.
|
| Fixes a real user-affecting bug | PASS | First-hand Touch Bar
suspend/resume stall report, corroborated by the local call chain. |
| Important issue | PASS | A device power transition can deadlock. |
| Small and contained | PASS | One driver file, +23/−14, in two diff
hunks. |
| No new feature or public API | PASS | One file-local helper. Existing
mode controls and report format are preserved. |
| Applies to this tree | PASS | Identical preimage, successful apply
check, and successful compile. |

**9.3 Record:** No exception category is needed. The patch qualifies
under the ordinary stable rule for a fix to a real hang. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

**9.4 Record:** Backport the upstream change to v7.3.6 as written. The
external controller affects which systems can exercise the full cycle.
The erroneous synchronous acquisition is in the driver shipped by this
tree.

### Verification

- **Phase 1.** Read the upstream commit object with `git show -s
  --format=fuller` and compared its subject, body, and trailers with the
  submission.
- **Phase 2.** Examined both upstream diff hunks, `--numstat`, the
  complete local setter and PM callbacks, and `hid_set_field()` error
  returns. `git show --check` passed.
- **Phase 3.** Ran line-limited `git blame`, inspected the driver
  introduction and resume-registration commits, checked ancestry against
  `HEAD` and release boundaries, and searched path-limited file and
  author history. Read the HID entry in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read the three-message thread. Direct Lore web requests failed with
  HTTP 403 or fetch errors, so I checked the retrieved mbox and public-
  inbox mirror. Exact-subject, author, symptom, and stable-list searches
  gave the results recorded above. Searches of the controller
  repositories did not identify the precise tested revision.
- **Phase 5.** Semcode was unavailable. Traced callers and callees in
  the Touch Bar, HID, USB, input, and runtime PM sources. Checked USB
  interface parentage, synchronous versus asynchronous PM requests,
  queue restart conditions, error handling, and the sibling backlight
  driver.
- **Phase 6.** Checked the exact `HEAD` tag, Makefile version, generated
  build version, driver blob IDs, relevant ancestry, recent local
  history, and `git apply --check`. Built the patched driver as an
  isolated Kbuild object and inspected it with `file` and `nm`. The
  checkout’s `.config` disables this optional driver, so the compile
  explicitly targeted the object.
- **Phase 7.** Read the driver’s Kconfig and Makefile entries and the
  latest 20 path-limited HID commits.
- **Phase 8.** Checked the USB IDs, PM callback registration,
  autosuspend eligibility, sysfs policy permissions, and system-sleep
  error handling. No matching HID device was exposed on the review host,
  so local hardware behavior, frequency, and visible display effects
  remain unverified.
- **Phase 9.** Compared the findings with the checked-out stable rules.
  The recommendation rests on the verified deadlock and local
  applicability, with hardware-cycle evidence attributed to the author.

**YES**

 drivers/hid/hid-appletb-kbd.c | 37 ++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-appletb-kbd.c b/drivers/hid/hid-appletb-kbd.c
index 5cc27066f6026..a8d6cf3983f98 100644
--- a/drivers/hid/hid-appletb-kbd.c
+++ b/drivers/hid/hid-appletb-kbd.c
@@ -87,29 +87,37 @@ static const struct key_entry appletb_kbd_keymap[] = {
 	{ KE_END, 0 }
 };
 
-static int appletb_kbd_set_mode(struct appletb_kbd *kbd, u8 mode)
+static int appletb_kbd_set_mode_active(struct appletb_kbd *kbd, u8 mode)
 {
 	struct hid_report *report = kbd->mode_field->report;
 	struct hid_device *hdev = report->device;
 	int ret;
 
-	ret = hid_hw_power(hdev, PM_HINT_FULLON);
-	if (ret) {
-		hid_err(hdev, "Device didn't resume (%pe)\n", ERR_PTR(ret));
-		return ret;
-	}
-
 	ret = hid_set_field(kbd->mode_field, 0, mode);
 	if (ret) {
 		hid_err(hdev, "Failed to set mode field to %u (%pe)\n", mode, ERR_PTR(ret));
-		goto power_normal;
+		return ret;
 	}
 
 	hid_hw_request(hdev, report, HID_REQ_SET_REPORT);
 
 	kbd->current_mode = mode;
+	return 0;
+}
+
+static int appletb_kbd_set_mode(struct appletb_kbd *kbd, u8 mode)
+{
+	struct hid_device *hdev = kbd->mode_field->report->device;
+	int ret;
+
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret) {
+		hid_err(hdev, "Device didn't resume (%pe)\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	ret = appletb_kbd_set_mode_active(kbd, mode);
 
-power_normal:
 	hid_hw_power(hdev, PM_HINT_NORMAL);
 
 	return ret;
@@ -487,18 +495,19 @@ static int appletb_kbd_suspend(struct hid_device *hdev, pm_message_t msg)
 	struct appletb_kbd *kbd = hid_get_drvdata(hdev);
 
 	kbd->saved_mode = kbd->current_mode;
-	appletb_kbd_set_mode(kbd, APPLETB_KBD_MODE_OFF);
 
-	return 0;
+	/* This callback already runs as part of a USB PM transition. Taking a
+	 * nested runtime-PM reference would wait for that transition to complete
+	 * and deadlock the USB PM state machine.
+	 */
+	return appletb_kbd_set_mode_active(kbd, APPLETB_KBD_MODE_OFF);
 }
 
 static int appletb_kbd_resume(struct hid_device *hdev)
 {
 	struct appletb_kbd *kbd = hid_get_drvdata(hdev);
 
-	appletb_kbd_set_mode(kbd, kbd->saved_mode);
-
-	return 0;
+	return appletb_kbd_set_mode_active(kbd, kbd->saved_mode);
 }
 
 static const struct hid_device_id appletb_kbd_hid_ids[] = {
-- 
2.53.0

