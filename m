Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875126;
	b=shIiE+uQ8jmnMsNy/r9dp/k2Pb0dQOeNOARFxNzmNUs111y0hVu9IWLJ43RB771dI62j
	 ATf0xhvzeukavNmHt1mWn6GtLqfwn7cbbO3e7QtqYYuJcBzPgH9HWnA62JUtgr6DfJeqd
	 prEUFUvCLnj5ZxmktZaG+LpK2Kf9ru7UK+OgedysDpImah2Ijdp7aDwrpGIUD72tjDZlj
	 vREmYti06qg0Okec5tmOtBzT2YvaXoiHf1olrqwJ3xXulqyHq9aokf2g+wlMJRM8+J+BZ
	 V/XOwUqKl/ulGKm/WhH0kVN1d+l/gMN8j7xCwRGZhZBM8bXAJVkUbHnuN0ewH0y7nKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dXJHlgOTk7cXgbI7BGMWBu2tyyf4XXxTfFEtYSLKYsw=;
	b=AIXx+pIui2S80X6vGLKeTrbaPJzgRqSpaJNhQieJp4BXE9w5v9j73UIHEtPLOh2Aqd63
	 1qJew83E7A8IXdc0fGwruqIK/D/Pwdr+KZbOLo+Yoyjtp5jlHshOe/Jr0adBDtizLUuzW
	 hLS9O6W9uwslW5pjAOR8b7YihXLhXoqXN1aXvXGUX0p/Rcq/wqo0GvCQyIFfiUXtL9YKz
	 0dlhITaUXsvrjKhwo+BP0dKPNt4FZ9aesrYCXZ3x4kmQXG0+x3DPSmWJd+0XxYz4ZIoxG
	 oa3Ln3F0jqIPDdOdYsng2r0Xs6vmGKdSf+eONqVMjMkn82DhU6Q5ICqKzGw+uDWDhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBZsO5qZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D2E618064F;
	Mon, 21 Dec 2026 17:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBZsO5qZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8E81F00AEB;
	Mon, 21 Dec 2026 17:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875125;
	bh=dXJHlgOTk7cXgbI7BGMWBu2tyyf4XXxTfFEtYSLKYsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XBZsO5qZL1yWzk9vZLuc58xScZ+bjR1imu1YjnKR5LvrVthxs0KbrZ9iQ2aUs6LWW
	 JpCM+LU6gcGIhxZw2uCdGVEXECtK4xMMajCYzySx4zVT3tlZ+ONESOnNJUFNGAKlSz
	 kyDOMi+vXaToIqQslYFF0mUz+Rc3Y8i7MBkk/2lK1oPvjMLviSzvSkdwqBDP1uZQCt
	 BFIiz6wSa2a5oLEZ7t90rJPNsPK5aCqP2tEl6EgJ7Q1cN3I2UarcgGZaMSC29yMODg
	 QmFy4CF49OIUeWo2K0Bi3gWPa0BL0qJRsuJ60x0NpWszZgV4uyP/esFVGLaCdI548d
	 fc/5oacAHWoKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans van Essen <hans@kilurion.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: asus: Resume the device before sending feature reports
Date: Mon, 21 Dec 2026 12:06:11 -0500
Message-ID: <20261221171316.1184659-1056-sashal@kernel.org>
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

From: Hans van Essen <hans@kilurion.com>

[ Upstream commit 7c2f5e907f236844d147b09a4019f553488f7ffa ]

asus_kbd_set_report() sends a SET_REPORT control request through
hid_hw_raw_request(). usbhid does not take a runtime PM reference for
raw requests, so the request fails while the keyboard is runtime
suspended. On a ROG Zephyrus G16 (GU605CW, N-KEY 0b05:19b6) with
power/control set to auto, every deferred backlight change from
asus_work() is lost:

  asus 0003:0B05:19B6.0002: Asus failed to set keyboard backlight: -108

Wrap the request in hid_hw_power(), as hidraw does, so the device is
resumed for the write and can autosuspend again afterwards.

