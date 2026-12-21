Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874757;
	b=Yzu+FcyHqwXU8N6/uXaH7BPl3t6v83dYPa8pyOXQZ6mEzQ3cWEsRgrUAQtebsWUHIW6q
	 +ZaKfGb0Y67IiJI1P1gH2VXrTwPoHJGSOsEL43g/iJbNHLl3MxDZAA3vhIX2eAW+VeBN+
	 +sG8NcT34T0VY/Sk28U+LRdJmMqmKVBFtwGjbZ8B+C4IcjDlTQ/9jlhcegFBB0v44nyqf
	 L7D3b0d++f/DK4TsorT52etOJWl+tBIYCQH44JMKuCE6cSpiIgNtzb4pA3JJeLg6EvTAe
	 sdOOWmlw5iOeal5pKG9Hso8kW0WRBS6y8SmIYwu9Fe8XtvNifvMTjtj/pzh+pSpDr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XDFZkPylIR1yQqZAqCgLCc5ItLDilu+HqKl8tcQMifA=;
	b=OYMbLvRPbJ1UkQTkS288OuOcA0edYERfiiFmV9rUOMzcRw8bZVIftcJWaenduPVk2Mtp
	 aeAirIT/6frdmdxfqOV1P1ESjYrQQ25I3xMlbSOqw2Nw0RVbJcJu0ynmzhtP6C6erl+CK
	 NLkckDva/iTexBl6ofB9eMPVOrTEuXAmFQWy7Mt/8YFWhb3m9L8oaSn0aGgx8M6TLmFuU
	 IW5QxkRubZ6k11xYZ2ptL/9YgWK8cXNNDxs9iwCwbI8TbMpp/I/jSvVyn2nUW7q5XQk1E
	 H0VJTtuulaAJfrs67YIH1MFYR72mYpE6SjIsb+tn9F61A+aTTvb5IhA9p+mJLBh7u2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeiRE0gz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4185260B8339;
	Mon, 21 Dec 2026 17:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeiRE0gz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A661F000E4;
	Mon, 21 Dec 2026 17:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874757;
	bh=XDFZkPylIR1yQqZAqCgLCc5ItLDilu+HqKl8tcQMifA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LeiRE0gzoUlWJLJwq/cw9xYSlrvsaEw/lh0nw1tN0YiYWK64hdCa31an3M4MQ6xaX
	 3G6NIcuReNxvTmYbH3meDPIefh6MkmvOvJy5v/BOrSKwT4dIG3tA/Jk1wnPa2Cav9k
	 Moi5NsaavVUbcrKIB1pU/0GUWGBxisW/AU9YPHXTjF964CalHCeC/2Aa1TkHFOAg69
	 XpqwizTdmnnJAblbBd9Xo9oFfvpiHNvMBXE1jOPXuSmUk99zHnaaIDIMYe7tANvLk2
	 4FszQs7PjaVOusfJoRFOPDynPib3Ex/0Cmj+32t5JIJ4VSLAukGuUaWaskSgELTx8w
	 YIhoVCflx8agA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	jonathanh@nvidia.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] arm64: tegra: Enable GPIO keys on Jetson AGX Thor
Date: Mon, 21 Dec 2026 12:02:38 -0500
Message-ID: <20261221171316.1184659-843-sashal@kernel.org>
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

From: Thierry Reding <treding@nvidia.com>

[ Upstream commit 973ee8b0dce11595209619303ddfba0ed7dc6a4c ]

