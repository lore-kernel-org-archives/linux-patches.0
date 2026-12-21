Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873660;
	b=qizAGnqGIeiM4XlEGDowN38Abv5ArXNYRd4X/MsoFqIRRqlGobA28TqvrU/m4gKiUxoK
	 S8yG4DTmRutBFTlr50vuQQ2Yt7ElOSy+GLG3LA1T2TmmxmvCY+kp2b/4tJGtz9wxHN+rX
	 OxU7RLLl09IsiG4JO0U+K+yseR+QVEcibtb264MsZ5h4P6d9a5o50Pb/XJsWPtN4Z4mri
	 KBtupcbSPNjpJ36dpflFerxtW4ZGSuK9eoDQ4msmM+GKmWmIQjghfP6+SWTDYOCIaiAMU
	 bnawtG0WrDK7LIKPGH7P3j9wy1Ge2FMQdbFkH4HdTCMkNfNUR9LAIDq/ieKlJg6YwWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WGV+TkH4L5xxsGntW3kkFEYTUJdeTthF/Gc424Ps3Cg=;
	b=rbNIGyggZkR11EKh3dl6mbgnA58GpWvUDgDyxUz+3bzBWfsdtOQKOUuYMYZ85ufIBpHw
	 6CgZ+daNwmRMOGafv5X0L4oxS9khrh6BnzHMF5hrSsB4NdZFL+Amzs5A/dybfsGk/W0M5
	 /hhZUkYIrgAZyvbuUMVhB1Okl0IAhvJ//edZHIY638jpkPAFCKPkxuRVN3k5LNYPNVVfx
	 oj3dd6Uwz+JRv8e2gXSNjjEz0wEgpXmJOjWeyG+MM6TCI0ULMY7QBwR9Gz5u23x3wA6AY
	 +URVqwDCP2NGR5w3/txkjnDGyzyEesqzWk3giQ+PpCAD6Hm1irXAdL1P09A/4mCLeiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLOppPGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8C6607C882;
	Mon, 21 Dec 2026 17:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLOppPGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96FE1F000DE;
	Mon, 21 Dec 2026 17:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873660;
	bh=WGV+TkH4L5xxsGntW3kkFEYTUJdeTthF/Gc424Ps3Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WLOppPGIcZlVLnKru2elpk3wwPcPMrtjQS0PNSf6R42+kVORofLykmjYfcS23rVck
	 Bo8CF/W1KQVMhSi1V4lfJjS5oSw7T89IGcYNSbt2cSh5Zw9tukQuX3Lgs5X/Fg3df5
	 0lZS1Rdvvbo2+1tJVpss0HgzUptiMZKIHvRQBROvs43di5vbWa5nHJzEBzadiDUn6D
	 BI/L/tUb+MSaPvqO03B9Dv7G4/33p06YFpy1Xk2nNxYC9hMXTJQjHJ1uSjEEShne/f
	 mKylRs8aufmyDn49Biqc6H1VoldD3LI8rOQjCeVBM2GOpOoNMNiuzFpNuTiZdgxHrM
	 STxaViQYNjeBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	andreas.noever@gmail.com,
	michael.jamet@intel.com,
	YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] thunderbolt: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:52:47 -0500
Message-ID: <20261221171316.1184659-252-sashal@kernel.org>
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

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

