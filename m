Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875129;
	b=M0PD4TxtZ/SnygrV5q3Y1BbmtLwnC0p4muljWOK7rk+NjzfyBxf8/WyElJZMPcTGQ1Qt
	 Egwo81NXiTK7u5Eu33cFbQhBVX4nwnk7auzko/niu8ct7Q8BzsMNfSGS4jIPPaYa0uu1z
	 GpaMgf1TrzOgKiO687kuPakZBZBB8MIdH8mbJNEdsCiA3sIGPRSWCmbc6jSlg6sCYTPXn
	 0h5ZOK36PGLykXc9AJG0YhUQWqGsK7hewWtqqr2D7XGI6z+rCWRpQfz94RGjjXc+4qoa0
	 yYqFPAjYv++IgWPTWfLmCzM7r0HCkfEy6dtyOvKqLx+B0TfmaM4fgERbK2mQulxcfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=7nYtNMFdMJGE84RloveJRAQSx43IuElWDTi+rOHv/5g=;
	b=bD0t5LZfwugOB31i6fd8cJYahQXmUs0BINRaTQVo842dtZPDu+q8o5+3agwNVWOKLkNX
	 LD/8yHA43EzA08HW4mBlfJ65dc2sdigKEyek6FLUC+69Ir1d8uo+iMjgJd7+keBpRLLKp
	 MeabagM1at5JhZLQr4vzCMG8dwne6VGRBbpHlBfh0MHZ5O10AaVMtyoXLL56pF2qrdhJY
	 C4K/4DL3Kc/CtC6s2ELMy1lzEMGj6RQyRuRxCPItcw5it6sip9XqRVTryraGHKF57Tw9v
	 +n1vg2sO9zU95poznlSCpn3lGd3MMXSRgOc3g43TGEKAdRoY1rKscp/k4l+ZeaWMZ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb8e4bXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAA160CD9C8;
	Mon, 21 Dec 2026 17:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb8e4bXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB37E1F000DA;
	Mon, 21 Dec 2026 17:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875128;
	bh=7nYtNMFdMJGE84RloveJRAQSx43IuElWDTi+rOHv/5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vb8e4bXlm7xKAXo+rWsiZV5nDBW/bLBB91mgIVaXaoshZ+988YTSWlQ7R/GKw6v0Z
	 7lMFvXI96dvJPwtMfNU713CSjxmMBzI5VTv201hkX39e3d7EAyNrN6cyvgV+o0OvzS
	 3AeimTJ10ebszPRCewolhcOrWLK6Zm88FEPBC4ToKnzth3iOt7qoeC5LutR4BlHmik
	 ZGL1+aPT1jYiasERkgL1vZ0AuajXBG4Aiq/UhfNdaWt7DEEWX39bK8YrxsI/qj2E1S
	 3UU/4Po9I3SsqL1Xf09VdxLUIvxaqyWjbSMnovO6vTN65gjurIJRDO5Vt0q91D5xWZ
	 QhqaSBbj1pwUA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86: serdev_helpers: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 12:06:13 -0500
Message-ID: <20261221171316.1184659-1058-sashal@kernel.org>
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

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

