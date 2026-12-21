Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873632;
	b=UQNjdrEmnr/KJJPKMjww8O3JeeNzVpI5XyJGRYBNrByCO0CJm6nvbuWvbJWqIQu0Ryva
	 Y60XX0Wm7szkeD4pJYI8rp7Papl5iDSFelyczo9WmRIlBX7lkkP9Q0wfWB4ecwrWOH+IV
	 BywtaduJd+agyGFN8Y6BHDWHHuF9UT3W1eaId82ijeS0/3En7o/8JFN4jH15vukwYh3EM
	 IFSTgF1rUXlcEjs1jXUaTfn7pXNtUkdlBVJpixQUn25bJjMj3u7QNY4U2brS6dyrjUUXW
	 IP5QIBJG7JEdkBrL2npRw7Q2grWYb8r4ALbxss7WIiq1L+CI1ovqlLc8SyNqUJnOefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Cj4OoNWluWwPrjUtgeUu7jjPTG1BCnk8bdJsiAWi3TI=;
	b=xWJWdaaYdd4PF25LfPORFmIORsFGrbad4TjL+lJge4EVIEpLidfyboFx8LIpS6ckxATq
	 JxcK0CoLyiUQCidp8HBaQsF2pT5OMViQvkkgxLsQguOFfgNfWpbeINGczoRySL6UKfWhB
	 gpChSx5oYNbqfMmPuRHks/2Sai/Qrm7b8pOwUBv02gXsYl4LhUB8p+gyZotjecNwQwwLs
	 bvqHBCA2hQVFjYVD0lSTsJu07zU2cK7RmMzRl2coSjSEpkcLY7jQ9nyIiKZoOajCTgftc
	 L0WyU90JoBZg68xKDtAtmhMw81bndc3nvdToEI80ECgpNA5l4kfQSPnal4dpaXkGd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkMVdkf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4250F606E122;
	Mon, 21 Dec 2026 17:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkMVdkf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D6F1F000E8;
	Mon, 21 Dec 2026 17:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873632;
	bh=Cj4OoNWluWwPrjUtgeUu7jjPTG1BCnk8bdJsiAWi3TI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkMVdkf+VC/er++gZSexXDLSK421XbQl31l4GfOnbqlJikn1TU+ufz3N05K59U6PW
	 FKGKRyLj7QT2TC2wBJvbrCsOsxiKW79o+6ZCvvxWnzQK9BjbOLLewxBKBH9W0cVpAT
	 q8kk94idviHwDCk9My9YmQGFIC2+EWn+OFaLwMPRIcW29Sr8hjEIbZpfNeggkuK+6B
	 0fE9NDrHhWlwrMLmr9bsrDPPcWZeIiTsaaBGM1sZ8gNsTwr3D2PbG/kxbi+foBxBG3
	 Vaiiqo5I5mI90kpJqrf/TkJrFTAHKilmna1R7KaCsy5vbpVLcn+XKFXs6gCryg2Kfn
	 axGTigt1fJPwg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vibhor Goel <vibhor1102@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ACPI: dock: Retry probing battery docks after hotplug
Date: Mon, 21 Dec 2026 11:52:31 -0500
Message-ID: <20261221171316.1184659-236-sashal@kernel.org>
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

From: Vibhor Goel <vibhor1102@gmail.com>

[ Upstream commit 029d11df81278d99d8a0441ff45a5dfdfce0168b ]

On a ThinkPad T480 booted with the removable battery absent, reinserting
that battery can leave BAT1 missing from /sys/class/power_supply even
after firmware sends an ACPI add notification.

The battery dock platform device already exists, but its driver did not
bind while the battery was absent. During hotplug, acpi_bus_scan()
updates the ACPI device and attempts to attach it on the ACPI bus.
acpi_create_platform_device() does not create another platform device
because the existing physical node is still associated with the ACPI
device. Consequently, the existing platform device remains unbound.

Retry probing the battery dock platform device after hotplug_dock_devices()
has refreshed the ACPI state. Restrict this to battery docks. If the
platform device is already bound, device_initial_probe() leaves that
binding in place.

Signed-off-by: Vibhor Goel <vibhor1102@gmail.com>
[ rjw: Add empty code line after a conditional ]
Link: https://patch.msgid.link/20261003164019.11195-1-vibhor1102@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ACPI: dock: Retry probing battery docks after hotplug (upstream
029d11df81278), checked against v7.3.6

## What the commit fixes

Since v7.0 the ACPI battery driver binds to a platform device instead of
the ACPI device. For a battery bay with `_EJ0`, the platform device the
driver binds to is the `dock.N` device that `acpi_dock_add()` creates.

If the laptop boots with the removable battery out, `_STA` reports it
absent. The driver core then skips the match (`__acpi_match_device()`
returns false when `!device->status.present`), so the battery driver
never binds. When the battery goes back in, the rescan refreshes the
ACPI status but probes nothing. `acpi_create_platform_device()` returns
early because `physical_node_count` is already set, and nothing retries
probing the existing `dock.N`. The result: BAT1 stays missing from
`/sys/class/power_supply` until reboot.

