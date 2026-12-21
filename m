Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875137;
	b=qdit9T799+yhV0YjJNZk47Ic92YqvtUvzgWK/K3wgDPVxQm56ILX/xDWL0DQ/EYomk4R
	 1i2I3+f8Qd9AcnKDTxsAQnHmb6tNsp0ClMDPm0fwvaeC7CJBA/I1IJ34BBHVY2uky1KUD
	 iGfg74i/oFPvJyaUDIe5XotGq255ZuQN4kzTj5j1JW+0KTzcMK1509CIInf2VLrPiqYPE
	 QhEgPbnBNP+fCapVwPTVIT1X2hx7Z/dw29fLUWOeyTlVGHt0rXrsqrwn0uJHDlTfQVcU6
	 lfV1wnEAGTtf9kyv8jnpW1SVTe6xzuD0smYfvbd/RLLnKrcl/05s9AcZ4i4mJe0XKZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xCJjg2wfrF4Fnf9jBZQaxlOl8pVeENkrB+cAOUILuTA=;
	b=O0UHqZ2M7SRukZxj+hGluTaztAxVSOsw+miMXbqxzEXNhdpk+4XBpFM9qakDwrwb6WKL
	 AsTK7CAOaNPtArDekQ7gHsJQWx7ePbPrbl1swwVilooAsnGQqiVXrV/BEqJmAClZIDFz6
	 s7hPWfehc0ciCdWeVTlBEX/AZhH5z/bHVkc1u7D8u+oa0sWD+Zlp0QPcX5vk1w7W1cyh8
	 gs9u3aPglf86GETzxpsjCzVPC+EjcxL3GiFYnSaMhPdFklslrUo8ZfiTwIZgMxZ07Q7M5
	 nF31wEPfU1Mc+vTcSFm1phSxXlifqoFXHIMrJtN536b1nEprEKo02BL4kv2u6u2KyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnnsNjtA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581CF60894ED;
	Mon, 21 Dec 2026 17:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnnsNjtA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4D11F000DA;
	Mon, 21 Dec 2026 17:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875137;
	bh=xCJjg2wfrF4Fnf9jBZQaxlOl8pVeENkrB+cAOUILuTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnnsNjtAYsr9b1gjbrxZxRICSbxkx3IwgX5cov/60geJtnJ9i3le68E8B285qesRS
	 GJwrAagkod5QdK+mfNyw6lTtClTG/YJDgnPgIa7OiHdzC7TnTjPlm4RhECVrEkaVgZ
	 oiUk9W0k/x58e3BOQY2ExjKYqk1jNOlPwYkKpwkYpm4fwN9CnhyOMH2FsnkfMAlrKg
	 30QU6i4xcDGgj8pNe0V/WHpyyqnJEbnmw9G8PeOCIbsdNd73OvpqzSh39Q6JsGq1Al
	 3nyBZhkKdj5RHDCrU0CyBHWohs2vYREowI/H6WuDUmRUdV8Q8RWGOG4l9NyW1tkTuO
	 1E4MBOSatE+mQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] power: supply: ab8500_fg: Drop nonexistent AB8505 controls
Date: Mon, 21 Dec 2026 12:06:17 -0500
Message-ID: <20261221171316.1184659-1062-sashal@kernel.org>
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

From: Linus Walleij <linusw@kernel.org>

[ Upstream commit 0bc9adf42698de962e845a9355b53bdbee5b5895 ]

The AB8505 RTC register map has no register at offset 0x15, but
the fuel-gauge driver initializes and exposes that offset as a
power-cut flag-time control. PcutCtlAndStatus bit 4, exposed as
powercut_flag, is reserved as well.

Remove both nonexistent controls and their internal configuration
field so the driver no longer accesses reserved hardware locations.