[ Upstream commit 37a78048d6161e13f61ab773dcbd6e7ba965e978 ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Link: https://patch.msgid.link/1941270.atdPhlSkOF@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `37a78048d616` to the checked-out **Linux v7.3.6** tree. Its
Thunderbolt probe uses a physical device after dropping the lock that
protects the lookup, without holding a device reference. The replacement
helper already exists in this tree and takes the reference under that
lock. The patch applies unchanged, the patched driver builds, and all
ten mocked callback tests passed.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `thunderbolt`. Action verb `Switch`. The
  stated intent is to use a reference-counted ACPI physical-device
  lookup.
- **1.2 Record:** The complete trailers are `Signed-off-by: Rafael J.
  Wysocki <rafael.j.wysocki@intel.com>`, `Acked-by: Mika Westerberg
  <mika.westerberg@linux.intel.com>`, and `Link:
  https://patch.msgid.link/1941270.atdPhlSkOF@rafael.j.wysocki`. There
  is no reporter, tester, `Fixes:`, or stable trailer. [Original
  submission and acknowledgment](https://patchew.org/linux/1941270.atdPh
  lSkOF%40rafael.j.wysocki/)
- **1.3 Record:** The author describes a potential use-after-free if
  removal releases the physical device after lookup. The message gives
  no affected version, observed crash, stack trace, or reproducer.
  [Patch submission](https://patch.msgid.link/1941270.atdPhlSkOF@rafael.
  j.wysocki)
- **1.4 Record:** The helper migration fixes a lifetime bug. The
  consequential change is where the reference is acquired, while the
  device is still protected by `physical_node_lock`.

### Phase 2 — Diff and ownership

- **2.1 Record:** One function changes, `tb_acpi_add_link()` in
  `drivers/thunderbolt/acpi.c`. The three hunks total **3 insertions and
  2 deletions**.
- **2.2 Record:** The first hunk initializes `dev` to `NULL`, making
  cleanup safe when a firmware reference points to a different host and
  lookup is skipped. The second switches to the referenced lookup. The
  third drops the reference at `out_put`, after PCI inspection, link
  creation, logging, and the runtime-PM put. The two earlier direct
  returns occur before device acquisition.
- **2.3 Record:** Both helpers select the same first physical device.
  The old helper returns its pointer as the mutex guard expires. The
  replacement calls `get_device()` before the guard expires. Removal
  unlinks the physical node under that same mutex and then drops its
  device reference. The old caller can therefore retain a pointer past
  final release. Even its first `dev_is_pci()` check reads `dev->bus`.
  [ACPI lookup helpers](/home/sasha/linux-cve/drivers/acpi/bus.c:801) ·
  [ACPI unbind](/home/sasha/linux-cve/drivers/acpi/glue.c:324) · [PCI
  type check](/home/sasha/linux-cve/include/linux/pci.h:1291)
- **2.4 Record:** The reference lasts through the final use on both link
  success and failure. A non-PCI device also gets its reference
  returned, and `put_device(NULL)` is safe. The patch adds no lock
  around runtime PM or device-link creation. Regression risk is low.
  [Callback](/home/sasha/linux-cve/drivers/thunderbolt/acpi.c:14) ·
  [Device reference operations](/home/sasha/linux-
  cve/drivers/base/core.c:3872)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes today’s lookup line to
  `f20998f23a8ce`, first released in v6.12. Reading its diff and the
  original callback traces the unreferenced lookup back to
  `b2be2b05cf3b1`, first released in **v5.10**. Both commits are
  ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` target. The introduction
  was verified from the historical diffs and release ancestry.
- **3.3 Record:** `4d395c5e74398` fixed a NULL parent walk,
  `953ff25fc9fb8` refactored that walk, and `f20998f23a8ce` narrowed
  device-link creation to PCIe ports. Each retained the unreferenced
  lookup. The candidate was submitted in a series, but the other driver
  conversions are independent of this callback.
- **3.4 Record:** Rafael J. Wysocki is the listed ACPI maintainer and
  previously changed this callback in `7f7b571becf37`. Mika Westerberg,
  who acknowledged the candidate, is a listed Thunderbolt maintainer and
  authored the original callback. [ACPI
  maintainership](/home/sasha/linux-cve/MAINTAINERS:278) · [Thunderbolt
  maintainership](/home/sasha/linux-cve/MAINTAINERS:27224)
- **3.5 Record:** The functional prerequisite is `72530e1f72b05`, which
  introduced and exported `acpi_bus_get_primary_device()`. It is an
  ancestor of local `HEAD`. The series also included `e7280ab196ba4` to
  expose the header with ACPI disabled. This tree lacks that commit, but
  builds Thunderbolt’s `acpi.o` only with `CONFIG_ACPI`, where the
  declaration is already visible. The patched build confirmed that the
  candidate stands alone here. [Driver Makefile](/home/sasha/linux-
  cve/drivers/thunderbolt/Makefile:8) · [Header
  inclusion](/home/sasha/linux-cve/include/linux/acpi.h:30)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v1 09/17**.
  The saved thread contains Mika Westerberg’s acknowledgment on
  September 22, 2026. His reply raised no objection, requested no
  change, and made no stable nomination. [Original thread](https://patch
  ew.org/linux/1941270.atdPhlSkOF%40rafael.j.wysocki/)
- **4.2 Record:** `b4 dig -w` listed Thunderbolt maintainers Andreas
  Noever, Mika Westerberg, and Yehezkel Bernat, plus `linux-acpi` and
  LKML. Mika supplied the acknowledgment. The recipients list did not
  include `linux-usb`.
- **4.3 Record:** The commit link leads to the patch discussion. A
  separate archive search found no independent Thunderbolt crash report
  for this lifetime issue. The number of affected users is unknown.
- **4.4 Record:** The v1 series converted callers across subsystems and
  ended with removal of the old helper. The later five-patch v2 was a
  partial resend and did not revise the Thunderbolt patch. The old
  helper can remain available to other callers when this fix is
  backported. [V1 cover letter](https://lkml.iu.edu/2609.2/14901.html) ·
  [V2 cover letter](https://lists.openwall.net/linux-
  kernel/2026/09/30/2499)
- **4.5 Record:** The stable archive mirror returned no match for the
  exact subject or the callback-plus-lock query. I found no stable-
  specific technical objection or nomination in the material inspected.
  [Stable archive search](https://lore-kernel.gnuweeb.org/stable/?q=s%3A
  %22thunderbolt%3A+Switch+to+use+acpi_bus_get_primary_device%28%29%22)

### Phase 5 — Call paths and reachability

- **5.1 Record:** `tb_acpi_add_link()` is the only modified function.
- **5.2 Record:** `tb_acpi_add_links()` registers it as the descending
  callback to `acpi_walk_namespace()`. Its caller is `tb_probe()`, after
  `tb_apple_add_links()` returns false. This is driver-probe context.
  [Namespace walk](/home/sasha/linux-cve/drivers/thunderbolt/acpi.c:91)
  · [Probe condition](/home/sasha/linux-
  cve/drivers/thunderbolt/tb.c:3435)
- **5.3 Record:** The callback resolves `usb4-host-interface`, looks up
  the physical device, checks its PCI type, and for a matching PCIe root
  or downstream port calls `pm_runtime_get_sync()`, `device_link_add()`,
  and `pm_runtime_put()`. The device pointer must remain valid even on
  paths that reject it before link creation.
- **5.4 Record:** The verified probe chain is `nhi_pci_probe()` →
  `nhi_probe()` → `nhi_select_cm()` → `tb_probe()` →
  `tb_acpi_add_links()` → namespace callback. On removal,
  `pci_destroy_dev()` calls `device_del()` and later drops the PCI
  reference. Device deletion reaches `acpi_unbind_one()`, and final PCI
  release frees the object. The namespace walk releases its namespace
  mutex around the callback. No direct unprivileged trigger was
  verified. [Connection-manager selection](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:1183) · [PCI
  teardown](/home/sasha/linux-cve/drivers/pci/remove.c:32) · [Final
  release](/home/sasha/linux-cve/drivers/pci/probe.c:2487) · [Namespace
  locking](/home/sasha/linux-cve/drivers/acpi/acpica/nsxfeval.c:594)
- **5.5 Record:** This is the only old-helper call in
  `drivers/thunderbolt`. Local ACPI scan and platform code already pair
  the new helper with `__free(put_device)`, confirming the same
  ownership contract. [ACPI scan](/home/sasha/linux-
  cve/drivers/acpi/scan.c:2213) · [ACPI platform](/home/sasha/linux-
  cve/drivers/acpi/acpi_platform.c:148)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The unreferenced lookup is present at line 40. [Local
  call site](/home/sasha/linux-cve/drivers/thunderbolt/acpi.c:40)
- **6.2 Record:** The local file and the candidate’s parent have the
  identical Git blob `53546bc477a5b`. `git apply --check` passed.
  Applying the patch to a temporary copy produced a byte-for-byte match
  with the upstream result. A normal Kbuild build then produced the
  combined `thunderbolt.o` with `CONFIG_USB4=m`, `CONFIG_ACPI=y`, and
  `CONFIG_PCI=y`.
- **6.3 Record:** File history, helper searches, and the exact preimage
  match establish that this checkout still lacks lifetime protection at
  this call site.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, driver-specific.** The affected code is
  Thunderbolt/USB4 software connection-manager probe on systems using
  ACPI-described host links. [Driver configuration](/home/sasha/linux-
  cve/drivers/thunderbolt/Kconfig:2)
- **7.2 Record:** The latest 20 local Thunderbolt history entries
  include unplug, tunnel teardown, and reference-management fixes. The
  latest change to this particular file was `8c3ff7c5ae15c`, which moved
  the PCI device out of `tb_nhi`.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure requires a kernel built with USB4 and ACPI
  support, a probe taking the ACPI link path, and a matching firmware
  reference. The workspace’s saved `.config` disables USB4. The
  successful build used a separate configuration enabling it.
- **8.2 Record:** The lifetime failure requires removal to release the
  looked-up physical device during the callback’s unreferenced use
  interval. Probe and teardown paths are verified in source. The
  frequency on hardware and unprivileged reachability are unverified.
- **8.3 Record:** **HIGH** potential severity. Dereferencing a released
  kernel device is a use-after-free. A crash is a possible consequence.
  The evidence establishes the ownership defect, without an observed
  crash or demonstrated exploit.
- **8.4 Record:** The benefit is preventing that memory-safety failure
  on affected systems. The cost is one temporary reference on a probe
  path. The identical preimage, existing helper, balanced cleanup, and
  successful build make the risk-benefit balance favorable.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the verified
  lifetime gap, an existing local prerequisite, a maintainer
  acknowledgment, clean application, and successful build and callback
  tests. The limits are the narrow trigger and lack of hardware
  reproduction or incidence data.
- **9.2 Record:** The six requested checks give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Under-lock acquisition, balanced
release, patched driver build, and ten mocked callback cases. |
| Fixes a real bug affecting users | PASS | A reachable probe uses a
device whose final reference can be dropped by teardown. |
| Important issue | PASS | Potential kernel use-after-free, rated HIGH.
|
| Small and contained | PASS | One function, three insertions, two
deletions. |
| No new feature or API | PASS | Uses an existing exported helper with
the same device-selection semantics. |
| Applies to this tree | PASS | Exact preimage match, clean application,
and successful v7.3.6 driver build. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  reference-lifetime fix.
- **9.4 Record:** The technical evidence supports taking this commit
  unchanged for the local tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by subject in path-limited history. `git show`
verified its hash, author, message, and complete trailers. |
| 2 | Inspected `git show --numstat --patch`, every callback exit, both
ACPI lookup implementations, `dev_is_pci()`, and the device get/put
implementations. Confirmed the line counts, shared lookup, under-lock
get, and NULL-safe put. |
| 3 | Ran line-limited `git blame`, inspected the original and
intervening diffs, and checked release boundaries with `git merge-base
--is-ancestor`. Path-limited file and author histories and `MAINTAINERS`
established provenance. Ancestry checks confirmed the helper in local
`HEAD` and the no-ACPI header patch outside it. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved messages,
both cover letters, and the mirrored patch discussion. Some direct lore
requests returned HTTP 403 or 503. The mirror served the bug and stable
searches. Archive findings are limited to the material retrieved. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
traced probe, namespace callback, PCI teardown, ACPI unbind, and final
release. A nearby-code search found the two referenced-helper examples.
|
| 6 | Checked `HEAD`, Makefile version fields, both Git blobs, `git
apply --check`, and the patched file against upstream. An initial object
build inherited USB4-disabled headers. The independent Kconfig-enabled
build compiled and linked `drivers/thunderbolt/thunderbolt.o` without
diagnostics. `nm` confirmed the callback and both reference-operation
symbols. The tracked driver source was untouched. |
| 7 | Inspected the driver Kconfig, Makefile, maintainer entry, and the
latest 20 path-limited subsystem commits. |
| 8 | Ran the exact patched callback against mocked kernel operations
for missing ACPI data, property failure, host mismatch, missing device,
non-PCI, conventional PCI, other PCIe type, root port, downstream port,
and link failure. After correcting a test-counter naming collision, all
ten passed with balanced references and expected link results. Hardware
timing, actual crashes, affected-user count, and unprivileged triggering
remain unverified. |
| 9 | Read the local stable rules, verified upstream ancestry, and
assessed the six criteria against the code, archive, build, and test
results above. |

**YES**

 drivers/thunderbolt/acpi.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index 53546bc477a5b..be91bc6049008 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -17,8 +17,8 @@ static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
 	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
 	struct fwnode_handle *fwnode;
 	struct tb_nhi *nhi = data;
+	struct device *dev = NULL;
 	struct pci_dev *pdev;
-	struct device *dev;
 
 	if (!adev)
 		return AE_OK;
@@ -37,7 +37,7 @@ static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
 	 * USB3 ports might not even have a physical device yet if xHCI driver
 	 * isn't bound yet.
 	 */
-	dev = acpi_get_first_physical_node(adev);
+	dev = acpi_bus_get_primary_device(adev);
 	if (!dev || !dev_is_pci(dev))
 		goto out_put;
 
@@ -74,6 +74,7 @@ static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
 	}
 
 out_put:
+	put_device(dev);
 	fwnode_handle_put(fwnode);
 	return AE_OK;
 }
-- 
2.53.0

