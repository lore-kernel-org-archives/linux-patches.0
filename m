Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874835;
	b=i/y0fGtI2gzPEY5XZyZSFXjaBXBpidgVcEp62JMH5zN84ctn6gNbclMSDd5+kt5KV9Zg
	 hgpw7Km1jEYs2AjChr7Rg/vvhf2u2+caYH/3odJ9u+lhqIFr93izallPQrAF4J5hZF04A
	 GIGLy0AEeaBzy/LstwxqHKeGqUG+B2zzwZQQLz+XFto8i6essozLljdfoZyCipL5SO3uM
	 9d2Q4XAhhjrJzCjTyCG4lEXQFla05wNMewiDRpu07eEP5CyP/r9HnAhJpmntAftLDZB8Q
	 0iF8XjidyhowJpm2h/dU13LNvy3fPgvp2CaH5JeRZusztXCzmUitpMusd/fbYaDkAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=inxwmQblQZvjDT3HNIm6HAWj3duP8gBiKKiO+qdLivA=;
	b=3e8HCYd3MgGzRY9JtdyuFVktaNiI1YW3bHRKhA+HMz42Dyb4qM5QUqS6TiD9Ce1F0BaM
	 WJh0D+ghiTfFqcFRXy7V5IuBtk/mGe2ckscXhheRSAqsOBljZkLG+UDwrKEqf/2M454HJ
	 /dtF6lSny7YBxkQha4ypM7PJKxphEwLjsYPqWwoJAOsWzj5nlVpGWxdya49KZ5f70GTXB
	 sgRzRtGbjHvT+bhKKptnGzo5qewK/EMGqtMUSMoC0QI3KfL9ecV/KGvQ0VjYCmkFdc4ed
	 KLJmzPp5vrjDQJMOagcvhshPSqYKS7Vp3ttokAUC+ASlOgCPIPqrsf0bECLzipB18Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHOjKUBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F316151E19;
	Mon, 21 Dec 2026 17:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHOjKUBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6031F000DA;
	Mon, 21 Dec 2026 17:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874835;
	bh=inxwmQblQZvjDT3HNIm6HAWj3duP8gBiKKiO+qdLivA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jHOjKUByehBkAw9TbA7HziajkAwRGfib8l4bBzA/ZWgLWfqlc5EVviZAr4hn2iJ8m
	 ioOrj82hv7hyftGu5SDww2V3JDuJ4Itb20cV2n6I/Ted7YILKVeiRh7JY4861UOtov
	 UKYAqhbDGMfdW4RGkldyAs5Ilv5vJVnzpKFcc2X2Ef5ULds279LaOfT/VYMstGCnsz
	 L4UuRc/9IuRqejh/f95elpo79ULmjT9Dcl3oZ0TFHAJtMaEP8gyozmDy7eJY3/lT4+
	 zAuHlIjoraADZk71StZLcRa06txnV7B4zCp36E4dFfL/r1qdHOkZAo+OfBjHvaz8PA
	 WCxqw/i7mrJUQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Donggeun Yoo <donggeunyoo.kernel@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] net: phy: dp83867: restore LED configuration after a soft reset
Date: Mon, 21 Dec 2026 12:03:23 -0500
Message-ID: <20261221171316.1184659-888-sashal@kernel.org>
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

From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>

[ Upstream commit 043777e948807b5f335f58a0b9f5ed04bba681cf ]

The LED configuration lives in LEDCR1 (the per-LED function nibble) and
LEDCR2 (per-LED driver enable/value and polarity). The driver programs it
through the LED class callbacks -- dp83867_led_brightness_set(),
dp83867_led_hw_control_set() and dp83867_led_polarity_set() -- either once
from device tree at probe, or at runtime from sysfs and the netdev trigger.

dp83867_phy_reset(), the .soft_reset callback, issues a global software
reset (CTRL SW_RESET), which the datasheet defines as resetting all
registers, including the extended registers, to their defaults.
phy_init_hw() runs .soft_reset before .config_init on every attach and
resume -- phy_attach_direct(), mdio_bus_phy_resume() and MAC drivers -- so
the LED configuration is wiped from the first attach onward and never
restored. A device-tree polarity is lost, a manually driven LED goes dark,
and an LED offloaded to the netdev trigger whose link stays down after a
resume keeps the reset-default function until the next link event.

Shadow what the LED callbacks program, as a value and a written-bits mask
per register, and replay it from config_init(), which runs right after the
soft reset. Only bits the driver actually set are restored.

