Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873252;
	b=ulGabpjzysOSKOp05NOhp9BErQUfywVulVx+REBxT5FLfaJLVnAxAnkmSyCVuROfUB6I
	 WMU4qR988ZmbctMRztMg1FW4555QWMQMf7oDUvyWwS+ZsoT0bn/cg5x0vKocM8N6yIf/s
	 t7/DGq1U3oHv2acbIylHuzIZfNMX7vZhgBfEG91xaKfCJ/bpwu/zKLyb1ehexwTFxM0A4
	 qWmr/z+nrpMw+V0PUMmZiTNKzZgg2WHlLRArG2oFzDG314Yfn3+0ahHIcGd1Cf7eUhpV8
	 pqtMBhAr1EpMi+OPytVNb21+WOf0h8dTjMhO40uI7jmFJ+6RBEq1XG/vEaxDZi4aYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=A3BEzUorGQlKb+u5EwYkrn8/vwFkYorPJFrEcm6uIlU=;
	b=tt5ju7kls6+qUkUAOauaH2Tf4b80+RGPslCVK427l15y9y5jEYScVeO9Pjeb2ZNnTJEG
	 qecv15sCMTZgn0OIvPRLixJz65v2/5nUcVVRTzWzgrBY75tbDvtI6F5wMtSLNk4WjYEQ2
	 chXrw+ri1L7njXPDuPVhMhdWSza28UOqGUkzwOccG+f0i6NSZEHkN6F+DdcSMhoRnMMHE
	 VWelb24QFUHr4t4k8iiC3lCO7+nWsH8vlzrWrxqnkOcKH94yFYnB7Sx6A5QqUhSERY17X
	 +7cCOkPEEbHhemms8UjkR2pdlAOqZ8WCGRZlEJyd4Yu7KgKQ9Z6WubcclvExfrJ5GZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A28mA+wd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C6C606A330;
	Mon, 21 Dec 2026 17:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A28mA+wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19E81F00AF0;
	Mon, 21 Dec 2026 17:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873251;
	bh=A3BEzUorGQlKb+u5EwYkrn8/vwFkYorPJFrEcm6uIlU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A28mA+wdfuyS7KFnPN7/BShZ3NQurYoayLKRd4tYi0q99IhxNeYWetq+pfmb9VjRh
	 xyrFXe0WWfTD6UcZWzxEU1j68FdMoZJN8noYzVod3u4y9+LkQwLk1cKR22ivhHjkNC
	 8z3IO5gmeDnl/kn3ZFnwGQ9LNW9OOBj5ZSL3AxcfoIwmbYJDnKV41fmPmERx1Ey8Mp
	 w+dcyI9bwr1iixjk/KNhl0OOhT9HK4NupH0xsJh2T7C0X05P4/B0T0pYfJyF10Dty2
	 2o31A3bj6CJcpx2GlLbGwhvVkbQNLukGh1CYBsVyWzI5S8+eQM5XiToS2Q40eiuv1a
	 3u6KnDu9BYF4A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ruzal Daminov <daminovruzal7@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] platform/x86: huawei-wmi: add camera toggle keycode
Date: Mon, 21 Dec 2026 11:49:05 -0500
Message-ID: <20261221171316.1184659-30-sashal@kernel.org>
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

From: Ruzal Daminov <daminovruzal7@gmail.com>

[ Upstream commit 885b55bcd2336c578821b0788aac95c4679d68e3 ]

Honor MagicBook laptops emit WMI event code 0x288 when pressing the
camera e-shutter / privacy toggle key (Fn+F8 on Honor).

Add the missing 0x288 keycode to huawei_wmi_keymap[] in correct numerical
order and map it to KEY_CAMERA_ACCESS_TOGGLE.

Tested on Honor MagicBook X14 Plus (FMI-76, AMD Ryzen 8845HS).

