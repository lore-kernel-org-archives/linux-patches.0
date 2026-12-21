Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874279;
	b=ROGkrsGpJpvoYz6H9Ht/qTF+zb8Ortdq1O9ULQDknWwnyBd4UvNZdJEh8pfBfrZhEpft
	 zIfZBIpIx7aCL33hum0lYoeIuTUSdSQwYghcRCvvl4suloMoIqcSRzDQKB80IxCHIAPNC
	 F8Hsq1A/cj0Mj2lMCRhTmeCG9MK4vdlDWJzyVWW/nv4tZjDNCGmMTZeJ51fEYO2RIAX1g
	 wUyXqqTQJHPgSvsPQUldVCyb5CdWIUnPM1QjWBApFR5v7qdcstRVGJpmYuI9ojdIhTXn2
	 KQw/7G4LX8KYwWtJyYDzQUp4d/dX04+lu58rpmVgfXzbzoKr6m10/CfJgSuCfeLHyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=PuE9C4dtW1z3sWa0bsx8fVqJWQuRxtnzngfB9sIDe9c=;
	b=ZCgcJOKhzZkEf1qcFs2E2SL9fWy1CL+CKXFY/CDwnAQTsMgtjtBL15xaXqpVhBlluK7k
	 ogiEeLoqq6h8TqXJkbkvW7/iW2RttyOtFMbJ4F+hsTRO95wVcF/GyBuNNXnZMUqB5b0Gg
	 o4Qn2f2ok1u4ASL9OScQmqYnId+DO9ay37N8xsV77Gan+twK9c7vmm37VnDHHzwwRm3Dc
	 dRfpfKka5dL1pXiUJYJn7EGL3FpKHvG1t//RtcHrPor13svL18QD9hptsSEcYwZpgab/h
	 1YTfS5Z6dlwkLptOKa3tQ9OZEIt61M5U6bqoLMLAoTRWR+d9rhuUt0p9NAYrQX61cvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dupbPi6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87444606A65E;
	Mon, 21 Dec 2026 17:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dupbPi6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0081F000DD;
	Mon, 21 Dec 2026 17:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874279;
	bh=PuE9C4dtW1z3sWa0bsx8fVqJWQuRxtnzngfB9sIDe9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dupbPi6id9EN/zdPB5N9KVkEGb40ipXUO3SqSymXYWfKhFSUakJn9X6VjoIlptqan
	 Bx3f0uy7+GkOmqHGOBIfMF7QvseJ7yrl92n5E5zdd64H89R98FClJjZ3GZkVLCbwVF
	 WqcZJJeNzK+DqNpldHlQkEFQeMdb6reWVeApKumUgOBytixP/9YFc0BdCY0UddYN7N
	 Xb2vAzV8wu0HW2/C1lgeIkIEk74H2AmaIeY7OR1Plvc1wPfkq2ISAo9r0HoiAZH4Sv
	 2/KxKQy5xUs5lA70EadJDOGtt7imoIh4cnhUppmcRE5935SCY+M0cjX1uGOf5SC8jy
	 5xPcSyIh3LRbg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] platform/x86: yogabook: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:58:12 -0500
Message-ID: <20261221171316.1184659-577-sashal@kernel.org>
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

[ Upstream commit 574799253d1598f7dec5f57a261a8773ac9179f9 ]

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
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Link: https://patch.msgid.link/1973238.CQOukoFCf9@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `574799253d159` to the checked-out **Linux v7.3.6** tree. Both
Yoga Book lookups take a device reference after the lock protecting the
lookup has been released. The replacement helper already exists in this
tree and takes the reference while holding that lock. The patch applies
cleanly, and the patched driver object compiled against v7.3.6. Runtime
behavior on Yoga Book hardware remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** `platform/x86: yogabook` · **Switch** · Use
  `acpi_bus_get_primary_device()` for the keyboard and digitizer
  lookups.