Assisted-by: LLM
Signed-off-by: Hans van Essen <hans@kilurion.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7c2f5e907f23` to the checked-out **Linux v7.3.6** tree. Its
ASUS driver can lose a keyboard-backlight change whenever the USB
keyboard is runtime-suspended. The author verified on the affected
laptop that the patch restores brightness control and allows autosuspend
afterward. The patch applies cleanly to v7.3.6, and the patched driver
object compiled locally. [Original submission and hardware
test](https://lore.kernel.org/linux-input/20261006-hid-asus-
autosuspend-v1-1-0c3df3121063@kilurion.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `HID: asus`. Action `Resume`. The intent is
  to wake the device before writing a feature report.
- **1.2 Record:** The complete committed trailers are `Assisted-by:
  LLM`, `Signed-off-by: Hans van Essen <hans@kilurion.com>`, and
  `Signed-off-by: Jiri Kosina <jkosina@suse.com>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc`
  trailers. The author’s test is documented in the submission.
- **1.3 Record:** On a ROG Zephyrus G16 GU605CW with USB keyboard
  `0b05:19b6` and `power/control=auto`, deferred brightness writes
  failed with `-108` (`-ESHUTDOWN`). The commit identifies the missing
  runtime-PM reference around the raw USB HID request. The commit body
  gives no kernel version. The submission identifies the hardware test
  kernel as v7.3-rc5.
- **1.4 Record:** This is an explicit functional fix. The user-visible
  failure is that the requested brightness never reaches the keyboard.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/hid/hid-asus.c`, with 10 insertions
  and 2 deletions. The single hunk changes only `asus_kbd_set_report()`.
  `asus_raw_event()` appears in the hunk heading as context. [Local
  helper](</home/sasha/linux-cve/drivers/hid/hid-asus.c:577>)
- **2.2 Record:** Previously, after copying the buffer, the helper
  immediately returned the raw `SET_REPORT` result. The patch first
  requests `PM_HINT_FULLON`. A failed resume returns its error before
  I/O. A successful resume is followed by the same raw request,
  `PM_HINT_NORMAL`, and return of the raw request result, including on
  transfer failure.
- **2.3 Record:** The bug is a missing runtime-PM reference during I/O.
  In this tree, USB HID maps `FULLON` to `usb_autopm_get_interface()`
  and `NORMAL` to `usb_autopm_put_interface()`. Its raw `SET_REPORT`
  path calls `usb_control_msg()` without acquiring that reference. [USB
  HID power handling](</home/sasha/linux-cve/drivers/hid/usbhid/hid-
  core.c:1285>) · [Raw USB write](</home/sasha/linux-
  cve/drivers/hid/usbhid/hid-core.c:914>)
- **2.4 Record:** The reference is balanced on every path that acquires
  it. Allocation failure occurs before acquisition, and the existing
  automatic buffer cleanup covers early returns. The principal
  regression exposure is the shared helper’s other callers. All six run
  from probe or deferred work in this checkout.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current direct-return spelling to
  `43b3d1a95a58`. Inspection of `af22a610bc38` shows that it introduced
  both the unguarded raw write and deferred USB keyboard-backlight work.
  Release ancestry places that change first in v4.12. The reported
  `0x19b6` device ID came later in `9a0b44fbfea1`. Both commits are
  ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The introduction
  above was established from blame, the original diff, and release
  ancestry.
- **3.3 Record:** Relevant local history includes helper simplification
  `43b3d1a95a58`, workqueue refactoring `47669bec44fe`, and worker
  teardown hardening `dbd52e2e25ab`. The resulting worker still calls
  the unguarded helper. The candidate is a standalone patch.
- **3.4 Record:** The path-limited author search found this candidate as
  Hans van Essen’s only matching HID commit in the inspected mainline
  history. The local HID maintainers are Jiri Kosina and Benjamin
  Tissoires. Kosina committed the patch. [HID maintainer
  entry](</home/sasha/linux-cve/MAINTAINERS:11598>)
- **3.5 Record:** No prerequisite was identified. The helper, both PM
  hints, and the USB transport implementation exist locally. Differences
  between this tree and the candidate’s parent lie outside the modified
  helper.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. It
  found one revision, v1. The retrieved thread contains the submission
  and Kosina’s upstream acceptance reply. Neither message raises an
  objection or requests stable inclusion.
  [Submission](https://lore.kernel.org/linux-input/20261006-hid-asus-
  autosuspend-v1-1-0c3df3121063@kilurion.com/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  input/34rqnq66-8885-op7o-649q-43p893474qs6@xreary.bet/)
- **4.2 Record:** The author sent the patch to Kosina and Tissoires and
  copied `linux-input` and `linux-kernel`. Kosina’s reply confirms
  acceptance. There is no separate reviewer endorsement in the thread.
