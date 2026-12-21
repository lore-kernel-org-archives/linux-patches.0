Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874846;
	b=JuU1CRlKxVwo0tZBuBA6I+jRlpRxYG61rMRAGSlNk+A/UzsUqXg/FY24pm3ZxjzCLoA0
	 +hfxaijaP6rwluQdHYvcksji8K+t8P18QR1ltR9YkvyaCGQbwnXG9tuXZ29/Pq0myNJWY
	 sB2kgeT4GnatIBzA0AhFO500TMOjSLXN1QOJSkSySRd445eiIXN6RjXa9tCuSHR7MPkXD
	 Uwo2OZTRO9ywCY2d91ze57N1WMymUxvnlOS/vBRRGRrEKN6/nheZc+PxsvpBJA4EJ3D4c
	 quWmO8pxW3nqiMm06DXVctYO8pmf3uuz8xXumHukn1FoQPBwXvxCVgFTUZpgDbh2cqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vehSkntmGlnq5kU/rOq9OyJGnBWhPuaAb20FHCMbG4o=;
	b=DY3NKBOJ4GmMuxvghlQc+OHoMA6hw1FY6xtIOoaDD2/IvCSjp59Wr4xGArLOHk2wED7e
	 COM9UmyrV4gHPDURqUXP/OzjTmfBeafSj7mlj86ql3LYmNIXmBFyAqPvmq6A1N/FfSWRj
	 SakfVWxrGcoM11ooJs+lGpJ0NQPnCWXpvmA2JWelrwzHPkP3V7klpp960dzbS5XdqJu8v
	 AwWJO1MWQk9oteOZHxBLUdgJp9SOOHVqOyi4j0fZtgt3tpQ3VImvNdZNToiR/APMvDu11
	 2m1Jh4ZM5tB+RfQfnUm5DRaJoQncyOJd4vhyeXN3FFW7hNlidwmBTXoZNLNsP7N0EaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro+aVFvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B624F60BD4EE;
	Mon, 21 Dec 2026 17:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ro+aVFvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B46C1F000DE;
	Mon, 21 Dec 2026 17:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874846;
	bh=vehSkntmGlnq5kU/rOq9OyJGnBWhPuaAb20FHCMbG4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ro+aVFvBH6LVupf2v2h9abivj65zSS6fXGRWbPnMYyoRhwCxO8wx25YNVTSyaDPWB
	 jD7cOHra3/TH6iUqhA791iN7cK74H4m1tsD8fSKwlTZSiwdPBKtBgSPkDdkIYgwIm6
	 gnQJhwBcEMY2UnjZIc5SBOlDq+4Wk4ftgl+UbY9I5bOfopVzOt6ruCw3drgySpn3OX
	 ooHalgnkzpuxVWz+WVjhoIBbrCdm8DkEb5rpGmEa8WbJf7R5zxTdMi8UJWexm5e9XT
	 FIcKAobz7fW89Nt7VwO1VpqrV0g4Q8xi+LxNlypcnnjnpuBQ+lu+eUo20vAvNWeeMh
	 xepSw+W7nrrQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Helge Bahmann <hcb@chaoticmind.net>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	basavaraj.natikar@amd.com,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: amd_sfh: Add DMI quirk and module param to disable interrupts
Date: Mon, 21 Dec 2026 12:03:29 -0500
Message-ID: <20261221171316.1184659-894-sashal@kernel.org>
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

From: Helge Bahmann <hcb@chaoticmind.net>

[ Upstream commit e24456115c87b96401647029049d9487b62a0fe4 ]

Expose intr_disable as a module parameter to allow runtime override.
Add DMI quirk for ASUSTeK VivoBook TP420UA/TM420UA which requires
interrupts disabled for correct sensor operation.

