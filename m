Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873827;
	b=wQ+ZE5PB763lgOx95jclVgWu6+zM9UIX2l7p8K4vnKOFxzQttPXgkWMnNyDCltgxo0XB
	 tDMZCD5Kr+9MCSpJ6KDz638ed5kMhSbmxjmfvDltxOXA9zQAMNsBsyip2Sb+DMcPa0sx4
	 s6gJ6gRTEGEMwWRNKB+SngV50WpZFxOWUNzDXxIIJ5ZtnQoYbuN5AYBQA+psr7I3GPCIN
	 hoCdVneeiaAEbN6HpyfLlGbOAUUv58O2o0aagnHzfAUJNhFRIF+XQqUh4caq9Np5RFqyS
	 Gqlw7IJgfU025AKc2qhDT+RoBWUANL9f0ntefqghWXDIiu7ABjm8mngvoCu4BSZLhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=glM+w2UlTqJuV5gM9OR8wBQARXDL7+2Dy/Issy7LEo0=;
	b=v+Xa9zCTWQEeLmle38IuHA1doh1pQM1Pe2nXQwjaJYU4WADMNGQ2bTJYK17+bRTFJW2s
	 H34KtcDMFKl7K8ByNl9/AUOXdLUCZJDcwvwTIUTgcwRBL/iLrxBfwRATT4+xfm8XvfdLO
	 r7DgSLQT0jetAQ7g5BXzloMCgGmYD8NIYnSA2sp1KPhZ/DWFw/ee5VP4fLS66ooZOICKC
	 ZGx2s+3ND8Ps1omIPp3vViI34ico7DSBWM7dpCVNJOy/TybzGNAoNUaYPeMIUVjr3btv5
	 MogeHd3LGEULmZEngXqXvVy9U7ZblR1pZvlxzapq0QeeA0Js+4FSBmF2MgemmeTtKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyuFqcIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A840360A2603;
	Mon, 21 Dec 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyuFqcIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330661F000E7;
	Mon, 21 Dec 2026 17:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873827;
	bh=glM+w2UlTqJuV5gM9OR8wBQARXDL7+2Dy/Issy7LEo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IyuFqcIm8VkFaxgOp7Fr2QxVIEXk4PcKqSOtqVvReKNOt2kqJMFN49f0lOw2HAIg4
	 xp986qUJlFsYFLB0f+TZriOXVEQ87cyvIaAaNHx3ty6ixqYMeFTLOk3BG5h4afKRl9
	 Xqv3dWUmPplnL8lQIGQfNvc+TKl4gmz7FQ1BsqXtqlbh6rhV7iTn8ZWJXEslh6Knj+
	 Zjji1WifkSOB+T/kSbbSa1d4JM7fke3qPWzrMOWnALGIpwloYfHvQwDNF4Edp9Nlmy
	 +C3TwBo27GSzoPp5iYz1uIWrFCBn7v7eDIkCPA9rLcFYiQKzt1otg0p+8q0vSD0FVg
	 8JP4+rMQgEupg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jon Hunter <jonathanh@nvidia.com>,
	Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	thierry.reding@gmail.com,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] arm64: tegra: Add the USB Type-C controller for IGX Orin
Date: Mon, 21 Dec 2026 11:54:18 -0500
Message-ID: <20261221171316.1184659-343-sashal@kernel.org>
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

From: Jon Hunter <jonathanh@nvidia.com>

[ Upstream commit 720ff66b5a00b8fbe86715995b9697f4e955a52d ]

