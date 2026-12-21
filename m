Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874607;
	b=32DWIJJ5jjoA9f65f82aqQp3MTSeJKij/8ypt9WO6JNo2eaIUxFjwLF7pcFMFOVW5iwj
	 oKK7eZAFB4fycjvMhtdhVwIug2xR+md0OFakUZKXVIo4+eqvsxkNVOGZ4SHZMi3O4jl8a
	 /rK7Ixk6bUXWfenVPDDzccTFpbF1o5IqHMlveHAmquhSW/TJgv7cXYbkLIy1uuo/XLSN6
	 k+9FZN6aZfbYDugNBeMtFLRqsrJKdefHOsTWpIdRYd86FYr821C8dwPNPwOXCRjrQ88dQ
	 tq7YW4bRrj7C0XWe3L1zMGXCOGeup48VZGhTn0NgveXsWAAMOb4Y+Qsk7XXvjbqpO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pXUYxe8WNeOSRVFYhQjHHWNoTP8J6hi5f4AOqrXSF6g=;
	b=D3z0lS9GmOBUaG6UXrIcJhJh/3KfNu+6mdFUAlsNwL1qG7Tvdj0KDgdNnn2C4f+2HAsC
	 h8y/tG+fkOSIFQqvMZxPznAmAJ05/ZDfKAKkxG1RarAi86phM3p6NLnak0ZGx8EEb90EK
	 KH2Y9ynlcZN/FYeWOIUqnIUmy79oSSNeGOWZ2ZDCX306r1UXCnI8ZVxmZEzYNo1rE0KN5
	 Mf3bMIJ2nvy6Fa/uVcJoNEgI7RGrFdrwBDM5NtFPQmB+5hBPnXRFwxDPlwqFmjiEgkr6r
	 FPNB0lzxzk+9pYXanDDvkK1vgp5o3spTFy1rSfPUxQ5eHvAXRRB0KNCqebmVnG1/AAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwCAADNC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A7F6130BB6;
	Mon, 21 Dec 2026 17:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwCAADNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACEC1F000D9;
	Mon, 21 Dec 2026 17:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874607;
	bh=pXUYxe8WNeOSRVFYhQjHHWNoTP8J6hi5f4AOqrXSF6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WwCAADNC0tW0/Dh89aykrekFIegBZTTxnVmiaQ1Y5s7K+oFWDYSgWOcTzetAc87XO
	 UME66P9xKpTdVTZihEH4dqu281JgGgBdxLHm0UVVLeJjGNeQAUykNXLz2RWksVR1S5
	 cVH89aZzB8lT64kFZL+dIrbxL9fdArFwyVnXe13llROZzaYbgwLazYQdtlk+cY2LcQ
	 jjzpjOSGef1yGcEY+gc0zitr6BfFR6QqaX+bG9mP70WN9Ik9G3jec+r6RvsllJ1Q7I
	 KrVCtVPCsa+eIPBW5dwUfSx14vLJlGG8NBwX6G+i1OUtbtveLRck1r/W39NNU8Xl4j
	 oowM+QQWAzu7w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	krzysztof.kozlowski+dt@linaro.org,
	mpe@ellerman.id.au,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] powerpc/dts: mpc5121: Move GPIO controller properties to SoC dtsi
Date: Mon, 21 Dec 2026 12:01:16 -0500
Message-ID: <20261221171316.1184659-761-sashal@kernel.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit dcc3091bde54bbf870b56edb3c91a420c1bcdb29 ]

Define gpio@1100 with label gpio_pic as a GPIO controller and
interrupt controller directly in mpc5121.dtsi so all MPC5121 boards
inherit the correct controller capabilities.

Remove the redundant local controller property declaration block from
ac14xx.dts.