Before v7.0 this worked. The hotplug rescan called `device_attach()` on
the ACPI device, and the battery's ACPI driver bound then. So this is a
regression on ThinkPads with hot-swappable rear batteries (the T480 is
the reported case). The fix adds one call after
`hotplug_dock_devices()`, `device_initial_probe(&ds->dock_device->dev)`,
and only for `DOCK_IS_BAT` docks.

## Phase 1: Commit message
- **1.1 Subject:** Record: subsystem `ACPI: dock:`; verb "Retry";
  intent: re-probe the battery bay platform device after a hotplug add.
- **1.2 Tags:** Record: one author SoB (Vibhor Goel); Rafael J.
  Wysocki's SoB (ACPI maintainer); `[ rjw: Add empty code line ]`;
  `Link:` to the patch. There is no `Reported-by`, `Tested-by`, `Fixes`
  or `Cc: stable`.
- **1.3 Body:** Record: on a T480 booted without the removable battery,
  reinserting it never brings BAT1 back, even after firmware sends the
  ACPI add notification. The author pins this on the existing `dock`
  platform device never being re-probed. The notes below the `---` say
  it was tested on a dual-battery T480 running a patched v7.2.8 kernel.
  Firmware add → automatic bind → BAT1 registered and seen by UPower;
  removing and reinserting after that also worked.
- **1.4 Hidden fix:** Record: this is a plain functional bug fix, a
  regression from the v7.0 driver conversion.

## Phase 2: Diff
- **2.1:** Record: `drivers/acpi/dock.c`, +9 lines (one comment, one
  guarded call) in `dock_notify()`, BUS_CHECK/DEVICE_CHECK dock path.
  Single-file surgical fix.
- **2.2:** Record: before, after `hotplug_dock_devices()` nothing re-
  probed the existing `dock.N` platform device. After, battery docks get
  `device_initial_probe()`, which is a no-op if a driver is already
  bound.
- **2.3:** Record: logic fix (missing probe trigger) in a hotplug path;
  category is a device-binding regression.
- **2.4:** Record: obviously correct and minimal.
  - `device_initial_probe()` is the standard driver-core retry and
    leaves an existing binding alone.
  - It runs under `lock_device_hotplug()` and `acpi_scan_lock`, the same
    context in which `acpi_bus_scan()` already registers and probes
    platform devices.
  - The battery driver is `PROBE_PREFER_ASYNCHRONOUS`, and
    `acpi_battery_probe()` takes no scan lock, so there is no deadlock
    risk.
  - Non-battery docks are untouched.

## Phase 3: History
- **3.1:** Record: the surrounding `dock_notify()` lines date from
  2006–2013 (Len Brown, Shaohua Li, Jiang Liu). The trigger is
  0a869409a9811 "ACPI: battery: Convert the driver to a platform one"
  (acpi-6.20-rc1, i.e. v7.0), which is in this tree.
- **3.2:** Record: no `Fixes:` tag. The effective culprit,
  0a869409a9811, is an ancestor of HEAD.
- **3.3:** Record: upstream `dock.c` changes after the fix are only
  treewide conversions. No follow-up fixes or reverts reference
  029d11df81278 in v7.4-rc5. It is a standalone single patch.
- **3.4:** Record: the author is not a regular ACPI contributor. The
  ACPI maintainer reviewed and applied it.
- **3.5:** Record: it only needs `device_initial_probe()` (present,
  `drivers/base/dd.c:1181`) and `DOCK_IS_BAT` / `ds->dock_device`
  (present). No prerequisites.

## Phase 4: Mailing list
- **4.1:** Record: `b4 dig -a` finds a single revision (v1, 2026-10-03).
  Rafael replied 2026-10-12 "Applied as 7.4 material, thanks!". There
  were no objections and no stable nomination.
- **4.2:** Record: sent to rafael@kernel.org with Cc lenb and linux-
  acpi.
- **4.3:** Record: there is no separate bug report. The author's own
  T480 reproduction is in the patch notes, against Fedora 7.2.8 (so 7.x
  stable kernels are affected).
- **4.4:** Record: not part of a series.
- **4.5:** Record: my `lei` searches for stable discussion returned
  nothing useful. The query may not have parsed, so this is
  inconclusive.

## Phase 5: Code semantics
- **5.1:** Record: modified function is `dock_notify()`.
- **5.2:** Record: called only from `acpi_device_hotplug()`
  (`scan.c:454`) for devices with `is_dock_station`, in the ACPI hotplug
  workqueue under both locks.
- **5.3:** Record: the new callee is `device_initial_probe()`, which
  leads to the battery platform driver's probe (async).
- **5.4:** Record: the path is firmware notify → `acpi_device_hotplug` →
  `dock_notify` → `hotplug_dock_devices` → new probe. It is reached by a
  physical event (battery insertion), not from userspace.
- **5.5:** Record: only battery bays reach this path.
  `acpi_scan_init_hotplug()` → `is_ejectable_bay()` → `acpi_dock_add()`
  applies when the battery has `_EJ0`.