- **4.3 Record:** The author tested one GU605CW with
  `power/control=auto` and `usbhid.ignoreled=1`. Before the patch, every
  tested backlight change while suspended failed. Afterward, writing
  `asus::kbd_backlight` woke the keyboard, applied the brightness, and
  allowed it to suspend again after `autosuspend_delay_ms`. This is a
  before-and-after hardware test by the reporter. [Hardware
  test](https://lore.kernel.org/linux-input/20261006-hid-asus-
  autosuspend-v1-1-0c3df3121063@kilurion.com/)
- **4.4 Record:** The archive identifies a single `[PATCH]`. The
  revision and author searches found no companion patch required for the
  fix.
- **4.5 Record:** Stable-list searches for the patch subject and for
  `GU605CW` with `autosuspend` returned no matches. A control search
  returned known v7.3.6 stable-list messages. No stable-specific
  rationale was found in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `asus_kbd_set_report()` is the only modified function.
- **5.2 Record:** Its six direct callers are `asus_kbd_init()`,
  `asus_kbd_get_functions()`, `asus_kbd_disable_oobe()`,
  `mcu_request_version()`, `asus_kbd_set_fn_lock()`, and
  `asus_kbd_set_brightness()`. The first four are reached through probe
  and initialization. The last two run in `asus_work()` after it
  releases the worker spinlock. The local resume callback queues
  brightness restoration. [Worker](</home/sasha/linux-
  cve/drivers/hid/hid-asus.c:762>) · [Resume
  callback](</home/sasha/linux-cve/drivers/hid/hid-asus.c:1387>)
- **5.3 Record:** The relevant callees are `kmemdup()`,
  `hid_hw_power()`, and `hid_hw_raw_request()`. USB’s PM get
  synchronously resumes the interface and takes a usage reference on
  success. Its put marks the device busy and releases the reference. A
  transport without a `.power` callback returns success from
  `hid_hw_power()`. [HID wrapper](</home/sasha/linux-
  cve/include/linux/hid.h:1241>) · [USB PM get](</home/sasha/linux-
  cve/drivers/usb/core/driver.c:1866>) · [USB PM
  put](</home/sasha/linux-cve/drivers/usb/core/driver.c:1790>)
- **5.4 Record:** The LED brightness sysfs write reaches the ASUS WMI
  brightness callback, which notifies the HID listener.
  `asus_kbd_backlight_set()` queues `BRIGHTNESS_SET`. The worker calls
  `asus_kbd_set_brightness()`, which sends the feature report. On
  failure it logs the error, and the worker frees the action without
  retrying. This explains why the brightness change is lost. [WMI
  listener dispatch](</home/sasha/linux-cve/drivers/platform/x86/asus-
  wmi.c:1925>) · [HID queueing](</home/sasha/linux-cve/drivers/hid/hid-
  asus.c:740>)
- **5.5 Record:** `hidraw` uses the same power hints over its open
  lifetime. The SteelSeries HID driver brackets an individual USB
  control write with them. The ASUS driver also has separate raw reads
  and a multitouch initialization write. The hardware report concerns
  the keyboard feature-write helper. [hidraw](</home/sasha/linux-
  cve/drivers/hid/hidraw.c:302>) · [SteelSeries control
  write](</home/sasha/linux-cve/drivers/hid/hid-steelseries.c:477>)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out helper still sends the unguarded
  request, and the USB device table matches `0b05:19b6` with the
  keyboard-backlight quirk. [Local device table](</home/sasha/linux-
  cve/drivers/hid/hid-asus.c:1716>)
- **6.2 Record:** `git apply --check` passed against both the working
  tree and the index. The hunk has an eight-line offset and needs no
  edits. A temporary patched copy of `hid-asus.o` compiled against the
  checkout’s prepared headers, including a build with the ASUS WMI
  listener path enabled.
- **6.3 Record:** The local helper, its callers, the USB transport, and
  the path-limited history search show no equivalent fix protecting this
  write.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  change is confined to the ASUS HID device driver. The failure is
  directly visible to users of the affected keyboard.
- **7.2 Record:** HID is actively maintained in this checkout. Its
  latest 20 path-limited commits include fixes for ASUS, Wacom,
  Logitech, and other drivers. The ASUS teardown fix is among them.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is hardware- and configuration-specific. The
  demonstrated path requires the ASUS USB HID keyboard, its registered
  backlight listener, and runtime suspension. The saved local `.config`
  disables `HID_ASUS` and `ASUS_WMI`. The v7.3.6 source supports the
  affected configuration.