Assisted-by: Antigravity:gemini-3.5-flash
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20260719-ads7846-pdm360ng-v2-1-1198bd108502@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `dcc3091bde54` to the checked-out **Linux
v7.3.6** tree. Two board DTBs, MPC5121ADS and PDM360NG, omit `#gpio-
cells`, which their existing GPIO binding requires. A test consumer
referencing the controller by its existing node path failed the
compiler’s GPIO check before the patch and passed afterward. AC14xx, the
board that already supplied the properties, produced a byte-identical
DTB. This qualifies as a device-tree correction for existing hardware.
The touchscreen conversion has a separate purpose and is unnecessary for
this backport.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `powerpc/dts`, MPC5121. The action is **Move**. The
intent is to describe the GPIO and interrupt provider once in the shared
SoC include. |
| 1.2 Tags | `Assisted-by: Antigravity:gemini-3.5-flash` · `Signed-off-
by: Dmitry Torokhov <dmitry.torokhov@gmail.com>` · `Signed-off-by:
Madhavan Srinivasan <maddy@linux.ibm.com>` · `Link:` [original submissio
n](https://patch.msgid.link/20260719-ads7846-pdm360ng-v2-1-
1198bd108502@gmail.com). There are no other trailers. |
| 1.3 Body | The author identifies a board-local declaration of SoC-wide
capabilities. The message gives no affected version, field report,
crash, or reproduction procedure. |
| 1.4 Hidden fix | The word “Move” understates the effect. AC14xx
already has the complete declaration. The other two boards inherit an
incomplete node, including the omission of a mandatory property. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `ac14xx.dts` **+0/−13**. `mpc5121.dtsi` **+5/−1**.
Total **+5/−14** across two device-tree files. No functions change. |
| 2.2 Hunks | The AC14xx hunk removes its local `gpio_pic` declaration
and explanatory comment. The SoC hunk gives the existing `gpio@1100`
node that label, adds `gpio-controller` and `interrupt-controller`, and
sets both cell counts to two. The register range and incoming interrupt
remain identical. |
| 2.3 Mechanism | DT GPIO lookup needs the provider’s `#gpio-cells` to
parse a consumer reference. The binding explicitly requires that
property and specifies a value of two. The IRQ driver also uses a two-
cell translator. [Local binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/gpio/fsl,qoriq-gpio.yaml:68) |
| 2.4 Quality | The change is confined to one hardware node. The
compiled AC14xx blob was identical, and decompilation of the other two
blobs showed exactly the four intended property additions. This
establishes low regression risk for the shipped descriptions. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The incomplete MPC5121ADS node traces to `4df64c3e58d2` in
v2.6.27. `81c6fdb65300` moved it into the shared include in v3.9.
`fdeaf0e20e9f` added the complete AC14xx declaration in v3.10. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Blame, parent-file
inspection, and release ancestry independently establish the history. |
| 3.3 Related changes | `73e31235ca78` switched PDM360NG to the shared
include. The latest local change touching the candidate files,
`0070b2cbfe73`, renamed a watchdog node. The related upstream
touchscreen conversion is `4e3187c83022`. |
| 3.4 Author | `MAINTAINERS` lists Dmitry Torokhov as input maintainer
and Madhavan Srinivasan as PowerPC maintainer. The path-limited author
history also shows Torokhov’s earlier PowerPC GPIO conversion
`1892e87a3e91`. |
| 3.5 Dependencies | Patch 1 applies independently. Patch 2 uses the
shared label to describe the touchscreen. Patch 3 removes the legacy
board setup. Neither later patch is a prerequisite for correcting the
provider. |

## Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID to v2 1/3
and found v1 and v2. V2 changed touchscreen polarity and clarified early
initialization in patch 2. A v1 automated reviewer raised a **pre-
existing** concern about the touchscreen and GPIO driver claiming IPIC
IRQ 78. Patch 1 leaves that routing intact. No NAK or stable nomination
appeared in the retrieved threads. [V2 cover letter](https://lore.kernel
.org/all/20260719-ads7846-pdm360ng-v2-0-1198bd108502@gmail.com/) · [V1 r
eview](https://lore.kernel.org/all/20260719053420.59D041F000E9@smtp.kern
el.org/) |
| 4.2 Recipients | `b4 dig -w` listed DT recipients Rob Herring,
Krzysztof Kozlowski, and Conor Dooley, alongside Madhavan Srinivasan,
Michael Ellerman, Nicholas Piggin, Christophe Leroy, and the DT,
PowerPC, and kernel lists. Madhavan signed the commit. There is no
individual `Reviewed-by:` trailer. |
| 4.3 Bug report | The `Link:` points to the patch submission. The
retrieved discussions contain no hardware failure report for this
omission. The author explicitly said the series had not been tried on
real hardware. |
| 4.4 Series | The author’s stated goal was to retire legacy ADS7846
platform data. An earlier discussion confirms that motivation. The
binding error on two existing DTBs is independently verifiable. [2024
discussion](https://lore.kernel.org/all/ZoNHLjmSvCN12vU5@google.com/) |
| 4.5 Stable history | Searches of the stable archive by subject and by
`mpc5121` plus `gpio_pic` returned no matches. A control query found the
local release announcement. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The affected object is
`/soc@80000000/gpio@1100`. |
| 5.2 Callers and consumers | Exactly three board sources include
`mpc5121.dtsi`. AC14xx already references `gpio_pic` for consumers
including SD card detect, write protect, and GPIO interrupts. The other
two compiled trees contain no phandle to this provider. |
| 5.3 Callees | `mpc8xxx_probe()` registers the GPIO chip, obtains the
parent IRQ, and creates an IRQ domain using `irq_domain_xlate_twocell`.
OF GPIO lookup calls `of_parse_phandle_with_args_map()` with `"gpio"`,
which constructs and reads `#gpio-cells`. [GPIO
driver](/home/sasha/linux-cve/drivers/gpio/gpio-mpc8xxx.c:324) · [OF
lookup](/home/sasha/linux-cve/drivers/of/base.c:1553) |
| 5.4 Reachability | On local PDM360NG, board initialization maps the
GPIO registers and installs a pen-down callback through the SPI
notifier. The touchscreen node inherits IPIC and specifies IRQ 78. The
driver uses the callback when present. This candidate does not repair or
reroute that touchscreen IRQ. [Board setup](/home/sasha/linux-
cve/arch/powerpc/platforms/512x/pdm360ng.c:51) · [Touchscreen
node](/home/sasha/linux-cve/arch/powerpc/boot/dts/pdm360ng.dts:177) |
| 5.5 Similar patterns | AC14xx provides a local example of these exact
four properties. The Freescale binding also contains a GPIO/interrupt
provider example with both cell counts set to two. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` and the Makefile identify
**v7.3.6**, HEAD `1a0388846138`. The incomplete shared declaration is
present at [mpc5121.dtsi:149](/home/sasha/linux-
cve/arch/powerpc/boot/dts/mpc5121.dtsi:149). |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded on
both files. Both match the candidate’s parent revision. No adjustments
are needed. |
| 6.3 Equivalent fix | Local history and the compiled DTBs confirm the
omission persists on MPC5121ADS and PDM360NG. AC14xx already has the
board-specific equivalent. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral, platform-specific.** The patch affects
PowerPC MPC5121 board descriptions. It changes no GPIO, IRQ, or input
driver code. |
| 7.2 Activity | The broader PowerPC DTS directory has recent platform-
build and schema-related changes. The affected node itself still carries
the declaration blamed to the 2013 shared-include commit. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | MPC5121ADS and PDM360NG gain the corrected provider
description. AC14xx retains its existing compiled description. |
| 8.2 Trigger | A DT consumer references this node as a GPIO provider.
Using the **same absolute node path** on both sides of the test isolated
the missing cell count from the new source label. The compiler rejected
the reference before the patch and accepted it afterward. No
unprivileged runtime trigger was established. |
| 8.3 Severity | **Low for the shipped board configurations.** Two
descriptions violate the binding, and a consumer reference fails strict
GPIO validation. No shipped consumer outage, crash, or data loss was
verified. |
| 8.4 Trade-off | The benefit is a valid, usable provider declaration on
two boards. Risk is low given the clean application, identical AC14xx
output, and tightly bounded changes in the other DTBs. |

## Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
reproducible binding failure on two existing board descriptions and its
correction by this patch alone. The evidence against urgency is the
absence of a verified field failure and the original series’ cleanup
purpose. Hardware behavior and the number of deployed users affected
remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for the DT correction. All six
before/after builds succeeded, and the binding and consumer checks
confirmed the intended effect. |
| Fixes a real bug affecting users | **PASS** for board-DT authors and
integrators. A reference to the existing provider encounters a
reproducible missing-property error. |
| Important runtime failure | **FAIL**. No serious runtime failure
attributable to this omission was established. |
| Small and contained | **PASS**. Two DTS files, +5/−14. |
| No new feature or API | **PASS**. The patch describes existing
hardware using its existing binding. |
| Applies to this checkout | **PASS**. Clean application and successful
builds. |

**9.3 Record:** The existing-hardware DT exception applies. The binding
violation is present in this checkout and can be corrected independently
of the touchscreen conversion.

**9.4 Record:** Backport `dcc3091bde54` on its own to v7.3.6.

## Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history. `git show --format=fuller` verified the author, committer,
  body, and complete trailers.
- **Phase 2.** `git show --numstat --patch` verified both hunks and
  counts. Compared them with the local Freescale binding and IRQ
  translator.
- **Phase 3.** Ran line-limited blame on both files and on the
  predecessor board file. Checked release boundaries with `git merge-
  base --is-ancestor`. Inspected path-limited file and author histories,
  `MAINTAINERS`, and the companion commits.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read
  both revision threads and the 2024 exchange. Direct web access failed,
  including HTTP 403 responses. The b4/liblore backend retrieved the
  discussions and ran the stable-list searches. The wider bug search
  yielded no verified field report.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced all three includes, AC14xx consumers, PDM360NG
  initialization and SPI notification, ADS7846 callback selection, GPIO
  registration, OF phandle parsing, and IRQ translation.
- **Phase 6.** Verified HEAD and Makefile version, compared both input
  files to the candidate parent, and ran `git apply --check`. Compiled
  all three boards before and after with the in-tree `dtc`. Compared
  binary blobs, sorted decompilations, and warnings. No new compiler
  warnings appeared. The full `/tmp` inode table initially prevented
  sandbox setup and temporary patch creation. The builds completed using
  workspace scratch space, and the tracked sources remained unchanged.
- **Phase 7.** Inspected the last 20 path-limited PowerPC DTS commits
  and the board-specific file history.
- **Phase 8.** Checked the binding’s required fields and cell widths on
  all six compiled trees. Only unpatched MPC5121ADS and PDM360NG failed,
  both on `#gpio-cells`. Compiled the same test consumer with
  `-Egpios_property` before and after. Exit status changed from 2 to 0.
  This was a targeted binding test; full `dtbs_check` and physical-board
  operation remain unverified.
- **Phase 9.** Compared those results with the checkout’s [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9) and the requested existing-hardware DT exception. The
  decision relies on the verified provider defect.

**YES**

 arch/powerpc/boot/dts/ac14xx.dts   | 13 -------------
 arch/powerpc/boot/dts/mpc5121.dtsi |  6 +++++-
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/arch/powerpc/boot/dts/ac14xx.dts b/arch/powerpc/boot/dts/ac14xx.dts
index 5d8877e1f4ad9..05fcf08df1ca6 100644
--- a/arch/powerpc/boot/dts/ac14xx.dts
+++ b/arch/powerpc/boot/dts/ac14xx.dts
@@ -148,19 +148,6 @@ clock@f00 {
 			compatible = "fsl,mpc5121rev2-clock", "fsl,mpc5121-clock";
 		};
 
-		/*
-		 * GPIO PIC:
-		 * interrupts cell = <pin nr, sense>
-		 * sense == 8: Level, low assertion
-		 * sense == 2: Edge, high-to-low change
-		 */
-		gpio_pic: gpio@1100 {
-			gpio-controller;
-			#gpio-cells = <2>;
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-
 		sdhc@1500 {
 			cd-gpios = <&gpio_pic 23 0>;	/* card detect */
 			wp-gpios = <&gpio_pic 24 0>;	/* write protect */
diff --git a/arch/powerpc/boot/dts/mpc5121.dtsi b/arch/powerpc/boot/dts/mpc5121.dtsi
index a278fb7b9e711..9c5dacb94b924 100644
--- a/arch/powerpc/boot/dts/mpc5121.dtsi
+++ b/arch/powerpc/boot/dts/mpc5121.dtsi
@@ -146,10 +146,14 @@ pmc@1000 {
 			interrupts = <83 0x8>;
 		};
 
-		gpio@1100 {
+		gpio_pic: gpio@1100 {
 			compatible = "fsl,mpc5121-gpio";
 			reg = <0x1100 0x100>;
 			interrupts = <78 0x8>;
+			gpio-controller;
+			#gpio-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
 		};
 
 		can@1300 {
-- 
2.53.0