The callbacks run under phydev->lock, but config_init() must not take it:
the cable-test abort path in phy_state_machine() already holds phydev->lock
when it reaches phy_init_hw(), so config_init() taking it would deadlock.
Serialize the shadow and its replay with a dedicated lock instead.

Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Link: https://patch.msgid.link/20260908235740.120112-1-donggeunyoo.kernel@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**I recommend backporting `043777e94880` to the checked-out v7.3.6
tree.** The DP83867 driver programs LED settings that its own reset
subsequently erases. This can reverse a board’s requested LED polarity
on first attach or discard a user-selected brightness or trigger mode on
resume. The candidate applies cleanly, builds with `W=1`, and passes
register-level tests. The two caveats are its size and the absence of a
physical-device test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `net: phy: dp83867`. **Action** `restore`. The
stated intent is to preserve previously programmed LED configuration
across a PHY soft reset. |
| 1.2 | The commit has three trailers in order. `Signed-off-by: Donggeun
Yoo <donggeunyoo.kernel@gmail.com>`, `Link: https://patch.msgid.link/202
60908235740.120112-1-donggeunyoo.kernel@gmail.com`, and `Signed-off-by:
Jakub Kicinski <kuba@kernel.org>`. It carries no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. The
posted revision contains additional provenance recorded in Phase 4. |
| 1.3 | The author describes loss of the LEDCR1 function and LEDCR2
polarity and manual-drive settings. A manually lit LED can go dark, and
an offloaded LED can retain its reset-default function until the trigger
programs it again. The message gives no affected release, crash trace,
or hardware test result. |
| 1.4 | This is an explicit correctness fix. The driver accepts an LED
setting and then loses it during normal hardware initialization. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/net/phy/dp83867.c`, **98 insertions and 13
deletions**. Five existing functions change and two private helpers are
added. |
| 2.2 | The header and private-structure hunks add a mutex and a
value/mask pair per register. The probe hunks initialize the mutex
before LED registration. The new modify helper records each successful
masked operation, and the restore helper replays LEDCR1 followed by
LEDCR2 when their masks are nonzero. The `config_init` hunk calls
restore and warns on failure while allowing PHY initialization to
succeed. The brightness hunks record manual enable/value. The hardware-
control hunk records the function and clears both manual enable and
value. The polarity hunks record the selected polarity bit. |
| 2.3 | **Device-state loss across reset.** The local reset writes bit
15 of register `0x1f`. TI specifies that this restores register
defaults. The local driver has no replay for either LED register. [Local
reset implementation](/home/sasha/linux-
cve/drivers/net/phy/dp83867.c:935) · [TI datasheet,
§7.5.5.3](https://www.ti.com/lit/ds/symlink/dp83867ir.pdf#page=48) |
| 2.4 | The masks preserve untouched LEDs and fields. A failed write
does not enter the shadow. If the first write of a two-register
operation succeeds and the second fails, the shadow reflects that
partial result. Clearing the manual value when disabling manual drive is
safe because the PHY uses that value only while drive-enable is set. A
restore error can still leave an LED misconfigured, but it cannot fail
network bring-up through this new path. [TI LEDCR2
definition](https://www.ti.com/lit/ds/symlink/dp83867ir.pdf#page=75) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Line blame and release-tag ancestry place manual brightness
(`938f65adc420`) and the return to global reset (`a129b41fe0a8`) in
v6.4. Hardware LED offload (`1a4890878241`) first appeared in v6.7 and
polarity control (`447b80a9330e`) in v6.9. All four commits are
ancestors of local `HEAD`. |
| 3.2 | The candidate has no `Fixes` trailer. The posted v2 identifies
`938f65adc420`. Its diff confirms that it added a direct LEDCR2
brightness write with no saved state. The intervening driver history
adds offload and polarity control without adding reset recovery. |
| 3.3 | The immediately preceding driver change, `36a45facedd5`, taught
the polarity setter to accept explicit active-high mode. It is present
locally and addresses a different failure. The reset fix was submitted
as a single patch. |
| 3.4 | Donggeun Yoo is a PHY contributor. The path-limited author
history includes DP83867 and DP83TD510 polarity work. `MAINTAINERS`
lists Andrew Lunn and Heiner Kallweit as PHY library maintainers and
Russell King as reviewer. [PHY maintainers](/home/sasha/linux-
cve/MAINTAINERS:9760) |
| 3.5 | All three setters, the register masks, `phy_modify()`, and
`devm_mutex_init()` exist locally. No prerequisite backport was
identified. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. Its revision search returned
v2, whose changelog linked v1 under a different subject. Andrew Lunn
asked how a polarity-only fix would preserve an LED manually switched on
or off. The author expanded v2 to cover both registers, added locking,
and made replay failure nonfatal. The retrieved threads contained no NAK
or reviewer request for stable. [V1 review](https://lore.kernel.org/netd
ev/252b331b-0ae8-4248-bcfb-5c63d8c2b7fa@lunn.ch/) · [V2 submission](http
s://patch.msgid.link/20260908235740.120112-1-
donggeunyoo.kernel@gmail.com) |
| 4.2 | `b4 dig -w` confirmed that Lunn, Kallweit, King, Jakub Kicinski,
other networking maintainers, Alexander Stein, `netdev`, and `linux-
kernel` were recipients. Lunn’s substantive review is visible on v1.
There is no formal review or test endorsement on v2. |
| 4.3 | V1 attributes discovery to automated analysis. The author
reported a `W=1` compile test on v2 and explicitly stated that they
lacked affected hardware. The posted v2 also contains `Fixes:
938f65adc420` and an `Assisted-by` trailer. No independent hardware
report or affected-user count was established. [V1 submission](https://l
ore.kernel.org/netdev/20260908114901.74637-1-
donggeunyoo.kernel@gmail.com/) · [V2 submission](https://patch.msgid.lin
k/20260908235740.120112-1-donggeunyoo.kernel@gmail.com) |
| 4.4 | The author’s three-patch active-high series is separate. V2 is
the latest matching reset-fix revision found, and its diff matches the
candidate. |
| 4.5 | Searches of the stable archive for both reset-fix subjects and
for DP83867/LEDCR2/reset found no matching stable-specific discussion.
Broader DP83867 control searches returned results. This finding is
limited to those searches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | Modified functions are `dp83867_probe()`,
`dp83867_config_init()`, `dp83867_led_brightness_set()`,
`dp83867_led_hw_control_set()`, and `dp83867_led_polarity_set()`. New
functions are `__dp83867_led_modify()` and `dp83867_led_restore()`. |
| 5.2 | `phy_probe()` invokes driver probe, then `of_phy_leds()` reaches
the polarity setter. LED-class brightness work and the netdev trigger
reach their respective setters through phylib wrappers. Those two
runtime wrappers take `phydev->lock`. The DT polarity setter is called
directly during probe. `phy_init_hw()` invokes driver configuration.
[Probe and DT registration](/home/sasha/linux-
cve/drivers/net/phy/phy_device.c:3685) · [Runtime LED
wrappers](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:3231) |
| 5.3 | The three setters call the new modify helper under `led_lock`.
Configuration calls the restore helper, which takes the same lock. Both
helpers use `phy_modify()`, which acquires the MDIO bus lock and returns
zero on success, including when the requested bits already match. [MDIO
implementation](/home/sasha/linux-cve/drivers/net/phy/phy-core.c:584) |
| 5.4 | On attach, `phy_attach_direct()` calls `phy_init_hw()`, which
runs the soft reset, PHY fixups, and then `config_init`. MDIO resume
also calls it when the bus suspended the PHY. MAC-managed PM can bypass
that path, and FEC has its own resume call. The generic cable-test abort
path can reach initialization while holding `phydev->lock`, although
this DP83867 driver supplies no cable-test callbacks. The private mutex
therefore respects phylib’s calling convention.
[Initialization](/home/sasha/linux-
cve/drivers/net/phy/phy_device.c:1341) · [MDIO
resume](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:378) · [FEC
resume](/home/sasha/linux-
cve/drivers/net/ethernet/freescale/fec_main.c:5622) · [State-machine
locking](/home/sasha/linux-cve/drivers/net/phy/phy.c:1644) |
| 5.5 | The local Aquantia driver independently caches polarity and
restores it in `aqr_gen1_config_init()`. The netdev trigger reapplies
its offload mode on qualifying events. The DP83867 reset path itself
generates no LED replay. [Aquantia restore](/home/sasha/linux-
cve/drivers/net/phy/aquantia/aquantia_main.c:816) · [Netdev
trigger](/home/sasha/linux-cve/drivers/leds/trigger/ledtrig-netdev.c:82)
|

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The global reset and all three direct LED setters are present. |
| 6.2 | The local driver and the candidate’s parent have the identical
blob `61a941aa02d9447540b40aacd1a9ffe684a6f664`. `git apply --check`
passed. The patched driver object compiled against the prepared local
tree with `W=1`. No source adjustment is needed. |
| 6.3 | Driver history and source inspection found no equivalent fix.
The active-high change accepts the requested polarity but still loses it
on reset. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in the requested classification. The change is
confined to the Texas Instruments DP83867 Ethernet PHY driver. Its user-
visible function is port indication. |
| 7.2 | The last 20 local `drivers/net/phy` commits show active
maintenance, including Realtek resume-state restoration and Marvell
register-state preservation. The DP83867 LED writes predate that recent
work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is systems using a DP83867 with LEDs
configured through phylib. The local IOT2050 device tree provides a
concrete example of LAN and speed LEDs on this PHY. It establishes that
boards expose these controls, without establishing a field failure on
that board. [IOT2050 PHY LEDs](/home/sasha/linux-
cve/arch/arm64/boot/dts/ti/k3-am65-iot2050-common.dtsi:572) |
| 8.2 | An LED field must have been programmed to a value that differs
from its reset default, followed by PHY reinitialization. First attach
suffices for DT polarity. Runtime settings can be lost on a later
qualifying resume. No race is required. The brightness sysfs attribute
is owner-writable by default. No unprivileged reset trigger was
established or is needed for the finding. |
| 8.3 | **MEDIUM functional severity.** A physical status indicator can
show the wrong state until reprogrammed. The verified failure concerns
LED behavior. No crash, packet loss, data corruption, or security impact
was established. |
| 8.4 | **Moderate benefit, low technical regression risk.** The fix
preserves existing board and user settings. With empty masks it performs
no LED-register I/O. The added lock covers LED operations and replay,
outside the packet data path. The main residual risks are partial
restoration after an MDIO error and the lack of a hardware test. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | **For:** documented reset behavior, reachable loss of existing
settings, exact source match, bounded writes, review-driven coverage,
successful build and register tests. **Against:** 111 changed lines, a
new mutex, and impact confined to indicators. **Unresolved:** physical
behavior on an affected board, field incidence, and runtime lockdep
coverage. |
| 9.2 | The six requested checks are recorded below. |
| 9.3 | The relevant category is a **hardware-specific reset
workaround** for functionality already supported by the driver. The
chip’s reset behavior is documented. The defect is the driver’s failure
to restore its settings. |
| 9.4 | Backport the candidate to v7.3.6. I would accept a size
exception here because all changes serve one verified driver defect, the
source matches exactly, and register-level tests exercise the cases that
required the larger revision. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Datasheet and call-chain
checks, author and local `W=1` builds, and local mock-MDIO execution.
Physical-device testing remains unverified. |
| 2. Fixes a real user-visible bug | **PASS** | Normal PHY
initialization erases settings accepted through existing interfaces. |
| 3. Important issue | **PASS** | A board’s physical LAN or speed
indication can persistently misrepresent its configured function.
Severity is medium. |
| 4. Small and contained | **FAIL** | Scope is one driver, but 98
additions and 13 deletions exceed the checkout’s 100-line limit even
before context. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 5. No new feature or API | **PASS** | The change preserves the
behavior of existing LED controls through reset. |
| 6. Applies to the local tree | **PASS** | Identical parent blob,
successful application check, and successful object build. |

### Verification

- **Phase 1.** Checked repository identity, Makefile version, and the
  commit’s full message and trailers with Git. The initial sandbox
  startup failed for lack of `/tmp` space. The read-only checks
  succeeded on retry. The matching project directory had no memory
  index.
- **Phase 2.** Inspected the full diff, `--numstat`, hunk boundaries,
  register masks, successful-write ordering, and failure returns.
  Checked the reset and drive-value semantics against TI’s register
  definitions.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  diffs, and checked ancestry against release boundaries and local
  `HEAD`. Searched driver and author history with path limits. Checked
  the local mutex and PHY interfaces and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then retrieved the
  linked v1 thread. Direct archive HTML access failed, and `b4` requires
  its revision and recipient options in separate invocations. The
  separate calls and mailbox reads succeeded. Queried the stable archive
  by subject and terms and checked broader control queries.
- **Phase 5.** Semcode was unavailable. Traced the actual callback
  registrations, call sites, locks, PM guards, LED workqueue, netdev
  notifier, cable-test capability checks, and Aquantia replay in local
  source. The PHY LED wrappers are in `phy_device.c`.
- **Phase 6.** Compared Git blob IDs, ran `git apply --check` and `git
  diff --check`, inspected local driver history, and built the patched
  `dp83867.o` with `W=1` using a temporary source copy. The tracked
  driver remained unchanged.
- **Phase 7.** Checked the PHY Kconfig and maintainer entries and
  inspected the last 20 subsystem commits.
- **Phase 8.** Checked board DT nodes, LED registration guards, and
  brightness permissions. Ran the candidate’s actual setters and replay
  helpers against mock MDIO registers for all four LED indices. Empty
  masks, both polarities, manual on/off, trigger handoff, untouched
  fields, failed writes, partial two-register updates, and restore
  errors passed.
- **Phase 9.** Compared the measured diff and test results with the
  local stable rules. **Unverified:** physical LEDs across
  suspend/resume, runtime concurrency under lockdep, and the number of
  affected users. The recommendation rests on the verified reset
  semantics, local call paths, and register tests.

**YES**

 drivers/net/phy/dp83867.c | 111 +++++++++++++++++++++++++++++++++-----
 1 file changed, 98 insertions(+), 13 deletions(-)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index 61a941aa02d94..a3cd5cb11ea0a 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -8,6 +8,7 @@
 #include <linux/kernel.h>
 #include <linux/mii.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/phy.h>
 #include <linux/delay.h>
@@ -196,6 +197,16 @@ struct dp83867_private {
 	bool set_clk_output;
 	u32 clk_output_sel;
 	bool sgmii_ref_clk_en;
+
+	/* Shadow of the LED registers, replayed after a soft reset. led_lock
+	 * serializes the shadow and its replay against the LED callbacks,
+	 * because dp83867_config_init() does the replay off phydev->lock.
+	 */
+	struct mutex led_lock;
+	u16 ledcr1;
+	u16 ledcr1_mask;
+	u16 ledcr2;
+	u16 ledcr2_mask;
 };
 
 static int dp83867_ack_interrupt(struct phy_device *phydev)
@@ -722,6 +733,7 @@ static int dp83867_resume(struct phy_device *phydev)
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
+	int ret;
 
 	dp83867 = devm_kzalloc(&phydev->mdio.dev, sizeof(*dp83867),
 			       GFP_KERNEL);
@@ -730,9 +742,60 @@ static int dp83867_probe(struct phy_device *phydev)
 
 	phydev->priv = dp83867;
 
+	ret = devm_mutex_init(&phydev->mdio.dev, &dp83867->led_lock);
+	if (ret)
+		return ret;
+
 	return dp83867_of_init(phydev);
 }
 
+/* Update an LED register and mirror the change into the shadow, so that
+ * dp83867_config_init() can replay it after a soft reset. Caller must hold
+ * dp83867->led_lock.
+ */
+static int __dp83867_led_modify(struct phy_device *phydev, u32 reg,
+				u16 mask, u16 val)
+{
+	struct dp83867_private *dp83867 = phydev->priv;
+	int ret;
+
+	ret = phy_modify(phydev, reg, mask, val);
+	if (ret)
+		return ret;
+
+	if (reg == DP83867_LEDCR1) {
+		dp83867->ledcr1 = (dp83867->ledcr1 & ~mask) | (val & mask);
+		dp83867->ledcr1_mask |= mask;
+	} else if (reg == DP83867_LEDCR2) {
+		dp83867->ledcr2 = (dp83867->ledcr2 & ~mask) | (val & mask);
+		dp83867->ledcr2_mask |= mask;
+	} else {
+		WARN_ON_ONCE(1);
+	}
+
+	return 0;
+}
+
+/* Restore the LED registers the driver has programmed, cleared by the soft
+ * reset in dp83867_phy_reset().
+ */
+static int dp83867_led_restore(struct phy_device *phydev)
+{
+	struct dp83867_private *dp83867 = phydev->priv;
+	int ret = 0;
+
+	mutex_lock(&dp83867->led_lock);
+	if (dp83867->ledcr1_mask)
+		ret = phy_modify(phydev, DP83867_LEDCR1,
+				 dp83867->ledcr1_mask, dp83867->ledcr1);
+	if (!ret && dp83867->ledcr2_mask)
+		ret = phy_modify(phydev, DP83867_LEDCR2,
+				 dp83867->ledcr2_mask, dp83867->ledcr2);
+	mutex_unlock(&dp83867->led_lock);
+
+	return ret;
+}
+
 static int dp83867_config_init(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867 = phydev->priv;
@@ -896,6 +959,10 @@ static int dp83867_config_init(struct phy_device *phydev)
 			       mask, val);
 	}
 
+	ret = dp83867_led_restore(phydev);
+	if (ret)
+		phydev_warn(phydev, "failed to restore LED config: %d\n", ret);
+
 	return 0;
 }
 
@@ -1004,7 +1071,9 @@ static int
 dp83867_led_brightness_set(struct phy_device *phydev,
 			   u8 index, enum led_brightness brightness)
 {
-	u32 val;
+	struct dp83867_private *dp83867 = phydev->priv;
+	u16 val;
+	int ret;
 
 	if (index >= DP83867_LED_COUNT)
 		return -EINVAL;
@@ -1015,10 +1084,13 @@ dp83867_led_brightness_set(struct phy_device *phydev,
 	if (brightness)
 		val |= DP83867_LED_DRV_VAL(index);
 
-	return phy_modify(phydev, DP83867_LEDCR2,
-			  DP83867_LED_DRV_VAL(index) |
-			  DP83867_LED_DRV_EN(index),
-			  val);
+	mutex_lock(&dp83867->led_lock);
+	ret = __dp83867_led_modify(phydev, DP83867_LEDCR2,
+				   DP83867_LED_DRV_VAL(index) |
+				   DP83867_LED_DRV_EN(index), val);
+	mutex_unlock(&dp83867->led_lock);
+
+	return ret;
 }
 
 static int dp83867_led_mode(u8 index, unsigned long rules)
@@ -1069,18 +1141,24 @@ static int dp83867_led_hw_is_supported(struct phy_device *phydev, u8 index,
 static int dp83867_led_hw_control_set(struct phy_device *phydev, u8 index,
 				      unsigned long rules)
 {
+	struct dp83867_private *dp83867 = phydev->priv;
 	int mode, ret;
 
 	mode = dp83867_led_mode(index, rules);
 	if (mode < 0)
 		return mode;
 
-	ret = phy_modify(phydev, DP83867_LEDCR1, DP83867_LED_FN_MASK(index),
-			 DP83867_LED_FN(index, mode));
-	if (ret)
-		return ret;
-
-	return phy_modify(phydev, DP83867_LEDCR2, DP83867_LED_DRV_EN(index), 0);
+	mutex_lock(&dp83867->led_lock);
+	ret = __dp83867_led_modify(phydev, DP83867_LEDCR1,
+				   DP83867_LED_FN_MASK(index),
+				   DP83867_LED_FN(index, mode));
+	if (!ret)
+		ret = __dp83867_led_modify(phydev, DP83867_LEDCR2,
+					   DP83867_LED_DRV_EN(index) |
+					   DP83867_LED_DRV_VAL(index), 0);
+	mutex_unlock(&dp83867->led_lock);
+
+	return ret;
 }
 
 static int dp83867_led_hw_control_get(struct phy_device *phydev, u8 index,
@@ -1141,9 +1219,11 @@ static int dp83867_led_hw_control_get(struct phy_device *phydev, u8 index,
 static int dp83867_led_polarity_set(struct phy_device *phydev, int index,
 				    unsigned long modes)
 {
+	struct dp83867_private *dp83867 = phydev->priv;
 	/* Default active high */
 	u16 polarity = DP83867_LED_POLARITY(index);
 	u32 mode;
+	int ret;
 
 	for_each_set_bit(mode, &modes, __PHY_LED_MODES_NUM) {
 		switch (mode) {
@@ -1157,8 +1237,13 @@ static int dp83867_led_polarity_set(struct phy_device *phydev, int index,
 			return -EINVAL;
 		}
 	}
-	return phy_modify(phydev, DP83867_LEDCR2,
-			  DP83867_LED_POLARITY(index), polarity);
+
+	mutex_lock(&dp83867->led_lock);
+	ret = __dp83867_led_modify(phydev, DP83867_LEDCR2,
+				   DP83867_LED_POLARITY(index), polarity);
+	mutex_unlock(&dp83867->led_lock);
+
+	return ret;
 }
 
 static unsigned int dp83867_inband_caps(struct phy_device *phydev,
-- 
2.53.0