Signed-off-by: Helge Bahmann <hcb@chaoticmind.net>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e24456115c87b` to the checked-out v7.3.6 tree.** The ASUS
VivoBook TP420UA/TM420UA needs the **interrupt-disable bit cleared** in
MP2 v2 sensor commands. The commit message reverses that detail. The
code implements the behavior Helge Bahmann described in his original
submission, and a local before-and-after test confirmed that the ASUS
match changes the command bit from `1` to `0`. The patch applies cleanly
and the patched driver object builds. [Author’s original
submission](https://lore.kernel.org/linux-
input/6879487.lOV4Wx5bFT@lothlorien/) · [Local driver](
/home/sasha/linux-cve/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c:59)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `HID: amd_sfh`, action `Add`. The stated intent is to
restore ASUS sensor operation with a DMI quirk and expose an interrupt
setting. |
| 1.2 Tags | `Signed-off-by: Helge Bahmann <hcb@chaoticmind.net>` ·
`Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>` ·
`Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>` · `Signed-
off-by: Jiri Kosina <jkosina@suse.com>`. These are all the trailers. |
| 1.3 Body | The author identifies incorrect sensor operation on the
TP420UA/TM420UA. The message gives no affected release, trace, or error
code. Its descriptions of interrupt polarity and a “runtime override”
both need qualification from the code. |
| 1.4 Hidden fix | The DMI addition restores operation on existing
hardware. The module parameter is a separate, user-visible addition. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/hid/amd-sfh-hid/amd_sfh_pcie.c`,
**+9/−0**. Two lines declare and describe the parameter. Seven add a DMI
entry. No function body changes. |
| 2.2 Before and after | **Hunk 1:** `intr_disable` defaults to `true`
and gains a Boolean boot/module-load parameter. Mode `0444` exposes it
read-only in sysfs. **Hunk 2:** the ASUS previously retained `true`.
Matching both its vendor and product now invokes `mp2_disable_intr()`,
which assigns `false` during PCI probe. |
| 2.3 Mechanism | The v2 start, stop, and stop-all routines copy that
Boolean directly into the firmware command. The quirk clears the disable
bit. PCI IRQ setup is a separate path. |
| 2.4 Quality and risk | The quirk reuses the existing HP workaround.
The principal limitation is parameter precedence: on either matching
machine, probe overwrites an explicit `intr_disable=1`. On an unlisted
v2 machine, the parameter changes behavior only when explicitly
supplied. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `b300667b33b2b` began setting the disable bit in all three
v2 commands, first released in v5.17. `c1db0073212ef` introduced the
Boolean and HP exception, first released in v6.9. Both are ancestors of
local `HEAD`. These dates establish the code history. The exact first
failing ASUS release is unverified. |
| 3.2 `Fixes:` target | The candidate has no `Fixes:` trailer. The
earlier HP fix does name `b300667b33b2b` and explains that the HP
firmware cannot handle the disable bit being set. |
| 3.3 Related history | The local file history includes MP2 version
tracking, tablet-mode registration, and PCI BAR validation. None
supplies the ASUS match. The candidate is patch 1 of a four-patch
submission. |
| 3.4 Author | The path-limited HID history search found this candidate
under Helge Bahmann’s name upstream. `MAINTAINERS` lists signatories
Basavaraj Natikar for AMD SFH and Jiri Kosina for HID core. |
| 3.5 Prerequisites | The Boolean, DMI callback, table, probe call, and
v2 command writers all exist locally. Patches 2–4 are independent new-
SoC work. |

