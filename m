Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873840;
	b=KUMXhrViR0ENGIsMi+hUgaGbL3bkqgEIr30H+MUzGdXUE/MgFUZPFyttcT3FMiSLPECY
	 CBTKKeDJMUBKnRattiBUc1QF3QGJRFEwfUqG8mM3UPx3fJQmJ3gjP0AgOekWREfMqx0eO
	 G5ueXlJt2/LD4R9klrtFdUFr3kG9h5Soln1AS4CnTQvIeX3lThY38KiewqqJMzfO6jPCL
	 Lco3SOseCl6UVMm4J2aGMIpiFsPsrNWNkoLVJatnJQlVgd5/1ut1ktNZBzB8gwRCA2W2o
	 0USl6L8u2jmh97z8HSis+I73ZN4ITYpTyOL4eQPzRb/p6FCxUCnrjUKMe1eD0L/w8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=x66nntQviUQltONhbSlGqi8WLFhWdK4Z75lqQH7owTo=;
	b=Mkc1LW0Bt8WTUeuF/FpXxyIzcZ6Tq5Zo4sNWHObGdMcEiCanwD6Ayw1fmvYSYq6dbD0H
	 ChPnEzILNe7or/txpOJfzZAgvsVxQH+VVv/4Fn9LcFMc+uaiItD9JNKPOOb8Q0Dd1bel2
	 QLpI8D1Ii0xqs5gWDGLy/BbtPGVTIn+8i/g75FtuSI/qovCqQPU5/XRlkZUlQ17V4KzyR
	 DCL5LJmNtoNqOZS/oMCtmk8ZtH4yrnHpl6J/HZtk4nWd8nJMqAX/RyhSHAzpx3yJ32Bon
	 YcOCyFikgcIziZVqbyAZAXf9TcJ2moRjf9PvhtCq/+yQJxjqIpU1wu6/AUf8R4i4KQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C80dLyNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC2606A33A;
	Mon, 21 Dec 2026 17:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C80dLyNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4951F00AE7;
	Mon, 21 Dec 2026 17:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873840;
	bh=x66nntQviUQltONhbSlGqi8WLFhWdK4Z75lqQH7owTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C80dLyNoGPWLCt8gTlQmhVo8psPnoXXPCnmUKUqItKUMZ75kpMROfTPcKrpSKJV/0
	 s2D+xTZZO4bE2095c5lYu15PEhMa1Orcjd8IMaz4/h8uK2wNEuYJcP0KG5aJIf69lv
	 CJsN3AWiEjYc9sR6r5FlpuWABAPKpBTZB6u4OWs1mkYXRUPi9ZUVb4w3/G5zDRfUT4
	 NVaMfz1+MJGBQ8Hnbus1Bu/PX0s2Ed4t5sRp6Av3szCmLkZwrXIG26zzTL/pDEiRvw
	 +dI0Fa9PRODChkqdDvTMNVWoHOTySHc1sRlOMN/L3wWZ+u+MkoOWznEnsCMAgJUTWh
	 BgEPHu24vibDA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Artem Maksimov <okuroshioffc@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: hp-bioscfg: Support allocating large number of BIOS vars
Date: Mon, 21 Dec 2026 11:54:26 -0500
Message-ID: <20261221171316.1184659-351-sashal@kernel.org>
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

From: Artem Maksimov <okuroshioffc@gmail.com>

[ Upstream commit ae53bb89b9703e2a691651368411988782e9b1a7 ]

On HP systems with a large number of BIOS attribute instances, the
kzalloc_objs() allocation in hp_alloc_ordered_list_data() and
hp_alloc_string_data() can fail when physical memory is fragmented,
leaving the driver unable to register those attributes.