Signed-off-by: Ruzal Daminov <daminovruzal7@gmail.com>
Link: https://patch.msgid.link/20260819083836.1410-1-daminovruzal7@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `885b55bcd233` to the checked-out **Linux v7.3.6** tree. On the
tested Honor MagicBook X14 Plus, Fn+F8 produces WMI scancode `0x288`.
The local driver logs that scancode as unknown and drops it. The patch
adds one keymap entry so userspace receives the existing
`KEY_CAMERA_ACCESS_TOGGLE` event. It applies without adjustment, and the
patched driver object builds against this checkout.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `platform/x86: huawei-wmi`, verb `add`. The
  stated intent is to recognize the camera privacy key on Honor laptops.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ruzal
  Daminov <daminovruzal7@gmail.com>`, `Link:` to the v2 submission
  below, `Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>`,
  and `Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>`.
  The hardware test is in the body. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailers. [Original submission
  and Link target](https://patch.msgid.link/20260819083836.1410-1-
  daminovruzal7@gmail.com)
- **1.3 Record:** The author identifies the firmware event, the missing
  mapping, and the test machine, an Honor MagicBook X14 Plus, FMI-76,
  with AMD Ryzen 8845HS. The message gives no affected kernel version or
  crash report.
- **1.4 Record:** Although the subject says “add,” the change corrects
  an observable input failure. The existing driver receives the event
  and returns before reporting the keypress. [Local event
  handler](/home/sasha/linux-cve/drivers/platform/x86/huawei-wmi.c:826)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/platform/x86/huawei-wmi.c`,
  **+1/−0**. The single hunk changes the static `huawei_wmi_keymap[]`
  table. No function changes.
- **2.2 Record:** Before the patch, the table jumps from `0x287` to
  `0x289`. A lookup for `0x288` fails, the driver logs `Unknown key
  pressed, code: 0x0288`, and it returns. With the entry present, setup
  advertises the key and the existing normal reporting path emits a
  press and automatic release. [Local keymap](/home/sasha/linux-
  cve/drivers/platform/x86/huawei-wmi.c:75) · [Input
  reporting](/home/sasha/linux-cve/drivers/input/sparse-keymap.c:234)
- **2.3 Record:** This is a hardware input-mapping omission. The new
  `KE_KEY` entry associates one firmware scancode with the input code
  already defined for toggling camera access. [Input code
  definition](/home/sasha/linux-cve/include/uapi/linux/input-event-
  codes.h:627)
- **2.4 Record:** The fix uses the same entry type as the neighboring
  hotkeys and preserves their mappings. The residual risk is that the
  driver shares this table across supported machines, while the author
  documents testing on one model.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes both flanking entries to
  `bf4fb28c6e744`, the original Huawei WMI hotkey driver. It first
  appeared in the v5.0 release. This dates the gap in the table. The
  first hardware or firmware release to emit `0x288` is unverified.
- **3.2 Record:** There is no `Fixes:` target to follow. The original
  driver commit is an ancestor of local `HEAD`.
- **3.3 Record:** Local commit `5c72329716d08` added the Honor
  notification-center and print keys at `0x28b` and `0x28e`. It left
  `0x288` unmapped. The final camera-key patch stands alone.
- **3.4 Record:** The path-limited author search found this candidate in
  the upstream subsystem history and no earlier commit by Ruzal Daminov
  in the checked-out `drivers/platform/x86` history. Reviewer Ilpo
  Järvinen is a listed x86 platform maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:29629)
- **3.5 Record:** `9f4211bf7f811` introduced `KEY_CAMERA_ACCESS_TOGGLE`
  and is an ancestor of local `HEAD`. The driver already uses the
  sparse-keymap lookup and reporting functions. No prerequisite backport
  is needed.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the committed diff to **v2** by patch
  ID. `b4 dig -a` found v1 and v2. Ilpo flagged duplicate mappings,
  ordering, and formatting in v1. V2 removed the duplicates, placed
  `0x288` in order, and changed its mapping from `KEY_CAMERA` to
  `KEY_CAMERA_ACCESS_TOGGLE`. The retrieved thread contains no
  outstanding objection or stable nomination. [Review of v1](https://lor
  e.kernel.org/r/13b32041-0e33-367e-732a-1b8431c7628c@linux.intel.com) ·
  [V2 submission](https://patch.msgid.link/20260819083836.1410-1-
  daminovruzal7@gmail.com)