The power and force-recovery keys are mapped to standard GPIOs so they
can be enabled for all derived boards. In addition, the power key can be
used to wake the system from sleep, so it needs to be marked as a wakeup
source.

Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `973ee8b0dce1` to the checked-out **Linux
v7.3.6** tree. The Jetson AGX Thor Developer Kit already has both
physical buttons, and this kernel already maps the power-button GPIO to
wake event 5. Its board DTB omits the declarations that let `gpio-keys`
report the buttons and arm the power key during suspend. The patch
applies without adjustment, and the compiled Thor DTB gains only the
intended key node. Physical button operation and suspend/resume were not
tested. [NVIDIA hardware guide](https://docs.nvidia.com/jetson/agx-thor-
devkit/user-guide/latest/hardware_layout.html) · [Local PMC wake
table](/home/sasha/linux-cve/drivers/soc/tegra/pmc.c:4787)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `arm64: tegra`. Action `Enable`. The stated intent is
to expose the Thor power and force-recovery keys and designate the power
key as a wake source. |
| 1.2 | The sole trailer is `Signed-off-by: Thierry Reding
<treding@nvidia.com>`. The commit has no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailer. |
| 1.3 | The author identifies fixed GPIO wiring shared by boards derived
from this design. The message describes the missing hardware
declarations and power-key wake capability. It gives no crash,
reproduction report, or affected version. |
| 1.4 | This is explicit board enablement that corrects an incomplete
description of shipping hardware. NVIDIA identifies both buttons on the
kit and documents the power button as a deep-sleep wake source.
[Hardware layout](https://docs.nvidia.com/jetson/agx-thor-devkit/user-
guide/latest/hardware_layout.html) · [Thor power-management guide](https
://docs.nvidia.com/jetson/archives/r38.2/DeveloperGuide/SD/PlatformPower
AndPerformance/JetsonThor.html) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `tegra264-p4071-0000+p3834.dtsi` gains 23 lines. `tegra264.dtsi`
gains one. There are no deletions or changed functions. Both files are
in the NVIDIA arm64 DT directory. |
| 2.2 | The first board hunk imports the input constants. The second
adds two active-low `EV_KEY` inputs on the always-on GPIO controller.
EE.1 reports `KEY_SLEEP` for force recovery. AA.5 reports `KEY_POWER`,
with `wakeup-source` and `EV_ACT_ASSERTED`. The SoC hunk imports the
Tegra264 GPIO definitions used by the board. |
| 2.3 | The defect is a missing DT description. Before the patch, the
compiled board tree supplied no `gpio-keys` device for these buttons.
With it, the existing driver can register both inputs and select the
falling edge of AA.5 for wakeup. [GPIO keys driver](/home/sasha/linux-
cve/drivers/input/keyboard/gpio_keys.c:599) |
| 2.4 | The properties match the existing binding, both offsets fit
their GPIO ports, and the PMC independently identifies AA.5 as the power
wake input. The remaining risk is board-level behavior, principally
physical wiring and wake operation. [Binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/input/gpio-keys.yaml:82) · [GPIO
port definitions](/home/sasha/linux-cve/drivers/gpio/gpio-
tegra186.c:1384) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `f369289d46e7` introduced the Thor board description without
keys. It is absent from v7.0 and present in v7.1-rc1 and local `HEAD`,
placing the omission in the initial v7.1 board support. Blame attributes
the later fan context to `a93db5724ada` and the SoC include context to
`65ef237e4810`. |
| 3.2 | There is no `Fixes:` target to follow. The board-creation commit
and its ancestry establish when the omission began. |
| 3.3 | Local board-file history contains the original board support and
the PWM fan addition. The file history also identifies `c70e6bc11d20`,
which supplied the Tegra264 GPIO controllers. The candidate was posted
as patch 2 of 2. |
| 3.4 | Thierry Reding is a listed Tegra architecture maintainer. His
local NVIDIA DTS history includes the original Thor board, its PWM fan,
and Tegra264 PCIe support. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:26866) |
| 3.5 | The GPIO-controller commit and `91d5b17fd387`, which populated
Tegra264 PMC wake events, are both ancestors of local `HEAD`. Companion
patch `3ee453a3dd11` standardizes recovery-key codes on Tegra210 and
Tegra234. The Thor patch builds independently of it. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` recovered the August 27, 2026 v1 submission. The
original thread contains the cover letter and two patches. It contains
no reply, objection, test report, or stable nomination. The posted and
committed additions match line for line. Their patch IDs differ because
the committed hunk has different surrounding context. [Original
submission](https://lore.kernel.org/linux-tegra/20260827-tegra264-gpio-
keys-v1-2-89518c5fb29f@nvidia.com/) |
| 4.2 | `b4 dig -w` identified Jonathan Hunter, Rob Herring, Krzysztof
Kozlowski, Conor Dooley, and the `devicetree`, `linux-tegra`, and
`linux-kernel` lists among the recipients. Independent review was
unverified. |
| 4.3 | No reporter or bug link appears in the commit or recovered
thread. An affected-user count is unavailable. |
| 4.4 | `b4 dig -a` found v1 only. Patch 1 changes four files for other
boards and supplies no definition consumed by patch 2. [Series cover
letter](https://lore.kernel.org/all/20260827-tegra264-gpio-
keys-v1-0-89518c5fb29f@nvidia.com/) |
| 4.5 | Stable-list searches for the subject and Thor button terms
returned no matches. No stable-specific objection or nomination was
found in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions change. The relevant existing entry points are
`gpio_keys_probe()`, `gpio_keys_gpio_isr()`, and `gpio_keys_suspend()`.
|
| 5.2 | The platform driver matches `compatible = "gpio-keys"`. Probe
parses the child nodes and calls `gpio_keys_setup_key()` for each. The
IRQ handler runs on button transitions. The PM callback runs during
system suspend. [Driver registration](/home/sasha/linux-
cve/drivers/input/keyboard/gpio_keys.c:1104) |
| 5.3 | Setup obtains each GPIO, calls `gpiod_to_irq()`, and requests
the IRQ. Probe registers the input device. When device wakeup is
enabled, suspend calls `gpio_keys_enable_wakeup()`, which arms only
marked buttons through `enable_irq_wake()` and programs the selected
edge. [Probe](/home/sasha/linux-
cve/drivers/input/keyboard/gpio_keys.c:845) · [Wake
setup](/home/sasha/linux-cve/drivers/input/keyboard/gpio_keys.c:945) |
| 5.4 | A physical transition reaches the GPIO ISR, debounce callback,
GPIO state read, and `input_event()`. Userspace can consume the
resulting input events. The wake path uses the GPIO controller’s
`wakeup-parent` and the PMC power-event mapping. [Event
reporting](/home/sasha/linux-cve/drivers/input/keyboard/gpio_keys.c:360)
· [GPIO wake-parent lookup](/home/sasha/linux-cve/drivers/gpio/gpio-
tegra186.c:1008) |
| 5.5 | The local Tegra194 P3509 board uses the same `KEY_SLEEP`
recovery key, `KEY_POWER` power key, and asserted-only power wake
arrangement. [Sibling board description](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra194-p3509-0000.dtsi:2264) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports `v7.3.6`, commit `1a0388846138`. The
unpatched P4071 DTB contains neither button. The AON GPIO controller,
PMC wake parent, GPIO header, and input binding are present. [Local SoC
description](/home/sasha/linux-
cve/arch/arm64/boot/dts/nvidia/tegra264.dtsi:3388) |
| 6.2 | `git apply --check` passed. I applied the exact commit diff to a
temporary copy of the local sources and compiled both listed Tegra264
DTBs before and after. All four compilations completed without
diagnostics. The P4071 DTB gained only `/gpio-keys` and its children.
The P3971 DTB was byte-identical. |
| 6.3 | Path-limited history and the decompiled baseline DTB show no
equivalent board fix. The local PMC mapping supplies the wake route, but
the baseline DTB supplies no button for `gpio-keys` to arm. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL, board-specific.** The change affects the arm64
NVIDIA hardware description. The local DTS Makefile builds the affected
P4071 board under `CONFIG_ARCH_TEGRA_264_SOC`. [DTS
Makefile](/home/sasha/linux-cve/arch/arm64/boot/dts/nvidia/Makefile:39)
|
| 7.2 | The latest 20 local NVIDIA DTS commits show active development,
including Tegra264 PCIe, PWM, pinctrl, interrupt corrections, and the
Thor fan. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users booting the P4071/P3834 Thor
board DTB with GPIO input support. The resolved local arm64 defconfig
enables Tegra264, Tegra GPIO, the Tegra PMC, GPIO keys, evdev, and
suspend. |
| 8.2 | Ordinary physical button use exercises the input path. Power-
button wake additionally requires suspend and enabled device wakeup. A
person at the board can press the keys without kernel privileges. No
timing race is involved. |
| 8.3 | **MEDIUM.** The stock DTB omits two physical input controls and
leaves the documented power-button wake route unconfigured by `gpio-
keys`. This is a user-visible functional omission. The evidence
establishes neither a system-wide hang nor data loss. |
| 8.4 | **Favorable for this tree.** The benefit is access to two
existing controls and a documented wake source. Regression exposure is
low given the board scope, existing driver and binding, clean build, and
identical sibling DTB. Physical wake behavior remains the material test
gap. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes documented hardware,
the existing AA.5 wake mapping, a missing board node, compatible
drivers, and a clean standalone build. The limitations are the narrow
board population and lack of a hardware test or independent test report.
The exact EE.1 wiring and end-to-end suspend/resume behavior were not
independently measured.

**9.2 Record:**

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** for DT correctness and
build testing. The compiled GPIO references, polarity, event codes, and
wake properties match the intended declarations. Hardware testing
remains unverified. |
| 2. Fixes a real user-visible problem | **PASS**. The baseline DTB
omits both documented buttons from the GPIO input path. |
| 3. Important issue | **PASS**. A documented power-button wake method
is a meaningful board function. Severity is **MEDIUM**. |
| 4. Small and contained | **PASS**. Twenty-four additions in two DTS
includes, with no driver changes. |
| 5. No new feature or API | **PASS** under the requested existing-
hardware DT exception. It uses established event codes, properties, and
drivers. |
| 6. Applies to this checkout | **PASS**. The exact patch applied and
the affected DTB compiled without adjustment. |

**9.3 Record:** The applicable exception is a **device-tree update for
existing hardware**. The local stable rules also recognize fixes with
concrete user benefit. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.4 Record:** Backport the candidate on its own to the checked-out
v7.3.6 tree.

### Verification

- **Phase 1.** Located the upstream commit by subject and board path.
  `git show` confirmed the author, message, and sole trailer. NVIDIA’s
  guides confirmed the physical buttons and documented wake use.
- **Phase 2.** `git show --numstat --patch` confirmed all three hunks
  and the `+23/+1` counts. Compared the properties with `gpio-
  keys.yaml`, the input constants, the Tegra264 GPIO port table, and the
  PMC wake table.
- **Phase 3.** Ran line-limited blame on both DTS files and the PMC
  table, path-limited file and author logs, `git show` on the board and
  companion commits, and `git merge-base --is-ancestor` for board
  introduction, prerequisites, and mainline inclusion. These established
  the introduction boundary and dependencies above.
- **Phase 4.** Ran `b4 dig` with its default, `-a`, `-w`, and `-m`
  modes. Direct web access to lore failed, and b4’s initial lookup
  methods returned errors. Its fallback recovered the three-message
  thread. Compared the mail and commit diffs directly to resolve the
  patch-ID difference. Stable-list `lei` queries returned no matches,
  and the exact-subject archive response said “No results found.”
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced platform binding, IRQ setup, input reporting,
  suspend callbacks, and GPIO-to-PMC wake forwarding. Compared the local
  Tegra194 sibling declaration.
- **Phase 6.** Checked the release tag, Makefile version, include chain,
  board history, and baseline DTB. Ran `git apply --check`, then
  preprocessed, compiled, decompiled, and compared both Tegra264 boards
  under `/tmp`. The Thor DTB resolved both references to `gpio_aon`,
  with offsets **33** and **5**, active-low flags, key codes **142** and
  **116**, and wake enabled only on power.
- **Phases 7–8.** Checked the DTS Makefile, latest 20 subsystem commits,
  driver Kconfig and Makefile entries, and resolved arm64 defconfig. The
  input and wake drivers are available in that configuration.
- **Phase 9.** Checked the local stable rules against the diff, build
  results, and documented hardware behavior. **Unverified:** runtime key
  events, physical EE.1 wiring, and waking a suspended Thor with this
  patched DTB. Compilation and source inspection are the extent of the
  local testing.

**YES**

 .../dts/nvidia/tegra264-p4071-0000+p3834.dtsi | 23 +++++++++++++++++++
 arch/arm64/boot/dts/nvidia/tegra264.dtsi      |  1 +
 2 files changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi b/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
index 4550e843f513c..d9c2d85d9b917 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi
@@ -1,5 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 
+#include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/input/gpio-keys.h>
+
 / {
 	aliases {
 		serial0 = &{/bus@0/serial@c4e0000};
@@ -22,4 +25,24 @@ fan: pwm-fan {
 		pwms = <&pwm4 0 40000>;
 		#cooling-cells = <2>;
 	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		key-force-recovery {
+			label = "Force Recovery";
+			gpios = <&gpio_aon TEGRA264_AON_GPIO(EE, 1) GPIO_ACTIVE_LOW>;
+			linux,input-type = <EV_KEY>;
+			linux,code = <KEY_SLEEP>;
+		};
+
+		key-power {
+			label = "Power";
+			gpios = <&gpio_aon TEGRA264_AON_GPIO(AA, 5) GPIO_ACTIVE_LOW>;
+			linux,input-type = <EV_KEY>;
+			linux,code = <KEY_POWER>;
+			wakeup-event-action = <EV_ACT_ASSERTED>;
+			wakeup-source;
+		};
+	};
 };
diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
index 6b2e3a6ab810f..db2ce0aa410e0 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 
 #include <dt-bindings/clock/nvidia,tegra264.h>
+#include <dt-bindings/gpio/nvidia,tegra264-gpio.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/mailbox/tegra186-hsp.h>
 #include <dt-bindings/memory/nvidia,tegra264.h>
-- 
2.53.0