- **1.2 Record:** `Signed-off-by` Rafael J. Wysocki
  `<rafael.j.wysocki@intel.com>`. `Reviewed-by` Ilpo Järvinen
  `<ilpo.jarvinen@linux.intel.com>`, Hans de Goede
  `<johannes.goede@oss.qualcomm.com>`, and Mark Pearson `<mpearson-
  lenovo@squebb.ca>`. The `Link` trailer points to the [original submiss
  ion](https://patch.msgid.link/1973238.CQOukoFCf9@rafael.j.wysocki).
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or
  stable `Cc` trailers.
- **1.3 Record:** The author describes a potential use-after-free if the
  physical device is removed after `acpi_get_first_physical_node()`
  drops `physical_node_lock`. The message gives no affected version,
  observed crash, stack trace, or reproducer.
- **1.4 Record:** The subject reads like an API migration. The body
  explicitly identifies the lifetime bug, and the helper implementations
  confirm it.

### Phase 2 — Diff and correctness

- **2.1 Record:** One file, one function, one hunk, **+2/−2**. Both
  replacements are in `yogabook_wmi_probe()`. [Yoga Book
  probe](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:334)
- **2.2 Record:** During probe, the `GDIX1001` keyboard/touchpad lookup
  and the `WCOM0019` digitizer lookup each change from
  `get_device(acpi_get_first_physical_node(...))` to
  `acpi_bus_get_primary_device(...)`. Both still select the first
  physical device. A missing device or driver still leads to
  `-EPROBE_DEFER`. [Probe and error handling](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:344)
- **2.3 Record:** This is a reference-acquisition race. The old helper
  returns a borrowed pointer as its mutex guard expires.
  `acpi_unbind_one()` can then unlink that device under the same mutex
  and drop the reference held by the ACPI binding. If teardown releases
  the last reference before the probe calls `get_device()`, that call
  accesses freed storage. The new helper performs `get_device()` inside
  the guard. [Lookup implementations](/home/sasha/linux-
  cve/drivers/acpi/bus.c:778) · [ACPI unbind](/home/sasha/linux-
  cve/drivers/acpi/glue.c:324) · [Device unregister](/home/sasha/linux-
  cve/drivers/base/core.c:3995)
- **2.4 Record:** The new helper returns one owned reference per
  successful lookup. The probe error path and `yogabook_wmi_remove()`
  already release those references. The change adds no lock to the
  caller and requires no cleanup adjustment. Regression risk is low.
  [Error cleanup and removal](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:376)

### Phase 3 — Git history

- **3.1 Record:** Current-line blame points to `01d126ff33c30`, the 2023
  probe split. Blaming its parent traces **both** expressions to
  `c0549b72d99df`, the original driver. Release-tag ancestry places
  their introduction in **v5.17**, and the introducing commit is an
  ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `c0549b72d99df` independently confirmed that both original call sites
  used the vulnerable expression.
- **3.3 Record:** Rename-aware file history shows the probe split,
  driver rename, Lenovo directory move, style cleanup, and WMI callback
  update. The current file still contains both original lookup
  expressions. The candidate was submitted as patch **05/17**.
- **3.4 Record:** Rafael J. Wysocki is the listed ACPI maintainer and
  authored `72530e1f72b05`, which introduced the referenced lookup
  helper. His nearby changes include the corresponding ACPI AMBA
  conversion, `28bfd74601a4a`. [ACPI maintainership](/home/sasha/linux-
  cve/MAINTAINERS:278)
- **3.5 Record:** `72530e1f72b05` is an ancestor of local `HEAD`. Series
  patch 01, `e7280ab196ba4`, makes the ACPI bus header available with
  `CONFIG_ACPI=n`. This driver requires `ACPI_WMI`, which requires
  `ACPI`. Its supported configuration already sees the declaration, and
  the standalone compile confirms that patch 01 is unnecessary here.
  [Yoga Book Kconfig](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/Kconfig:224) · [WMI
  Kconfig](/home/sasha/linux-cve/drivers/platform/wmi/Kconfig:6) ·
  [Header inclusion](/home/sasha/linux-cve/include/linux/acpi.h:30)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v1 05/17**.
  Its revision search found only v1. The archived thread contains three
  review replies to this patch. Each grants `Reviewed-by`; none requests
  a change, objects, or nominates it for stable. [Patch and review threa
  d](https://lore.kernel.org/all/1973238.CQOukoFCf9@rafael.j.wysocki/)
- **4.2 Record:** `b4 dig -w` confirmed that the recipients included the
  ACPI and platform-driver-x86 lists and all three reviewers. Local
  `MAINTAINERS` lists Hans de Goede and Ilpo Järvinen for x86 platform
  drivers and Mark Pearson for the Lenovo directory. [x86 platform
  maintainers](/home/sasha/linux-cve/MAINTAINERS:29629) · [Lenovo
  maintainers](/home/sasha/linux-cve/MAINTAINERS:14805)
- **4.3 Record:** A targeted lore search for `yogabook` and
  `physical_node_lock` returned the submission and its three review
  replies. I found no independent crash report, sanitizer report,
  hardware test, or affected-user count.
- **4.4 Record:** The 17-patch series converts multiple callers and ends
  by removing the old helper. The Yoga Book change needs only the
  referenced lookup already in v7.3.6. The other caller conversions and
  final removal are independent of this backport. [Series cover letter](
  https://lore.kernel.org/all/7995179.EvYhyI6sBW@rafael.j.wysocki/)
- **4.5 Record:** The stable-list archive query for Yoga Book and either
  the new helper or `physical_node_lock` returned `No results found`. No
  stable-specific objection or nomination surfaced in that search.

### Phase 5 — Call paths

- **5.1 Record:** `yogabook_wmi_probe()` is the only modified function.
  No function is added.
- **5.2 Record:** The Yoga Book WMI driver registers this function as
  its `.probe` callback. The WMI bus invokes it through
  `wmi_dev_probe()` on driver binding. The separate platform-driver
  probe looks up its devices by I²C bus name. [WMI callback
  registration](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:409) · [WMI
  dispatch](/home/sasha/linux-cve/drivers/platform/wmi/core.c:1041) ·
  [Platform probe](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:451)
- **5.3 Record:** The probe allocates driver state, obtains references
  to the two ACPI companions, looks up their physical devices, checks
  driver presence, and calls `yogabook_probe()`. The companion and
  physical-device references have separate owners and separate release
  calls. [Probe](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:340) · [ACPI companion
  lookup contract](/home/sasha/linux-cve/drivers/acpi/utils.c:1045)
- **5.4 Record:** Driver-core probe dispatch reaches `wmi_dev_probe()`
  and then the Yoga Book callback. On the removal side, I²C client
  unregistration reaches `device_unregister()`, `device_del()`, ACPI
  removal notification, and `acpi_unbind_one()`. The I²C client release
  callback frees the allocation. The driver core also supports an owner-
  write-only manual bind. An unprivileged trigger is unverified. [Probe
  dispatch](/home/sasha/linux-cve/drivers/base/dd.c:622) · [Manual
  bind](/home/sasha/linux-cve/drivers/base/bus.c:258) · [I²C
  unregistration](/home/sasha/linux-cve/drivers/i2c/i2c-core-
  base.c:1055) · [I²C release](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:661)
- **5.5 Record:** The same nested lookup appears in `serdev_helpers.h`.
  Local ACPI scan and platform code already use
  `acpi_bus_get_primary_device()`, providing examples of its ownership
  contract in this checkout. [Serdev caller](/home/sasha/linux-
  cve/drivers/platform/x86/serdev_helpers.h:78) · [ACPI
  scan](/home/sasha/linux-cve/drivers/acpi/scan.c:2213) · [ACPI
  platform](/home/sasha/linux-cve/drivers/acpi/acpi_platform.c:148)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both affected expressions are present at lines 356 and
  362. The replacement helper is declared, implemented, and GPL-exported
  in this checkout. [First affected lookup](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:356) · [Second affected
  lookup](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:362) · [Helper and
  export](/home/sasha/linux-cve/drivers/acpi/bus.c:801)
- **6.2 Record:** **Clean application.** The local driver blob exactly
  matches the candidate’s parent blob. `git apply --check` passed.
  Applying the diff to a temporary copy produced the exact upstream
  result blob, and Kbuild compiled `yogabook.o` against the checkout’s
  v7.3.6 headers. The local `.config` disables `CONFIG_YOGABOOK`, so I
  explicitly built the object. This was a compile test only.
- **6.3 Record:** The local ACPI platform and scan conversions,
  `a9ba4dd2f18bf` and `87ee7d704f69f`, fix their respective callers.
  Inspection of the Yoga Book file and its path-limited history found no
  equivalent fix for its two lookups.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by reach. The modified code is the
  Lenovo Yoga Book x86 platform driver’s WMI probe. The shared ACPI
  helper is already part of the tree.
- **7.2 Record:** The Lenovo platform directory is actively maintained.
  Its 20 most recent local commits include November fixes to `ideapad-
  laptop` and `lenovo-wmi-capdata`. The Yoga Book file’s own recent
  changes left these lookup expressions intact.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and configuration-specific. The
  driver identifies the WMI models as **Lenovo Yoga Book YB1-X91F/L**.
  The relevant build option is `CONFIG_YOGABOOK`, with `ACPI_WMI`,
  `INPUT`, and `I2C` dependencies. [Driver model
  description](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:3) · [Build
  dependencies](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/Kconfig:224)
- **8.2 Record:** The trigger requires WMI probe to overlap physical-
  device teardown closely enough for the last reference to disappear
  before the probe acquires its own. The source establishes both paths.
  Frequency on hardware and unprivileged reachability are unknown.
- **8.3 Record:** **HIGH** conditional severity. A completed removal can
  leave `get_device()` operating on the embedded kobject of a freed
  device. An actual Yoga Book crash or security exploit was not
  established. [Device reference acquisition](/home/sasha/linux-
  cve/drivers/base/core.c:3872)
- **8.4 Record:** The benefit is preventing a kernel use-after-free on
  the affected hardware. The regression risk is low because both lookups
  retain their selection and ownership semantics, existing cleanup
  balances the references, and the patch applies and compiles without
  adaptation.

### Phase 9 — Synthesis and stable criteria

- **9.1 Record:** Evidence for inclusion is the verified lookup/removal
  race, two affected local call sites, an existing helper with the
  required lock scope, balanced cleanup, three maintainer reviews, clean
  application, and a successful object build. The limiting evidence is
  narrow hardware scope and the absence of a verified field failure or
  runtime test.
- **9.2 Record:** The six requested criteria assess as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Lock scope and reference balance
verified, three reviews, local compile test. Hardware runtime testing
remains unverified. |
| Fixes a real bug | PASS | The lookup can return a pointer whose last
reference is released before the caller acquires one. |
| Important issue | PASS | A kernel use-after-free is possible on the
verified teardown path. |
| Small and contained | PASS | Two substitutions in one probe, +2/−2. |
| No new feature or API | PASS | Uses a helper already exported by
v7.3.6. |
| Applies to the local tree | PASS | Identical preimage, successful
apply check, exact postimage, successful object build. |

- **9.3 Record:** No exception category is needed. This is a device-
  lifetime fix.
- **9.4 Record:** The technical evidence supports taking this commit
  alone for the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` confirmed commit `574799253d159`, its author, message, and
trailers. |
| 2 | `git show --numstat -p` confirmed one hunk and +2/−2. Read both
helpers, ACPI bind/unbind, device get/put/unregister, probe cleanup, and
driver removal to verify ownership and lock ordering. |
| 3 | Ran scoped blame on the current file and the pre-split file.
Inspected the original driver, probe split, helper introduction, and
header-preparation commit. Ancestry checks confirmed the driver
introduction and helper in `HEAD` and established v5.17 as the first
release. Path-limited file, author, and helper histories supplied the
related commits. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 38-message series
archive, including all three Yoga Book review replies. The HTML fetches
were inaccessible; the lore mbox download and search endpoint succeeded.
Subject and bug searches returned the v1 patch and its replies; the
targeted stable-list search returned no matches. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source
inspection established probe registration and dispatch, manual-bind
permissions, the physical-device removal and release paths, and sibling
uses of both helpers. |
| 6 | `git describe`, the Makefile, and generated release headers agreed
on v7.3.6. Compared blob IDs, ran `git apply --check`, patched a
temporary copy, and built `yogabook.o`. `nm -u` showed references to
`acpi_bus_get_primary_device` and `put_device`. The tracked driver was
unchanged by verification. |
| 7 | Checked `MAINTAINERS`, the driver’s model description, and the
last 20 path-limited commits in the Lenovo directory. |
| 8 | Checked both Kconfig dependency chains, the probe’s ACPI IDs, and
the physical-device release path. Severity is an assessment of the
verified lifetime error. Field incidence, unprivileged triggering, and a
runtime failure remain unverified. |
| 9 | Compared the source, history, review, application, and compile
evidence with the checked-out stable rules. The recommendation relies on
the verified lifetime error and local applicability. |

**YES**

 drivers/platform/x86/lenovo/yogabook.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
index 1a4b2ab1f35d6..8a91d440724b3 100644
--- a/drivers/platform/x86/lenovo/yogabook.c
+++ b/drivers/platform/x86/lenovo/yogabook.c
@@ -353,13 +353,13 @@ static int yogabook_wmi_probe(struct wmi_device *wdev, const void *context)
 		goto error_put_devs;
 	}
 
-	data->kbd_dev = get_device(acpi_get_first_physical_node(data->kbd_adev));
+	data->kbd_dev = acpi_bus_get_primary_device(data->kbd_adev);
 	if (!data->kbd_dev || !data->kbd_dev->driver) {
 		r = -EPROBE_DEFER;
 		goto error_put_devs;
 	}
 
-	data->dig_dev = get_device(acpi_get_first_physical_node(data->dig_adev));
+	data->dig_dev = acpi_bus_get_primary_device(data->dig_adev);
 	if (!data->dig_dev || !data->dig_dev->driver) {
 		r = -EPROBE_DEFER;
 		goto error_put_devs;
-- 
2.53.0