- **8.2 Record:** The trigger is an ordinary brightness change after
  autosuspend. It was repeatable in the author’s setup. The LED sysfs
  attribute defaults to mode `0644`, so direct writes require owner or
  delegated access. The local WMI driver also handles physical keyboard-
  brightness notifications. [LED attribute](</home/sasha/linux-
  cve/drivers/leds/led-class.c:47>) · [Keyboard
  notifications](</home/sasha/linux-cve/drivers/platform/x86/asus-
  wmi.c:4716>)
- **8.3 Record:** **MEDIUM severity.** A supported hardware control
  repeatedly fails under the tested power policy. The documented outcome
  is lost brightness updates and a logged transfer error.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The fix restores the failed operation while retaining
  autosuspend. Its scope includes other ASUS keyboard writes, but the PM
  calls run in sleepable contexts, the reference is balanced, and the
  change is confined to one helper.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the local defective
  path, an exact device match, a before-and-after hardware test, a clean
  application, and a successful object build. The limiting evidence is
  one tested model and a shared helper. Runtime behavior on the exact
  v7.3.6 build was not independently tested here.
- **9.2 Record:** The six requested checks are below. The local stable
  rules explicitly admit real user-visible hardware problems. [Stable
  kernel rules](</home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9>)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Balanced get/put on success
  and error paths, plus the author’s hardware test |
  | Fixes a real user bug | PASS | Failed writes and restored brightness
  control on the GU605CW |
  | Important issue | PASS | Repeatable loss of a supported hardware
  function under autosuspend |
  | Small and contained | PASS | One helper, one file, +10/−2 |
  | No new feature or API | PASS | Uses the existing HID power interface
  for an existing operation |
  | Applies to this tree | PASS | Working-tree and index checks passed,
  and the patched object compiled |

- **9.3 Record:** This qualifies under the ordinary driver bug-fix rule.
  It requires no device-ID, quirk-table, build, or documentation
  exception.
- **9.4 Record:** The tested benefit and direct applicability justify
  taking the patch for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `HEAD` from Git and the Makefile. A path-scoped, non-
merge subject search located `7c2f5e907f23` on `origin/master`. `git
show` verified the subject, body, author, committer, and trailers. |
| 2 | Read the complete patch and `--numstat` output. Inspected the HID
wrapper, USB request dispatch, synchronous control transfer, and USB PM
get/put implementations. |
| 3 | Used line-limited blame, original diffs, release-ancestry tests,
and path-limited file, author, and subject history. These distinguished
the original missing reference from later rewrites and confirmed the
device-ID commit in `HEAD`. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes. Read
both retrieved messages. Direct web access failed and direct archive
HTTP requests returned 403. A standalone b4-library query also failed to
initialize. The configured lore client completed the subject, hardware,
and stable-list searches, including the positive control. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and function-body
inspection to trace all six callers, the LED/WMI/worker path, USB PM
behavior, resume callback, and sibling-driver precedents. |
| 6 | Compared the local file with the candidate’s parent, searched for
equivalent fixes, checked both normal and expanded patch context, and
compiled the patched object in `/tmp`. Symbol inspection confirmed the
WMI-enabled object retained the worker and report helper. |
| 7 | Checked `MAINTAINERS`, HID Kconfig, the ASUS device table, and the
latest 20 local HID commits. |
| 8 | Cross-checked the author’s trigger and errno against the local USB
suspend code, errno definition, LED attribute permissions, WMI
notifications, worker error handling, and saved configuration. |
| 9 | Read the checkout’s stable rules and weighed the verified
functional failure against the shared-helper scope. **Unverified:**
hardware execution of the patched v7.3.6 build and impact beyond the
reported model. No matching keyboard was enumerated on the review host.
|

**YES**

 drivers/hid/hid-asus.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 844f6e4b839a6..2610bc5222540 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -576,16 +576,24 @@ static int asus_raw_event(struct hid_device *hdev,
 
 static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
 {
+	int ret;
 	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
 	if (!dmabuf)
 		return -ENOMEM;
 
+	/* The device may be runtime suspended, e.g. for a deferred backlight change */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
 	/*
 	 * The report ID should be set from the incoming buffer due to LED and key
 	 * interfaces having different pages
 	 */
-	return hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
-				  HID_REQ_SET_REPORT);
+	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
+				 HID_REQ_SET_REPORT);
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+	return ret;
 }
 
 static int asus_kbd_init(struct hid_device *hdev, u8 report_id)
-- 
2.53.0

