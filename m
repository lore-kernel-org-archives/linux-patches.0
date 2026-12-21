Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874769;
	b=rQZtPdN7O57/xB4C4IW8Srxq7as4VZ2C1u35OaXaBQzeJovJvObcbfAEGJT6f5mc2tZd
	 wrB5Tli2Ejgv5xxp26v4a9fz+O3zKXa+fIy/x5KgfRczp07JU81JgdpPRnTF1v2J67w1M
	 JzXZOZaq/QhZ/GyEI4X12mK5fKA9Ir5bms1rQoYrERbxFAynSTbgiwrso5ZZvmbjGrp2j
	 caHkbKCHwHN0Kzwc1qK3O/aH8O2dl8q4HoZA9PsmSSTdV/WxvskfM6FhL/mYjKxpzVipM
	 RJtPgLi3ss3vGnSQW3BFiTdsPuGt7HVHIaoorYFR3qYOD6kZTfc+Ru/XmWV7Ntjd8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=piil6UyLLqMWOruphW6YhjVGsg/cP4ieG23d6BiscG4=;
	b=tIfyT1NbQZx4VXDzbtqCa233GybHD5BFp0YXRwgMmYu7XfW9h8qUeoKAPV7FkYljIKP3
	 HEeXnyTohMfExlpQ7p6vdEwsZfrL++sv6DWgRuQo+n7/jTk+Sp5YkjFnAiptO2xG0Hghj
	 X394slic0ZzvtuHq+6mesMJqbwCVoFkNhgwAZFvUfoi6rEej85YaDlcdB3xsBk1wZOw58
	 UzyNMWGrNU117TIrj59vpgeCVCg51FPnv/tLpzS7mXfI+80OlSUFmxwJ2qLFemV23eWrl
	 FnmjmK/fTNE7RGDvCl6ULHIp0p7b1kTQpV51pPhTtZeavURIyuS+AVmsWbeEo8WcxXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDZXhoF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6E1606B9BF;
	Mon, 21 Dec 2026 17:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDZXhoF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD31F1F000E4;
	Mon, 21 Dec 2026 17:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874769;
	bh=piil6UyLLqMWOruphW6YhjVGsg/cP4ieG23d6BiscG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iDZXhoF5TB3fMkNqFJW5RfMs3l8oP2NhH8i+83VYFF6q97ihmt09FeTK1tyknv4Kb
	 jtb7ewRUmfvAMM0rIO28V+d+vM3fruThgWlNLY5jPeTRl8Wfs39+1RKnvWHmeeWABg
	 aHni2pRPqjzHuvb/XAnjJuDr7VqBI19PSb64jeHVK25HwElDW/YrsQsdtgdQxVb0nw
	 P7tJ+mJfFa5VfUCoYJHk6k32gRNBomeCwps+NkmesZm6OSLdKse14tv9nvtnM/Sj+f
	 1qB8yc6WfJl0Wsn+mgXuc68yqSRJXXnJrv28RNNHa4FctWwVYZGZe6PwLT6EQX99e3
	 maD4XzPD6ecsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Justin Chen <justin.chen@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	justinpopo6@gmail.com,
	alcooperx@gmail.com,
	kishon@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [PATCH AUTOSEL 7.3-6.6] phy: broadcom: brcm-usb: unwind late probe failures
Date: Mon, 21 Dec 2026 12:02:46 -0500
Message-ID: <20261221171316.1184659-851-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit 21cddea2dd1f1b32f0800c119d98375533ca17e4 ]

brcm_usb_phy_probe() registers a PM notifier and may create a sysfs group
before registering the OF PHY provider. If provider registration fails,
probe returns the error with those resources still active.

