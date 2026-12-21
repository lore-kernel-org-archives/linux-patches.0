Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874348;
	b=0XrivckG2gm77fGeoztx6COvUeEPNpiTUkW2ZUvIc9OAaLAwFZRLMzPneRTRZrNUcgYa
	 FkmCsM4vRY4w16bz1bkUhZkhC5fmZTugmniQH4bIjG2DzDA1i42JWnwOTDgUWn6FYkfqg
	 V1VfpzsVnJsjcJUPaWZWUl5DTznC6uh/5oowPDxH1o3EsNuG+emo64bKRg7BRBgI79EJW
	 pYuzf+EmovyTu1CzLQtGehA6hGRPBidOb1B4IVZK8SUNsCvYnrSjhqrOuM+/HLat+1a7E
	 xO77m+euPvjSGRZRpjJVUkPLqY8XUMxzdfFQ5P/Hn4nSGk6yNQAC/aWkkK5xZxQPhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ab2raa+7IiPutBbxfFEcITaKs67HsV/UN145PJr6fY8=;
	b=cQXPJLiXTulCRTI/AOJXA7zYIjcaptoZ3cLPLQBjtqQ6eXiu2aPDCqP66gt8Kd1mULoa
	 84y9W6XP36dZXAlWUcULvhKYqO9i1J2Uns8TloimUUIffKyyf+BnRFYtUKoliZCBYk8kt
	 Vhlp7wilxqWuCcmXUaDkGnoR2jwCeahJiLZNT0DmMBIPFH20NwJls/r6GsTxZOLfbq1IH
	 6/9VNVfhTOR17X+/XL/jK+69xhRhaM/BZryQ4MlIFtMMqPvk7tGqRumTijyOTAwcjtLRI
	 nER+q6jR++YaRxteijHDovny52M0H5W5C3/FTAk8rFnWnmcN6VOWAWXE39Z8bortVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VEv0/O7V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88447609CB2B;
	Mon, 21 Dec 2026 17:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEv0/O7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563711F000DC;
	Mon, 21 Dec 2026 17:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874348;
	bh=Ab2raa+7IiPutBbxfFEcITaKs67HsV/UN145PJr6fY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEv0/O7VJQLEy9iJZIZBNqLb0UXyaDDU0mGrC3uPFtT/46sBv8+T/V1ag9KMoSVLv
	 XE5AFHseiZ4Z8L0dYsXzSr71MiWNHYFy2f6fOysGcKz2AUGWqaZPE/bSniJvP6s7II
	 qNjiuG3QPcSx8L7AZjtmL1ojv23JymA3SBRZTfZhKETn/aKL46ceZlh0eXEO6stfEE
	 KpAg69WQ6N2by9jxoEskOd4Uo3PSBr0Q62UtKhowGXRGU2ageVcbkPCgXYJ7JgaP8p
	 csGoefWzHZTguLbNLKqNOkMPUJa6VsWVisgw+aRSVqQc2NnRxmREElRhd4+FEUUJbd
	 dRMzOMQLvujsQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yousef Alhouseen <alhouseenyousef@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: hiddev: set report-init policy before device registration
Date: Mon, 21 Dec 2026 11:58:47 -0500
Message-ID: <20261221171316.1184659-612-sashal@kernel.org>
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

From: Yousef Alhouseen <alhouseenyousef@gmail.com>

[ Upstream commit 45c8ab60f8b8cbea46e8717ec548b41c0096c951 ]

usb_register_dev() publishes the hiddev character device before
hiddev_connect() initializes the report policy. A process that opens the
new node immediately can issue a usage ioctl while initialized is still
false and trigger usbhid_init_reports(), bypassing
HID_QUIRK_NO_INIT_REPORTS.

Set initialized before registering the character device so every opener
observes the quirk-selected policy.

Signed-off-by: Yousef Alhouseen <alhouseenyousef@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `45c8ab60f8b8` to the checked-out Linux v7.3.6 tree.** USB
registration releases the lock that admits openers before
`hiddev_connect()` stores the report policy. A usage ioctl can therefore
see the zero-initialized flag and start USB report reads that the device
quirk suppresses. Moving the existing assignment before registration
closes that window. The patch applies cleanly, the patched driver object
builds, and six focused checks passed.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `HID: hiddev`, the verb is *set*, and
  the intent is to establish the report-initialization policy before
  publishing the character device.