[ Upstream commit 790b502a4b019a71f1c3e1d7904c7426ac2f2e11 ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/2720286.Lt9SDvczpP@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `790b502a4b019` to the checked-out Linux v7.3.6 tree.** The
current code finds the serial controller’s physical parent under
`physical_node_lock`, releases the lock, and only then takes a device
reference. Teardown can drop the last reference in that gap. The
replacement helper already exists in v7.3.6 and takes the reference
while holding the same lock. The patch applies cleanly, and all three
affected callers compiled with it.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `platform/x86: serdev_helpers`. **Verb** “Switch.”
The stated intent is to obtain a referenced physical device during ACPI
lookup. |
| 1.2 | **Signed-off-by** Rafael J. Wysocki
`<rafael.j.wysocki@intel.com>`. **Reviewed-by** Ilpo Järvinen
`<ilpo.jarvinen@linux.intel.com>` and Hans de Goede
`<johannes.goede@oss.qualcomm.com>`. **Link** [original submission](http
s://patch.msgid.link/2720286.Lt9SDvczpP@rafael.j.wysocki). These are all
the trailers. There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-
by`, or stable `Cc` trailer. |
| 1.3 | The author describes a potential use-after-free if the physical
device is removed after the old getter unlocks. The message gives no
affected version, observed crash, stack trace, or reproducer. |
| 1.4 | The subject reads like API migration, but the body explicitly
identifies a lifetime bug. The diff changes when the device reference is
acquired. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, one function.
`drivers/platform/x86/serdev_helpers.h` has **1 insertion and 2
deletions** in `get_serdev_controller()`. |
| 2.2 | Previously, the helper called
`get_device(acpi_get_first_physical_node(adev))`. The patch removes that
expression and its weak-reference comment, replacing them with
`acpi_bus_get_primary_device(adev)`. This affects normal controller
discovery. The missing-parent path still returns `-ENODEV`. |
| 2.3 | **Reference-acquisition race.** The old getter returns a
borrowed pointer after unlocking. `acpi_unbind_one()` can unlink the
device under that mutex and drop the binding’s reference. Holding a
reference to `adev` protects the ACPI companion, while the physical
device has its own lifetime. [ACPI getters](/home/sasha/linux-
cve/drivers/acpi/bus.c:778) · [Unbind path](/home/sasha/linux-
cve/drivers/acpi/glue.c:324) |
| 2.4 | Both getters select the same first physical node. The
replacement takes exactly one reference before unlocking. The existing
child walk drops the parent reference after looking up the first child,
including when that lookup fails. The change introduces no new lock
order or cleanup obligation. [Controller walk](/home/sasha/linux-
cve/drivers/platform/x86/serdev_helpers.h:33) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the current line to `a6593c5c50455`, which
split the helper. Reading the original diff traces the weak lookup
followed by `get_device()` back to `dc5afd720f84d`. Release ancestry
places its first appearance in **v6.8**. |
| 3.2 | There is no `Fixes` trailer to follow. An independent ancestry
check confirmed that both the introducing commit and the later helper
split are in local `HEAD`. |
| 3.3 | The header’s local history consists of its introduction,
`478b00a623d6c` adjusting the NULL-UID diagnostic, and `a6593c5c50455`
extracting the child walk. Both later changes retained the vulnerable
lookup. |
| 3.4 | Rafael J. Wysocki is the listed ACPI maintainer and authored
`72530e1f72b05`, which introduced the reference-taking getter. His
related commits include `574799253d159`, converting the separate Yoga
Book driver. Both reviewers are listed x86 platform-driver maintainers.
[ACPI maintainership](/home/sasha/linux-cve/MAINTAINERS:278) ·
[Platform/x86 maintainership](/home/sasha/linux-cve/MAINTAINERS:29629) |
| 3.5 | The functional prerequisite is `72530e1f72b05`. It is an
ancestor of local `HEAD`. The local tree declares, implements, and GPL-
exports `acpi_bus_get_primary_device()`.
[Declaration](/home/sasha/linux-cve/include/acpi/acpi_bus.h:651) ·
[Implementation and export](/home/sasha/linux-
cve/drivers/acpi/bus.c:801) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v1 06/17**, submitted
September 21, 2026. `b4 dig -a` found v1 only. The two direct replies
approved the patch. Neither requested a change or nominated it for
stable. [Submission](https://lkml.iu.edu/2609.2/14866.html) · [Ilpo’s
review](https://lkml.iu.edu/2609.2/17235.html) · [Hans’s
review](https://lkml.iu.edu/2609.2/17911.html) |
| 4.2 | `b4 dig -w` and the saved message headers confirm that both
reviewers, `linux-acpi`, `platform-driver-x86`, and `linux-kernel` were
included. |
| 4.3 | The commit link points to the patch. A lore search for
`serdev_helpers` with use-after-free or KASAN terms returned the
submission and its two reviews. It yielded no independent incident
report or affected-user count. |
| 4.4 | The cover letter calls out patch 01/17, `e7280ab196ba4`, which
exposes the ACPI bus header when `CONFIG_ACPI` is disabled. All three
consumers here require `CONFIG_ACPI`, and the local ACPI-enabled header
already exposes the declaration. All three compiled with **06/17
alone**. The series’ final removal of the old API is also unnecessary
for this backport. [Series cover letter](https://lore.kernel.org/all/799
5179.EvYhyI6sBW@rafael.j.wysocki/) |
| 4.5 | Stable-list searches for the subject and the underlying lookup
found no matching discussion. A control search for the local release
returned messages from the same archive. No stable-specific objection or
nomination was verified. |

### Phase 5 — Callers and reachability

| Step | Record: |
|---|---|
| 5.1 | `get_serdev_controller()` is the sole modified function. |
| 5.2 | There are three direct callers. `dell_uart_bl_pdev_probe()`
handles Dell UART backlight probe. `yt2_1380_fc_pdev_probe()` handles
Lenovo Yoga Tablet 2 fast-charger probe. `x86_instantiate_serdev()`
handles the ACPI branch of x86 Android tablet serial-device setup.
[Dell](/home/sasha/linux-cve/drivers/platform/x86/dell/dell-uart-
backlight.c:348) · [Lenovo](/home/sasha/linux-
cve/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c:249) ·
[Android tablets](/home/sasha/linux-
cve/drivers/platform/x86/x86-android-tablets/core.c:295) |
| 5.3 | The helper looks up the ACPI companion, obtains the physical
parent, drops the companion reference, then walks the UART controller,
port, and serdev controller. `device_find_child_by_name()` returns a
referenced child on success. Each step drops the previous device. [Child
lookup](/home/sasha/linux-cve/include/linux/device.h:1185) · [Reference
acquisition](/home/sasha/linux-cve/drivers/base/core.c:4195) |
| 5.4 | The verified entry points are platform probe and module
initialization. On the removal side, ACPI platform-device removal
unregisters the device and drops its lookup reference. Device deletion
reaches `acpi_device_notify_remove()` and `acpi_unbind_one()`. An
unprivileged trigger on affected hardware remains unverified. [Platform
removal](/home/sasha/linux-cve/drivers/acpi/acpi_platform.c:45) · [ACPI
removal callback](/home/sasha/linux-cve/drivers/acpi/glue.c:389) |
| 5.5 | The local Yoga Book driver contains the same nested lookup at
two sites. ACPI video-bus creation already uses the reference-taking
getter with a matching `put_device`. These are independent callers.
[Yoga Book](/home/sasha/linux-
cve/drivers/platform/x86/lenovo/yogabook.c:356) · [ACPI video
bus](/home/sasha/linux-cve/drivers/acpi/scan.c:2213) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`** at `1a0388846138`. The
vulnerable expression is present at [serdev_helpers.h line
78](/home/sasha/linux-cve/drivers/platform/x86/serdev_helpers.h:78). |
| 6.2 | **Clean apply.** The local header and the candidate’s parent
have the identical Git blob `57eac75805e22`. `git apply --check --index`
succeeded. No source adjustment is needed. |
| 6.3 | Local header history and direct inspection show no equivalent
fix at this call site. The earlier ACPI-core commit supplies the safe
getter, but this caller still invokes the weak one. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in reach. The changed header serves specific x86
platform drivers for ACPI-described UART hardware. |
| 7.2 | Platform/x86 is active. Its latest 20 local commits include
probe, teardown, and bounds fixes. This particular header has only the
three local changes identified in step 3.3. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is platform- and configuration-specific:
`CONFIG_DELL_UART_BACKLIGHT`, `CONFIG_YT2_1380`, or
`CONFIG_X86_ANDROID_TABLETS` on matching hardware. The tablet driver’s
PCI-parent branch bypasses this helper. |
| 8.2 | Controller discovery must overlap physical-parent removal, and
the remaining references must be dropped before the old caller acquires
its own. The code establishes those lifetime conditions. Field frequency
is unknown. |
| 8.3 | **HIGH** severity if triggered. `get_device()` accesses the
device’s embedded kobject, so a stale pointer can cause a kernel use-
after-free. An actual crash, privilege escalation, or sanitizer finding
for these callers remains unverified. [Device reference
implementation](/home/sasha/linux-cve/drivers/base/core.c:3872) |
| 8.4 | **Favorable benefit-to-risk ratio.** The benefit is preventing a
memory-safety failure on the affected platforms. Regression risk is low
because device selection, reference count on success, and error behavior
are preserved. The lock now covers the operation that makes the pointer
safe to return. |

### Phase 9 — Synthesis and stable rules

**9.1 — Record:** The local lifetime gap, existing prerequisite, clean
application, two maintainer reviews, and successful targeted tests favor
backporting. The limiting evidence is narrow hardware exposure and the
absence of a verified field incident or hardware concurrency test.

**9.2 — Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Compiled all three callers
and ACPI `bus.o`. Disassembly confirms lock → `get_device()` → unlock.
Six mocked success and error cases passed. |
| Fixes a real bug affecting users | **PASS** | Three shipping driver
paths acquire a reference after the old getter has released lifetime
protection. The corresponding removal and release paths exist locally. |
| Important issue | **PASS** | Potential kernel use-after-free during
device discovery. |
| Small and contained | **PASS** | One function in one header, `+1/−2`.
|
| No new feature or API | **PASS** | Uses an existing exported function.
|
| Applies to the local tree | **PASS** | Identical preimage, successful
apply check, and successful compilation with the candidate alone. |

**9.3 — Record:** No exception category is needed. This is a reference-
lifetime fix.

**9.4 — Record:** Backport the candidate as written to v7.3.6.

### Verification

- **Phase 1.** Read the upstream commit with `git show -s` and checked
  its subject, body, author, and complete trailer list against the
  supplied candidate.
- **Phase 2.** Checked `git show --numstat --patch` and `git diff
  --check`. Read both getters, ACPI bind/unbind, and the child walk to
  verify lock scope, device identity, and reference ownership.
- **Phase 3.** Used line-limited blame, path-limited history and author
  searches, original diffs, `MAINTAINERS`, and `git merge-base --is-
  ancestor`. These distinguished the original v6.8 pattern from the
  later helper split and confirmed the prerequisite in `HEAD`.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the
  38-message series mailbox, including the cover letter, preparatory
  patch, and both direct reviews. Direct lore web requests and some `b4`
  lookups returned access or server errors. The saved mailbox, indexed
  review copies, and lore’s mailbox-search endpoint supplied the cited
  evidence. Only v1 was found.
- **Phase 5.** Used `git grep` and `rg` because semcode was unavailable.
  Read all three callers, their entry points, device-core reference
  handling, ACPI removal, and comparable callers. An initial search used
  an obsolete LPSS pathname. The local implementation was located in
  [drivers/acpi/x86/lpss.c](/home/sasha/linux-
  cve/drivers/acpi/x86/lpss.c:367).
- **Phase 6.** Checked the release tag, Makefile version, local header
  history, preimage blob, and indexed apply check. Applied the patch in
  a temporary source view and confirmed the result matched the upstream
  postimage.
- **Phase 7.** Read the driver Kconfig dependencies and reviewed the
  latest 20 commits limited to `drivers/platform/x86`.
- **Phase 8.** Traced discovery, removal, and final reference release.
  No hardware reproduction, unprivileged trigger, field frequency, or
  affected-user count was verified.
- **Phase 9.** Checked the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10). Built the three
  affected caller objects and ACPI `bus.o` with all three drivers
  enabled in an isolated configuration. `nm` confirmed each caller
  references the replacement symbol. A host-side test using the patched
  header and mocked device services verified balanced references for a
  missing companion, a missing parent, each of three missing children,
  and a successful lookup. These were compile and ownership tests;
  hardware behavior was not runtime-tested.

**YES**

 drivers/platform/x86/serdev_helpers.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/platform/x86/serdev_helpers.h b/drivers/platform/x86/serdev_helpers.h
index 57eac75805e22..20267e1941f16 100644
--- a/drivers/platform/x86/serdev_helpers.h
+++ b/drivers/platform/x86/serdev_helpers.h
@@ -74,8 +74,7 @@ get_serdev_controller(const char *serial_ctrl_hid,
 		return ERR_PTR(-ENODEV);
 	}
 
-	/* get_first_physical_node() returns a weak ref */
-	parent = get_device(acpi_get_first_physical_node(adev));
+	parent = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 	if (!parent) {
 		pr_err("error could not get %s/%s serial-ctrl physical node\n",
-- 
2.53.0

