Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873701;
	b=a3w/j6a5QP9mZmxTkdy2QHkUChJ7fmgxKDOBusqu9kVUB9dMJ22BPo64IiborokY1Dd2
	 GriP0rZC7lO8Ur1y/Kj6202uR/FfcIQZEwXE3dA3Du8CWSMC4bOpH84KBhNppDGg4+np9
	 p20fMZeAY0x1y9iYvCdzQjDwG2aite8Q+k8grqfRY54f13S60MMWUNjHZ26ctbZr+yBnP
	 vnZxlIQsSG6oKEte0cOfny6GKLzR2UktlkvoFBVjH065e4KxbLJ1SELtklZgP3BSLG3Lr
	 0Z5WyypxErTgQbia3G2YDHOAPS/Nqe4OjpkLjqDFIv/TmiP3gmshxRxHtRsaNZRmVDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IVyq2ON1JNppI8ZmOopTkTkONUUHGCdFatybMqhNTns=;
	b=M61Npe8aDGdZY4nf+2cjdu5nbkd0jPjfWqE6E9YCFXY7ooHiGFc72gCnWx/+tUHuf3t1
	 u+UXun8fWjFeZjpo3H64tdE0Hz2v+ae9v/XntNdOUgg55oORPKtyzFHnI+HsYbkZCNHW1
	 g/gs/+BR19edvLsGQEa/6WvXnqb+eaFJIML9B3Cc6rNc6Z71hwRgQxdUJcIZ/kGUJJiD8
	 3lYOT7W1cr0+qATsV3EacVmbY7dngcqv4dBtoE7+gTX9beS14jdTut7UxfdAQAOr7QH1s
	 UD8Fmk3PXdNKtwZF97O840f4qdqWalpHH2or6Ds2XQ9ydb5tzJYk0ZgEcUOznWgLNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8y0+aaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47001606F3B9;
	Mon, 21 Dec 2026 17:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8y0+aaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2F81F000DA;
	Mon, 21 Dec 2026 17:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873701;
	bh=IVyq2ON1JNppI8ZmOopTkTkONUUHGCdFatybMqhNTns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C8y0+aaJNbYVzaX2Ae6Rb1gcAjYRBTtDLUrsOJsYLKZCOqPW4ciSkCNQE1KJwCxat
	 CV4T7bF4hyLhgJhQIV0m697ZobGtKkpApbA0XsNjVtHX8vn/kcp4cVEvUAWSSN1jFu
	 mLahtfyS2wQ0kXkywa9hvAUeApr8L8m3UmVr20/zfPvv8ikEryTARfULfVoHdJ06Hi
	 apiUs2kIqr+owaXqQGzqLyck4xJTchtROeILFirDvx/Ox6CzcKot+Uw3xUdO+YA9v2
	 CqFJRdcGmpjCcsskcRXekAdEehozTELkj61VKwS+mOBMhf0ro4eAzhkeeWXqoRSEUB
	 mfFkH4PfbAbjg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lpieralisi@kernel.org,
	sudeep.holla@arm.com,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ACPI: amba: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:53:08 -0500
Message-ID: <20261221171316.1184659-273-sashal@kernel.org>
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

