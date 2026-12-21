Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874553;
	b=fNOpwPKuqrGvlJkYS+ks1ng/QFcDuLZOWfEZKObNXhTNiBobQAHNdh6USjiLLgakWukk
	 YS2zpMduB6FsnL3HmaxzAwXNc734gtIXRJSKhzuixitRlT6USSsS8tLdUmQril/S4x3NL
	 q7z7p2Ujg6fRSwYMKBfYSa8eqSgodz9ujg6PY9ML/Px+Xznrqp/DQZITKJG9Zzvi+u0tH
	 aWgcxn3/bQv+VO32k0LL62gKioh2L5qLa5Xad6nZh8PukMl8wo9hQUyix8+vtI3nMElY8
	 qau3W5P82rF54383majxqy+7NwL0wd8vJINs69twOBG4Y42fozbALiQh91sSfGLUyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1qlwO2qHFye15ePhI1kNUBtK48ELCbqEYbLWeVP2iNM=;
	b=UNVuC2NVVfl2++zEQmitLHMonF95jL6hqYqy1AYbUjgcjlJ5sQISFLEVgy4CsH5q2zRY
	 Aybc1aQ/uSCtMovnfCJzrcUXu/7PEE5OMNXKH7dTRYLGGetwokOIyiX4GIlgRjpHbEcTx
	 mkA1V9Ch6Qx3+Gf7SKpDo1oGt5sZthC/MYMI7g5jLtc/zd3OVR/m+3DxQwD9bMizb9YlV
	 4PzVO4J4Qd01G53PYFIBHgYOxleDV08BIRQ0xbB9RY2Imh3Cu0Ag3uImSkre8gmTdniyo
	 yMfjlYPE/iECrZncjaUfolmz1UNfoShDaI7XJEdDPfi+CygvHqqH5EYCbWa+q15dBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGKT7hCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5851E61292CA;
	Mon, 21 Dec 2026 17:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGKT7hCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F95C1F000DD;
	Mon, 21 Dec 2026 17:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874553;
	bh=1qlwO2qHFye15ePhI1kNUBtK48ELCbqEYbLWeVP2iNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AGKT7hCZUG95jhbJyQF+WNZ949sAO0h1mE3poK8I/CqV7lxjJEBw8v2HKpWVGoOla
	 hT5ryBfiqe2dboqgbAxfTA5viKkspFDYM/7L9wSo35/EHNQlZmKD4NgqkbjSOV7bRq
	 EDWaNoCUlsRK35D3oyBTWBAZsofUk1WmRX5qV69y9NmwjQg154JfBL8LTTB1ry0MzB
	 E3Feu8unnrA3+M8EFyJrZk6yLDYHDMb0f4gv3lXwE4W0qIivhSVcDru5L1E+sJR10I
	 +pTLSE9YdMQmXKl2vh0N7UkATd02SHruYdrT2hLYzW9jV3Om1BXCIbhgnqcoyAaMJ3
	 DntzYPaSZ7zJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] regulator: fan53555: Add support for Silergy SYM827
Date: Mon, 21 Dec 2026 12:00:47 -0500
Message-ID: <20261221171316.1184659-732-sashal@kernel.org>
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

From: Ben Grisdale <bengris32@protonmail.ch>

[ Upstream commit 0429619476621b4b8d68b09d7a090533d628ed0b ]

The Silergy SYM827 is a 6A synchronous step-down converter with a
similar I2C register map to the FAN53555.

SYM827 reports die ID 1. Its output starts at 600mV and increments in
12.5mV steps. No datasheet is available for this hardware, so the die ID
was read from devices, and the voltage range was taken from the
downstream driver [1].