Add the USB Type-C controller that is present on the NVIDIA IGX Orin
platform and hook up the Type-C controller connector to the USB2 OTG
port on the Orin SoC. The vdd-supply for the Type-C controller is
provided by fixed voltage 5V regulator and so populate this regulator
for the IGX platform too.

Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `720ff66b5a00` to the checked-out Linux 7.3.6 tree.** Its IGX
Orin device tree enables USB2 port 0 for dual-role operation but omits
the STUSB1600 that reports cable events to its role switch. I reproduced
the resulting binding error on the unmodified board DTB. The patch
applies without edits, and the patched DTB passes the relevant binding
checks. Physical host/device switching was not tested.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `arm64: tegra`, action `Add`. The stated
intent is to describe the USB Type-C controller fitted to IGX Orin and
connect it to the SoC’s USB2 OTG port. |
| 1.2 Tags | `Signed-off-by: Jon Hunter <jonathanh@nvidia.com>` and
`Signed-off-by: Thierry Reding <treding@nvidia.com>` are the complete
trailers. There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-
by`, `Acked-by`, `Link`, or `Cc` trailers. |
| 1.3 Body | The author identifies the physical controller, its
connection to the OTG port, and its fixed 5 V supply. The message gives
no affected version, runtime failure report, or reproduction procedure.
|
| 1.4 Hidden fix | The additive wording understates a concrete omission.
The local DTS already declares `usb-role-switch`, and its binding
requires a `connector` or `port` child. The shipped DTB has neither. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One board DTS changes,
`arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts`, with 36
insertions, zero deletions, and three hunks. No function changes. |
| 2.2 Hunk behavior | **1.** Adds the STUSB1600 at I²C address `0x28`,
GPIO K.6 level-low IRQ, both supply references, and a dual-role
connector. **2.** Adds the reciprocal endpoint on the existing `usb2-0`
role switch. **3.** Defines the controller’s fixed 5 V `vdd` supply.
These affect normal device discovery and cable handling. |
| 2.3 Mechanism | Without the I²C child, DT enumeration cannot
instantiate this controller. Without the graph connection, the connector
cannot identify this Tegra port as its role-switch provider. |
| 2.4 Quality | The changes are confined to the board. In the compiled
result, both endpoints point back to each other, both supply phandles
resolve at the stated voltages, and the interrupt resolves to the main
GPIO controller. Electrical behavior remains unverified. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame on the current file points to `a034db9e4dc8`, which
combined the board files. Following the old carrier DTS shows that
`c95711d7dbc4` introduced the OTG declaration without a connector when
IGX Orin support first appeared in v6.5. |
| 3.2 `Fixes` target | No tag to follow. I independently verified that
the original board support and the later consolidation are ancestors of
local `HEAD`. |
| 3.3 File history | The local interrupt fix `2aedc7afffc6` changes the
audio codec IRQ. The difference between the candidate’s parent DTS and
the local DTS concerns GPIO keys. Neither changes the USB wiring. |
| 3.4 Author | `MAINTAINERS` lists Jon Hunter and Thierry Reding for
Tegra architecture support. Hunter previously added Type-C controller
wiring for Jetson AGX Xavier in `006fc90c2ab8`. |
| 3.5 Prerequisites | The STUSB160x driver (`da0cb6310094`), Tegra role-
switch support (`f67213cee2b3`), and Tegra Type-C graph binding
(`d4e0199bb554`) are all ancestors of local `HEAD`. The patch needs no
companion backport. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1, submitted September 10, 2026. The retrieved
thread contains the patch and Reding’s September 11 upstream acceptance.
It contains no change request, objection, or stable nomination.
[Original thread](https://lore.kernel.org/linux-tegra/20260910-tegra-
for-7-4-arm64-dt-v1-1-52e7bc535489@nvidia.com/T/) |
| 4.2 Review recipients | The submission went to Thierry Reding, Rob
Herring, Krzysztof Kozlowski, and Conor Dooley, with the devicetree,
linux-tegra, and linux-kernel lists copied. Reding replied. The thread
records no independent review or test from the other recipients. |
| 4.3 Bug report | Neither the commit nor the original thread identifies
a reporter or affected-user count. NVIDIA independently lists one Type-C
connector on this development kit. [NVIDIA IGX Orin
specifications](https://www.nvidia.com/en-us/edge-
computing/products/igx/) |
| 4.4 Series | The maintainer’s reply identifies the patch as `1/1`. The
revision and author searches found no companion in the submission. |
| 4.5 Stable discussion | The exact-subject stable archive query
returned no match. Some broader queries returned HTTP 403, so the
absence of all prior stable discussion is unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The relevant existing consumers are the
I²C core, `stusb160x_probe()`, and the Tegra XUSB pad controller. |
| 5.2 Callers | `of_i2c_register_devices()` enumerates available DT
children and creates I²C clients. The matching driver’s probe callback
is `stusb160x_probe()`. On the Tegra side,
`tegra_xusb_usb2_port_parse_dt()` sets up the role switch for the
declared OTG port. |
| 5.3 Callees | The STUSB probe gets the supplies and connector,
registers the Type-C port, looks up the switch with
`fwnode_usb_role_switch_get()`, and initializes the threaded IRQ. The
lookup follows the firmware graph to the provider. |
| 5.4 Reachability | A cable event reaches `stusb160x_irq_handler()`,
then attach/detach handling, `stusb160x_set_data_role()`, and
`usb_role_switch_set_role()`. Tegra’s callback schedules PHY
notification work consumed by its host and gadget drivers. This is a
physical connection event and requires no privileged userspace
operation. |
| 5.5 Similar patterns | The local Jetson AGX Xavier DTS uses reciprocal
endpoints between a Type-C controller and a Tegra OTG port. The local
STM32MP15 DK DTS also instantiates `st,stusb1600`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and omission | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The compiled baseline contains the enabled OTG port and
role-switch flag, but lacks the STUSB1600 node and both endpoint links.
|
| 6.2 Application and build | `git apply --check --verbose` passed. The
last hunk moved seven lines because of unrelated key definitions. Both
DTBs compiled with the same five pre-existing PCIe warnings. Targeted
`dt-validate` reported the missing child before the patch and no
diagnostics afterward. |
| 6.3 Alternative fix | Path-limited history searches and inspection of
the flattened baseline found no equivalent controller or graph
connection. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** — ARM64 Tegra board description for
the NVIDIA IGX Orin Development Kit. |
| 7.2 Activity | The latest 20 local NVIDIA DTS commits include IRQ
corrections, binding corrections, and board enablement. The IGX file
history shows that this specific omission dates to the original board
support. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users booting this IGX Orin DTB. Runtime benefit
requires the existing `CONFIG_TYPEC_STUSB160X` driver and USB role-
switch support. The ARM64 defconfig does not explicitly enable the STUSB
driver. |
| 8.2 Trigger | Device discovery occurs at I²C adapter registration.
With the driver enabled, normal cable attachment or removal exercises
the role-notification path. The omission is deterministic in the
baseline DTB. |
| 8.3 Severity | **MEDIUM** — Linux lacks controller-driven host/device
selection on this connector. The evidence establishes a board-function
defect. No crash, corruption, or security impact was reported. |
| 8.4 Trade-off | Meaningful benefit on the affected board and low
regression risk. The patch supplies the missing hardware description to
existing drivers. The residual uncertainty is operation on physical IGX
hardware. |

### Phase 9 — Stable decision

**9.1 Record:** The strongest evidence for backporting is the
reproducible binding failure, the verified driver path, the presence of
all prerequisites, and the clean result on the target DTB. The
limitations are the board-specific scope, configuration dependency, and
lack of a hardware test or independent user report.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before/after DTB build, targeted
schema validation, and binary checks of the graph, supplies, and IRQ.
Test coverage is structural. |
| Fixes a real bug | PASS | The baseline DTB omits a fitted controller
and violates the role-switch binding. |
| Important issue | PASS | The omission prevents automatic role
selection through that controller during ordinary use of the board’s
Type-C connector. |
| Small and contained | PASS | 36 added lines in one board DTS. |
| No new feature or API | PASS | Uses existing hardware, drivers,
bindings, and role-switch interfaces. |
| Applies to this tree | PASS | The upstream diff applies and the
patched 7.3.6 DTB builds. |

**9.3 Record:** This qualifies under the requested exception for a
device-tree correction to existing hardware. It also fixes an
independently verifiable defect in the local DTB.

**9.4 Record:** Backport the upstream patch unchanged to this checkout.

### Verification

- **Phase 1** — Read the upstream commit body and extracted its trailers
  with `git show`. Matched the subject and diff blob IDs to the supplied
  candidate.
- **Phase 2** — Checked the full diff, `--numstat`, and `--check`.
  Compared the three hunks with the local controller, connector,
  regulator, and pad-controller bindings. [Tegra role-switch
  binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/phy/nvidia,tegra194-xusb-
  padctl.yaml:262)
- **Phase 3** — Blamed both the current DTS and its predecessor. Used
  path-limited board and author history, inspected the relevant commits,
  and checked ancestry with `git merge-base --is-ancestor`. The original
  board commit is absent from v6.4 and present in v6.5-rc1 and local
  `HEAD`.
- **Phase 4** — Ran `b4 dig` in match, revision, recipient, and mbox
  modes and read both messages. Direct web fetches failed, but the mbox
  supplied the full thread. Queried the Tegra and stable archives and
  checked NVIDIA’s published connector specification. [Maintainer
  reply](https://lore.kernel.org/linux-
  tegra/178912284008.3590838.1903924603073103664.b4-ty@b4/)
- **Phase 5** — Semcode was unavailable. Traced I²C enumeration, probe,
  graph lookup, threaded IRQ handling, role updates, and Tegra PHY
  notifications in the checkout. Compared the Xavier and STM32 device
  trees. [STUSB probe](/home/sasha/linux-
  cve/drivers/usb/typec/stusb160x.c:634) · [Tegra role-switch
  registration](/home/sasha/linux-cve/drivers/phy/tegra/xusb.c:660)
- **Phase 6** — Verified the tag and Makefile version, dry-applied the
  diff, then applied it to a temporary copy of the local DTS. Compiled
  both DTBs with the local includes, compared compiler warnings, and ran
  targeted `dt-validate`. Two initial binary-inspection helpers failed
  to build or load. `pylibfdt` successfully verified the address, IRQ,
  supply voltages, and reciprocal phandles. The checkout’s board file
  was untouched. [Local OTG declaration](/home/sasha/linux-
  cve/arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts:173)
- **Phases 7–8** — Checked `MAINTAINERS`, NVIDIA DTS history, the board
  build target, Kconfig, defconfig, and the host/gadget notification
  consumers. Severity and regression risk are assessments based on that
  scope and call path. [Driver configuration](/home/sasha/linux-
  cve/drivers/usb/typec/Kconfig:91)
- **Phase 9** — Compared those results with the checkout’s stable rules
  and the requested DT exception. **Unverified:** physical cable
  switching, independent runtime testing, affected-user count, and a
  comprehensive history of stable-list discussion. [Local stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

**YES**

 .../nvidia/tegra234-p3740-0002+p3701-0008.dts | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts b/arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts
index 97cede1fcb70a..a4ddffb16d85f 100644
--- a/arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts
+++ b/arch/arm64/boot/dts/nvidia/tegra234-p3740-0002+p3701-0008.dts
@@ -93,6 +93,29 @@ rt5640_ep: endpoint {
 				};
 			};
 
+			typec@28 {
+				compatible = "st,stusb1600";
+				reg = <0x28>;
+				interrupt-parent = <&gpio>;
+				interrupts = <TEGRA234_MAIN_GPIO(K, 6) IRQ_TYPE_LEVEL_LOW>;
+				vdd-supply = <&vdd_5v_sys>;
+				vsys-supply = <&vdd_3v3_sys>;
+
+				connector {
+					compatible = "usb-c-connector";
+					label = "USB-C";
+					data-role = "dual";
+					power-role = "dual";
+					typec-power-opmode = "default";
+
+					port {
+						typec_con_ep: endpoint {
+							remote-endpoint = <&usb_role_switch0>;
+						};
+					};
+				};
+			};
+
 			/* carrier board ID EEPROM */
 			eeprom@55 {
 				compatible = "atmel,24c02";
@@ -173,6 +196,12 @@ usb2-0 {
 					mode = "otg";
 					usb-role-switch;
 					status = "okay";
+
+					port {
+						usb_role_switch0: endpoint {
+							remote-endpoint = <&typec_con_ep>;
+						};
+					};
 				};
 
 				usb2-1 {
@@ -473,4 +502,11 @@ vdd_3v3_wifi: regulator-vdd-3v3-wifi {
 		regulator-boot-on;
 		enable-active-high;
 	};
+
+	vdd_5v_sys: regulator-vdd-5v-sys {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd-5v-sys";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+	};
 };
-- 
2.53.0