- **1.2 Record:** The complete trailers are `Signed-off-by: Yousef
  Alhouseen <alhouseenyousef@gmail.com>` and `Signed-off-by: Jiri Kosina
  <jkosina@suse.com>`. The commit has no reporter, test, review,
  acknowledgment, `Fixes`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author describes an early opener issuing a usage
  ioctl while `initialized` is still false. The resulting symptom is an
  unintended call to `usbhid_init_reports()` on hardware marked
  `HID_QUIRK_NO_INIT_REPORTS`. The message gives no affected version,
  hardware test, crash trace, or observed incident.
- **1.4 Record:** This is an explicit ordering fix. The subject
  describes the move, and the body identifies the reader that can
  observe the wrong value.

### Phase 2 — Diff and locking

- **2.1 Record:** The entire change is **+2/−6** in one function,
  `hiddev_connect()`, in `drivers/hid/usbhid/hiddev.c`. It moves one
  executable assignment and shortens its comment.
- **2.2 Record:** On successful connection, the old code registers the
  device and then assigns `hiddev->initialized`. The patch assigns the
  same expression immediately before `usb_register_dev()`. On
  registration failure, the driver still clears `hid->hiddev`, frees the
  allocation, and returns the registration error. [Local connection
  code](/home/sasha/linux-cve/drivers/hid/usbhid/hiddev.c:895)
- **2.3 Record:** This is a publication race. `usb_register_dev()`
  installs the file operations and interface minor, creates the class
  device, then releases `minor_rwsem` before returning. `usb_open()`
  acquires the read side of that semaphore. It can therefore proceed
  before the caller’s later policy assignment. The ioctl takes
  `existancelock`, but the old assignment takes no such lock. [USB
  registration](/home/sasha/linux-cve/drivers/usb/core/file.c:132) ·
  [USB open](/home/sasha/linux-cve/drivers/usb/core/file.c:33) · [ioctl
  locking](/home/sasha/linux-cve/drivers/hid/usbhid/hiddev.c:612)
- **2.4 Record:** The move puts the policy store before the existing
  publication barrier. A set quirk produces `true` and suppresses
  automatic initialization. A clear quirk leaves the first usage ioctl
  responsible for initialization. The explicit `HIDIOCINITREPORT`
  operation remains available. Regression risk is very low. [Explicit
  initialization](/home/sasha/linux-cve/drivers/hid/usbhid/hiddev.c:690)
  · [Automatic initialization](/home/sasha/linux-
  cve/drivers/hid/usbhid/hiddev.c:789)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `9143059fafd4` (“HID: remove initial
  reading of reports at connect”) as introducing **both** the late
  assignment and the ioctl-side test. It first appeared in mainline
  v4.12. Ancestry checks place it outside v4.11, inside v4.12-rc1, and
  in the checked-out tree.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspecting the
  blame-identified commit independently confirmed the original design:
  defer report reads until userspace needs them and preserve the
  exemption for devices known to mishandle them.
- **3.3 Record:** The latest local change to this file, `f214e9fe86a0`,
  addresses object lifetime during disconnect. Earlier changes include
  open-path and error-handling fixes. The local file history since
  `9143059fafd4` and the current source show that the late policy
  assignment survived those changes.
- **3.4 Record:** Yousef Alhouseen also authored the hiddev disconnect-
  lifetime fix and `207853d46f7e`, a HID failed-probe cleanup fix. The
  local `MAINTAINERS` names Jiri Kosina and Benjamin Tissoires as USB
  HID maintainers. Kosina signed this candidate. [USB HID
  maintainers](/home/sasha/linux-cve/MAINTAINERS:28221)
- **3.5 Record:** The candidate needs no additional commit here. The
  field, quirk, registration API, and surrounding code all exist in the
  required form. The adjacent disconnect fix addresses a separate
  lifetime issue.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, posted June 30, 2026. The matched thread contains the
  patch and Kosina’s September 11 reply confirming mainline acceptance.
  Neither message raises an objection, requests a revision, or nominates
  it for stable. [Original thread](https://lore.kernel.org/all/202606302
  11845.50511-1-alhouseenyousef@gmail.com/) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/11/1865)
- **4.2 Record:** `b4 dig -w` identified both HID maintainers, the
  author, and the `linux-usb`, `linux-input`, and `linux-kernel` lists.
  Kosina replied. The thread contains no independent test report or
  formal `Reviewed-by`. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/06/30/2628)
- **4.3 Record:** The candidate has no linked bug report or named
  reporter. The thread gives no affected-user count or measured failure
  rate.
- **4.4 Record:** `b4 dig -a` identified a standalone v1. The
  disconnect-lifetime patch from the same author has a separate
  submission and a different failure mechanism.
- **4.5 Record:** Stable archive searches for the subject, policy terms,
  and commit identifier returned no matching discussion. A control query
  for the separate disconnect fix returned messages. No stable
  nomination or objection was verified.