### Phase 4 — Mailing lists and reports

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the September 2 patch by
patch ID. `-a` found v1 of this four-patch series. Earlier April and
July submissions contain the same ASUS strings and callback. Bahmann
explicitly described clearing the disable flag to restore operation. The
September automated review flagged the reversed wording, parameter
precedence, and read-only mode. The code confirms all three
observations. No human NAK or stable nomination appeared in the
retrieved thread. [Earlier discussion](https://lore-
kernel.gnuweeb.org/linux-
input/ecadaac8-e222-420a-ac5b-4d529fb3317e%40amd.com/T/) · [September
review](https://lore-kernel.gnuweeb.org/linux-
input/20260902135453.5C9351F000E9%40smtp.kernel.org/) |
| 4.2 Recipients | `b4 dig -w` identified Basavaraj Natikar, Jiri
Kosina, Benjamin Tissoires, `linux-input`, and Helge Bahmann. Mario
Limonciello reviewed the series and Kosina acknowledged applying it
upstream. [Series thread](https://lore-kernel.gnuweeb.org/linux-
input/59682a31-49b9-4db2-b8b4-6abaf27fa9fc%40kernel.org/T/) |
| 4.3 User impact | A TM420UA owner posted a sensor-discovery failure
with zero sensors enabled and error `-95`. That establishes a real
symptom on the named model. The report does not isolate this commit as
the remedy. Bahmann’s submission is the direct evidence for the remedy.
The affected population size is unknown. [TM420UA owner’s
report](https://github.com/sebanc/brunch/issues/1940) · [Bahmann’s
submission](https://lore.kernel.org/linux-
input/6879487.lOV4Wx5bFT@lothlorien/) |
| 4.4 Series context | The cover letter explicitly separates the ASUS
quirk from patches 2–4, which add a PCI ID and change presence and
device-mode reporting for newer SoCs. [Cover
letter](https://lore.kernel.org/linux-
input/20260902134431.3146117-1-Basavaraj.Natikar@amd.com/) |
| 4.5 Stable discussion | Searches of the stable-list mirror by subject,
model, and SHA returned no matches. A separate submission nominated a
similar quirk for the **TP420IA** and reported hardware testing on that
model. Its test and nomination apply to that different DMI entry.
[TP420IA submission and test](https://lists.openwall.net/linux-
kernel/2026/10/19/1674) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No functions are added or edited. The existing
functions that determine the outcome are `mp2_disable_intr()`,
`amd_start_sensor_v2()`, `amd_stop_sensor_v2()`, and
`amd_stop_all_sensor_v2()`. |
| 5.2 Callers | `amd_mp2_pci_probe()` passes the table to
`dmi_check_system()`, which invokes the callback on a match. The v2
operations table supplies start and stop during client initialization,
power management, and teardown, and stop-all during removal and
shutdown. |
| 5.3 Callees | The callback assigns the Boolean and returns. The
command writers encode it and use `writel()` to submit the command to
MP2. The v2 IRQ handler separately clears pending interrupts. |
| 5.4 Reachability | PCI probe selects the v2 operations and schedules
`sfh_init_work()`. That calls `amd_sfh_hid_client_init()`, which starts
sensors and checks their responses. If none enables, it returns
`-EOPNOTSUPP` before registering sensor HID devices. In this checkout
the failure occurs in deferred initialization. [PCI probe](
/home/sasha/linux-cve/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c:544) ·
[Sensor discovery]( /home/sasha/linux-cve/drivers/hid/amd-sfh-
hid/amd_sfh_client.c:312) |
| 5.5 Similar patterns | The HP ProBook x360 435 G7 uses this same
callback. The SFH 1.1 command writers set their own bit directly. The
new parameter controls the v2 writers that read the global. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138e`, confirmed by the Makefile. The local table contains
only the HP quirk, so the ASUS receives the default disable bit. |
| 6.2 Backport difficulty | `git apply --check --index` passed. Compared
with the candidate’s parent, the local file differs only by PCI BAR
checks farther down in probe. The exact patch applied to a temporary
copy and the patched `amd_sfh.o` compiled and linked. |
| 6.3 Equivalent fix | Local source and path-limited history searches
found no TP420UA/TM420UA entry or alternate workaround for it. The
existing HP entry cannot match the ASUS vendor and product. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by population. This concerns the AMD
Sensor Fusion Hub PCI/HID driver on specific convertibles. Loss of the
sensor hub is material to their owners. |
| 7.2 Activity | The latest 20 local subsystem commits include November
HID-report fixes, September BAR validation, and August tablet-mode work.
The interrupt workaround predates that activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The automatic change requires the AMD SFH driver, the
matching ASUS DMI strings, and a command path that consumes the v2 bit.
The Kconfig option is `CONFIG_AMD_SFH_HID`. |
| 8.2 Trigger | Normal driver binding and sensor initialization are
sufficient. No application action, timing race, or elevated user action
is needed to encounter the failure. Supplying a module-load option is a
separate administrative action. |
| 8.3 Severity | **MEDIUM** for the system, with loss of sensor
functionality on the affected laptop. A discovery failure is documented.
The evidence establishes no crash, corruption, or security impact. |
| 8.4 Trade-off | **High benefit for affected owners, low default
regression risk.** The automatic behavior change is gated by both DMI
strings. The broader cost is a new load-time interface with the
precedence limitation described above. |

### Phase 9 — Decision

**9.1 Record:** The evidence for backporting is the author’s model-
specific workaround, an independent report of sensor-discovery failure,
the existing HP precedent, a clean local build, and a verified command-
bit change. The evidence against is the unnecessary breadth of the
module parameter and the misleading changelog. An end-to-end run of the
final commit on a TP420UA/TM420UA remains unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** for the hardware fix | The
author’s original description agrees with the command writers. The
patched driver built, and before-and-after tests exercised DMI selection
and command encoding. Hardware-test limits are stated above. |
| Fixes a real user bug | **PASS** | The author reports restoring
VivoBook operation. An owner independently documented failed discovery
on the TM420UA. |
| Important issue | **PASS** | Loss of sensor functionality qualifies
under the local rules’ explicit hardware-quirk provision. |
| Small and contained | **PASS** | Nine added lines in one existing
driver. |
| No new features or APIs | **FAIL** | `intr_disable` is a new user-
visible boot/module-load parameter. |
| Applies to this tree | **PASS** | Exact patch passed the index check
and built against v7.3.6. |

**9.3 Record:** The model-specific DMI entry qualifies for the hardware-
workaround exception. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.4 Record:** I recommend the complete candidate for v7.3.6. The
optional parameter has a documented limitation, but the ASUS workaround
operates automatically and independently of it.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, release, Makefile, and exact commit
message. Compared the subject and all four trailers with the supplied
candidate. The matching project directory had no memory index. |
| 2 | Read `git show --numstat`, both hunks, the callback, all local
`intr_disable` references, module-parameter declarations, and sysfs
permission handling. Confirmed +9/−0, command-bit polarity, and `0444`
behavior. |
| 3 | Ran line-limited blame, inspected `b300667b33b2b` and
`c1db0073212ef`, and checked ancestry against release boundaries and
`HEAD`. Searched path-limited file, subsystem, and author history and
checked `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read the ten-
message September mbox and the sixteen-message earlier thread. Direct
lore requests and some `b4` lookups returned access or server errors.
The saved threads and archive mirror supplied the discussions. Checked
the TM420UA report, the separate TP420IA test, and the stable-list
mirror. The HP Bugzilla page blocked access. The Ubuntu tracker entry
concerned Zen 6 enablement. |
| 5 | With no semcode tool available, used `git grep` and source
inspection to trace DMI matching, PCI probe, deferred initialization,
HID registration, v2 MMIO writes, power management, teardown, and the
separate SFH 1.1 path. |
| 6 | Compared the candidate parent with `HEAD`, searched for equivalent
fixes, checked the exact patch against the index, and applied it to an
archived copy. Built `amd_sfh_pcie.o` and `amd_sfh.o` with
`CONFIG_AMD_SFH_HID=m`. `readelf` confirmed Boolean parameter metadata.
The checkout’s driver sources remained clean. |
| 7 | Read the driver Kconfig, maintainer entries, and latest 20 path-
limited subsystem commits to verify scope and activity. |
| 8 | Compiled a userspace harness using the baseline and patched DMI
table, callback, kernel matching logic, and v2 start-command writer with
simulated MMIO. All six cases passed on each version. The ASUS default
changed from `1` to `0`. The existing HP case, different product,
different vendor, and explicit-setting cases behaved as predicted. |
| 9 | Compared the verified behavior with the checked-out stable rules
and all six requested criteria. The hardware behavior of the final
binary on the exact ASUS model, the first failing ASUS release, and the
number of affected owners remain **unverified**. |

**YES**

 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 061a63519d441..ac24811ca3aa3 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -41,6 +41,8 @@ module_param_named(sensor_mask, sensor_mask_override, int, 0444);
 MODULE_PARM_DESC(sensor_mask, "override the detected sensors mask");
 
 static bool intr_disable = true;
+module_param_named(intr_disable, intr_disable, bool, 0444);
+MODULE_PARM_DESC(intr_disable, "override the interrupt disable sensor bit");
 
 static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32 sensor_sts)
 {
@@ -313,6 +315,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook x360 435 G7"),
 		},
 	},
+	{
+		.callback = mp2_disable_intr,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook_ASUSLaptop TP420UA_TM420UA"),
+		},
+	},
 	{}
 };
 
-- 
2.53.0

