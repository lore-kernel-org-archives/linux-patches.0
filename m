Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873299;
	b=FauOY1sov81nhNHVB8kW5ViwX9tFGdzFlFVRoxlQmCpPo2/29cRrHqZaUdhaf/L5WQkQ
	 defGrpaZonQ5usvIwSmth9BR2OkadXLVpxCDU5eH2oFWtvHCuSnVyX0ZLPMzDYAt7NRGR
	 FC868sT+LlP5I0GdafZ9Jo0EuYBNERPtzsHhE/pnolovmwoq36UgnSDuiy1t8pMLm7xM+
	 XPnYbFYQJWu5CnA1gAi5/kNDidK+rJoDabWGWVM6NutS3ShUDiLRCKR77G372BsUK3hkY
	 QMqEPstIY0VY3IQpXzsxCXEQIzjzljR9wsU0HCinkFm4pmATFlWKc5PWqOH1OoheRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=J+rvpLhpKYuMQydSKk9RD9xdfleOTY+olUIuDQHqt6U=;
	b=Zuh8aTmzTfp8YBEFWzsM5d2BoSkfv7YJmQckiGw30e25LpL60/OqRjPNl5NO0zLPTIt3
	 4ixm8urAKQ2HkKI/AyVAJCLg8FKfMcSB2PDJJ+AXEaejoxt5Cv5yAXhquowu8CJq9m/kG
	 5ERaHRttMwjLyhw82uDs+ElshalMOTETH+DjBmOwAWmPIJBEehz458/kfSy61tfRu4/Qg
	 wGaoM0VZ/fFh9GZeRrAZo1/3E7p/PAAISm+/4R99YBRcoAg9tc7tBltR29Cf4gTmeiWmG
	 kq1g03ONemyMKptVhxMe9SsyYAXQl8VQ+mECgnhNW3lA97NN2zpgWBpniCaIexYxGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXh0vA1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C52A60A3807;
	Mon, 21 Dec 2026 17:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXh0vA1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA48C1F000D9;
	Mon, 21 Dec 2026 17:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873298;
	bh=J+rvpLhpKYuMQydSKk9RD9xdfleOTY+olUIuDQHqt6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXh0vA1V+J9fqFB6ePLUbU+ahNbeLRcNR1D13GPfKkFy7ya5EVkns3N4HE3lwypC+
	 RVeMrwC/zHkhmmw37sgLl3IMsZsMm1buA5T7YBw6zo/TnpURnI2CLc39yD0NZjP1UX
	 HfKuKXc1fgtm8WzNtUy+4de0nhjjgE/NXu/pZ1rMQAhVD0edgae9abwSvBl6/EfjLt
	 bYrtO1JFxjgshzUlaDq48LmGwU2OcwBZqNdDFY8x3VvJyww2aq8teaAH+FUi9KmvvS
	 1Jn2y/+fDiBKlJjpCaF45a5TywE1MM/QtIYLcViPtcN090UU/6l/9rWNa1k2+iIBn+
	 rgRZcglDQpKug==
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
Subject: [PATCH AUTOSEL 7.3] platform/x86: x86-android-tablets: Use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:49:30 -0500
Message-ID: <20261221171316.1184659-55-sashal@kernel.org>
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