- **4.2 Record:** `b4 dig -w` identified both listed maintainers, Ilpo
  Järvinen and Hans de Goede, and the `platform-driver-x86` and `linux-
  kernel` lists among the recipients. Ilpo supplied the recorded review.
- **4.3 Record:** The author’s submission documents the hardware test.
  The archive search found no separate affected-user report. One model
  is confirmed by the author.
- **4.4 Record:** V1 was numbered 2/2. Its companion concerned a Goodix
  touchpad in HID. V2 was submitted on its own, and its one-line diff
  uses no code from that companion. [V1 companion](https://lore.kernel.o
  rg/r/20260814171247.16707-1-daminovruzal7@gmail.com)
- **4.5 Record:** The stable archive search found no relevant
  nomination, objection, or rationale for exclusion. The broader
  scancode query returned two unrelated release messages.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified symbol is `huawei_wmi_keymap[]`.
- **5.2 Record:** At probe, `huawei_wmi_probe()` calls
  `huawei_wmi_input_setup()` for a matching event GUID. Setup passes the
  table to `sparse_keymap_setup()`, registers the input device, and
  installs `huawei_wmi_input_notify()` as the WMI callback.
  [Probe](/home/sasha/linux-cve/drivers/platform/x86/huawei-wmi.c:893) ·
  [Input setup](/home/sasha/linux-cve/drivers/platform/x86/huawei-
  wmi.c:850)
- **5.3 Record:** The callback passes an integer event to
  `huawei_wmi_process_key()`. That function looks up the exact scancode
  and calls `sparse_keymap_report_entry(idev, key, 1, true)` for a
  recognized camera key. The helper emits the scan code, keypress, and
  release. [Callback and lookup](/home/sasha/linux-
  cve/drivers/platform/x86/huawei-wmi.c:801) · [Sparse-keymap
  helper](/home/sasha/linux-cve/drivers/input/sparse-keymap.c:234)
- **5.4 Record:** A physical keypress triggers the firmware
  notification. ACPI dispatches notifications through its workqueue, WMI
  invokes the registered Huawei callback, and the resulting input event
  is available through evdev. The verified userspace effect is delivery
  of the key event. Whether a particular desktop or firmware changes
  camera state was not verified. [ACPI dispatch](/home/sasha/linux-
  cve/drivers/acpi/osl.c:1140) · [WMI dispatch](/home/sasha/linux-
  cve/drivers/platform/wmi/core.c:1448) · [evdev
  interface](/home/sasha/linux-cve/Documentation/input/input.rst:254)
- **5.5 Record:** The local LG laptop driver uses the same `KE_KEY` and
  `KEY_CAMERA_ACCESS_TOGGLE` pairing for its own scancode. [LG
  keymap](/home/sasha/linux-cve/drivers/platform/x86/lg-laptop.c:142)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The checked-out table lacks `0x288`, and its unknown-
  key return is present.
- **6.2 Record:** The local driver file and the candidate’s parent have
  the **same Git blob**, `d6aaf14d66a5d`. `git apply --check --index`
  passed. I applied the patch to a temporary copy, verified that the
  result matched the upstream post-patch blob, and compiled `huawei-
  wmi.o` against this checkout.
- **6.3 Record:** Path-limited history searches found no equivalent
  camera-key fix. Direct inspection confirms the omission remains in the
  local driver.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide scope. This is the
  Huawei WMI laptop hotkey driver, enabled by `CONFIG_HUAWEI_WMI`.
  [Kconfig](/home/sasha/linux-cve/drivers/platform/x86/Kconfig:31)
- **7.2 Record:** The latest 20 local `drivers/platform/x86` commits
  show active maintenance, including WMI hotkey fixes. The Huawei file
  history separately shows the earlier Honor key additions and an Fn-
  lock update.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of the Huawei WMI
  driver on hardware that emits `0x288`. The X14 Plus FMI-76 is the
  documented example. The checkout’s saved `.config` disables this
  optional driver, so I compiled the object explicitly for verification.
