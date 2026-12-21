Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874850;
	b=ya1VPY8t5w/UgeXrVrs07o/8patxeQhndOWmgHzRkQdDuH6njWGLHIOgatqxgwKYuLCQ
	 MZu0zu9lQEMkkGWNrDDOV6xGblUzB8sjaJNnNDNrebI+w1OkFm/rNXhXZUrqTlnLx94nP
	 Eygb6Xo2XTAYRDYS2qu0bPSfXrGP//zsjOlhVFOpVSXqNUw3QEoA7hn8ehvrMzhZmE0DB
	 5mAAkuncjvV9UaQCqJHHc97kUImMyYMy+6z6uoHwLawxKiaTcU0ZiEXLzhiDazFWuCbIs
	 bkJ9dIoJe0MM07xpbLiA8jmquNRPqVtHUrG7oLl+g8f1+CbhSQZSWglbdG3Bog2yviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Xcisgmy/w3p2x9C1Kzl6rNZAgObc/6ta230yDtbPNeM=;
	b=E2etJlD0AyPo/nu6larJD++pJ1RyGb5KLFIkcPbD0Tbs6WbUGAKtxPXd7TPLi9cSFK38
	 h0rGVRhuyeC8QGOxcIaTVhaKvPYF1eElllRqyZNmRZzwb9zPXR5oK6/uKjAykZzT55hH3
	 KMUZbLxIpbwqXs5+OkfskIcWmR9Y37RryXo9UCQ7HU+2BQSI484egJSoXM7ukxPrKowe5
	 vSbgrZw4OsVagpFSAM85mE3mx2EHwQPW/K1coMB/8OXecY+gpSKRzvcVC4zzYnS7iucuV
	 iR6zmxxAhrtvGiLRc5ntsiHzBWAL6l4aXsHmbQVt8cWHL0av6z2EJaybAI2WFf4psag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hswq+NQJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C1260BE708;
	Mon, 21 Dec 2026 17:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hswq+NQJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643FE1F000DC;
	Mon, 21 Dec 2026 17:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874850;
	bh=Xcisgmy/w3p2x9C1Kzl6rNZAgObc/6ta230yDtbPNeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hswq+NQJBVobVAm8YUJVyuSCl9VQBcp27jn8d2IPFjr1VSAUt/lV5Jkk1keSSgHz1
	 bXSBKWzJ9tmfdXGJJ5g809Tw6WoeyxBY4/BMLgAvsomXAxKB9uspAvw0yTTS5aWYD8
	 Fxhwq7xyeahTsdp8FN9Dcjl8yG0HOU38Qmgn3b4ysgg2odrNRKjJYCJNrWSvYKnVrF
	 hqXDSEXlzryLMGajxZbMzwK+gEQM3K0XUyX5Kf7MAd2vNnh1sXWveqg1Wk6B5VvcPy
	 p1rOtHgFPGjEvPLhN6gu7WD6RD550//5MUBLxYBKihfuWIjWE8Qm9uEngBq9p4aRvD
	 Iny1D+SbM/VAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] firmware: stratix10-svc: add PSCI secondary CPU offline on warm reboot for agilex and stratix10
Date: Mon, 21 Dec 2026 12:03:32 -0500
Message-ID: <20261221171316.1184659-897-sashal@kernel.org>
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

From: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>

[ Upstream commit 96958d0f8564812251605d3b95f5d702206ae93e ]

On Agilex7 and Stratix10 SoCs, secondary CPUs must be offlined before
a warm reboot to ensure a clean PSCI state. Agilex5 warm reset is a
SDM-owned HPS reset that holds secondaries in the new reset-release until
ATF releases them, so the secondary cores dont have to be put offline
first. Register a reboot notifier that calls remove_cpu() on each
secondary CPU when SYS_RESTART is triggered in REBOOT_WARM mode.

A snapshot of cpu_online_mask is taken before the loop since remove_cpu()
modifies the mask as CPUs go down. CPU 0 is excluded as it is typically
not hotpluggable. Failures are logged and the loop continues so the
reboot is not blocked by a single CPU that refuses to offline.
The of_device_id table carries a per-compatible pdata flag to enable the
notifier only on platforms that need it; Agilex5 leaves the flag unset.

The notifier is unregistered at the start of remove(), before async
channel teardown, to prevent a reboot notification from racing with
driver shutdown.

