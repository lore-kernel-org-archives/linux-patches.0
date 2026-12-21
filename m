Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873328;
	b=Jylk+w48vboAbcGWQN1Ut7OSDVDi6GXzYMMSyS0JBBXKZaCcqCKvBUG5bboH8hPl7ct7
	 yGE571GCZsIQN71ud6Q1t7RZgzPn8Q+NBenVxNfoCkHWNHE26/NFI+c9iOQW/Il7l4Mas
	 ESo1OisbEV78thiv3tLhZojyXsUVzsgE5ABW5/9kkmZDzaYSRz3x50GF8uY57TnbfjKbw
	 Et3ECOGO7tgERiEsKKa2kAXbgmPPYambSllnK5pcUW9T9H6a3QE/ofTBITT95UNvZ5pD9
	 uY0hQEFSuZ3MbFSWyVuY7RyhwQN3Z5TrnVJw5YVianjasjweGE2ULnaY4czhjf/Nf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=49K/BD8YD00riaFBlytTVY0zUQ3zZhzOuFrqZZ07Qw8=;
	b=5Lnyw6jpALZsA/1wduvMLR80fh94PjLbyydQYwLhGwpLTi1KzvScWFOkb2DpWAXXuh0B
	 3MwNjEWBRtUnDmyT6Cp+KViGzqK94oFru/7z+EuwxG2gnMtE8qpY/A4IBQ0AKXUBlXfjn
	 bQLFukjBGNRlYY/8PluRkq5zdU9gOGTgNGnSbTEFehICKcJzCqqSQp+dll+1ivTkdQ0K0
	 n/moahXBYrmnsWhDfZ0grKvcANmPtq0y1B1OlwCQ5I7YB7Ib9TLD41CCZeYBH6iTqr+FS
	 L912c7jwKutMsb/mXnJCCw+RV77MBYvzWyM3G5FoeR4T0YckRbRK1u6UImEEgti0iQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpH6auVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79CA606F9C9;
	Mon, 21 Dec 2026 17:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpH6auVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989EC1F000DB;
	Mon, 21 Dec 2026 17:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873328;
	bh=49K/BD8YD00riaFBlytTVY0zUQ3zZhzOuFrqZZ07Qw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fpH6auVyH7oliE1f4iL90Adz1R3g7UPbMo+05+82Ewxj+zp7FiioPej8Jv5DAfQhC
	 t/Tw+WuHc5UL5oMNdr0X8U+0uTPDen5/ihJuW4kMP9rhafiopYE0RlPv98pNfIeO5L
	 khObMWkxYBnsCb3qm6H247pxYmKpltZShRSQYHKDg1+y5yJR7i55g0ecU42wiLkoJT
	 llrxOarDwgQEWW5a+zPeCVZBGzR53PrY6EPdwLqe1ygLQXPIlou8qmphOKFZXo7/kx
	 6T4e94yOnASOlksj+SxmT+RyFr0iP9Z/uvCNjMYZ56It1S7TdC18IFw6V/ndFdKlSs
	 R1bFV1mtrYN2A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jack Wu <jackbb_wu@compal.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: dell-dw5826e: Extend _DSM support to revision 0
Date: Mon, 21 Dec 2026 11:49:47 -0500
Message-ID: <20261221171316.1184659-72-sashal@kernel.org>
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

From: Jack Wu <jackbb_wu@compal.com>

[ Upstream commit 8252a2da810f876b4145aae967b84b234809b4a5 ]

The driver evaluates the PALC0001 _DSM with revision 1 only. Extend it
to also support firmware implementing revision 0, as found on Slate PTL
CS 14, Yukon PTL CSLW 14 and Yukon PTL 360 14.

The supported revision is detected once during probe. Revision 1 is
checked first so that existing systems keep their current behaviour, and
the accepted revision is then used for evaluating the reset _DSM.

Signed-off-by: Jack Wu <jackbb_wu@compal.com>
Link: https://patch.msgid.link/20260904-dw5826e-acpi-reset-add-revision-v1-1-1be7153c3453@compal.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: platform/x86: dell-dw5826e: Extend _DSM support to revision
0 (upstream 8252a2da810f8, in linux-next)

**Tree being decided:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6).

### Phase 1: Commit message
- **1.1** Subsystem `platform/x86: dell-dw5826e`. The verb is "Extend".
  The intent is to make the driver work on firmware that implements
  `_DSM` revision 0.
- **1.2** Tags: Signed-off-by Jack Wu (the driver author, Compal), one
  Link to the v1 submission, Reviewed-by and Signed-off-by from Ilpo
  Järvinen (pdx86 maintainer). There is no Fixes:, Reported-by:, Tested-
  by: or Cc: stable.