- **8.2 Record:** The trigger is an ordinary physical Fn+F8 press on the
  tested laptop. A person at the keyboard needs no elevated privilege to
  press it. The failure follows directly from the lookup and has no
  timing dependency.
- **8.3 Record:** **MEDIUM functional severity.** Every matching press
  loses its camera privacy-key input event. The evidence establishes
  that loss. A camera-access bypass, crash, or data loss was not
  demonstrated.
- **8.4 Record:** The benefit is concrete for affected users, and
  regression risk is **very low**. One previously unrecognized scancode
  gains a standard meaning. Other scancodes retain their entries. The
  shared keymap and limited hardware coverage are the material caveats.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the confirmed local
  omission, author-reported hardware test, maintainer review, existing
  input code, exact source match, clean application, and successful
  object build. The evidence against is limited to the narrow affected
  population and single-model test coverage. Behavior on other models
  and end-to-end camera state remain unverified.
- **9.2 Record:** The six requested criteria give the following results
  under the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact scancode mapping, author’s
hardware test, maintainer review, local object build |
| Fixes a real user-visible bug | PASS | The driver drops the tested
laptop’s Fn+F8 input event |
| Important enough for stable | PASS | Loss of a dedicated privacy-
control key qualifies as a concrete hardware functionality issue |
| Small and contained | PASS | One added table entry in one driver |
| No new feature or API | PASS | Reuses an existing driver and defined
input event code |
| Applies to this tree | PASS | Identical pre-patch file, clean apply
check, matching post-patch file |

- **9.3 Record:** The applicable exception is a hardware-specific input
  workaround in an existing driver. It adds a scancode mapping; the
  device match table is untouched.
- **9.4 Record:** The hardware benefit and verified clean application
  justify backporting the commit as written to `v7.3.6`.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, Makefile
version, and commit message. The checkout-specific project directory had
no `memory/` subdirectory. The upstream subject, body, and trailers
match the supplied candidate. |
| 2 | `git show --numstat --patch` confirmed one insertion. Read the
keymap, handler, and UAPI definition to verify the before-and-after
behavior. |
| 3 | Ran line-limited `git blame`, inspected the original driver and
related commits, checked ancestry and release boundaries, and searched
path-limited file, author, and function history. These establish the
table’s origin, the existing input-code prerequisite, and the absence of
a prerequisite patch series. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revisions and the
maintainer replies. Direct web/raw and Atom requests encountered access
errors, but the mboxes and public-inbox queries succeeded. Follow-up
queries identified the Goodix companion and confirmed that the broad
stable-search hits were unrelated. |
| 5 | Semcode was unavailable. Used `git grep` and direct source
inspection to trace probe, notification, workqueue dispatch, exact-match
lookup, reporting, and the sibling LG mapping. |
| 6 | Compared Git blobs, searched local history, ran `git apply --check
--index`, and built the patched object from a temporary copy. The
resulting source blob matched upstream `96ee9a97c9b8f`. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile rule, and the
latest 20 subsystem commits to establish ownership, scope, and activity.
|
| 8 | Checked `.config`, the hardware test statement, and the unknown-
key return. I did not run the driver on physical hardware. Other models,
installed-base size, and actual camera state after a press remain
unverified. |
| 9 | Compared the findings with this checkout’s
`Documentation/process/stable-kernel-rules.rst`, including its allowance
for real hardware quirks and user-visible faults. |

**YES**

 drivers/platform/x86/huawei-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index d6aaf14d66a5d..96ee9a97c9b8f 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -79,6 +79,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x285, { KEY_VOLUMEDOWN } },
 	{ KE_KEY,    0x286, { KEY_VOLUMEUP } },
 	{ KE_KEY,    0x287, { KEY_MICMUTE } },
+	{ KE_KEY,    0x288, { KEY_CAMERA_ACCESS_TOGGLE } },
 	{ KE_KEY,    0x289, { KEY_WLAN } },
 	// Huawei |M| key
 	{ KE_KEY,    0x28a, { KEY_CONFIG } },
-- 
2.53.0