[ Upstream commit 2058cd0f59caf475c8efad843b900a3119eb3a5c ]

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
Link: https://patch.msgid.link/3912360.MHq7AAxBmi@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `2058cd0f59ca` to the checked-out **Linux
v7.3.6** tree. The tablet probe dereferences a physical device before it
owns a reference to it. The patch acquires that reference under the same
mutex that protects device removal. It applies unchanged, and the
patched driver object builds with `CONFIG_X86_ANDROID_TABLETS=m`. I
verified the lifetime error in source. A crash on affected hardware
remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `platform/x86: x86-android-tablets`. The verb is “Use.”
The stated intent is to switch the tablet GPIO lookup to
`acpi_bus_get_primary_device()`. |
| 1.2 Tags | `Signed-off-by: Rafael J. Wysocki
<rafael.j.wysocki@intel.com>`. `Reviewed-by: Ilpo Järvinen
<ilpo.jarvinen@linux.intel.com>`. `Reviewed-by: Hans de Goede
<johannes.goede@oss.qualcomm.com>`. The fourth and final trailer is the
[Link to the submission](https://patch.msgid.link/3912360.MHq7AAxBmi@raf
ael.j.wysocki). |
| 1.3 Body | The author identifies a potential use-after-free if the
physical device is removed after the old helper drops
`physical_node_lock`. The message gives no affected version, crash
trace, reproducer, or observed user symptom. |
| 1.4 Hidden fix | The subject reads like an API migration. The body and
diff establish an independent bug fix: the caller needs a live physical
device between lookup and first use. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/platform/x86/x86-android-
tablets/core.c`, with two insertions and two deletions. Only
`gpio_secondary_fwnode_init()` changes. |
| 2.2 Before and after | The first edit removes the function-scope
`phys_dev` declaration. The second makes `phys_dev` local to each loop
iteration, initializes it with the reference-taking helper, and attaches
`__free(put_device)`. This is the normal GPIO setup path. A missing
physical device still returns `-ENODEV`. |
| 2.3 Mechanism | Both helpers select the same first entry under
`physical_node_lock`. The old helper returns its pointer without a
reference. The caller then runs `set_secondary_fwnode()`, which
dereferences `dev`, **before** its existing `get_device()` for teardown.
The new helper takes a reference while it still holds the mutex. |
| 2.4 Quality | The two references have distinct owners. The lookup
reference lasts through the iteration, including early return. The
existing reference passed to devres lasts until `gpio_secondary_unset()`
clears the fwnode and calls `put_device()`. If action registration
fails, `devm_add_action_or_reset()` invokes that cleanup immediately.
Both paths balance. |

### Phase 3 — Git history and prerequisites

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` identifies `dd519eb8f66e` as introducing the
borrowed physical-device lookup. It corrected an earlier bug where the
driver set the fwnode on the ACPI companion. Ancestry checks place it
after `v7.3-rc2`, in `v7.3-rc3`, and in local `HEAD`. |
| 3.2 `Fixes` target | The candidate has no `Fixes:` trailer. I
inspected the introducing commit from blame and checked its path history
through `HEAD`. There were no subsequent commits to this file in that
range. |
| 3.3 Related changes | `144113b0a70f` added the reference held for
teardown. `aab060ec969c` parameterized the node group, and
`7872c625cd83` added Crystal Cove support. The teardown reference is
acquired too late to protect the initial dereference introduced by
`dd519eb8f66e`. |
| 3.4 Author | `MAINTAINERS` lists Rafael J. Wysocki as ACPI maintainer.
His nearby platform/x86 commits include conversions of the Yoga Book
driver (`574799253d15`) and serdev helpers (`790b502a4b01`). Both
reviewers are listed x86 platform maintainers. |
| 3.5 Dependencies | `72530e1f72b0`, which introduced and exported
`acpi_bus_get_primary_device()`, is an ancestor of `HEAD`. The tablet
driver also already uses `__free(put_device)`. No prerequisite backport
is needed. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v1 08/17**, submitted September 21, 2026. Its revision search returned
only v1. The two direct review replies endorsed the patch. Neither
requested changes, raised an objection, or nominated it for stable.
[Original thread](https://lore.kernel.org/all/3912360.MHq7AAxBmi@rafael.
j.wysocki/) |
| 4.2 Reviewers | `b4 dig -w` confirmed that both platform maintainers,
`platform-driver-x86`, `linux-acpi`, and LKML were included. Ilpo
Järvinen and Hans de Goede each sent a `Reviewed-by`. [Ilpo’s review](ht
tps://lore.kernel.org/all/b5e7637d-e189-6ac7-6e47-
9f4a21aab2ca@linux.intel.com/) · [Hans’s review](https://lore.kernel.org
/all/e6d30881-c590-43db-8912-dbf03c459032@kernel.org/) |
| 4.3 Bug report | The commit link leads to the patch submission. The
retrieved correspondence provided no separate tablet crash report,
sanitizer finding, reproducer, or affected-user count. |
| 4.4 Series context | Patch 01/17 makes the ACPI bus header available
with `CONFIG_ACPI` disabled. That commit is absent locally, but this
driver explicitly depends on `ACPI`, and the local ACPI-enabled header
already exposes the helper. The isolated build confirmed that 08/17
works alone. The sibling conversions and final removal of the old API
are unnecessary for this backport. [Series cover letter](https://lore.ke
rnel.org/all/7995179.EvYhyI6sBW@rafael.j.wysocki/) |
| 4.5 Stable discussion | I found no stable-specific discussion in the
retrieved thread or indexed search results. Direct stable-archive
searches returned HTTP 403/404, so the existence of a separate stable
discussion remains unverified and carries no weight in the verdict. |