- **1.3** The driver only checks and evaluates the PALC0001 `_DSM` at
  revision 1. The BIOS on three Dell Panther Lake laptops (Slate PTL CS
  14, Yukon PTL CSLW 14, Yukon PTL 360 14) implements only revision 0.
  On those machines `acpi_check_dsm(..., 1, ...)` fails, probe returns
  -ENODEV, and the `wwan_reset` sysfs node never appears. Users then
  have no way to reset a frozen DW5826e modem.
- **1.4** This is not a hidden memory-safety fix. It is hardware
  enablement for an existing driver, closest in kind to a quirk or ID
  addition: the driver does not bind on specific shipping hardware.

### Phase 2: Diff
- **2.1** One file, +26/-4. It touches `trigger_palc_pldr()` and
  `palc_probe()` and adds a 1-field `struct palc_data` and a
  `palc_dsm_revs[] = {1, 0}` table.
- **2.2** Probe:
  - **Before:** it checks revision 1 only and returns -ENODEV otherwise.
  - **After:** it checks revision 1, then revision 0, and stores the
    first one that works in devm-allocated drvdata.

  The reset path:
  - **Before:** it hard-coded revision 1.
  - **After:** it uses `data->dsm_rev`.
- **2.3** Category (h), a hardware/firmware workaround: the driver now
  accepts an alternate `_DSM` revision.
- **2.4** The fix is correct and minimal.
  - Revision 1 is tried first, so systems that work today keep exactly
    the same behaviour.
  - `dev_get_drvdata()` in the store path cannot be NULL.
    `drivers/base/dd.c:707` runs probe before `device_add_groups(dev,
    drv->dev_groups)` at `:726`, so the attribute only exists after
    drvdata has been set.
  - Regression risk is very low.