[ Upstream commit 28bfd74601a4ac16310b0797c24e6220108c58d1 ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Hanjun Guo <guohanjun@huawei.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Link: https://patch.msgid.link/3362405.5fSG56mABF@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `28bfd74601a4` to the checked-out **v7.3.6** tree. The AMBA
scan handler uses a physical parent after dropping the lock that
protected its lookup. This tree already has the helper that takes a
reference under that lock. The patch applies unchanged, cross-compiles
for arm64, and passed five isolated callback tests.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is ACPI AMBA. The action is “Switch” the
  parent lookup to `acpi_bus_get_primary_device()`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Rafael J.
  Wysocki <rafael.j.wysocki@intel.com>`, `Acked-by: Hanjun Guo
  <guohanjun@huawei.com>`, `Reviewed-by: Sudeep Holla
  <sudeep.holla@kernel.org>`, and the `Link` below. There is no `Fixes`,
  `Reported-by`, `Tested-by`, or stable `Cc` trailer. [Original submissi
  on](https://patch.msgid.link/3362405.5fSG56mABF@rafael.j.wysocki)
- **1.3 Record:** The author describes a potential use-after-free if the
  physical parent is removed after `acpi_get_first_physical_node()`
  releases `physical_node_lock`. The message gives no affected version,
  observed crash, stack trace, or reproducer.
- **1.4 Record:** The migration-style subject understates the change.
  The body explicitly identifies a lifetime bug, and the diff changes
  who holds a reference during registration.

### Phase 2 — Diff

- **2.1 Record:** One file, one function, one hunk.
  `drivers/acpi/arm64/amba.c` gains two lines and loses one in
  `amba_handler_attach()`. [Local handler](/home/sasha/linux-
  cve/drivers/acpi/arm64/amba.c:36)
- **2.2 Record:** Before the patch, the handler stores a borrowed parent
  pointer and passes the child to `amba_device_add()`. After the patch,
  it acquires a parent reference during lookup and releases it
  immediately after `amba_device_add()` returns, before branching on the
  result.
- **2.3 Record:** This fixes a reference-counting race. Both helpers
  select the same first physical device. The replacement calls
  `get_device()` while holding `physical_node_lock`. The removal path
  uses that same mutex to unlink the physical device, then drops the
  binding’s reference. [Lookup helpers](/home/sasha/linux-
  cve/drivers/acpi/bus.c:778) · [Unbind path](/home/sasha/linux-
  cve/drivers/acpi/glue.c:324)
- **2.4 Record:** The reference spans the full registration call. On
  success, `device_add()` has acquired its own parent reference. On
  failure, the handler still releases its temporary reference, including
  when AMBA fails before reaching `device_add()`. A missing parent is
  safe because `put_device(NULL)` is a no-op. The change adds no lock
  around registration. [AMBA registration](/home/sasha/linux-
  cve/drivers/amba/bus.c:530) · [Driver-core parent
  acquisition](/home/sasha/linux-cve/drivers/base/core.c:3686) ·
  [`put_device()`](/home/sasha/linux-cve/drivers/base/core.c:3882)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current lookup line to
  `62fcb99bdf10`, which changed how the ACPI parent is obtained. Its
  predecessor already used the borrowed physical pointer. The original
  AMBA support commit, `6ce2e188a6ae`, introduced that behavior.
  Ancestry checks place its first mainline release at **v4.6** and
  confirm it is in local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. I inspected the
  introducing commit and its contemporary lookup implementation
  directly. That helper unlocked the mutex and returned `node->dev`
  without taking a reference.
- **3.3 Record:** Recent local file history covers CoreSight migrations,
  firmware-node accounting, and dummy-clock handling. None changes
  ownership of the physical parent. The candidate was submitted in a
  series, but its AMBA change is independently applicable here.
- **3.4 Record:** Rafael J. Wysocki is listed as the ACPI maintainer.
  His related commits include the helper introduction, `72530e1f72b0`,
  the platform conversion, `a9ba4dd2f18b`, and the scan conversion,
  `87ee7d704f69`. All three are ancestors of this checkout. [ACPI
  maintainership](/home/sasha/linux-cve/MAINTAINERS:278)
- **3.5 Record:** The required helper is declared, implemented, and
  exported locally. Series patch 1, `e7280ab196ba`, changes header
  availability when ACPI is disabled. This AMBA file only builds with
  ACPI enabled, where the declaration is already visible. The standalone
  build confirmed that no prerequisite needs importing. [Header
  inclusion](/home/sasha/linux-cve/include/linux/acpi.h:30) · [Helper
  declaration](/home/sasha/linux-cve/include/acpi/acpi_bus.h:651)

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v1 02/17**,
  submitted September 21, 2026. `b4 dig -a` found only v1. The two AMBA
  review replies contain an acknowledgment and a review, with no
  requested changes, objections, or stable nomination.
  [Submission](https://lists.openwall.net/linux-kernel/2026/09/21/2853)
  · [Hanjun Guo’s acknowledgment](https://lkml.indiana.edu/hypermail/lin
  ux/kernel/2609.2/15974.html) · [Sudeep Holla’s
  review](https://lkml.iu.edu/2609.2/16627.html)
- **4.2 Record:** `b4 dig -w` confirmed that Linux ACPI, LKML, linux-
  arm-kernel, and arm64 ACPI maintainers including Hanjun Guo and Sudeep
  Holla received the submission. Both endorsers are listed maintainers
  for the affected directory. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:330)
- **4.3 Record:** The commit link leads to the patch. The AMBA
  discussion contains no separate bug report, sanitizer finding,
  hardware test, or affected-user count.
- **4.4 Record:** The series converts callers and ends by removing the
  old helper. Patch 2 closes the AMBA lifetime gap on its own. Neither
  the other caller conversions nor removal of the old helper is needed
  here. [Series cover letter and thread](https://lore-
  kernel.gnuweeb.org/platform-driver-x86/20260922-tiny-pompous-
  stork-30beeb%40sudeepholla/T/)
- **4.5 Record:** The stable archive mirror returned no exact-subject
  match. Broader searches found release traffic, with no AMBA-specific
  nomination or objection identified. Direct lore queries were access-
  limited, so this finding is confined to the records retrieved.

### Phase 5 — Code semantics

- **5.1 Record:** `amba_handler_attach()` is the only modified function.
- **5.2 Record:** Its caller is the ACPI scan-handler dispatch.
  `acpi_amba_init()` registers the AMBA handler, and
  `acpi_scan_attach_handler()` invokes its `.attach` callback for a
  matching ID. This is device-enumeration code. [Handler
  registration](/home/sasha/linux-cve/drivers/acpi/arm64/amba.c:108) ·
  [Callback dispatch](/home/sasha/linux-cve/drivers/acpi/scan.c:2309)
- **5.3 Record:** The handler allocates the AMBA child, reads its
  resources, looks up the parent, sets the firmware node, and calls
  `amba_device_add()`. That function claims the resource and calls
  `device_add()`. The patched handler balances the parent reference
  independently of child cleanup.
- **5.4 Record:** Both the initial ACPI namespace scan and a hotplug
  rescan can reach `acpi_bus_scan()` → `acpi_bus_attach()` → scan-
  handler dispatch. ACPI scanning holds `acpi_scan_lock`. Generic
  physical-device unregistration reaches `device_del()` → ACPI removal
  notification → `acpi_unbind_one()` without itself acquiring that scan
  lock. The scan lock therefore does not supply the missing physical-
  device reference. A direct unprivileged trigger was not established.
  [Namespace scan](/home/sasha/linux-cve/drivers/acpi/scan.c:2730) ·
  [Hotplug handling](/home/sasha/linux-cve/drivers/acpi/scan.c:437) ·
  [Physical-device removal](/home/sasha/linux-
  cve/drivers/base/core.c:3970)
- **5.5 Record:** Two local sibling paths already hold a primary
  physical-parent reference across child registration. They are
  `acpi_create_platform_device()` and `acpi_create_video_bus_device()`.
  [Platform registration](/home/sasha/linux-
  cve/drivers/acpi/acpi_platform.c:148) · [Video-bus
  registration](/home/sasha/linux-cve/drivers/acpi/scan.c:2213)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The old lookup is present at line 90. [Local
  lookup](/home/sasha/linux-cve/drivers/acpi/arm64/amba.c:90)
- **6.2 Record:** The local file and the upstream patch’s preimage have
  the same Git blob ID, `1350083bce5f1`. `git apply --check --index`
  passed. Applying the diff in an isolated v7.3.6 source copy produced
  the exact upstream postimage, `7ee431d9464ae`. The patched object
  cross-compiled with arm64 defconfig.
- **6.3 Record:** The local platform and video-bus conversions cover
  their respective callers. File history and direct inspection confirm
  that the AMBA caller still lacks the reference.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in reach. The affected code is the
  arm64 ACPI AMBA handler. Its local ID table contains `ARMH0061` for
  PL061 GPIO and `ARMH0330` for DMA-330. [Local match
  table](/home/sasha/linux-cve/drivers/acpi/arm64/amba.c:22)
- **7.2 Record:** ACPI is active in this tree. Its latest 20 commits
  include glue, scan, PCI, and power-management changes. The AMBA file
  itself has little recent churn. Its latest local change dates to June
  2024.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and configuration-specific. The
  build requires arm64, ACPI, and `CONFIG_ARM_AMBA`. The changed lookup
  matters when a matching child is being enumerated and its ACPI parent
  has a physical device. [ACPI build gate](/home/sasha/linux-
  cve/drivers/Makefile:33) · [Architecture gate](/home/sasha/linux-
  cve/drivers/acpi/Makefile:131) · [AMBA build gate](/home/sasha/linux-
  cve/drivers/acpi/arm64/Makefile:9)
- **8.2 Record:** The failure requires the physical parent’s last
  reference to disappear between lookup and use during child
  registration. The source verifies the relevant acquisition and release
  paths. Field frequency and unprivileged reachability remain
  unverified.
- **8.3 Record:** **HIGH** conditional severity. Registration can access
  a freed `struct device`, including when driver core tries to acquire
  its parent reference. No observed oops or exploitation was
  established.
- **8.4 Record:** The benefit is preventing a kernel use-after-free on
  the affected path. Regression risk is low because the patch preserves
  parent selection, uses an existing helper, and balances one temporary
  reference across both registration outcomes.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified
  lifetime gap, the available helper, two maintainer endorsements, exact
  applicability, and passing build and callback checks. The limits are
  narrow hardware exposure and the absence of a verified field incident
  or concurrent-removal hardware test. No local dependency or
  conflicting fix was found.
- **9.2 Record:** The six requested stable-rule checks are below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Reference ownership checked in
  source. The patched object compiled and five mocked callback cases
  passed. Hardware concurrency remains untested. |
  | Fixes a real bug | PASS | The caller retains a physical-device
  pointer beyond the lookup lock without owning a reference. |
  | Important issue | PASS | Potential kernel use-after-free during
  child registration. |
  | Small and contained | PASS | Two insertions and one deletion in one
  function. |
  | No new features or APIs | PASS | Uses an existing local helper and
  `put_device()`. |
  | Applies to the local tree | PASS | Identical preimage, clean apply
  check, matching postimage, successful arm64 compilation. |

- **9.3 Record:** No exception category is needed. This is a memory-
  lifetime fix.
- **9.4 Record:** Backport the candidate unchanged to v7.3.6. The
  technical basis is the missing parent reference and its verified
  repair.

### Verification

- **Phase 1.** Matched the supplied subject and message to upstream
  commit `28bfd74601a4ac16310b0797c24e6220108c58d1` with path-limited
  Git history. `git show` confirmed the body and all four trailers.
- **Phase 2.** Checked the patch and `--numstat`. Read both lookup
  helpers, ACPI bind and unbind, AMBA allocation and registration,
  driver-core registration and unwind, and `put_device()` to verify the
  ownership analysis.
- **Phase 3.** Used targeted blame, inspected `6ce2e188a6ae` and
  `62fcb99bdf10`, and checked release ancestry. Path-limited file,
  author, and helper-history searches identified the related changes.
  `git merge-base --is-ancestor` confirmed the helper and sibling
  conversions in `HEAD`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved
  38-message thread and checked the AMBA replies against mailing-list
  mirrors. Direct web fetches failed and some `b4` lookups returned HTTP
  503. The saved thread contained the submission and both reviews.
  Stable-mirror subject and bug-term searches yielded no specific stable
  rationale.
- **Phase 5.** Semcode was unavailable. Used scoped source searches and
  function-body inspection to trace callback registration, boot and
  hotplug scans, physical-device removal, and the two sibling
  registration paths.
- **Phase 6.** Checked `HEAD`, Makefile version, file history, preimage
  and postimage hashes, and `git apply --check --index`. Built the
  isolated patched object with `aarch64-linux-gnu-gcc`. Initial build
  attempts exposed omitted Kbuild inputs in the temporary source copy.
  Restoring those inputs from the same `HEAD` produced the AArch64
  object. The checkout’s AMBA file remained unchanged.
- **Phase 7.** Checked `MAINTAINERS`, the AMBA ID table, build
  Makefiles, and the latest path-limited ACPI and AMBA history.
- **Phase 8.** Ran the patched arm64 callback under QEMU with mocked
  device and resource operations. Five cases passed: successful
  registration with a parent, failed registration with a parent, ACPI
  parent lacking a physical device, absent ACPI parent, and resource
  failure before lookup. The checks verified that the reference was held
  during registration and balanced afterward.
- **Phase 9.** Compared the results with the local stable rules.
  Hardware reproduction, incident rate, and unprivileged triggering
  remain unverified and were excluded from the decision.

**YES**

 drivers/acpi/arm64/amba.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/arm64/amba.c b/drivers/acpi/arm64/amba.c
index 1350083bce5f1..7ee431d9464ae 100644
--- a/drivers/acpi/arm64/amba.c
+++ b/drivers/acpi/arm64/amba.c
@@ -87,11 +87,12 @@ static int amba_handler_attach(struct acpi_device *adev,
 	 * the amba device we are about to create.
 	 */
 	if (parent)
-		dev->dev.parent = acpi_get_first_physical_node(parent);
+		dev->dev.parent = acpi_bus_get_primary_device(parent);
 
 	device_set_node(&dev->dev, acpi_fwnode_handle(adev));
 
 	ret = amba_device_add(dev, &iomem_resource);
+	put_device(dev->dev.parent);
 	if (ret) {
 		dev_err(&adev->dev, "%s(): amba_device_add() failed (%d)\n",
 		       __func__, ret);
-- 
2.53.0