### Phase 5 — Code semantics

- **5.1 Record:** `hiddev_connect()` is the only modified function.
- **5.2 Record:** `usbhid_probe()` installs it as the `hiddev_connect`
  callback under `CONFIG_USB_HIDDEV`. The direct callback invocation is
  in `hid_connect()`. One verified path is `hid_generic_probe()` →
  `hid_hw_start()` → `hid_connect()` → `hiddev_connect()`, during device
  setup. [Callback setup](/home/sasha/linux-cve/drivers/hid/usbhid/hid-
  core.c:1395) · [Callback invocation](/home/sasha/linux-
  cve/drivers/hid/hid-core.c:2326)
- **5.3 Record:** `hiddev_connect()` checks device eligibility, zero-
  allocates the state, initializes its locks and references, and calls
  `usb_register_dev()`. On the reader side, `usbhid_init_reports()`
  submits reads for input and feature reports and waits for I/O. Its
  timeout path cancels pending transfers and can log `timeout
  initializing reports`. [Report initialization](/home/sasha/linux-
  cve/drivers/hid/usbhid/hid-core.c:778)
- **5.4 Record:** The userspace path is `usb_open()` → `hiddev_open()` →
  `__hiddev_open()`, followed by `hiddev_ioctl()` on the resulting file.
  Interface lookup uses the USB interface’s registered minor. Six usage-
  related ioctl cases share the `!initialized` test. This establishes
  reachability for a process with access to the node. [hiddev
  open](/home/sasha/linux-cve/drivers/hid/usbhid/hiddev.c:289) ·
  [Interface lookup](/home/sasha/linux-cve/drivers/usb/core/usb.c:401) ·
  [Usage dispatch](/home/sasha/linux-
  cve/drivers/hid/usbhid/hiddev.c:789)
- **5.5 Record:** A search for the flag found one quirk-derived
  assignment in hiddev. The other assignments mark report initialization
  complete. Nearby HID input and multitouch code also consult the quirk
  before fetching reports. [HID input](/home/sasha/linux-
  cve/drivers/hid/hid-input.c:1993) · [HID
  multitouch](/home/sasha/linux-cve/drivers/hid/hid-multitouch.c:531)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The local driver registers the device at line 906 and
  stores the quirk-selected policy at line 918. The local configuration
  enables `CONFIG_USB_HIDDEV`. [Local driver](/home/sasha/linux-
  cve/drivers/hid/usbhid/hiddev.c:906)
- **6.2 Record:** The local file matches the candidate preimage,
  `21396481995b`. `git apply --check --index` passed. Applying the diff
  to a temporary copy produced the exact expected postimage,
  `8430655c00fe`, and the patched `hiddev.o` compiled against the
  configured v7.3.6 tree. No backport adjustment is needed.
- **6.3 Record:** The candidate is outside `HEAD` ancestry. More
  importantly, direct inspection confirms that the late store remains
  and the ioctl can still consult the flag before that store. The local
  lifetime fix does not serialize these operations.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in the requested classification. The
  affected interface is the USB HID hiddev character driver. Eligibility
  depends on USB HID configuration and the device’s application
  collections or a forced hiddev connection.
  [Configuration](/home/sasha/linux-cve/drivers/hid/usbhid/Kconfig:34) ·
  [Eligibility check](/home/sasha/linux-
  cve/drivers/hid/usbhid/hiddev.c:883)
- **7.2 Record:** The subsystem is actively maintained. Its 20 most
  recent local changes include November 2026 fixes for USB HID polling
  and hiddev disconnect lifetime. Blame dates this particular ordering
  to 2017.

### Phase 8 — Impact and risk

- **8.1 Record:** The quirk-bypass impact is limited to users of a
  registered hiddev interface carrying `HID_QUIRK_NO_INIT_REPORTS`. The
  local quirk table includes the AKAI MPKmini2 and Corsair K70 RGB,
  among others. [Local hardware quirks](/home/sasha/linux-
  cve/drivers/hid/hid-quirks.c:35)
- **8.2 Record:** The trigger requires a successful open and a usage
  ioctl during the registration window. Frequency is unmeasured. The
  hiddev path has no capability check of its own. An unprivileged
  process needs access granted to the node. Devtmpfs defaults to root
  ownership and mode `0600` here. [Device-node
  defaults](/home/sasha/linux-cve/drivers/base/devtmpfs.c:179)
- **8.3 Record:** **MEDIUM severity.** The verified failure is
  unintended report I/O that can delay the caller on unresponsive
  hardware. The AKAI quirk commit `a382c30c662a` documents a ten-second
  report-initialization timeout on the MPKmini2. That measurement
  establishes why the quirk matters. The duration and incidence of this
  particular race on physical hardware remain unverified.