The same failure mode was already fixed for enumeration_data in
hp_alloc_enumeration_data() by commit 916727cfdb72 ("platform/x86:
hp-bioscfg: Support allocations of larger data"), reported on HP
Z2 Tower G9 and Z4 G5 Workstation systems:

  https://bugs.debian.org/1127612

order-list-attributes.c and string-attributes.c use the identical
allocation pattern and are still affected. Apply the same fix: fall back
to kvzalloc_objs()/kvfree() instead of kzalloc_objs()/kfree(), and
return -EINVAL early when the instance count is zero.

Link: https://bugs.debian.org/1127612
Signed-off-by: Artem Maksimov <okuroshioffc@gmail.com>
Link: https://patch.msgid.link/20260925194454.6850-1-okuroshioffc@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: platform/x86: hp-bioscfg: Support allocating large number
of BIOS vars

The local tree is **v7.3.6** (Makefile 7.3.6). Upstream this is
`ae53bb89b9703` in linux-next, applied by Ilpo through review-ilpo-next
/ for-next.

### Phase 1: Commit message
- **1.1 Subject.** Subsystem: `platform/x86: hp-bioscfg`. Verb:
  "Support". The real intent is to stop a large allocation from failing
  at module init. Record: hp-bioscfg; "support"; switch two
  `kzalloc_objs()` allocations to `kvzalloc_objs()` so the string and
  ordered-list attributes still register.
- **1.2 Tags.** Link: bugs.debian.org/1127612. Link: patch.msgid
  20260925194454.6850-1-okuroshioffc@gmail.com. Reviewed-by and Signed-
  off-by from Ilpo Järvinen, the pdx86 maintainer. SoB from the author,
  Artem Maksimov. There is no Reported-by, Tested-by, Fixes: or Cc:
  stable.
- **1.3 Body.** The array allocation in `hp_alloc_ordered_list_data()`
  and `hp_alloc_string_data()` can fail on fragmented memory. When it
  does, the driver cannot register that whole class of BIOS attributes.
  The message points to sibling fix 916727cfdb72, which fixed the same
  pattern for `enumeration_data` after the Debian report on HP Z2 Tower
  G9 and Z4 G5.
- **1.4 Hidden fix?** Record: yes. Despite the "Support" wording, this
  fixes an allocation failure that drops functionality, and it is the
  same class as a sibling fix that was tagged for stable.

### Phase 2: Diff
- **2.1** Two files, +16/-6. `hp_alloc_ordered_list_data()`,
  `hp_exit_ordered_list_attributes()`, `hp_alloc_string_data()` and
  `hp_exit_string_attributes()` change. Single driver, surgical.
- **2.2**
  - Alloc: `kzalloc_objs` becomes `kvzalloc_objs`, plus an early
    `-EINVAL` when the count is 0.
  - Exit: `kfree` becomes `kvfree`.
  - Before the change, a count of 0 gave `ZERO_SIZE_PTR`, and the caller
    then got `-ENODEV` from `hp_get_wmiobj_pointer()`. After it, the
    caller gets `-EINVAL`. `hp_init()` only `pr_debug`s that error, so
    nothing visible changes.
- **2.3 Category.** Allocation failure / robustness, the "large kmalloc
  → kvmalloc" pattern. From the `bioscfg.h` layouts (computed by hand,
  no pahole), `common_data` is about 11.3 KB:
  - `string_data` is about 12.3 KB per instance.
  - `ordered_list_data` is about 20.5 KB per instance (it adds
    `elements[16][512]`).
  - So 3 or more string instances, or 2 or more ordered-list instances,
    already need an order-4 kmalloc. Typical counts need order 5–6.
    These allocations are above `PAGE_ALLOC_COSTLY_ORDER` and fail
    readily on fragmented memory. When they fail you get an allocation-
    failure splat and the whole attribute class is missing from
    `/sys/class/firmware-attributes`.
- **2.4 Quality.** Obviously correct: `kvfree()` handles both kmalloc
  and vmalloc memory. The arrays are only touched by the CPU (strscpy
  and sysfs), with no DMA or `virt_to_phys`, so vmalloc backing is safe.
  Regression risk is negligible.

### Phase 3: Git history
- **3.1 Blame.** The allocation lines come from 4b2672ec71a3b4 and
  e6c7b3e1555969 (Jorge Lopez, June 2023, the v6.6 driver introduction).
  They were later converted to `kzalloc_objs` by 69050f8d6d075 and
  189f164e573e1, both in this tree.
- **3.2 Fixes:** there is no tag. The sibling 916727cfdb72 has `Fixes:
  6b2770bfd6f92` and `Cc: stable`, and it is in this tree (`merge-base
  --is-ancestor` passes). In this tree `enum-attributes.c` already uses
  `kvzalloc_objs`, the `!count` early return and `kvfree`.
- **3.3** Recent file history is a run of hp-bioscfg hardening fixes,
  all present. This commit stands alone and is not part of a series.