Assisted-by: LLM
Signed-off-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20260916-ab8500-charging-v1-4-e986ed321cc6@kernel.org
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `0bc9adf42698` to the checked-out **v7.3.6**
tree. The AB8505 fuel-gauge driver writes `112` to RTC offset `0x15`
during probe. The historical AB8505 register table independently
corroborates the gap at that address. If the write returns an error,
probe exits before registering the fuel-gauge power supply. The patch
applies cleanly, and all five AB8500 battery-management objects compile
for ARM with it applied. [Local probe path](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:3169) · [Historical AB8505 register
table](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi
t/tree/drivers/mfd/ab8500-
debugfs.c?id=6ceb5f173ff15136f3d76e8d22aa8c6e784ea126#n748)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `power: supply: ab8500_fg`, action **Drop**. The stated
intent is to remove two controls for hardware functions the AB8505 does
not implement. |
| 1.2 Tags | `Assisted-by: LLM`; `Signed-off-by: Linus Walleij
<linusw@kernel.org>`; `Link:` to the original submission; `Signed-off-
by: Sebastian Reichel <sebastian.reichel@collabora.com>`. These are all
the trailers. There is no reporter, tester, reviewer, acknowledgment,
`Fixes`, or stable trailer. [Original submission](https://patch.msgid.li
nk/20260916-ab8500-charging-v1-4-e986ed321cc6@kernel.org) |
| 1.3 Body | The author identifies two register-map errors. RTC offset
`0x15` has no register, and bit 4 of `PcutCtlAndStatus` is reserved. The
message describes the invalid accesses and misleading controls. It gives
no affected kernel version, board failure, trace, or reproducer. |
| 1.4 Hidden fix | This is a hardware correctness fix behind a removal
subject. Deleting the initialization write eliminates a transaction that
occurs without anyone accessing sysfs. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `ab8500-bm.h` −3, `ab8500_bmdata.c` −1, `ab8500_fg.c`
−85. Total **0 additions, 89 deletions** in one driver family. One
initialization function changes, three sysfs callbacks disappear, and
two entries leave the attribute table. |
| 2.2 Before and after | Three header hunks remove the register
constant, field documentation, and field. One board-data hunk removes
the default `112`. The initialization hunk removes the `0x15` write and
its error exit. Two callback hunks remove flag-time read/write and the
bit-4 status read. The final two hunks remove the corresponding sysfs
entries. |
| 2.3 Mechanism | The old flag-time reader masked the byte at `0x15` to
seven bits. Its writer returned `count` even when the register write
failed, so userspace could receive success for a failed operation. The
separate `powercut_flag` reader extracted bit 4 from register `0x12`.
The patch removes that interpretation of the bit. [Flag-time
callbacks](/home/sasha/linux-cve/drivers/power/supply/ab8500_fg.c:2587)
· [Flag callback](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:2833) |
| 2.4 Quality and risk | The deletion follows both controls through
configuration, initialization, callbacks, and registration. Attribute
creation and removal both iterate over `ARRAY_SIZE`, so shortening the
table also handles teardown correctly. The compatibility cost is that
programs opening either old filename will find it absent. [Attribute
table and lifetime](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:2930) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `93ff722e8853` introduced the write, default, register
definition, and both sysfs controls. It is an ancestor of local `HEAD`.
Release-tag ancestry places its first mainline release at **v3.10**.
[Introducing commit](https://git.kernel.org/pub/scm/linux/kernel/git/tor
valds/linux.git/commit/?id=93ff722e88530b9719cbf53be4f3197722461394) |
| 3.2 Introducing change | There is no `Fixes` trailer to follow.
Inspection of the blame-identified commit confirmed it introduced these
accesses as part of power-cut support. Later changes visible in blame
include sysfs formatting and driver-data access. Both hardware accesses
survive in v7.3.6. |
| 3.3 Related history | Recent local changes include `3e4af19fa095` for
a reserved **coulomb-counter** configuration bit and `ec6db97e0ad9` for
current measurements. The former changes `CCConf` handling. The RTC
flag-time write and bit-4 reader are still present. |
| 3.4 Author | `MAINTAINERS` names Linus Walleij for the AB8500 battery
and charger drivers. His path-limited history includes the two related
fixes above. Sebastian Reichel is the power-supply subsystem maintainer.
[Driver entry](/home/sasha/linux-cve/MAINTAINERS:198) · [Subsystem
entry](/home/sasha/linux-cve/MAINTAINERS:21775) |
| 3.5 Prerequisites | The preceding upstream patch, `b4d3dc743df0`,
changes charger-current and battery-temperature definitions. This
candidate uses none of those changes. Applying and compiling this patch
by itself on local `HEAD` verified standalone applicability. |

## Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v1, patch 04/15**, dated September 16, 2026. The revision lookup found
v1. The retrieved thread contains an author follow-up and Reichel’s
series acceptance. It contains no patch-04 objection, requested
revision, or test report. [Patch](https://lore.kernel.org/linux-
pm/20260916-ab8500-charging-v1-4-e986ed321cc6@kernel.org/) · [Maintainer
reply](https://lore.kernel.org/linux-
pm/179114243483.217534.9005482513094826920.b4-ty@b4/) |
| 4.2 Recipients | `b4 dig -w` identified Linus Walleij, Sebastian
Reichel, and `linux-pm@vger.kernel.org`. Reichel’s acceptance is
documented. There is no separate `Reviewed-by` or `Tested-by` for this
patch. |
| 4.3 Bug report | The `Link` leads to the submission. The cover letter
says the author audited the drivers against revision 3 hardware manuals.
Searching for the exact write-error text found patch discussions, with
no identified report of a board rejecting this write. The number of
affected users is unknown. [Cover letter](https://lore.kernel.org/linux-
pm/20260916-ab8500-charging-v1-0-e986ed321cc6@kernel.org/) |
| 4.4 Series | Patches 01–02 address charging status and charge
reporting, patch 03 corrects other register definitions, and patch 04
removes the two controls. The cover letter’s explicit stable nomination
concerns the first two patches. The local build establishes that patch
04 works independently of the series. |
| 4.5 Stable discussion | Searches of the stable archive mirror for the
exact subject and `powercut_flagtime` returned no results. The retrieved
thread contains no patch-specific stable request or objection. [Stable
archive subject search](https://yhbt.net/lore/stable/?q=s%3A%22Drop+none
xistent+AB8505+controls%22) |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Modified `ab8500_fg_init_hw_registers()`. Removed
`ab8505_powercut_flagtime_read()`, `ab8505_powercut_flagtime_write()`,
and `ab8505_powercut_flag_read()`. |
| 5.2 Callers | The sole direct caller of the initialization function is
`ab8500_fg_probe()`. The three removed callbacks are reached through the
two entries in `ab8505_fg_sysfs_psy_attrs`. The driver creates those
entries only when `is_ab8505(di->parent)` succeeds.
[Probe](/home/sasha/linux-cve/drivers/power/supply/ab8500_fg.c:3169) ·
[Attribute creation](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:2949) |
| 5.3 Callees | Initialization and the flag-time writer call
`abx500_set_register_interruptible()`. The readers call
`abx500_get_register_interruptible()`. These dispatch to the parent
chip’s register operations, which return I/O errors to the caller.
[ABX500 dispatch](/home/sasha/linux-cve/drivers/mfd/abx500-core.c:62) ·
[Register write](/home/sasha/linux-cve/drivers/mfd/ab8500-core.c:225) |
| 5.4 Reachability | The AB8505 device tree describes a
`stericsson,ab8500-fg` child. During its platform probe, register
initialization precedes `devm_power_supply_register()`. After successful
probe, both attributes permit reads by any user with sysfs access. Flag-
time writes require owner or group write permission. [Device
tree](/home/sasha/linux-cve/arch/arm/boot/dts/st/ste-ab8505.dtsi:103) ·
[Registration and error return](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:3169) |
| 5.5 Similar patterns | The neighboring `powercut_enable_status` reads
**bit 5** from the same `0x12` register. The patch preserves it.
Comparing the tables before and after confirmed that exactly the two
targeted names disappear and the other seven retain their order.
[Sibling status reader](/home/sasha/linux-
cve/drivers/power/supply/ab8500_fg.c:2903) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned **v7.3.6**,
commit `1a0388846138`. The checkout contains the `0x15` definition,
default `112`, initialization write, and both sysfs controls. [Register
definition](/home/sasha/linux-cve/drivers/power/supply/ab8500-bm.h:249)
· [Board default](/home/sasha/linux-
cve/drivers/power/supply/ab8500_bmdata.c:101) · [Probe
write](/home/sasha/linux-cve/drivers/power/supply/ab8500_fg.c:2373) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` passed. Git found the header hunks one line later and the
driver hunks 15 lines later. Applying the upstream diff to an isolated
copy of `HEAD` required no edits. All five battery-management objects
built with `ARCH=arm`, `LLVM=1`, and `u8500_defconfig`. |
| 6.3 Equivalent fix | Path-limited history and direct inspection found
no equivalent RTC fix in local `HEAD`. Historical commit `9581ae39de88`
provides independent evidence for the address error. Its AB8505
register-dump table covers `0x00–0x14` and `0x16–0x17`, skipping
precisely `0x15`. That table supplies address-level corroboration only.
[Historical table](https://git.kernel.org/pub/scm/linux/kernel/git/torva
lds/linux.git/tree/drivers/mfd/ab8500-
debugfs.c?id=6ceb5f173ff15136f3d76e8d22aa8c6e784ea126#n748) |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the AB8505 fuel-gauge
path under `CONFIG_AB8500_BM`. The device check compares the parent
version directly with `AB8500_VERSION_AB8505`.
[Configuration](/home/sasha/linux-cve/drivers/power/supply/Kconfig:916)
· [Variant check](/home/sasha/linux-
cve/include/linux/mfd/abx500/ab8500.h:392) |
| 7.2 Activity | The latest 20 local power-supply commits include
several AB8500-family corrections involving charging, measurement, USB
detection, and reserved bits. Blame establishes that this particular
defect predates that recent work. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems running the AB8505 fuel-gauge driver. The
standard U8500 configuration used for the build enables
`CONFIG_AB8500_BM`. |
| 8.2 Trigger | Every AB8505 probe that reaches power-cut initialization
attempts the reserved-address write. No userspace action or timing race
is required. Reading either sysfs file also reaches the affected code,
as does a permitted write to `powercut_flagtime`. |
| 8.3 Severity | **MEDIUM** for the established behavior: the driver
performs invalid register I/O and presents unsupported controls. A
returned write error has a more serious, verified consequence: the
entire fuel-gauge probe fails. A mock-register test exercised that error
path. Its frequency on physical hardware is unknown. |
| 8.4 Trade-off | **Favorable.** The patch removes an invalid probe
transaction and two misleading controls. Its principal regression risk
is userspace depending on the existence of those filenames. The seven
remaining attributes and their order were verified, as was error
propagation for a retained register. |

## Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting rests on the automatic probe
write, independent historical evidence for the register gap, the driver
maintainer’s register-map audit, and successful application,
compilation, and mock-I/O testing. The costs are the removal of two
longstanding sysfs names and a diff that exceeds the local rules’
literal 100-line limit when ordinary context is counted. The vendor
manual’s bit-4 entry, the response of physical hardware to `0x15`, and
deployed userspace dependencies remain independently unverified. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:11)

**9.2 Record:**

| Requested criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Register-map audit,
historical address table, five-object ARM build, and before/after
mock-I/O tests. Physical-board testing is unverified. |
| Fixes a real bug affecting users | **PASS** | The driver attempts the
invalid write automatically and exposes both controls through sysfs. |
| Important issue | **PASS** | A hardware-access error here prevents
fuel-gauge registration. The invalid transaction and false controls also
occur independently of whether a board returns an error. |
| Small and contained | **PASS on scope** | Two controls in one driver
family, 89 deleted lines. The separate literal size check **fails** at
143 lines with default three-line context. |
| No new features or APIs | **PASS** | The patch only deletes code.
Removing two sysfs attributes is the identified ABI cost. |
| Can apply to the local tree | **PASS** | Clean application and
successful ARM object builds on v7.3.6. |

**9.3 Record:** The applicable category is a hardware-specific register-
map correction in an existing driver.

**9.4 Record:** The verified probe-time access justifies the backport
even without assuming a field failure. The deletion-only scope and the
preservation of the remaining power-cut controls outweigh the sysfs
compatibility and patch-size concerns.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository and release using `git rev-parse`, `git
describe HEAD`, and the Makefile. The matching project directory had no
memory index. Located the candidate by path-limited subject search on
`origin/master` and read the full message and trailers. |
| 2 | Read all nine diff hunks. `git show --numstat` and `git diff-tree
--numstat` agreed on 89 deletions across three files. Counted 54
additional context lines in the default diff. |
| 3 | Blamed the affected lines in all three files, inspected the
introducing commit, and ran `git merge-base --is-ancestor` against
`HEAD` and release tags. Checked the recent file history, author
history, related subjects, preceding patch, and both maintainer entries.
|
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately after the
installed version rejected combining those options. Read the saved cover
letter, patch, author follow-up, and maintainer reply. Direct Lore
requests encountered HTTP errors, including intermittent 503s from `b4`.
The retrieved mailbox and archive mirror supplied the thread. The mirror
found one exact-subject submission on `linux-pm` and no stable-list
match for either search. Searches for the write-error text found patch
discussions. Vendor and archive searches did not yield the manual.
[Retrieved mailbox](/tmp/ab8505-review.ICOikLHZ/thread.mbox) |
| 5 | Semcode was unavailable. Source searches and function-body
inspection traced the device-tree match, platform probe, register
operations, error return, sysfs callbacks, permissions, creation, and
teardown. Compared the neighboring bit-5 reader and the before/after
attribute lists. |
| 6 | Checked local file contents and history, read and blamed the
historical AB8505 debug table, ran the clean-apply check, and applied
the patch in a temporary source copy. Initial build attempts exposed
missing build inputs in that partial copy. Restoring them from the same
`HEAD` produced five ARM EABI5 objects. The three files in the working
checkout match `HEAD`. [Successful build
log](/tmp/ab8505-review.ICOikLHZ/arm-build.log) |
| 7 | Read Kconfig, Kbuild, `u8500_defconfig`, the AB8505 variant
predicate, and the last 20 subsystem commits. Confirmed the hardware
gate and enabled ARM build configuration. |
| 8 | Compiled the original and patched initialization bodies with a
mock RTC backend. Rejecting `0x15` returned `-EIO` before the fix and
success afterward. Rejecting retained register `0x16` returned `-EIO` in
both versions. The non-AB8505 case produced no power-cut writes in
either version. No physical-board failure or test result was verified. |
| 9 | Compared those results with the six requested criteria and the
checkout’s stable rules. The verdict relies on the verified hardware-
access bug. Field failure frequency, independent verification of bit 4
from the vendor manual, and deployed use of the removed filenames remain
unknown. |

**YES**

 drivers/power/supply/ab8500-bm.h     |  3 -
 drivers/power/supply/ab8500_bmdata.c |  1 -
 drivers/power/supply/ab8500_fg.c     | 85 ----------------------------
 3 files changed, 89 deletions(-)

diff --git a/drivers/power/supply/ab8500-bm.h b/drivers/power/supply/ab8500-bm.h
index 180a016b3662e..623b859d5e77f 100644
--- a/drivers/power/supply/ab8500-bm.h
+++ b/drivers/power/supply/ab8500-bm.h
@@ -246,7 +246,6 @@ enum bup_vch_sel {
 #define AB8505_RTC_PCUT_CTL_STATUS_REG	0x12
 #define AB8505_RTC_PCUT_TIME_REG	0x13
 #define AB8505_RTC_PCUT_MAX_TIME_REG	0x14
-#define AB8505_RTC_PCUT_FLAG_TIME_REG	0x15
 #define AB8505_RTC_PCUT_RESTART_REG	0x16
 #define AB8505_RTC_PCUT_DEBOUNCE_REG	0x17
 
@@ -287,7 +286,6 @@ struct ab8500_fg;
  *				battery full while in maintenance, in per cent
  * @pcut_enable:			Enable power cut feature in ab8505
  * @pcut_max_time:		Max time threshold
- * @pcut_flag_time:		Flagtime threshold
  * @pcut_max_restart:		Max number of restarts
  * @pcut_debounce_time:		Sets battery debounce time
  */
@@ -308,7 +306,6 @@ struct ab8500_fg_parameters {
 	int maint_thres;
 	bool pcut_enable;
 	u8 pcut_max_time;
-	u8 pcut_flag_time;
 	u8 pcut_max_restart;
 	u8 pcut_debounce_time;
 };
diff --git a/drivers/power/supply/ab8500_bmdata.c b/drivers/power/supply/ab8500_bmdata.c
index 9e95bd6e4ae67..0f04893d6bf92 100644
--- a/drivers/power/supply/ab8500_bmdata.c
+++ b/drivers/power/supply/ab8500_bmdata.c
@@ -98,7 +98,6 @@ static const struct ab8500_fg_parameters fg = {
 	.user_cap_limit = 15,
 	.pcut_enable = 1,
 	.pcut_max_time = 127,
-	.pcut_flag_time = 112,
 	.pcut_max_restart = 15,
 	.pcut_debounce_time = 2,
 };
diff --git a/drivers/power/supply/ab8500_fg.c b/drivers/power/supply/ab8500_fg.c
index 7e8416adb2ce5..069e7fee1d167 100644
--- a/drivers/power/supply/ab8500_fg.c
+++ b/drivers/power/supply/ab8500_fg.c
@@ -2370,14 +2370,6 @@ static int ab8500_fg_init_hw_registers(struct ab8500_fg *di)
 			goto out;
 		}
 
-		ret = abx500_set_register_interruptible(di->dev, AB8500_RTC,
-			AB8505_RTC_PCUT_FLAG_TIME_REG, di->bm->fg_params->pcut_flag_time);
-
-		if (ret) {
-			dev_err(di->dev, "%s write failed AB8505_RTC_PCUT_FLAG_TIME_REG\n", __func__);
-			goto out;
-		}
-
 		ret = abx500_set_register_interruptible(di->dev, AB8500_RTC,
 			AB8505_RTC_PCUT_RESTART_REG, di->bm->fg_params->pcut_max_restart);
 
@@ -2584,56 +2576,6 @@ static int ab8500_fg_sysfs_init(struct ab8500_fg *di)
 	return ret;
 }
 
-static ssize_t ab8505_powercut_flagtime_read(struct device *dev,
-			     struct device_attribute *attr,
-			     char *buf)
-{
-	int ret;
-	u8 reg_value;
-	struct power_supply *psy = dev_to_psy(dev);
-	struct ab8500_fg *di = power_supply_get_drvdata(psy);
-
-	ret = abx500_get_register_interruptible(di->dev, AB8500_RTC,
-		AB8505_RTC_PCUT_FLAG_TIME_REG, &reg_value);
-
-	if (ret < 0) {
-		dev_err(dev, "Failed to read AB8505_RTC_PCUT_FLAG_TIME_REG\n");
-		goto fail;
-	}
-
-	return sysfs_emit(buf, "%d\n", (reg_value & 0x7F));
-
-fail:
-	return ret;
-}
-
-static ssize_t ab8505_powercut_flagtime_write(struct device *dev,
-				  struct device_attribute *attr,
-				  const char *buf, size_t count)
-{
-	int ret;
-	int reg_value;
-	struct power_supply *psy = dev_to_psy(dev);
-	struct ab8500_fg *di = power_supply_get_drvdata(psy);
-
-	if (kstrtoint(buf, 10, &reg_value))
-		goto fail;
-
-	if (reg_value > 0x7F) {
-		dev_err(dev, "Incorrect parameter, echo 0 (1.98s) - 127 (15.625ms) for flagtime\n");
-		goto fail;
-	}
-
-	ret = abx500_set_register_interruptible(di->dev, AB8500_RTC,
-		AB8505_RTC_PCUT_FLAG_TIME_REG, (u8)reg_value);
-
-	if (ret < 0)
-		dev_err(dev, "Failed to set AB8505_RTC_PCUT_FLAG_TIME_REG\n");
-
-fail:
-	return count;
-}
-
 static ssize_t ab8505_powercut_maxtime_read(struct device *dev,
 			     struct device_attribute *attr,
 			     char *buf)
@@ -2830,30 +2772,6 @@ static ssize_t ab8505_powercut_write(struct device *dev,
 	return count;
 }
 
-static ssize_t ab8505_powercut_flag_read(struct device *dev,
-					 struct device_attribute *attr,
-					 char *buf)
-{
-
-	int ret;
-	u8 reg_value;
-	struct power_supply *psy = dev_to_psy(dev);
-	struct ab8500_fg *di = power_supply_get_drvdata(psy);
-
-	ret = abx500_get_register_interruptible(di->dev, AB8500_RTC,
-						AB8505_RTC_PCUT_CTL_STATUS_REG,  &reg_value);
-
-	if (ret < 0) {
-		dev_err(dev, "Failed to read AB8505_RTC_PCUT_CTL_STATUS_REG\n");
-		goto fail;
-	}
-
-	return sysfs_emit(buf, "%d\n", ((reg_value & 0x10) >> 4));
-
-fail:
-	return ret;
-}
-
 static ssize_t ab8505_powercut_debounce_read(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
@@ -2928,8 +2846,6 @@ static ssize_t ab8505_powercut_enable_status_read(struct device *dev,
 }
 
 static struct device_attribute ab8505_fg_sysfs_psy_attrs[] = {
-	__ATTR(powercut_flagtime, (S_IRUGO | S_IWUSR | S_IWGRP),
-		ab8505_powercut_flagtime_read, ab8505_powercut_flagtime_write),
 	__ATTR(powercut_maxtime, (S_IRUGO | S_IWUSR | S_IWGRP),
 		ab8505_powercut_maxtime_read, ab8505_powercut_maxtime_write),
 	__ATTR(powercut_restart_max, (S_IRUGO | S_IWUSR | S_IWGRP),
@@ -2939,7 +2855,6 @@ static struct device_attribute ab8505_fg_sysfs_psy_attrs[] = {
 		ab8505_powercut_restart_counter_read, NULL),
 	__ATTR(powercut_enable, (S_IRUGO | S_IWUSR | S_IWGRP),
 		ab8505_powercut_read, ab8505_powercut_write),
-	__ATTR(powercut_flag, S_IRUGO, ab8505_powercut_flag_read, NULL),
 	__ATTR(powercut_debounce_time, (S_IRUGO | S_IWUSR | S_IWGRP),
 		ab8505_powercut_debounce_read, ab8505_powercut_debounce_write),
 	__ATTR(powercut_enable_status, S_IRUGO,
-- 
2.53.0