## Phase 6: This tree (v7.3.6)
- **6.1:** Record: the bug is present. The battery driver is a platform
  driver here (`battery.c:1453`), and the dock code is identical to
  upstream's pre-patch state.
- **6.2:** Record: `git apply --check` succeeds; the patch applies
  cleanly.
- **6.3:** Record: no alternative fix is in the tree.

## Phase 7: Subsystem
- **7.1:** Record: ACPI dock/battery hotplug. IMPORTANT for laptops with
  swappable batteries (many ThinkPad generations with a "Power Bridge"
  rear battery).
- **7.2:** Record: the dock code is mature; the battery driver changed
  actively through 7.x.

## Phase 8: Impact and risk
- **8.1:** Record: platform-specific. Laptops with an ejectable ACPI
  battery bay that boot without the battery.
- **8.2:** Record: trigger is booting with the bay battery absent and
  inserting it later, which is a normal use pattern for these machines.
  Not reachable by unprivileged users.
- **8.3:** Record: the hot-inserted battery is invisible to the OS (no
  charge level, no power management of that pack) until reboot. A real
  user-visible regression since v7.0; severity MEDIUM.
- **8.4:** Record: benefit is moderate (restores pre-7.0 behaviour);
  risk is very low (one guarded, idempotent driver-core call).
  Favourable.

## Phase 9: Synthesis
- **9.1 For:**
  - Real regression introduced in v7.0 and present in 7.3.y.
  - Reproduced and tested on hardware, on a 7.2.x base.
  - Maintainer applied it.
  - 9 lines, clean apply, no dependencies, no follow-up fixes upstream.

  **Against:** no crash or corruption; it is a hardware-functionality
regression. No explicit stable request.

  **Unresolved:** I could not confirm whether anyone asked for it on the
stable list.
- **9.2 Stable rules checklist:**
  1. Obviously correct and tested: PASS (hardware test in the patch
     notes).
  2. Fixes a real bug: PASS (BAT1 missing after hot insertion).
  3. Important issue: PASS, borderline. It is a regression breaking
     hardware functionality, not a crash.
  4. Small and contained: PASS (+9 lines).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **9.3 Exception category:** Record: none, though it is close to a
  hardware-functionality regression fix.
- **9.4 Decision:** It fixes a v7.0 regression that exists in this tree,
  with negligible risk.

## Verification
- [Phase 1] Read the commit message and the original email's notes: T480
  test on v7.2.8, UPower detection, re-insertion after binding works.
- [Phase 2] Read `dock_notify()`, `hotplug_dock_devices()` and
  `acpi_dock_add()` in v7.3.6. The added call sits only in the
  successful-dock path and is guarded by `DOCK_IS_BAT`.
- [Phase 3] `git describe --contains 0a869409a9811` gives acpi-6.20-rc1
  (v7.0). `git merge-base --is-ancestor` confirms it is in HEAD.
- [Phase 3] `git log 029d11df81278..origin/master -- dock.c battery.c
  acpi_platform.c` shows no follow-up fix. `git describe --contains
  029d11df81278` gives acpi-7.4-rc1.
- [Phase 4] `b4 dig -a` finds a single v1. `b4 dig -m` thread shows
  Rafael "Applied as 7.4 material", with no objections.
- [Phase 5] `scan.c:454`: `dock_notify()` is called from
  `acpi_device_hotplug()` under `lock_device_hotplug()` +
  `acpi_scan_lock`.
- [Phase 5] `bus.c:1011`: match is refused when `!status.present`.
  `acpi_platform.c:156`: no new platform device when
  `physical_node_count` is set. Together these confirm the mechanism.
- [Phase 5] `battery.c`: `PROBE_PREFER_ASYNCHRONOUS`, and the probe
  takes no scan lock.
- [Phase 6] `git apply --check` of the upstream patch on v7.3.6
  succeeds. `device_initial_probe()` exists at `drivers/base/dd.c:1181`.
- UNVERIFIED: whether stable@ discussion exists (the lei query was
  inconclusive). I could not remove the scratch directory `/tmp/b4dig-
  dock`: the safety check blocked it because it is the current working
  directory, so it needs manual removal.

**YES**

 drivers/acpi/dock.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/acpi/dock.c b/drivers/acpi/dock.c
index d7f3a8912e6a1..24c5813ca2913 100644
--- a/drivers/acpi/dock.c
+++ b/drivers/acpi/dock.c
@@ -445,6 +445,15 @@ int dock_notify(struct acpi_device *adev, u32 event)
 				break;
 			}
 			hotplug_dock_devices(ds, event);
+			/*
+			 * The dock platform device already exists when an empty battery
+			 * bay becomes occupied, but its driver may not have bound while
+			 * the battery was absent.  Retry after the ACPI scan updates its
+			 * status, since the scan only attaches the ACPI device.
+			 */
+			if (ds->flags & DOCK_IS_BAT)
+				device_initial_probe(&ds->dock_device->dev);
+
 			complete_dock(ds);
 			dock_event(ds, event, DOCK_EVENT);
 			acpi_evaluate_lck(ds->handle, 1);
-- 
2.53.0