- **3.4** The author has no other commits under `drivers/platform/x86`
  in linux-next. The maintainer reviewed the patch.
- **3.5 Dependencies.** Only the `kvzalloc_objs` macro, which exists
  here (`include/linux/slab.h:1173`). `git apply --check` succeeds
  cleanly; hunk 2 lands at a 48-line offset in both files.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` found three postings: 2026-09-23 "Support
  allocations of larger data", 2026-09-24 "support large bios data", and
  2026-09-25 "Support allocation bios vars", which is the applied one.
  The final version only adds the explanation and the Debian reference.
  The code is unchanged from the earlier postings, as far as the fetched
  threads show.
- **4.2** Ilpo's only reply is the b4 "applied to review-ilpo-next"
  thank-you. There were no objections, no NAK and no stable discussion.
- **4.3 Debian bug 1127612.** It reports a WARN at
  `mm/page_alloc.c:4802` (order > MAX_PAGE_ORDER) on 6.12.69 when
  hp_bioscfg loads, caused by the enumeration array (>200 instances ×
  ~20 KB). Workaround: blacklist the module. That report is about
  enumeration. It does not cite string or ordered-list failures.
- **4.4/4.5** It is a single patch. A lore search found no stable-list
  discussion, and it is not in ~/stable-queue.

### Phase 5: Semantics
- **5.1–5.4** Call chain: `hp_init()` (module init, autoloaded on HP
  systems with the BIOS WMI GUIDs) → `hp_init_bios_attributes()` →
  `hp_alloc_attributes_data()` →
  `hp_alloc_{string,ordered_list}_data()`. This runs once per module
  load, so it is not a hot path. If the alloc fails,
  `hp_init_bios_attributes()` returns early and `hp_init()` only logs at
  debug level, so the attributes silently disappear. A zero count is
  harmless either way, because `wmi_instance_count` and
  `wmidev_block_query` bound the instance loop consistently.
- **5.5** `int-attributes.c` and `passwdobj-attributes.c` still use
  `kzalloc_objs`. The upstream fix doesn't cover them, so they are left
  as they are.

### Phase 6: Local tree
- **6.1** The buggy code is present in 7.3.6 and has been there since
  v6.6.
- **6.2** Applies cleanly with an offset only.
- **6.3** The enumeration sibling fix is already here. Nothing for
  string or ordered-list is.

### Phase 7: Subsystem
- **7.1** PERIPHERAL, but on a widely deployed platform: HP business
  desktops, workstations and laptops, where the module autoloads.
- **7.2** Actively maintained, with many recent hp-bioscfg fixes in
  7.3.y.

### Phase 8: Impact and risk
- **8.1** Affects HP systems with BIOS WMI attributes.
- **8.2** Triggered by an order-4 to order-6 kmalloc failing at module
  load. This is more likely with a later modprobe or reload on a long-
  running, fragmented system than at early boot. It is not user-
  triggerable in a security sense.
- **8.3** Severity MEDIUM: an allocation-failure warning splat plus loss
  of the string and ordered-list firmware-attribute sysfs interfaces
  (for example, boot order). No crash.
- **8.4** Benefit is moderate. Risk is very low: 16 lines, a well-
  understood kv* conversion that copies the sibling fix the maintainer
  already tagged for stable.

### Phase 9: Synthesis
- **For:** it is the same failure mode and the same fix as 916727cfdb72,
  which was `Cc: stable` and is already in this tree. It is trivial,
  obviously correct, maintainer-reviewed and applies cleanly. The
  allocations are genuinely high-order (≥ order 4), and the failure
  removes user-facing functionality.
- **Against:** no specific report for string or ordered-list failures.
  The Debian report was about enumeration, and string or ordered-list
  counts large enough to exceed MAX_PAGE_ORDER are unlikely. It went
  through for-next, not fixes.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS, though only for the fragmentation case.
  3. Importance: PASS (moderate). It is lost functionality and a
     warning, not a crash.
  4. Small: PASS.
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** none. It falls in the "large allocation →
  kvmalloc" robustness pattern that stable routinely takes.

The fix has near-zero risk. It finishes, for the two remaining large-
struct arrays, a fix that was already judged stable-worthy and is
already in this tree.

### Verification
- [Phase 1] Read the upstream commit `ae53bb89b9703` in linux-
  next/master: tags as listed, no Fixes: or Cc: stable.
- [Phase 2] Read the diff: alloc/free conversion plus the zero-count
  early return. Struct sizes computed by hand from `bioscfg.h` (string ≈
  12.3 KB, ordered_list ≈ 20.5 KB per instance).
- [Phase 3] `git blame`: lines from 4b2672ec71a3b4 and e6c7b3e1555969
  (2023, v6.6), later the kmalloc_obj conversions. `merge-base --is-
  ancestor 916727cfdb72 HEAD` passes, and `git show` confirms it carries
  Cc: stable and the same pattern.
- [Phase 3] `git apply --check` of the upstream diff on v7.3.6 succeeds
  (offset 48 on hunk 2). `kvzalloc_objs` is defined at
  `include/linux/slab.h:1173`.
- [Phase 4] `b4 dig -a`: three postings; the 2026-09-25 one was applied.
  The lei-fetched threads show only Ilpo's applied reply, with no
  concerns.
- [Phase 4] Debian bug mbox: the WARN at page_alloc.c:4802 comes from
  the enumeration array exceeding MAX_PAGE_ORDER; workaround is
  blacklisting hp_bioscfg.
- [Phase 4] lei search plus `grep` of ~/stable-queue: no prior stable
  discussion or queueing.
- [Phase 5] Read `hp_init()`, `hp_init_bios_attributes()` and
  `hp_get_instance_count()`: the failure only `pr_debug`s and the
  attributes go missing. Zero count is benign before and after.
- UNVERIFIED: real-world string or ordered-list instance counts on HP
  machines, and whether anyone actually hit this failure for those two
  types. The commit cites no specific report.

**YES**

 .../x86/hp/hp-bioscfg/order-list-attributes.c         | 11 ++++++++---
 .../platform/x86/hp/hp-bioscfg/string-attributes.c    | 11 ++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
index 5bf8d40bdf816..80ac15435a187 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
@@ -98,8 +98,13 @@ int hp_alloc_ordered_list_data(void)
 {
 	bioscfg_drv.ordered_list_instances_count =
 		hp_get_instance_count(HP_WMI_BIOS_ORDERED_LIST_GUID);
-	bioscfg_drv.ordered_list_data = kzalloc_objs(*bioscfg_drv.ordered_list_data,
-						     bioscfg_drv.ordered_list_instances_count);
+
+	if (!bioscfg_drv.ordered_list_instances_count)
+		return -EINVAL;
+	bioscfg_drv.ordered_list_data =
+			kvzalloc_objs(*bioscfg_drv.ordered_list_data,
+						bioscfg_drv.ordered_list_instances_count);
+
 	if (!bioscfg_drv.ordered_list_data) {
 		bioscfg_drv.ordered_list_instances_count = 0;
 		return -ENOMEM;
@@ -438,6 +443,6 @@ void hp_exit_ordered_list_attributes(void)
 	}
 	bioscfg_drv.ordered_list_instances_count = 0;
 
-	kfree(bioscfg_drv.ordered_list_data);
+	kvfree(bioscfg_drv.ordered_list_data);
 	bioscfg_drv.ordered_list_data = NULL;
 }
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index f3dfba270f7e8..095201004d87b 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
@@ -101,8 +101,13 @@ static const struct attribute_group string_attr_group = {
 int hp_alloc_string_data(void)
 {
 	bioscfg_drv.string_instances_count = hp_get_instance_count(HP_WMI_BIOS_STRING_GUID);
-	bioscfg_drv.string_data = kzalloc_objs(*bioscfg_drv.string_data,
-					       bioscfg_drv.string_instances_count);
+
+	if (!bioscfg_drv.string_instances_count)
+		return -EINVAL;
+	bioscfg_drv.string_data =
+			kvzalloc_objs(*bioscfg_drv.string_data,
+					bioscfg_drv.string_instances_count);
+
 	if (!bioscfg_drv.string_data) {
 		bioscfg_drv.string_instances_count = 0;
 		return -ENOMEM;
@@ -390,6 +395,6 @@ void hp_exit_string_attributes(void)
 	}
 	bioscfg_drv.string_instances_count = 0;
 
-	kfree(bioscfg_drv.string_data);
+	kvfree(bioscfg_drv.string_data);
 	bioscfg_drv.string_data = NULL;
 }
-- 
2.53.0