Signed-off-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
Signed-off-by: Dinh Nguyen <dinguyen@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `96958d0f8564` to the checked-out **Linux
v7.3.6** tree. Altera documented failed warm reboots on both Agilex 7
and Stratix 10. Its firmware engineers identified the missing kernel
operation: the boot CPU enters firmware for reset, but the secondary
CPUs also need to enter firmware through PSCI. The local arm64 restart
path ordinarily parks those CPUs inside Linux. The candidate closes that
gap, applies cleanly, and cross-compiles against this checkout. [Altera
issue 14021922100](https://github.com/altera-fpga/gsrd-
socfpga/releases/tag/QPDS25.1.1_REL_GSRD_PR) · [Agilex firmware
diagnosis](https://github.com/TrustedFirmware-A/trusted-
firmware-a/commit/2c03c2c05febb27d8d3007c7636ab474ddf41e05) · [Stratix
10 firmware diagnosis](https://github.com/altera-fpga/arm-trusted-
firmware/commit/410b93702a9ea813c1d4ce32b35a5045d7e10064)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `firmware: stratix10-svc`. Verb `add`. The
intent is to offline secondary CPUs before a warm restart on two
existing SoC families. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Adrian Ng Ho
Yin <adrian.ho.yin.ng@altera.com>` and `Signed-off-by: Dinh Nguyen
<dinguyen@kernel.org>`. There are no reporter, tester, reviewer,
acknowledgement, link, fixes, or stable trailers. |
| 1.3 Body | The author describes a PSCI state requirement on Agilex 7
and Stratix 10 and a different reset-release sequence on Agilex 5. The
message gives the trigger and intended sequencing. It supplies no kernel
version, crash trace, or board test result. |
| 1.4 Hidden fix | This is a hardware workaround under an `add` subject.
Altera’s release record ties an earlier Linux secondary-CPU offlining
change to the same numbered warm-reset failure. [Vendor Linux
fix](https://github.com/altera-fpga/linux-
socfpga/commit/a24590450c9eb61157631abaf97509bce0f5ce72) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/firmware/stratix10-svc.c`, with
**86 additions and 3 deletions**. Three new static helpers and changes
to probe, remove, the controller structure, and its OF match table. |
| 2.2 Before and after | The first hunks add four headers, private match
data, and an embedded notifier. The main hunk adds the callback,
offlining loop and teardown helper, then flags both existing
compatibles. Probe reads the match data and registers the notifier at
`INT_MAX` priority before async initialization. The remaining hunks
unregister it on later probe failures and on removal. In `remove()`,
child-device unregistration still happens first, then notifier
unregistration, then async teardown. |
| 2.3 Mechanism | On `SYS_RESTART` with `REBOOT_WARM`, the callback
copies `cpu_online_mask`, clears CPU 0 from the copy, and calls
`remove_cpu()` sequentially for each remaining CPU. Successful hot-
unplug reaches the arm64 PSCI `CPU_OFF` operation. A per-CPU failure is
logged and the loop continues. |
| 2.4 Quality and risk | The blocking reboot notifier runs while CPU
hotplug is still available. Unregistration synchronizes with an
executing callback before the controller is released. The workaround is
best-effort: mask-allocation failure skips the loop, and a refused
offline leaves that CPU outside the workaround. The snapshot also does
not freeze concurrent hotplug. [Restart ordering](../linux-
cve/kernel/reboot.c) · [CPU hotplug implementation](/home/sasha/linux-
cve/kernel/cpu.c:1511) · [Notifier synchronization](/home/sasha/linux-
cve/kernel/notifier.c:313) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `7ca5ce896524` introduced the Stratix 10 service match,
first released in v5.0. `f276d3ea884d` added the Agilex match in v5.7.
`4302e381a870` introduced the PSCI `SYSTEM_RESET2` path in v5.2. These
dates establish the history of the relevant code. The first failing
kernel and firmware combination is unknown. |
| 3.2 Fixes target | There is no `Fixes:` target. Ancestry checks
confirmed all three changes above are in the local `HEAD`. |
| 3.3 Related changes | Local history includes `bba85375f875` for
removal ordering and `728e9895bd64` for the HWMON child. Both are
reflected in the candidate’s context. The warm-reboot submission was a
single patch. |
| 3.4 Author | Adrian Ng Ho Yin previously contributed the driver’s
teardown-order and async-poll fixes. `MAINTAINERS` names Dinh Nguyen,
the second signatory, as the maintainer for this file. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:13490) |
| 3.5 Prerequisites | I found no missing kernel prerequisite. The later
`e71c3dea1f60` adds an Agilex 5 match with separate data. The current
checkout already distinguishes Agilex 5 by its DT compatible, and the
candidate’s driver table does not match it. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` found v1 on July 7, v2 on July 14, and v3 on
September 4, 2026. Dinh questioned the workqueue design and what should
happen when offlining fails. V2 used a sequential loop and preserved CPU
0. V3 used device-scoped error logging and explained the Agilex 5
distinction. Dinh asked Adrian to check the applied result after a
conflict. Adrian confirmed it looked correct. No formal NAK or board-
test result appeared in those threads. [V1 review](https://lore.kernel.o
rg/r/30cbc51d-d324-4158-941b-ecbf6d2d0761@kernel.org) · [V3 thread](http
s://lore.kernel.org/r/98ce724c07946338bb0a6ffa7d2b204a93a7a6fe.178845266
0.git.adrian.ho.yin.ng@altera.com) |
| 4.2 Recipients | `b4 dig -w` identified Adrian, Dinh, and `linux-
kernel@vger.kernel.org`. Dinh participated in review. Adrian’s final
reply confirms inspection of the merged text. [Author’s confirmation](ht
tps://lore.kernel.org/r/11d9b59b-4cdd-4aa2-8f69-5751d3550abf@altera.com)
|
| 4.3 Bug report | Altera issue **14021922100** records failed Linux
`reboot=warm` operations on both SoCs. The firmware commits explain that
the secondary cores need to wait in firmware at EL3 and report secondary
cores failing to work when left in Linux at EL1. The number of affected
users is unpublished. [Release record](https://github.com/altera-
fpga/gsrd-socfpga/releases/tag/QPDS25.1.1_REL_GSRD_PR) · [Stratix 10
diagnosis](https://github.com/altera-fpga/arm-trusted-
firmware/commit/410b93702a9ea813c1d4ce32b35a5045d7e10064) |
| 4.4 Related patches | The vendor issue covers three distinct pieces:
boot-core firmware handling, secondary-core offlining, and QSPI runtime
power management. The local tree already has the SoCFPGA QSPI quirk. The
candidate supplies the missing Linux CPU operation. Firmware installed
on individual boards remains a deployment variable. [Vendor QSPI
fix](https://github.com/altera-fpga/linux-
socfpga/commit/f02b1d5c1099b35447577c8a1495f748dca3aa87) · [Local QSPI
match data](/home/sasha/linux-cve/drivers/spi/spi-cadence-
quadspi.c:2111) |
| 4.5 Stable discussion | The reviewed threads contained no stable
nomination or stable-specific objection. An exact-subject search of the
stable archive mirror returned no results. Direct lore access and the
broader mirror search were restricted, so wider stable discussion
remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Added `psci_offline_secondary_cpus()`,
`psci_cpu_off_reboot_notifier()`, and `psci_cpu_off_teardown()`.
Modified `stratix10_svc_drv_probe()` and `stratix10_svc_drv_remove()`. |
| 5.2 Callers | Platform-driver bind and unbind invoke probe and remove.
The blocking reboot chain invokes the new notifier, which calls the
offlining helper. Probe unwind and remove call the teardown helper. |
| 5.3 Callees | `remove_cpu()` takes the device-hotplug lock and calls
`device_offline()`. The CPU bus’s offline callback enters
`cpu_device_down()`. On the target DTs, arm64 uses PSCI CPU operations,
and `cpu_psci_cpu_die()` calls `psci_ops.cpu_off()`. [CPU bus
callback](/home/sasha/linux-cve/drivers/base/cpu.c:89) · [PSCI CPU-off
callback](/home/sasha/linux-cve/arch/arm64/kernel/psci.c:68) |
| 5.4 Reachability | An authorized host reboot reaches
`kernel_restart()` → `kernel_restart_prepare()` → `SYS_RESTART`, before
migration to the reboot CPU disables hotplug. Emergency restart bypasses
this chain. Ordinary kexec also calls `kernel_restart_prepare()`, so it
can invoke the callback when warm mode is set. [Reboot
path](/home/sasha/linux-cve/kernel/reboot.c:297) · [Kexec
path](/home/sasha/linux-cve/kernel/kexec_core.c:1199) |
| 5.5 Similar paths | Arm64 kexec already uses
`smp_shutdown_nonboot_cpus()`. Ordinary `machine_restart()` sends stop
IPIs, and the receiving CPUs enter the kernel park loop. That
distinction explains why the existing arm64 code leaves the firmware
requirement unmet. [Arm64 shutdown and restart](/home/sasha/linux-
cve/arch/arm64/kernel/process.c:89) · [Stop handler](/home/sasha/linux-
cve/arch/arm64/kernel/smp.c:915) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Its driver has both affected matches and no warm-restart
notifier. Both platform DTs specify PSCI CPUs and the corresponding
service compatible. [Agilex DT](/home/sasha/linux-
cve/arch/arm64/boot/dts/intel/socfpga_agilex.dtsi:65) · [Stratix 10
DT](/home/sasha/linux-
cve/arch/arm64/boot/dts/altera/socfpga_stratix10.dtsi:74) |
| 6.2 Backport difficulty | **Clean apply.** The working file, `HEAD`
blob, and candidate preimage all identify `f8c2da207cb4e`. `git apply
--check` succeeded. The patched driver cross-compiled for arm64 both
with and without CPU hotplug. |
| 6.3 Existing fixes | The local driver history and source show no
equivalent secondary-CPU workaround. The QSPI quirk addresses a separate
part of the vendor issue. The existing arm64 kexec shutdown helper does
not cover ordinary restart. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in reach: this is an arm64 SoCFPGA
firmware driver. The affected operation is a system reboot on the two
matched platforms. |
| 7.2 Activity | The 20-entry firmware and driver histories show active
maintenance, including async support, HWMON, and teardown fixes. The
affected platform matches substantially predate those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Agilex 7 and Stratix 10 systems with the service
driver bound. The local arm64 defconfig enables the driver, PSCI, and
CPU hotplug. Agilex 5 has a separate compatible. |
| 8.2 Trigger | An orderly restart with `REBOOT_WARM` selected and
secondary CPUs online. A host reboot through the syscall requires
`CAP_SYS_BOOT`. Frequency in deployed systems is unknown. The PSCI
backend also uses architectural warm reset for `REBOOT_SOFT` when
supported, while this workaround covers only explicit warm mode. [PSCI
reset selection](/home/sasha/linux-cve/drivers/firmware/psci/psci.c:309)
|
| 8.3 Severity | **HIGH** for affected systems. The vendor documents a
failed warm restart and malfunctioning secondary CPUs. The available
reports establish an availability problem. They provide no evidence of
data corruption or a security impact. |
| 8.4 Trade-off | **High benefit on affected hardware, low-to-moderate
regression risk.** The callback changes CPU availability early in
shutdown, but its platform and mode checks constrain exposure. With
`CONFIG_HOTPLUG_CPU=n`, `remove_cpu()` returns `-EPERM`, so that
configuration builds but gains no offlining benefit. [Hotplug-disabled
stub](/home/sasha/linux-cve/include/linux/cpuhplock.h:45) |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a vendor-documented
failure, an independently explained firmware requirement, a matching gap
in v7.3.6, and a clean, build-verified patch. The evidence against is
the early hotplug operation, best-effort failure handling, and patch
size under the literal local rule. The exact candidate’s on-board test
result, deployed firmware versions, and failure frequency remain
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** for the mechanism and
build. | Both arm64 object builds passed, and Altera lists the
equivalent Linux operation under a fixed hardware issue. Exact-candidate
board testing remains unverified. |
| 2. Fixes a real user-affecting bug | **PASS** | Altera identifies both
SoCs, the Linux warm-reboot command, and the observed failure. |
| 3. Important issue | **PASS** | Failure of an orderly system restart
is a significant availability issue. |
| 4. Small and contained | **FAIL** on the literal size rule. | The
change is confined to one driver, but its 89 changed lines plus 61
context lines exceed the local document’s 100-line limit with context.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9) |
| 5. No new feature or public API | **PASS** | The change uses existing
CPU-hotplug and reboot APIs. All new driver functions and match data are
private. |
| 6. Applies to this tree | **PASS** | Exact preimage, successful apply
check, and successful arm64 cross-compilation. |

**9.3 Record:** This qualifies as a hardware-specific reset workaround
for devices already supported by the tree.

**9.4 Record:** Backport the commit as written to v7.3.6. The documented
failure and exact source match justify taking the contained driver
change despite its context-inclusive length.

### Verification

- **Phase 1:** Matched the subject to the Git object and read its
  complete message, author, committer, and trailers.
- **Phase 2:** Inspected all nine hunks, counted additions, removals and
  context, and checked callback ordering, error exits, and notifier
  synchronization against local source.
- **Phase 3:** Ran line-limited blame, path-limited file and author
  histories, and ancestry checks against release boundaries and `HEAD`.
  Read the later Agilex 5 match-data change separately.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then retrieved the
  older threads. Patch-ID lookup failed, but author/subject lookup found
  v3. Direct comparison confirmed matching added and removed code lines.
  Read all three review threads, the vendor release record, the firmware
  diagnoses, and the vendor Linux changes. Direct lore requests returned
  HTTP 403. The stable mirror answered the exact-subject query and
  challenged the broader query.
- **Phase 5:** Traced platform callbacks, blocking-notifier locking,
  reboot and kexec callers, CPU-bus offlining, arm64 CPU death, PSCI
  dispatch, and the ordinary stop-IPI path. Used local source search
  because semcode was unavailable.
- **Phase 6:** Verified the tag and file hashes and ran `git apply
  --check`. Built the patched AArch64 object with hotplug enabled and
  disabled. Symbol inspection confirmed a `remove_cpu` reference only in
  the enabled build. Temporary build setup initially encountered inode
  exhaustion and missing build inputs. Both final builds completed, and
  the tracked driver remained unchanged.
- **Phases 7–8:** Checked `MAINTAINERS`, firmware history, board DTs,
  generated arm64 configurations, reboot permissions, reset-mode
  selection, and hotplug failure handling. Severity is based on the
  vendor’s reported failure.
- **Phase 9:** Compared those findings with the checked-out stable
  rules. **Unverified:** an on-board run of this exact commit, the first
  failing kernel/firmware combination, incidence in the field, and
  broader stable-list discussion.

**YES**

 drivers/firmware/stratix10-svc.c | 89 ++++++++++++++++++++++++++++++--
 1 file changed, 86 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 659ad14151349..558d0bc6e3d77 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -24,6 +24,10 @@
 #include <linux/firmware/intel/stratix10-smc.h>
 #include <linux/firmware/intel/stratix10-svc-client.h>
 #include <linux/types.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/of_device.h>
+#include <linux/reboot.h>
 
 /**
  * SVC_NUM_DATA_IN_FIFO - number of struct stratix10_svc_data in the FIFO
@@ -97,6 +101,14 @@
 #define STRATIX10_GET_SDM_STATUS_CODE(status) \
 	(FIELD_GET(STRATIX10_SDM_STATUS_MASK, status))
 
+struct stratix10_svc_pdata {
+	bool needs_psci_cpu_off;
+};
+
+static const struct stratix10_svc_pdata psci_cpu_off_pdata = {
+	.needs_psci_cpu_off = true,
+};
+
 typedef void (svc_invoke_fn)(unsigned long, unsigned long, unsigned long,
 			     unsigned long, unsigned long, unsigned long,
 			     unsigned long, unsigned long,
@@ -283,6 +295,7 @@ struct stratix10_svc_chan {
  * @svc: manages the list of client svc drivers
  * @sdm_lock: only allows a single command single response to SDM
  * @actrl: async control structure
+ * @psci_reboot_nb: reboot notifier for PSCI secondary CPU offlining
  * @chans: array of service channels
  *
  * This struct is used to create communication channels for service clients, to
@@ -299,6 +312,7 @@ struct stratix10_svc_controller {
 	struct stratix10_svc *svc;
 	struct mutex sdm_lock;
 	struct stratix10_async_ctrl actrl;
+	struct notifier_block psci_reboot_nb;
 	struct stratix10_svc_chan chans[] __counted_by(num_chans);
 };
 
@@ -1998,9 +2012,61 @@ void stratix10_svc_free_memory(struct stratix10_svc_chan *chan, void *kaddr)
 }
 EXPORT_SYMBOL_GPL(stratix10_svc_free_memory);
 
+static void psci_offline_secondary_cpus(struct stratix10_svc_controller *ctrl)
+{
+	cpumask_var_t mask;
+	int cpu, ret;
+
+	if (!alloc_cpumask_var(&mask, GFP_KERNEL))
+		return;
+
+	/*
+	 * Snapshot cpu_online_mask before the loop; remove_cpu() modifies it
+	 * as each CPU is brought down. Always preserve CPU 0 (boot CPU) to
+	 * run the reboot.
+	 */
+	cpumask_copy(mask, cpu_online_mask);
+	cpumask_clear_cpu(0, mask);
+
+	/*
+	 * Offlining is best-effort: if a CPU refuses to go down we log the
+	 * error and continue so the remaining secondaries are still attempted
+	 * and the warm reboot can proceed.
+	 */
+	for_each_cpu(cpu, mask) {
+		ret = remove_cpu(cpu);
+		if (ret)
+			dev_err(ctrl->dev,
+				"psci_cpu_off: failed to offline CPU%d: %d\n",
+				cpu, ret);
+	}
+
+	free_cpumask_var(mask);
+}
+
+static int psci_cpu_off_reboot_notifier(struct notifier_block *nb,
+					unsigned long action, void *data)
+{
+	struct stratix10_svc_controller *ctrl =
+		container_of(nb, struct stratix10_svc_controller, psci_reboot_nb);
+
+	if (reboot_mode != REBOOT_WARM)
+		return NOTIFY_DONE;
+
+	if (action == SYS_RESTART)
+		psci_offline_secondary_cpus(ctrl);
+
+	return NOTIFY_OK;
+}
+
+static void psci_cpu_off_teardown(struct stratix10_svc_controller *ctrl)
+{
+	unregister_reboot_notifier(&ctrl->psci_reboot_nb);
+}
+
 static const struct of_device_id stratix10_svc_drv_match[] = {
-	{.compatible = "intel,stratix10-svc"},
-	{.compatible = "intel,agilex-svc"},
+	{ .compatible = "intel,stratix10-svc", .data = &psci_cpu_off_pdata },
+	{ .compatible = "intel,agilex-svc",    .data = &psci_cpu_off_pdata },
 	{},
 };
 
@@ -2018,6 +2084,7 @@ static int stratix10_svc_drv_probe(struct platform_device *pdev)
 	struct gen_pool *genpool;
 	struct stratix10_svc_sh_memory *sh_memory;
 	struct stratix10_svc *svc = NULL;
+	const struct stratix10_svc_pdata *pdata = of_device_get_match_data(dev);
 
 	svc_invoke_fn *invoke_fn;
 	size_t fifo_size;
@@ -2057,13 +2124,25 @@ static int stratix10_svc_drv_probe(struct platform_device *pdev)
 	INIT_LIST_HEAD(&controller->node);
 	init_completion(&controller->complete_status);
 
+	if (pdata && pdata->needs_psci_cpu_off) {
+		controller->psci_reboot_nb.notifier_call =
+			psci_cpu_off_reboot_notifier;
+		controller->psci_reboot_nb.priority = INT_MAX;
+
+		ret = register_reboot_notifier(&controller->psci_reboot_nb);
+		if (ret) {
+			dev_err(dev, "failed to register reboot notifier: %d\n", ret);
+			goto err_destroy_pool;
+		}
+	}
+
 	ret = stratix10_svc_async_init(controller);
 	if (ret == -EOPNOTSUPP) {
 		dev_info(dev, "Intel Service Layer Driver Initialized (sync-only mode)\n");
 	} else if (ret) {
 		dev_dbg(dev, "Intel Service Layer Driver: Error on stratix10_svc_async_init %d\n",
 			ret);
-		goto err_destroy_pool;
+		goto err_free_notifier;
 	} else {
 		dev_info(dev, "Intel Service Layer Driver Initialized\n");
 	}
@@ -2149,6 +2228,8 @@ static int stratix10_svc_drv_probe(struct platform_device *pdev)
 	while (i--)
 		kfifo_free(&controller->chans[i].svc_fifo);
 	stratix10_svc_async_exit(controller);
+err_free_notifier:
+	psci_cpu_off_teardown(controller);
 err_destroy_pool:
 	gen_pool_destroy(genpool);
 
@@ -2165,6 +2246,8 @@ static void stratix10_svc_drv_remove(struct platform_device *pdev)
 	if (svc->stratix10_svc_hwmon)
 		platform_device_unregister(svc->stratix10_svc_hwmon);
 
+	psci_cpu_off_teardown(ctrl);
+
 	stratix10_svc_async_exit(ctrl);
 
 	of_platform_depopulate(ctrl->dev);
-- 
2.53.0