Link: https://github.com/amazon-oss/android_kernel_amazon_mt8163/blob/7c8251b354f11a4703e6f7d5ad7b0c545bbed15d/drivers/regulator/sym827-regulator.c#L60-L62 [1]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
Link: https://patch.msgid.link/20261106-fan53555-silergy-sym827-support-v1-2-4e871c7f475c@protonmail.ch
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `042961947662` to the checked-out v7.3.6 tree.** The existing
FAN53555 driver can operate the SYM827 using its Silergy code, but it
lacks both the device match and the voltage mapping for die ID 1. The
11-line patch supplies both. It applies cleanly, builds for arm64 and
x86-64, and passes a before-and-after test of every possible Silergy die
ID. The stable rationale is the existing-driver device-ID exception.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:11)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `regulator: fan53555:` · **Add** · recognize the Silergy
SYM827 step-down converter. |
| 1.2 Tags | In order: `Link:` [Amazon driver, lines 60–62, reference
1](https://github.com/amazon-oss/android_kernel_amazon_mt8163/blob/7c825
1b354f11a4703e6f7d5ad7b0c545bbed15d/drivers/regulator/sym827-
regulator.c#L60-L62), `Signed-off-by: Ben Grisdale
<bengris32@protonmail.ch>`, `Link:` [original driver
patch](https://patch.msgid.link/20261106-fan53555-silergy-
sym827-support-v1-2-4e871c7f475c@protonmail.ch), `Signed-off-by: Mark
Brown <broonie@kernel.org>`. The driver commit has no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable Cc
trailer. |
| 1.3 Body | The author reports reading die ID 1 from physical devices.
With no datasheet available to him, he sourced the 600 mV minimum and
12.5 mV step from the downstream driver. The message gives no affected
kernel version, crash trace, or boot-failure report. |
| 1.4 Hidden fix | The subject accurately describes hardware enablement.
The concrete limitation is that v7.3.6 cannot register this regulator
under its new identifiers. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/regulator/fan53555.c`, **+11/−0**, four
hunks. One function changes, `fan53555_voltages_setup_silergy()`, along
with one enum and two match tables. |
| 2.2 Hunk behavior | **1.** Names Silergy die ID 1. **2.** Changes that
ID’s probe result from `-EINVAL` to a 600,000 µV minimum and 12,500 µV
step. **3.** Maps OF compatible `silergy,sym827` to the existing Silergy
vendor. **4.** Maps I²C ID `sym827` to the same vendor. |
| 2.3 Mechanism | Matching and voltage selection are separate
requirements. Adding the names alone would still leave ID 1 rejected.
Reusing the ID 8/9 minimum would put every selector 112,500 µV above the
downstream mapping. |
| 2.4 Quality | The new case uses the existing 64-selector
implementation. Selector 63 gives 1,387,500 µV, exactly Amazon’s
documented maximum. The downstream register definitions also agree on
the selector, enable, and mode bits. Physical output and timing were not
measured in this review. [Downstream register
definitions](https://github.com/amazon-oss/android_kernel_amazon_mt8163/
blob/7c8251b354f11a4703e6f7d5ad7b0c545bbed15d/include/linux/regulator/sy
m827-regulator.h) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ee30928ab616` introduced the Silergy setup, ID 8, and
unsupported-ID return. It first appeared in the v3.18 cycle, verified
absent from v3.17 and present in v3.18-rc1. `5365e3df4229` later added
ID 9. These establish the history of the driver, not a regression date
for SYM827. |
| 3.2 Fixes target | No `Fixes:` target to follow. Both historical
Silergy changes are ancestors of local `HEAD`. |
| 3.3 Related changes | Recent local driver changes include Silergy mode
support (`99bc5744e966`) and another voltage variant (`e739acbe05b0`).
The candidate was patch 2/2. Patch 1/2, `9d20773cdfb0`, adds one
compatible to the DT schema. |
| 3.4 Author | Ben Grisdale authored both series patches and a separate
TPS65132 regulator fix upstream. Local `MAINTAINERS` lists Liam Girdwood
and Mark Brown for regulators. Brown signed the driver commit.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:29258) |
| 3.5 Prerequisites | The checkout has every runtime helper and data
field the patch needs. The schema companion documents the compatible for
DT validation. The driver builds and its selector logic works
independently of that companion. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by exact patch ID. `-a`
found v1 only. The recovered five-message thread contains the cover
letter, both patches, a binding acknowledgment, and Brown’s acceptance.
It contains no objection, requested revision, or stable nomination.
[Series thread](https://lore.kernel.org/all/20261106-fan53555-silergy-
sym827-support-v1-0-4e871c7f475c@protonmail.ch/) |
| 4.2 Reviewers | `b4 dig -w` identified Girdwood, Brown, Rob Herring,
Krzysztof Kozlowski, Conor Dooley, Heiko Stuebner, and the kernel and
devicetree lists among the recipients. Dooley’s acknowledgment applies
specifically to the binding. |
| 4.3 Hardware evidence | The cover letter identifies the chip as an
external VPROC regulator on MediaTek MT8163 devices. Amazon’s Douglas
and Karnak board files independently identify it as `vproc` and specify
600,000–1,387,500 µV. Both use the downstream compatible
`silergy,sym827-regulator`, so those descriptions need adaptation to use
the upstream match. A user count and a field failure were not
established. [Douglas DTS](https://github.com/amazon-oss/android_kernel_
amazon_mt8163/blob/7c8251b354f11a4703e6f7d5ad7b0c545bbed15d/arch/arm64/b
oot/dts/mediatek/douglas.dts#L362-L372) · [Karnak
DTS](https://github.com/amazon-oss/android_kernel_amazon_mt8163/blob/7c8
251b354f11a4703e6f7d5ad7b0c545bbed15d/arch/arm64/boot/dts/mediatek/karna
k.dts#L410-L420) |
| 4.4 Series | The binding and driver are the entire series. The binding
adds no register definitions or executable code. [Binding
submission](https://patch.msgid.link/20261106-fan53555-silergy-
sym827-support-v1-1-4e871c7f475c@protonmail.ch) |
| 4.5 Stable discussion | A `lei` search of the stable archive for
`sym827` returned zero messages. No stable-specific objection or
nomination was found in that search. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | `fan53555_voltages_setup_silergy()` is the sole
modified function. [Local implementation](/home/sasha/linux-
cve/drivers/regulator/fan53555.c:411) |
| 5.2 Callers | Its sole caller is the Silergy branch of
`fan53555_device_setup()`, which is called by
`fan53555_regulator_probe()` during I²C device binding. [Vendor
dispatch](/home/sasha/linux-cve/drivers/regulator/fan53555.c:594) |
| 5.3 Callees | The helper fills descriptor inputs on success and calls
`dev_err()` for an unsupported ID. Probe performs the register reads.
Registration copies the minimum, step, and count into the regulator
descriptor and calls `devm_regulator_register()`.
[Registration](/home/sasha/linux-cve/drivers/regulator/fan53555.c:619) |
| 5.4 Reachability | I²C match → driver probe → read `FAN53555_ID1` →
mask its low four bits → vendor setup → regulator registration. An error
from setup exits before registration. This is device initialization. The
I²C sysfs interface for creating a client is admin-writable.
[Probe](/home/sasha/linux-cve/drivers/regulator/fan53555.c:704) · [I²C
client creation](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:1308)
|
| 5.5 Similar patterns | The Fairchild setup also assigns voltage data
by die and revision. The earlier Silergy ID 9 addition used the same
switch. The candidate follows that established structure. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The driver accepts Silergy IDs 8 and 9. Searches of
local architecture files, regulator drivers, and regulator bindings
found no `sym827` reference. |
| 6.2 Application | `git apply --check --verbose` passed. The final hunk
moved by one line. The only driver differences between local source and
the candidate’s parent were two unrelated allocation expressions. No
hand adjustment was required. The schema companion also passed its
application check. |
| 6.3 Equivalent fix | The local switch, both match tables, and path-
limited history show no equivalent implementation. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral** in scope: one I²C regulator driver.
The affected component supplies the processor rail on the documented
boards. |
| 7.2 Activity | The local 20-commit regulator history shows active
maintenance, including November probe-error, voltage-selector, and
suspend fixes. The latest local change to `fan53555.c` itself was the
August voltage-variant addition. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Boards with an SYM827, an appropriate firmware
description or I²C platform data, and `CONFIG_REGULATOR_FAN53555`
enabled. That option depends on I²C. [Kconfig](/home/sasha/linux-
cve/drivers/regulator/Kconfig:422) |
| 8.2 Trigger | Deterministic at probe. The local tables lack the new
names. If probe otherwise reaches Silergy setup with die ID 1, it
returns `-EINVAL` every time. No timing race or unprivileged action is
needed. |
| 8.3 Severity | **Medium** for affected boards. Linux cannot register
and manage this regulator through the driver. A boot failure, crash, or
data-loss event was not verified. |
| 8.4 Trade-off | **High benefit on a correctly described SYM827 board;
low regression risk.** Tests covered all 16 possible Silergy die IDs.
Only ID 1 changed from rejection to acceptance. IDs 8 and 9 retained
every voltage value, and the remaining 13 IDs still failed. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the physical ID reading
reported by the author, corroborating downstream voltage data and board
descriptions, clean application, two successful architecture builds, and
exhaustive selector checks. The limits are the absence of an in-tree
board using the compatible and the lack of an independent hardware run.
The benefit depends on a board actually describing the part.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Both builds succeeded. The
host test exercised the actual setup and linear-voltage functions. The
voltage endpoints match downstream. Hardware timing remains unverified.
|
| Fixes a real user bug | **FAIL** under the ordinary bug-fix criterion
| The evidence establishes support for previously unrecognized silicon.
It does not establish a failure on previously supported hardware. |
| Important crash, security, corruption, or deadlock fix | **FAIL** |
The verified failure is missing regulator registration. |
| Small and contained | **PASS** | One driver, 11 added lines, four
hunks. |
| No new feature or API beyond device coverage | **PASS** | The new ID
uses existing regulator operations with chip-specific voltage data. |
| Applies to the local tree | **PASS** | The exact patch applied and the
resulting driver compiled for arm64 and x86-64. |

**9.3 Record:** The local rules explicitly allow adding a device ID to
an existing driver. The two voltage constants are necessary match-
specific data because the existing Silergy minimum is wrong for this
device. [Stable acceptance criteria](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:19)

**9.4 Record:** The device-ID exception supports backporting this
candidate to v7.3.6. The driver patch can stand alone at runtime.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and blob IDs to upstream commit
`0429619476621b4b8d68b09d7a090533d628ed0b`. Read its full message and
trailers with `git show`. |
| 2 | Inspected `--numstat`, all four hunks, the downstream constants,
and register masks. `git diff --check` passed. |
| 3 | Blamed the enum, switch, and match tables. Inspected the
originating commits, release-boundary ancestry, recent file history,
author history, schema companion, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the five-message
mbox. Direct web fetches failed and some `b4` lookups returned HTTP 503.
The mbox recovered the discussion, `lei` completed the archive searches,
and raw GitHub downloads verified the downstream driver, header, and
board files. |
| 5 | Traced callers with `git grep` and read the I²C core, driver
probe, vendor dispatch, descriptor registration, and linear-voltage
helper. Compared sibling variant handling and the earlier ID 9 diff. |
| 6 | Verified the tag, SHA, and Makefile version; searched local code
and history; compared the candidate parent with `HEAD`; checked both
patches for clean application. Applied the driver change to a temporary
copy and verified its additions against upstream. The working tree had
no tracked changes. |
| 7 | Read regulator Kconfig, Makefile, and maintainer entries.
Inspected the last 20 commits to the subsystem and driver. |
| 8 | Built `fan53555.o` for arm64 and x86-64 with I²C, OF, and the
regulator driver enabled. Confirmed both device names in both objects.
An isolated host test ran the original and patched functions across all
16 die IDs, every valid selector for accepted IDs, and the first invalid
selector. All assertions passed. |
| 9 | Compared the results against the local stable rules. Physical
output, ramp timing, boot behavior, and affected-user count remain
unverified and do not drive the verdict. |

**YES**

 drivers/regulator/fan53555.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/regulator/fan53555.c b/drivers/regulator/fan53555.c
index 6557d8cbe98d2..9ac3a4e6832ed 100644
--- a/drivers/regulator/fan53555.c
+++ b/drivers/regulator/fan53555.c
@@ -118,6 +118,7 @@ enum {
 };
 
 enum {
+	SILERGY_SYM827 = 1,
 	SILERGY_SYR82X = 8,
 	SILERGY_SYR83X = 9,
 };
@@ -412,6 +413,10 @@ static int fan53555_voltages_setup_silergy(struct fan53555_device_info *di)
 {
 	/* Init voltage range and step */
 	switch (di->chip_id) {
+	case SILERGY_SYM827:
+		di->vsel_min = 600000;
+		di->vsel_step = 12500;
+		break;
 	case SILERGY_SYR82X:
 	case SILERGY_SYR83X:
 		di->vsel_min = 712500;
@@ -684,6 +689,9 @@ static const struct of_device_id __maybe_unused fan53555_dt_ids[] = {
 	}, {
 		.compatible = "rockchip,rk8602",
 		.data = (void *)RK8602_VENDOR_ROCKCHIP
+	}, {
+		.compatible = "silergy,sym827",
+		.data = (void *)FAN53555_VENDOR_SILERGY,
 	}, {
 		.compatible = "silergy,syr827",
 		.data = (void *)FAN53555_VENDOR_SILERGY,
@@ -794,6 +802,9 @@ static const struct i2c_device_id fan53555_id[] = {
 	}, {
 		.name = "rk8602",
 		.driver_data = RK8602_VENDOR_ROCKCHIP
+	}, {
+		.name = "sym827",
+		.driver_data = FAN53555_VENDOR_SILERGY
 	}, {
 		.name = "syr827",
 		.driver_data = FAN53555_VENDOR_SILERGY
-- 
2.53.0

