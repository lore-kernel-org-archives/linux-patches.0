Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873729;
	b=VZRvH2vul1A0cQvX7i0jiuG3PlspqS3wfQtwQtjOuQtu/CIrw4ecWavBYY9fWrz/Z7YA
	 TIfm9ZtPFjclWaWiEPXdGQiw+rZtmPKAYEvLcQNmA+FOoS+bKBMQckmeHWWrrTa+Wlng5
	 +/TBI22zRGrnXGGXW2/L6h6bxkrbBthA9bvG2HirYwxuaUJeyeNbntN5/MUTXhi7dZqmK
	 1V4naTIp9t5oljSHzfGitI95K6neHsf62TEJf+4nJ6y5uwO+R/9ubxU0Y/DQxvE8Irsck
	 fOuAfN1jNA2VdIaSjbH/6pJnjl+ybVe3vNL2sJkHb7AlWtkitvyYW4GsMSdy8nZQ96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=cEoc2KrpOwpoN8BpBqXwxU1neNy0p0n0U03+w0rWDz8=;
	b=kzl2MgBQNchCtFpkDd1UXW4WzUU5sOvgimNcjOIZM6D8oGwVtZTrq1Xs9J4LWxFOMQmq
	 fDudiEo21KSll7G5xhkZeTKqK53mdE5m6dU6qyFujSMTmeMK7DE2YoO/5ZusuFSwKhLk/
	 PLGCYmlFMa58h3axJEtV9P5lYz219L97UHfZufAyKNCdnAkqQwR/96DbOXWxbFWX3cFu9
	 6KHpowAUXWaUb6+9FaarV+vpjNltun05odKhxJWulesY7qrKnkR0gJcAGu4w+wRW+6cff
	 wX80XjlSOuXcLLUN/srn58MQUsc3UfG0C2x/tpvo8tgNMTtQrhqWsF3SNSscoK1Vnng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA1ZTQBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D8760AE6C2;
	Mon, 21 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA1ZTQBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D911D1F00AC4;
	Mon, 21 Dec 2026 17:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873728;
	bh=cEoc2KrpOwpoN8BpBqXwxU1neNy0p0n0U03+w0rWDz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mA1ZTQBYa8L5z2jcESCJb9XX8uS2sP1AjMDP2f72g6NEpk78/PEZLLtCXjhTms24u
	 gFYJQY8Zx8Ejp6rGChbu8eU979GmK0D84At+IietvlXvA0Lf++UOuxcR18o2cmGFog
	 T1IhwuX1x9GINXghfIQoDZEMlodMuFtfSnYJhn6m7EFdkxnaZmA0P0UCjqEyaCsovs
	 dmK8D6Y0gN+/QYq9vmydEohFpJoICJOrRU+XyHuVGAx1OeEpkFvkt3ouXOrK4v6Uwp
	 CnmCYXs5UvSnjuvI7BRlChOI+RedMu0Rc+fuqrmXpcC7QJ66NvQ5ERiDZB4ts76BEn
	 3U8l+WkrseYTA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] power: supply: restore hwmon if extension update fails
Date: Mon, 21 Dec 2026 11:53:25 -0500
Message-ID: <20261221171316.1184659-290-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit c996fa11ce8616aa3e8f5ebc34aa31a73dafac60 ]

power_supply_update_sysfs_and_hwmon() removes the existing hwmon group
before recreating it. If recreation fails, register_extension() rolled
back the extension but left hwmon absent.