Track which optional resources were installed and remove them on the late
provider-registration failure path. Use the same state in remove() so
cleanup matches probe progress.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Justin Chen <justin.chen@broadcom.com>
Link: https://patch.msgid.link/20260615070123.51155-1-pengpeng@iscas.ac.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `21cddea2dd1f1` to the checked-out Linux v7.3.6 tree.** If OF
PHY provider registration fails, the driver core frees the Broadcom
driver’s private data while its embedded PM notifier can still be
registered. A later system sleep notification can therefore access freed
memory. The patch closes that lifetime gap, applies to the exact local
source, and compiled for ARM64. [Local driver](/home/sasha/linux-
cve/drivers/phy/broadcom/phy-brcm-usb.c:547) · [Driver-core failure
path](/home/sasha/linux-cve/drivers/base/dd.c:707)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `phy: broadcom: brcm-usb`. The verb is
**unwind**. The stated intent is to release resources acquired before a
late probe failure. |
| 1.2 Tags | `Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>` ·
`Reviewed-by: Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com>` · `Reviewed-by: Justin Chen
<justin.chen@broadcom.com>` · `Signed-off-by: Vinod Koul
<vkoul@kernel.org>`. The only other trailer is the `Link:` to the
[original submission](https://patch.msgid.link/20260615070123.51155-1-
pengpeng@iscas.ac.cn). |
| 1.3 Body | The author identifies two resources that outlive failed
probe: the PM notifier and any successfully created sysfs group. The
message gives the failing operation and its ordering. It contains no
crash trace, affected-version claim, reproducer, or field report. |
| 1.4 Hidden fix | The missing cleanup is explicit. The more serious
consequence, a dangling notifier in a global callback chain, follows
from the local code. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/phy/broadcom/phy-brcm-usb.c`, with
**25 insertions and 4 deletions**. It changes the private
`brcm_usb_phy_data` structure, `brcm_usb_phy_probe()`, and
`brcm_usb_phy_remove()`. |
| 2.2 Before and after | **Private state:** two flags start false
because probe uses `devm_kzalloc()`. **Notifier registration:** probe
now checks the result, warns on error, and records success. **Sysfs
creation:** probe records success and retains the existing warning on
error. **Provider registration:** success returns zero. Failure removes
the recorded sysfs group, unregisters the recorded notifier, and returns
the original provider error. **Normal removal:** the same flags govern
both releases. |
| 2.3 Mechanism | This fixes an error-path resource leak with a use-
after-free consequence. The notifier is embedded in the managed
allocation. The sysfs handlers separately fetch and dereference driver
data, which the core clears after releasing managed resources. [PM
callback](/home/sasha/linux-cve/drivers/phy/broadcom/phy-brcm-usb.c:81)
· [Sysfs handler](/home/sasha/linux-cve/drivers/phy/broadcom/phy-brcm-
usb.c:226) · [Core cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)
|
| 2.4 Quality | The cleanup runs while private state is still valid and
releases the two resources in reverse acquisition order. With
`CONFIG_PM_SLEEP` disabled, both notifier helpers are matching no-ops.
The change adds no lock, public interface, or hardware-programming
operation. [PM helper definitions](/home/sasha/linux-
cve/include/linux/suspend.h:489) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `415060b21f318` introduced sysfs creation before provider
registration. It first appears in the v4.15 release cycle.
`42fed57046fc7` introduced the PM notifier and its remove-only
unregister. It first appears in v5.17-rc4. Both commits are ancestors of
local `HEAD`. |
| 3.2 Fixes trailer | There is no `Fixes:` trailer. Blame and the
introducing diffs independently identify both origins. |
| 3.3 File history | `d9e100829fca6` added sysfs removal on normal
driver removal. Its diff leaves the provider-error return untouched.
More recent changes include the platform remove-callback conversion,
BCM74110 support, and module-alias removal. The candidate is standalone.
|
| 3.4 Author | Pengpeng Hou is a PHY contributor. Author-filtered
upstream history also shows Samsung and StarFive PHY error-handling
fixes. The local maintainer entry names Justin Chen and Al Cooper for
this driver. [Driver maintainers](/home/sasha/linux-
cve/MAINTAINERS:5419) |
| 3.5 Prerequisites | The candidate uses registration and removal APIs
already present in the checkout. The local file matches the candidate’s
parent blob exactly. No prerequisite cherry-pick or adaptation is
required. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch ID. Its
revision search found one v1 submission. Justin Chen and Manivannan
Sadhasivam reviewed it, and Vinod Koul acknowledged applying it
upstream. The five-message thread contains no NAK or stable nomination.
An automated review raised two **pre-existing** issues: the shared sysfs
attribute array and clock handling on earlier initialization errors.
[Original patch](https://lists.openwall.net/linux-kernel/2026/06/15/451)
· [Reviewer reply](https://lists.openwall.net/linux-
kernel/2026/09/08/748) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/13/425) |
| 4.2 Recipients | `b4 dig -w` identified both Broadcom driver
maintainers, the Broadcom review list, Vinod Koul, Neil Armstrong,
`linux-phy`, `linux-kernel`, and the author. Justin Chen is a listed
driver maintainer. Manivannan Sadhasivam is a listed generic PHY
reviewer. [PHY maintainers](/home/sasha/linux-cve/MAINTAINERS:10996) |
| 4.3 Bug report | The linked message is the patch submission. The
retrieved thread contains no separate reporter, sanitizer result,
hardware test, or count of affected users. |
| 4.4 Series | The maintainer identified the submission as 1/1. Hou
posted a similar fix for a TI PHY the same day in a separate submission
touching a different driver. [TI
submission](https://lists.openwall.net/linux-kernel/2026/06/15/456) |
| 4.5 Stable discussion | I found no independent stable-specific
discussion in the indexed results. Direct stable-archive queries
returned HTTP 403, including on retry, so the wider archive history is
**unverified**. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two modified functions are `brcm_usb_phy_probe()`
and `brcm_usb_phy_remove()`. The existing `brcm_pm_notifier()` and sysfs
handlers establish the lifetime requirements. |
| 5.2 Callers | The platform driver installs the two functions as
`.probe` and `.remove`. `platform_probe()` invokes the former during
binding. `platform_remove()` invokes the latter during removal. A driver
probe error branches past `device_remove()` in `really_probe()`.
[Platform callbacks](/home/sasha/linux-cve/drivers/base/platform.c:1481)
· [Probe error handling](/home/sasha/linux-cve/drivers/base/dd.c:764) |
| 5.3 Callees | `__devm_of_phy_provider_register()` can return `-ENOMEM`
from its devres allocation or the underlying provider allocation.
`register_pm_notifier()` links the embedded block into the blocking PM
chain. `unregister_pm_notifier()` removes it. `sysfs_remove_group()`
removes entries described by the attribute group. [PHY
provider](/home/sasha/linux-cve/drivers/phy/phy-core.c:1223) · [PM
chain](/home/sasha/linux-cve/kernel/power/main.c:156) · [Sysfs
removal](/home/sasha/linux-cve/fs/sysfs/group.c:310) |
| 5.4 Reachability | Failed binding reaches `device_unbind_cleanup()`,
which releases devres and clears driver data. A subsequent system sleep
transition traverses the PM chain. Separately, a surviving mode
attribute exposes a userspace read callback that expects valid driver
data. These paths establish the consequences by code inspection.
[Suspend notification](/home/sasha/linux-cve/kernel/power/suspend.c:376)
· [Attribute callback](/home/sasha/linux-cve/drivers/phy/broadcom/phy-
brcm-usb.c:226) |
| 5.5 Similar patterns | A scoped search found this PM-notifier/sysfs
registration pair only in this driver under `drivers/phy/broadcom/`. The
relevant historical parallel is the same driver’s normal-unbind fix,
`d9e100829fca6`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. The checked-out probe returns
`PTR_ERR_OR_ZERO(phy_provider)` directly. Both explicit releases are in
`.remove()`. [Local probe return and removal](/home/sasha/linux-
cve/drivers/phy/broadcom/phy-brcm-usb.c:583) |
| 6.2 Backport difficulty | **Clean apply.** The local preimage is
`59d756a10d6cb`. `git apply --check` passed, and applying the diff to a
temporary copy produced the exact candidate postimage `e606db489698a`.
The patched driver object compiled with ARM64 defconfig and the Broadcom
USB PHY enabled. |
| 6.3 Equivalent fix | The normal-unbind sysfs fix is present. File
history, the current probe body, and the exact preimage confirm that the
late-error cleanup is still missing. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL, platform-specific.** This is the
Broadcom STB USB PHY driver. Its Kconfig entry identifies it as required
by the corresponding XHCI, EHCI, and OHCI drivers. [Driver
Kconfig](/home/sasha/linux-cve/drivers/phy/broadcom/Kconfig:94) |
| 7.2 Activity | The generic PHY subsystem and Broadcom directory both
have recent changes in local history. The last local change to this
particular source file was the August 2025 module-alias removal. The
faulty ordering predates it. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems binding a matching device-tree node with
`CONFIG_PHY_BRCM_USB` enabled. The notifier consequence requires
`CONFIG_PM_SLEEP`. The sysfs consequence requires successful creation of
actual attributes. [Device match table](/home/sasha/linux-
cve/drivers/phy/broadcom/phy-brcm-usb.c:337) |
| 8.2 Trigger | Provider registration must fail late in probe.
Allocation failure is a verified path. Its field frequency and an
unprivileged way to induce it are unverified. Once the stale sysfs state
exists, `dr_mode` has ordinary read permissions. |
| 8.3 Severity | **HIGH.** A PM chain entry can refer to freed kernel
memory. A surviving sysfs handler can dereference cleared driver data.
Either can cause a kernel fault. I found no report of an observed crash
in the reviewed thread. |
| 8.4 Trade-off | **High benefit on the affected failure path, low
regression risk.** The patch closes a concrete lifetime gap without
changing PHY operation on successful registration. One limit matters:
sysfs removal walks the current shared attribute array. If another
instance has shortened that array since creation, `dual_select` can
still be missed. That pre-existing limitation does not impair the
notifier fix. [Driver’s shared array update](/home/sasha/linux-
cve/drivers/phy/broadcom/phy-brcm-usb.c:559) · [Sysfs removal
loop](/home/sasha/linux-cve/fs/sysfs/group.c:20) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the verified provider
failure, the driver core’s release of notifier storage, the exact source
match, review by a driver maintainer, and successful build and cleanup
checks. The limitations are the narrow trigger, the shared-array issue,
and the absence of a hardware runtime result. Field incidence and wider
stable-list discussion remain unverified.

**9.2 Record:** I applied the six requested criteria against the [local
stable-kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Ownership and release order
follow from the code. The patched ARM64 object built. All eight
combinations of notifier, sysfs, and provider success or failure passed
a mocked test of the patched cleanup blocks. |
| Fixes a real bug | **PASS** | The local error path releases private
storage while the PM chain can retain its address. |
| Important issue | **PASS** | Kernel use-after-free and stale sysfs
access have potential crash impact. |
| Small and contained | **PASS** | One driver file, 25 insertions, 4
deletions. The standard Git diff is 68 lines including headers and
context. |
| No new feature or API | **PASS** | The additions are private
bookkeeping, a diagnostic, and teardown calls. |
| Applies to this tree | **PASS** | Clean application, exact postimage,
successful target-object build. |

**9.3 Record:** No device-ID, quirk, DT, build, or documentation
exception is needed. This qualifies as a driver lifetime fix.

**9.4 Record:** The verified use-after-free path and low-risk, directly
applicable fix justify backporting to this checkout.

### Verification

- **Phase 1.** Read the supplied message and `git show -s
  --format=fuller 21cddea2dd1f1`. Subject, body, author, reviewers,
  link, and sign-offs matched.
- **Phase 2.** Compared both Git blobs, inspected every changed block,
  and ran `git diff --numstat` and `git diff --check`. Confirmed one
  file, `+25/−4`, and a clean whitespace check.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  diffs, and checked release boundaries and local ancestry with `git
  merge-base --is-ancestor`. Path-limited file, author, and subject
  histories confirmed the origins, related changes, and contributor
  context.
- **Phase 4.** Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read all five messages. Independently computed the same stable
  patch ID, `d08594b5e7c4`, from the email and Git diff. The maintainer
  reply’s commit `402266bacb702` has the same preimage and postimage.
  Mailing-list mirrors corroborated the submission and review. Direct
  archive searches returned 403.
- **Phase 5.** Semcode was unavailable. Used scoped `git grep` and
  source inspection to trace the platform callbacks, provider
  allocations, failed-probe cleanup, devres release, PM chain, and sysfs
  dispatch. Checked sibling drivers for the same registration pattern.
- **Phase 6.** Verified the version using `git describe HEAD` and the
  Makefile. Checked local file identity, clean patch application, and
  the resulting blob hash. Cross-compiled the patched source in a
  temporary build with `CONFIG_PHY_BRCM_USB`, `CONFIG_OF`, and
  `CONFIG_PM_SLEEP` enabled. The first build hit a temporary space
  error. The retry completed, and object inspection confirmed AArch64
  code referencing the real notifier, sysfs, and provider APIs.
- **Phase 7.** Read the driver and framework entries in `MAINTAINERS`,
  the driver Kconfig and match table, and the latest 20 path-limited
  commits for both `drivers/phy/` and `drivers/phy/broadcom/`.
- **Phase 8.** Checked notifier behavior with and without PM sleep,
  sysfs permissions, driver-data clearing, and the shared-array removal
  loop. A host test using the patched registration and cleanup blocks
  with mocked APIs verified the returned provider error, release order,
  and exactly-once cleanup across eight cases. Hardware behavior and
  field incidence remain unverified.
- **Phase 9.** Compared the findings with the checkout’s stable rules.
  The decision rests on local code, applicability, and bounded test
  results.

**YES**

 drivers/phy/broadcom/phy-brcm-usb.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/broadcom/phy-brcm-usb.c b/drivers/phy/broadcom/phy-brcm-usb.c
index 59d756a10d6cb..e606db489698a 100644
--- a/drivers/phy/broadcom/phy-brcm-usb.c
+++ b/drivers/phy/broadcom/phy-brcm-usb.c
@@ -71,6 +71,8 @@ struct brcm_usb_phy_data {
 	int			wake_irq;
 	struct brcm_usb_phy	phys[BRCM_USB_PHY_ID_MAX];
 	struct notifier_block	pm_notifier;
+	bool			pm_notifier_registered;
+	bool			sysfs_group_created;
 	bool			pm_active;
 };
 
@@ -545,7 +547,11 @@ static int brcm_usb_phy_probe(struct platform_device *pdev)
 		return err;
 
 	priv->pm_notifier.notifier_call = brcm_pm_notifier;
-	register_pm_notifier(&priv->pm_notifier);
+	err = register_pm_notifier(&priv->pm_notifier);
+	if (err)
+		dev_warn(dev, "Error registering PM notifier\n");
+	else
+		priv->pm_notifier_registered = true;
 
 	mutex_init(&priv->mutex);
 
@@ -561,6 +567,8 @@ static int brcm_usb_phy_probe(struct platform_device *pdev)
 	err = sysfs_create_group(&dev->kobj, &brcm_usb_phy_group);
 	if (err)
 		dev_warn(dev, "Error creating sysfs attributes\n");
+	else
+		priv->sysfs_group_created = true;
 
 	/* Get piarbctl syscon if it exists */
 	rmap = syscon_regmap_lookup_by_phandle(dev->of_node,
@@ -581,16 +589,29 @@ static int brcm_usb_phy_probe(struct platform_device *pdev)
 	clk_disable_unprepare(priv->usb_30_clk);
 
 	phy_provider = devm_of_phy_provider_register(dev, brcm_usb_phy_xlate);
+	err = PTR_ERR_OR_ZERO(phy_provider);
+	if (err)
+		goto err_remove_debug;
+
+	return 0;
+
+err_remove_debug:
+	if (priv->sysfs_group_created)
+		sysfs_remove_group(&dev->kobj, &brcm_usb_phy_group);
+	if (priv->pm_notifier_registered)
+		unregister_pm_notifier(&priv->pm_notifier);
 
-	return PTR_ERR_OR_ZERO(phy_provider);
+	return err;
 }
 
 static void brcm_usb_phy_remove(struct platform_device *pdev)
 {
 	struct brcm_usb_phy_data *priv = dev_get_drvdata(&pdev->dev);
 
-	sysfs_remove_group(&pdev->dev.kobj, &brcm_usb_phy_group);
-	unregister_pm_notifier(&priv->pm_notifier);
+	if (priv->sysfs_group_created)
+		sysfs_remove_group(&pdev->dev.kobj, &brcm_usb_phy_group);
+	if (priv->pm_notifier_registered)
+		unregister_pm_notifier(&priv->pm_notifier);
 }
 
 #ifdef CONFIG_PM_SLEEP
-- 
2.53.0