### Phase 5 — Code paths

| Step | Record: |
|---|---|
| 5.1 Changed function | `gpio_secondary_fwnode_init()` is the sole
modified function. |
| 5.2 Callers | `x86_android_tablet_probe()` has both call sites. One
handles the selected SoC GPIO group. The other handles Crystal Cove when
the board data requests it. |
| 5.3 Callees | `acpi_bus_find_device_by_name()` references the **ACPI
companion**. The subsequent physical lookup returns a distinct `struct
device`. `set_secondary_fwnode()` accesses that physical device, and
`gpio_secondary_unset()` later clears its secondary node and releases
the devres-held reference. |
| 5.4 Reachability | Module initialization creates the platform bundle
and invokes the probe. A DMI match and a configured GPIO group lead to
the lookup. On the removal side, ACPI platform removal can unregister
the physical device. `device_del()` reaches
`acpi_device_notify_remove()` and `acpi_unbind_one()`, which unlinks the
physical node under the same mutex and drops its binding reference.
Device unregistration can then release the object when its last
reference is dropped. I verified both paths in source. A direct
unprivileged trigger was not established. |
| 5.5 Similar patterns | Local `drivers/acpi/scan.c` already pairs
`acpi_bus_get_primary_device()` with `__free(put_device)`. The local
serdev helper has a separate borrowed lookup addressed by another series
patch. Object inspection confirmed that the changed GPIO function itself
calls the new helper. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The borrowed lookup is at line 421, the fwnode
dereference at line 427, and the later teardown reference at line 429.
[Local probe code](/home/sasha/linux-
cve/drivers/platform/x86/x86-android-tablets/core.c:421) |
| 6.2 Backport difficulty | **Clean apply.** The local `core.c` blob
matches the candidate’s parent exactly. `git apply --check --index`
passed. In a temporary source tree, I applied the patch, verified that
the resulting file matched the upstream postimage, and built the
composite `x86-android-tablets.o` with the driver enabled as a module. |
| 6.3 Alternative fix | File history, the current code, and a focused
history search found the earlier teardown-reference fix. The local code
still lacks a reference across lookup and first use. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by affected population. The changed
code belongs to the DMI-matched x86 Android tablet platform driver. The
patch changes one consumer of the ACPI API. |
| 7.2 Activity | The latest 20 commits under `x86-android-tablets`
include recent GPIO fwnode matching, Crystal Cove support, teardown
ownership, and the physical-device correction. This particular lookup
dates to the v7.3 release cycle. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_X86_ANDROID_TABLETS` with a
matching board and a Bay Trail, Cherryview, or optional Crystal Cove
GPIO node group. The local DMI and board tables identify Lenovo Yoga
Tablet 2 models as concrete examples. |
| 8.2 Trigger | Physical-device removal must overlap the brief interval
during tablet probe before the caller has a physical-device reference.
The code establishes the interval and removal path. Its frequency on
deployed tablets and unprivileged reachability are unverified. |
| 8.3 Severity | **HIGH, conditional on removal dropping the last
reference.** The probe can then access freed kernel memory while
assigning the secondary fwnode. No observed panic, exploitation, or data
loss was verified. |
| 8.4 Trade-off | The benefit is preventing that use-after-free on
affected systems. Regression risk is low: the patch selects the same
device, preserves the missing-device error, and balances the additional
reference without extending the mutex across fwnode setup. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the local lifetime
error, a removal path that can release the object, a two-line
replacement, an available helper, two maintainer reviews, and a
successful apply and build. The limiting evidence is the narrow probe-
time overlap and the absence of verified hardware incidence or runtime
testing. The source-level ownership error is sufficient to recommend the
fix.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Lock and reference ownership
verified on success and failure, two maintainer reviews, patched driver
compiled and linked into its composite object. Testing here was build-
only. |
| Fixes a real bug affecting users | **PASS** | A DMI-reachable probe
uses a physical-device pointer after lookup protection ends and before
taking a reference. |
| Important issue | **PASS** | Potential kernel use-after-free with a
concrete removal path. |
| Small and contained | **PASS** | Two insertions and two deletions in
one function. |
| No new feature or API | **PASS** | Uses a helper already exported by
v7.3.6. |
| Applies to the local tree | **PASS** | Exact preimage, clean apply,
and successful x86-64 driver-object build. |

**9.3 Record:** No exception category is needed. This is a device-
lifetime fix.

**9.4 Record:** Backport `2058cd0f59ca` unchanged to this checkout.

### Verification

- **Phase 1.** A file-limited subject search located the upstream
  commit. `git show` verified its author, subject, complete body, and
  four trailers.
- **Phase 2.** `git show --numstat`, the full diff, and `git diff
  --check` verified the scope. I read both lookup implementations,
  `get_device()`, `put_device()`, the scoped cleanup definition, the
  fwnode setter, and the devres failure path. [ACPI lookup
  implementations](/home/sasha/linux-cve/drivers/acpi/bus.c:778) ·
  [Fwnode setter](/home/sasha/linux-cve/drivers/base/core.c:5273) ·
  [Devres failure handling](/home/sasha/linux-
  cve/include/linux/device/devres.h:169)
- **Phase 3.** Line-limited blame, `git show`, path-limited file and
  author histories, and `git merge-base --is-ancestor` established the
  introducing commit, release-candidate boundary, helper prerequisite,
  and related changes. I checked the author and reviewer roles against
  the local maintainer entries. [ACPI maintainership](/home/sasha/linux-
  cve/MAINTAINERS:278) · [x86 platform
  maintainership](/home/sasha/linux-cve/MAINTAINERS:29629)
- **Phase 4.** I ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes,
  downloaded the 38-message lore mbox, and read the cover letter,
  submission, and direct replies. Some individual lookups returned 503,
  but the target messages were recovered. Broader stable-list searches
  remained inconclusive. [Archived series](https://lore.kernel.org/all/7
  995179.EvYhyI6sBW@rafael.j.wysocki/)
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and source
  inspection established the callers, initialization path, device-
  removal path, and sibling uses. [Probe and both call
  sites](/home/sasha/linux-cve/drivers/platform/x86/x86-android-
  tablets/core.c:470) · [ACPI platform removal](/home/sasha/linux-
  cve/drivers/acpi/acpi_platform.c:46) · [ACPI unlink and reference
  drop](/home/sasha/linux-cve/drivers/acpi/glue.c:324)
- **Phase 6.** `git describe`, the Makefile version, blob comparison,
  ancestry checks, and the indexed apply check verified the target. An
  isolated Kbuild run produced both `core.o` and `x86-android-
  tablets.o`. `objdump -dr` confirmed the new call inside
  `gpio_secondary_fwnode_init()`.
- **Phase 7.** I checked the driver Kconfig and Makefile, the DMI and
  board tables, and the latest 20 directory commits. [Driver
  dependencies](/home/sasha/linux-cve/drivers/platform/x86/x86-android-
  tablets/Kconfig:6) · [Example DMI entries](/home/sasha/linux-
  cve/drivers/platform/x86/x86-android-tablets/dmi.c:118) · [Board GPIO
  selection](/home/sasha/linux-cve/drivers/platform/x86/x86-android-
  tablets/lenovo.c:447)
- **Phase 8.** I checked lookup, unlink, unregister, final release, and
  the first dereference against the local source. These support the
  conditional severity. Hardware incidence, trigger frequency, an
  unprivileged trigger, and a runtime result remain **unverified**.
  [Platform-device release](/home/sasha/linux-
  cve/drivers/base/platform.c:597) · [Device
  unregistration](/home/sasha/linux-cve/drivers/base/core.c:4005)
- **Phase 9.** I read the local stable rules and checked the candidate’s
  mainline ancestry, size, ownership semantics, build result, and
  applicability against them. [Local stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7)

**YES**

 drivers/platform/x86/x86-android-tablets/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index cfff7f5eac5d7..2c262f117235b 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -390,7 +390,6 @@ static int gpio_secondary_fwnode_init(struct device *parent,
 {
 	const struct software_node *const *swnode;
 	struct fwnode_handle *fwnode;
-	struct device *phys_dev;
 	int ret;
 
 	if (!node_group)
@@ -418,7 +417,8 @@ static int gpio_secondary_fwnode_init(struct device *parent,
 		if (WARN_ON(!fwnode))
 			return -ENOENT;
 
-		phys_dev = acpi_get_first_physical_node(to_acpi_device(dev));
+		struct device *phys_dev __free(put_device) =
+				acpi_bus_get_primary_device(to_acpi_device(dev));
 		if (!phys_dev)
 			return dev_err_probe(parent, -ENODEV,
 					     "No physical device for ACPI GPIO dev: %pfwP\n",
-- 
2.53.0