- **8.4 Record:** The benefit is concrete for affected devices, and the
  regression risk is very low. The change restores an existing hardware
  policy using the existing registration synchronization, with one moved
  assignment and no extra work in the ioctl path.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes the verified
  publication window, a documented hardware consequence of unwanted
  report reads, an exact preimage match, a successful object build, and
  focused policy checks. The limiting evidence is the narrow timing
  window and the absence of a physical-device reproduction or field
  incidence figure.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Verified lock ordering, compiled
the patched object, and ran six checks of the patched function with
registration stubbed. |
| Fixes a real user-facing bug | PASS | An ordinary usage ioctl can
initiate report I/O that the hardware policy suppresses. |
| Important issue | PASS | Restores a hardware workaround for documented
report timeouts. Severity is medium. |
| Small and contained | PASS | One file, one function, +2/−6. |
| Preserves the existing API and feature set | PASS | Uses the existing
flag, quirk, and registration call. |
| Applies to this tree | PASS | Exact preimage, clean application,
matching postimage, successful build. |

- **9.3 Record:** The relevant exception is a **hardware workaround**.
  The patch corrects enforcement of a quirk already used by this tree.
- **9.4 Record:** For v7.3.6, the verified device-facing benefit and low
  regression risk justify the backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by exact subject in path-limited history.
`git show` confirmed the author, body, and two trailers against the
supplied message. |
| 2 | Inspected the actual diff, `--numstat`, Boolean field declaration,
registration and open semaphore scopes, ioctl locking, and both report-
initialization paths. Confirmed one executable assignment moved. |
| 3 | Blamed the writer and reader, inspected `9143059fafd4`, checked
release and `HEAD` ancestry, and searched path-limited file, function,
and author history. Compared the neighboring lifetime fix and checked
maintainer ownership. |
| 4 | Ran `b4 dig` by commit, with `-a`, `-w`, and `-m`, and read both
messages in the resulting mailbox. Direct archive HTML access failed,
including an HTTP 403 on retry. The mailbox and archived correspondence
supplied the thread. Read-only archive searches returned no stable-
specific match, and the control search succeeded. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace callback installation, probe, interface lookup, open,
ioctl dispatch, report submission, wait handling, and sibling quirk
checks. |
| 6 | Checked repository root, `HEAD`, release, configuration, file
status, blob hashes, ancestry, and clean applicability. Built the
patched object in a temporary directory. Disassembly confirmed the
Boolean store precedes the call to `usb_register_dev()`. |
| 7 | Read HID and USB HID maintainer entries, hiddev Kconfig,
connection eligibility, and the last 20 path-limited USB HID commits. |
| 8 | Checked device-node permissions, quirk entries, USB report
handling, timeout code, and historical hardware reports. The AKAI commit
ties the named device to the documented timeout. |
| 9 | Compared the findings with the local stable rules. A temporary
harness using the patched `hiddev_connect()` body passed six cases
covering quirk set, clear, unrelated and combined bits, and registration
failure. It observed the flag at registration. Physical-device behavior
under this race and field frequency remain **unverified**. |

**YES**

 drivers/hid/usbhid/hiddev.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/usbhid/hiddev.c b/drivers/hid/usbhid/hiddev.c
index 21396481995b2..8430655c00fe6 100644
--- a/drivers/hid/usbhid/hiddev.c
+++ b/drivers/hid/usbhid/hiddev.c
@@ -903,6 +903,8 @@ int hiddev_connect(struct hid_device *hid, unsigned int force)
 	hid->hiddev = hiddev;
 	hiddev->hid = hid;
 	hiddev->exist = 1;
+	/* Honor NO_INIT_REPORTS before the character device becomes visible. */
+	hiddev->initialized = hid->quirks & HID_QUIRK_NO_INIT_REPORTS;
 	retval = usb_register_dev(usbhid->intf, &hiddev_class);
 	if (retval) {
 		hid_err(hid, "Not able to get a minor for this device\n");
@@ -911,12 +913,6 @@ int hiddev_connect(struct hid_device *hid, unsigned int force)
 		return retval;
 	}
 
-	/*
-	 * If HID_QUIRK_NO_INIT_REPORTS is set, make sure we don't initialize
-	 * the reports.
-	 */
-	hiddev->initialized = hid->quirks & HID_QUIRK_NO_INIT_REPORTS;
-
 	hiddev->minor = usbhid->intf->minor;
 
 	return 0;
-- 
2.53.0