### Phase 3: Git history
- **3.1/3.2** The code under change comes from 1ab843135a779 ("Add reset
  driver for DW5826e", in v7.2 via `platform-drivers-x86-v7.2-1`).
  39490ec6063d9 (the function index/bitmask fix) is also in this tree.
  There is no Fixes: tag to follow.
- **3.3** The file history in v7.3.6 is just those two commits. In
  linux-next the only later change is the treewide devm_kmalloc_obj
  conversion (4dd10fbbeb9c3), which this patch does not need.
- **3.4** The author wrote the driver and works for the platform vendor
  (Compal).
- **3.5** No prerequisites. `linux/array_size.h` and `linux/gfp_types.h`
  both exist in this tree.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds a single v1 at `20260904-dw5826e-acpi-reset-
  add-revision-v1-1-1be7153c3453@compal.com`, so the applied version is
  the only one.
- **4.2** It went to Hans de Goede, Ilpo, platform-driver-x86 and LKML.
  Ilpo applied it to review-ilpo-next with no objections. His reply says
  fixes are now mostly routed through for-next too, so the for-next
  routing says nothing either way.
- **4.3** No separate bug report.
- **4.4** Standalone single patch.
- **4.5** `lei q` on lore/stable for "dw5826e" returned nothing.

### Phase 5: Semantics
- `palc_probe()` runs on ACPI enumeration of PALC0001.
- `trigger_palc_pldr()` is reached from `wwan_reset_store()`, which is a
  root-writable sysfs file.
- `acpi_check_dsm()` (`drivers/acpi/utils.c:862`) evaluates function 0
  at the given revision and checks the mask, so probing revision 0 is a
  harmless query.
- I found no similar patterns elsewhere to compare against.

### Phase 6: This tree
- **6.1** The driver and the exact pre-image are present. The blob is
  64e6e9b1d7a03, matching the patch's `index` line.
- **6.2** `git apply --check` applies cleanly.
- **6.3** No other revision-0 handling exists in this tree.

### Phase 7: Subsystem
Peripheral: a Dell/Compal x86 platform driver, active in pdx86, with
`depends on ACPI`.

### Phase 8: Impact and risk
- **8.1** Owners of the three named Dell PTL laptops that have the
  DW5826e WWAN module.
- **8.2** The problem hits on every boot of those machines: the driver
  never binds.
- **8.3** It is a missing recovery mechanism, since a frozen modem needs
  a reboot instead of a sysfs reset. Severity is MEDIUM, functional
  only: no crash or corruption.
- **8.4** The benefit is real hardware enablement for currently shipping
  laptops. The risk is very low: 30 lines in one driver, and existing
  systems keep the same behaviour.

### Phase 9: Synthesis
**For backporting:**
- The driver exists in 7.3.y.
- The patch makes it work on named shipping hardware whose firmware uses
  revision 0, much like a quirk.
- It is tiny, applies cleanly and has no dependencies.
- It was reviewed by the maintainer.
- It cannot change behaviour on already-working systems.

**Against backporting:**
- It is not a crash or security fix.
- In form it adds a capability rather than fixing broken logic.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS (review plus the probe/groups ordering I
verified) |
| 2 | Real bug | PASS (driver fails to bind on real machines) |
| 3 | Important | Borderline, but this is a hardware-workaround class
where stable accepts lower severity |
| 4 | Small | PASS (+26/-4) |
| 5 | No new API | PASS (same sysfs ABI) |
| 6 | Applies | PASS |

**Exception category:** hardware/firmware quirk for an existing driver.

The benefit to users of those laptops is concrete, and the risk to
anyone else is essentially zero.

### Verification
- [Phase 1] Read the full upstream message of 8252a2da810f8 (`git
  show`): the tags listed above and no Fixes:/Cc: stable.
- [Phase 2] Read the current driver in the tree. Confirmed the store
  attribute comes from `.dev_groups`, and that `dd.c` calls probe (line
  707) before `device_add_groups` (line 726), so drvdata is set first.
- [Phase 2] Read `acpi_check_dsm()` at `drivers/acpi/utils.c:862`: it
  evaluates function 0 at the given revision.
- [Phase 3] `git describe --contains`: 1ab843135a779 is in `platform-
  drivers-x86-v7.2-1~66` and 39490ec6063d9 in `platform-
  drivers-x86-v7.2-4`. Both are in v7.3.6.
- [Phase 3] `git log linux-next/master -- file`: the only later change
  is the treewide devm conversion, which is not needed.
- [Phase 3] `ls include/linux/array_size.h include/linux/gfp_types.h`:
  both present.
- [Phase 4] `b4 dig -a`: single v1. `b4 dig -m`: the thread is the patch
  plus Ilpo's b4-ty applying it to review-ilpo-next, with no concerns
  raised.
- [Phase 4] `lei q` on stable for "dw5826e": no results.
- [Phase 6] `git rev-parse HEAD:file` gives 64e6e9b1d7a03, matching the
  patch's pre-image. `git apply --check` is clean. `merge-base --is-
  ancestor` confirms it is not already in the tree.
- [Phase 7] Kconfig: `DELL_DW5826E_RESET`, tristate, `depends on ACPI`.
- UNVERIFIED: that these three laptop models are actually running 7.3.y
  kernels, and the commit message's claim about their firmware (I have
  no DSDT to check).

**YES**

 .../platform/x86/dell/dell-dw5826e-reset.c    | 30 ++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/dell/dell-dw5826e-reset.c b/drivers/platform/x86/dell/dell-dw5826e-reset.c
index 64e6e9b1d7a03..c72c243b460ed 100644
--- a/drivers/platform/x86/dell/dell-dw5826e-reset.c
+++ b/drivers/platform/x86/dell/dell-dw5826e-reset.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/array_size.h>
 #include <linux/bits.h>
 #include <linux/device.h>
+#include <linux/gfp_types.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/types.h>
@@ -15,15 +17,23 @@
 
 #define PALC_DSM_FN_TRIGGER_PLDR    1
 
+static const u64 palc_dsm_revs[] = { 1, 0 };
+
 static guid_t palc_dsm_guid =
 	GUID_INIT(0x5a1a4bba, 0x8006, 0x487e, 0xbe, 0x0a, 0xac, 0xf5, 0xd8, 0xfd, 0xfe, 0x59);
 
+struct palc_data {
+	u64 dsm_rev;
+};
+
 static int trigger_palc_pldr(struct device *dev, acpi_handle handle)
 {
+	struct palc_data *data = dev_get_drvdata(dev);
 	union acpi_object *obj;
 	int ret = 0;
 
-	obj = acpi_evaluate_dsm(handle, &palc_dsm_guid, 1, PALC_DSM_FN_TRIGGER_PLDR, NULL);
+	obj = acpi_evaluate_dsm(handle, &palc_dsm_guid, data->dsm_rev,
+				PALC_DSM_FN_TRIGGER_PLDR, NULL);
 	if (!obj) {
 		dev_err(dev, "Failed to evaluate _DSM\n");
 		return -EIO;
@@ -60,16 +70,28 @@ ATTRIBUTE_GROUPS(palc);
 
 static int palc_probe(struct platform_device *pdev)
 {
+	struct palc_data *data;
 	acpi_handle handle;
+	unsigned int i;
 
 	handle = ACPI_HANDLE(&pdev->dev);
 	if (!handle)
 		return -ENODEV;
 
-	if (!acpi_check_dsm(handle, &palc_dsm_guid, 1, BIT(PALC_DSM_FN_TRIGGER_PLDR)))
-		return -ENODEV;
+	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(palc_dsm_revs); i++) {
+		if (acpi_check_dsm(handle, &palc_dsm_guid, palc_dsm_revs[i],
+				   BIT(PALC_DSM_FN_TRIGGER_PLDR))) {
+			data->dsm_rev = palc_dsm_revs[i];
+			platform_set_drvdata(pdev, data);
+			return 0;
+		}
+	}
 
-	return 0;
+	return -ENODEV;
 }
 
 static const struct acpi_device_id palc_acpi_ids[] = {
-- 
2.53.0