After tearing down the failed extension, best-effort recreate hwmon so
the supply keeps its previous monitoring attributes when possible.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Link: https://patch.msgid.link/20260831155339.181487-3-ivanrwcm25@gmail.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c996fa11ce861` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). A failed extension registration can remove a working
battery’s entire hwmon interface, including voltage readings the battery
provided before the extension was attempted. The patch restores those
readings when a retry succeeds and preserves the original registration
error. It applies cleanly, and the patched code compiled against this
checkout. [Registration and rollback](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1556) · [ACPI battery
voltage property](/home/sasha/linux-cve/drivers/acpi/battery.c:350) ·
[hwmon voltage mapping](/home/sasha/linux-
cve/drivers/power/supply/power_supply_hwmon.c:31)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `power: supply:`. Action `restore`. The intent is to
recover the supply’s previous hwmon attributes after extension
registration fails. |
| 1.2 | The complete trailer list is `Signed-off-by: Iván Ezequiel
Rodriguez <ivanrwcm25@gmail.com>`, the `Link:` below, and `Signed-off-
by: Sebastian Reichel <sebastian.reichel@collabora.com>`. There are no
reporter, tester, reviewer, acknowledgement, `Fixes:`, or stable
trailers. [Patch submission](https://patch.msgid.link/20260831155339.181
487-3-ivanrwcm25@gmail.com) |
| 1.3 | The author identifies a specific failure sequence. The update
removes hwmon, recreation fails, and registration rolls back only the
extension. The commit supplies no crash trace, affected-version range,
or field reproducer. |
| 1.4 | This is an explicit error-recovery fix. The user-visible symptom
is the disappearance of monitoring attributes that worked before the
failed operation. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/power/supply/power_supply_core.c`,
**+10/−0**. One hunk changes `power_supply_register_extension()`. |
| 2.2 | Previously, `sysfs_hwmon_failed` removed the extension link and
fell through to unlink, free, and return. The new branch removes the
link, unlinks and frees the registration, calls
`power_supply_add_hwmon_sysfs()` once, warns if that fails, and returns
the original `ret`. An earlier failure to create the extension link
still takes the original cleanup path. |
| 2.3 | The bug is incomplete rollback. The update helper removes hwmon
before its only error-returning operation, the rebuild. The deferred
power-supply sysfs update does not recreate the separate hwmon device.
[Update helper](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1556) · [Deferred
work](/home/sasha/linux-cve/drivers/power/supply/power_supply_core.c:78)
|
| 2.4 | The ordering is correct. Registration holds `extensions_sem` for
writing. After unlinking the attempted extension, the rebuild discovers
properties from the base supply, battery info, and remaining extensions.
The hwmon helper releases partial allocations on error. The added work
is bounded to one retry on this failure path. [Property
lookup](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1373) · [hwmon rebuild and
cleanup](/home/sasha/linux-
cve/drivers/power/supply/power_supply_hwmon.c:372) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and the introducing diff identify `6037802bbae8` (`power:
supply: core: implement extension API`). It introduced both remove-
before-rebuild and the incomplete rollback. Ancestry checks place its
first mainline release in v6.14 and confirm it is an ancestor of this
checkout. |
| 3.2 | There is no `Fixes:` target. I inspected the blame-identified
commit directly. Later commits `288a2cabcf6b` and `21096800c5ac` added
extension discovery and adjusted sysfs handling. The local rollback
still lacks the hwmon retry. |
| 3.3 | Recent changes to this file include callback lifetime protection
(`5b4bd13e0552`) and supply discovery (`8d9c49185c1f`). The preceding
series patch, `2648e3d4ca08`, changes an OCV-table allocation error in
another function. |
| 3.4 | The author search found this patch and the OCV fix in the
upstream candidate’s history. `MAINTAINERS` identifies signer Sebastian
Reichel as the power-supply maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:21775) |
| 3.5 | All required helpers, labels, and locking exist in v7.3.6. The
candidate applied and compiled independently of the other series
patches. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v1, patch 2/5**. Its
revision search found only v1. Reichel’s reply confirms upstream
acceptance. The retrieved thread contains no objection or stable
nomination for patch 2. [Original patch](https://patch.msgid.link/202608
31155339.181487-3-ivanrwcm25@gmail.com) · [Maintainer reply](https://pat
ch.msgid.link/179113599816.190565.6789295553108719903.b4-ty@b4) |
| 4.2 | `b4 dig -w` identified Reichel, Rafael J. Wysocki, `linux-pm`,
`linux-kernel`, and the author as recipients. Reichel’s maintainer
action is documented. The thread supplies no separate `Reviewed-by:`
endorsement. |
| 4.3 | The commit link leads to the patch submission. The bug-text
search found the series thread. I could not verify an independent
incident report or an affected-user count. |
| 4.4 | The cover letter reports a successful `power_supply_core.o`
build with `CONFIG_POWER_SUPPLY=y` and a clean checkpatch run. The
companion patches concern the OCV errno, documentation, and whitespace.
The review comment on patch 4 concerns its ABI documentation. [Series
cover letter](https://patch.msgid.link/20260831155339.181487-1-
ivanrwcm25@gmail.com) |
| 4.5 | Stable-archive searches by subject and helper name produced no
matching discussion through the lore client. Direct web access to the
archive failed. An exhaustive stable-discussion history is unverified. |

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified function is
`power_supply_register_extension()`. |
| 5.2 | Direct callers are the battery-add callbacks in ChromeOS charge
control, AYANEO EC, Dell WMI DDV, Lenovo IdeaPad, Lenovo WMI Other, OXP
EC, Samsung Galaxy Book, Samsung Laptop, and Uniwill ACPI, plus
`test_power_configure_battery_extension()`. Uniwill has two registration
call sites. |
| 5.3 | Registration validates properties, allocates and links the
extension, adds its sysfs link, then updates hwmon. The rebuild
allocates managed resources, gathers supported properties, and calls
`devm_hwmon_device_register_with_info()`. Releasing the old group
unregisters the old hwmon device. [Registration](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1570) · [Managed hwmon
release](/home/sasha/linux-cve/drivers/hwmon/hwmon.c:1149) |
| 5.4 | A concrete hardware path is ACPI battery registration →
`battery_hook_add_battery()` → `ideapad_battery_add()` → extension
registration. ACPI battery descriptors advertise `VOLTAGE_NOW`, which
hwmon exposes as a voltage input. The test driver also reaches
registration at initialization and through its owner-writable `0644`
module parameter. I found no direct unprivileged registration trigger.
[ACPI registration](/home/sasha/linux-cve/drivers/acpi/battery.c:949) ·
[IdeaPad callback](/home/sasha/linux-
cve/drivers/platform/x86/lenovo/ideapad-laptop.c:2152) · [Test
parameter](/home/sasha/linux-cve/drivers/power/supply/test_power.c:755)
|
| 5.5 | The sibling unregister path also refreshes hwmon and ignores its
return value. This patch addresses failed **registration**, where the
previous extension set can be reconstructed exactly. [Unregister
path](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1618) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, consistent with the
Makefile. The checkout contains both the destructive refresh and the
rollback that returns with hwmon absent. [Local failure
path](/home/sasha/linux-
cve/drivers/power/supply/power_supply_core.c:1603) |
| 6.2 | `git apply --check --verbose` succeeded at a 13-line offset. The
original hunk also applied to a temporary copy with zero fuzz. Kbuild
compiled the patched core and hwmon objects against this checkout with
`CONFIG_POWER_SUPPLY_HWMON=y`. |
| 6.3 | Path-limited history and direct source inspection found no
equivalent restoration. The local deferred worker updates the power-
supply device’s attribute groups, so it does not repair the missing
hwmon child. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** — the change is in the shared power-supply class
used by multiple hardware drivers. Exposure requires extension
registration and enabled power-supply hwmon support.
[Kconfig](/home/sasha/linux-cve/drivers/power/supply/Kconfig:18) |
| 7.2 | The subsystem is actively maintained. Its latest 20 non-merge
commits in this checkout include charger error handling, battery
reporting, and power-supply driver fixes. The specific rollback predates
that recent activity, as established by blame. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are those monitoring an existing hwmon-capable
supply whose extension registration reaches the rebuild. With power-
supply hwmon disabled, the add helper is a success stub. [Configuration
stubs](/home/sasha/linux-cve/drivers/power/supply/power_supply.h:80) |
| 8.2 | The trigger is a rebuild error after removal of the old device.
A failed allocation is a verified example. The code establishes
reachability without a timing race. Field frequency is unknown. |
| 8.3 | **MEDIUM severity.** Monitoring software can lose the entire
hwmon interface for that supply after a single transient failure. The
ACPI voltage input is a concrete example. The evidence establishes loss
of monitoring, with no demonstrated crash, corruption, or security
impact. [hwmon userspace interface](/home/sasha/linux-
cve/Documentation/hwmon/sysfs-interface.rst:33) |
| 8.4 | **Moderate benefit, low regression risk.** One retry can restore
all previously exposed readings. A persistent error can still leave
hwmon absent, but the caller receives its original error and the kernel
warns about the failed restoration. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for inclusion is the verified loss of an
existing userspace interface, real hardware callers, a ten-line fix,
clean applicability, and successful build and control-flow checks. The
limits are the conditional trigger and best-effort recovery. Field
incidence and an on-hardware failure-path test remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Correct rollback order,
author-reported build, local Kbuild, and the focused before/after test
below. |
| Fixes a real user-visible bug | **PASS** | A failed extension can
remove readings supplied by the original battery. |
| Important issue | **PASS** | Loss of an existing monitoring interface
is a functional regression of medium severity under the local stable
rules. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| Small and contained | **PASS** | Ten added lines in one registration
error path. |
| No new feature or API | **PASS** | The change restores existing
attributes using an existing internal helper. |
| Applies to this tree | **PASS** | Zero-fuzz application and successful
object builds against v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary functional bug fix.

**9.4 Record:** The loss of pre-existing monitoring after a recoverable
registration failure warrants the bounded retry in this tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, HEAD, release description, and Makefile.
Matched the supplied subject and blob IDs to `c996fa11ce861`. Read the
full commit and trailers. |
| 2 | Inspected the parent source, candidate diff, `--numstat`, local
rollback, hwmon allocation and release paths, and property lookup. `git
diff --check` passed. Checkpatch reported zero errors and warnings. |
| 3 | Ran line-limited blame, inspected the introducing diff, and used
`merge-base --is-ancestor` against release tags and HEAD. Searched path-
limited file, function, series, and author history. Confirmed the
introducing commit and the independent OCV change. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read the
eight archived messages. Direct web and Atom lookups failed. The b4
archive client recovered the original thread and bug-text results.
Stable-scoped queries returned the client’s no-match response. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
identified the callers, ACPI dispatch, test-driver parameter
permissions, hwmon property mapping, and sibling unregister behavior. |
| 6 | Verified the local file was unmodified, searched its history for
alternative fixes, checked patch application, applied the hunk to a
temporary copy, and compiled both objects. The reviewed source file
remained unmodified. |
| 7 | Read the power-supply `MAINTAINERS` and Kconfig entries and the
latest 20 path-limited non-merge subsystem commits. |
| 8 | Ran the original and patched registration and update functions in
a userspace harness with stubbed kernel services. Both passed the
success and early sysfs-link-error cases. On a one-shot `-ENOMEM`, the
original lost the modeled base and prior-extension readings, while the
patched version restored both and returned `-ENOMEM`. When the retry
also failed with `-EIO`, the patched version warned once and still
returned the original `-ENOMEM`. This tested control flow; live kernel
and hardware behavior were not exercised. |
| 9 | Compared the verified user impact, test scope, patch size,
dependencies, and application result with the checked-out stable rules.
The decision does not rely on field frequency or a stable nomination. |

**YES**

 drivers/power/supply/power_supply_core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index c8e17e1d9a154..a0a3d878bf743 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1614,6 +1614,16 @@ int power_supply_register_extension(struct power_supply *psy, const struct power
 
 sysfs_hwmon_failed:
 	power_supply_sysfs_remove_extension(psy, ext);
+	list_del(&reg->list_head);
+	kfree(reg);
+	/*
+	 * update_sysfs_and_hwmon() may have already torn down hwmon before
+	 * failing to recreate it. Recreate without the failed extension.
+	 */
+	if (power_supply_add_hwmon_sysfs(psy))
+		dev_warn(&psy->dev, "failed to restore hwmon after extension error\n");
+	return ret;
+
 sysfs_add_failed:
 	list_del(&reg->list_head);
 	kfree(reg);
-- 
2.53.0

