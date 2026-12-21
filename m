Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874523;
	b=YOq9l/8EOztO5uPwE01X0FslrWuPPxZnmErAGMBz5qchnX6AimgzillCgS8i1XvEZ5l9
	 Eds+EGgsyeRAzL7mehWAnXDVT/uSW8fLKZgmzBU/Pj1oSS3CVE+SPfJD5dbE1qSkQ1RAt
	 PRtKHEVyR3xXZuoqGOFN61NAP9JAMwFpjLpVeB2ySSYIciwHm1tLko+b0fglRhwZfZl9/
	 5/yfyXDJEYrv7efzEFI4VBzq4T6hIlkeeOcP2W35CpNrldhrufpidptIoPQ1v0ZiJewpg
	 jp99EZ4DO9hDxEE/3gFVur7CzTMDFzKRfGQstY5H7dlfsAn8sUHAqHSKEDcBenKXB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UJrljBjSL9pR9Z4pAGZK8UqZINEXGi3g0GRhIIdHH2c=;
	b=rKHiOymKohJS6dCjaycOOGASYzpx6EKNazrz5hsmzSAPa2BAXrAG7V+bKqZ/9Q6ZFh/+
	 2p+1oZxF5EllTcZsSJxV7PQHlGrdOSCrBMIx/ZuyGkLlqBbyPAm5yrvgdykuP74f325gK
	 GrTrtraCX+I7KuqN/ZRMl6v4etFxxNBvON0XttGDjMJ5JzOXuthfnKM58Zbi1nxUlEmd0
	 XWs1qnuKDAL7xyGbGLnsAjSaZ10ZDBoT5gh50HhfGE4oV+nVwf5D/B2IPolv0G1XLGewc
	 mbiMbq+tTLKh+fxeUBiPQphkgUT5ucKU7RVLTMzKiWqTgYvDT1Nc5eFOaucXvktulLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ntez5XKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8623C60AB5D0;
	Mon, 21 Dec 2026 17:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ntez5XKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB481F000DB;
	Mon, 21 Dec 2026 17:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874523;
	bh=UJrljBjSL9pR9Z4pAGZK8UqZINEXGi3g0GRhIIdHH2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ntez5XKOckoOD7AoDXBZqUo4BLVVIP2PIe2mf2zeFwLtbxLpcx6IVRjALQ0ozJnKA
	 XH9j5tzt5vkQrdgqVHl+cDlgaWRZItAE0Ti86Y0nixCx3vkocA8JSFwGI9eNXv6r2F
	 kvvnIvblkLwmlVKIYp4hT2OD3+NQm1flstNhVyQrw49ucTXO8cHpz3cI7ithTX8z0h
	 /JKd3XYiZ7fTb/6m+3nTEFMH3gH9qQlqTd4UX8nYIV0AQP6bJT2PA6sQ2Blavh05wC
	 UgPDBUYjRqBJAe4hj7Kts8BaEJ2++BIbsyIYKt4M1tK/QVMfym6FLiQ2m5n0KJp2W3
	 K0mSNsuGwafNg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manuel Fombuena <fombuena@outlook.com>,
	Lee Jones <lee@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pavel@ucw.cz,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] leds: st1202: Give the channel current ceiling a single helper
Date: Mon, 21 Dec 2026 12:00:31 -0500
Message-ID: <20261221171316.1184659-716-sashal@kernel.org>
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

From: Manuel Fombuena <fombuena@outlook.com>

[ Upstream commit e264a106d8fc45fd82891cb0c4f8bd9e2c48c152 ]

The channel current register is 8 bits wide, while max_brightness comes
from the device tree and can be larger. The brightness, pattern and
blink paths each apply that limit on their own, open-coding the same
min_t() against U8_MAX, and the blink path previously drifted from the
others by ignoring max_brightness altogether.

Move the limit into st1202_iled_max() and use it in all three places.
Each path programs the same value as before: the LED core already limits
brightness to max_brightness, so capping it against st1202_iled_max() in
st1202_led_set() gives the same result as capping it against U8_MAX.

Signed-off-by: Manuel Fombuena <fombuena@outlook.com>
Assisted-by: LLM
Link: https://patch.msgid.link/GV1PR08MB8497935DA426302FB808A81EC5BA2@GV1PR08MB8497.eurprd08.prod.outlook.com
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e264a106d8fc` to the checked-out v7.3.6 tree.** The commit
message says the LED core always limits brightness before calling the
driver. In this tree, a second brightness request can bypass that limit
while an earlier update is queued. With a board ceiling of 32 and a
request of 255, a test using the local core and driver functions
recorded a channel-current write of **255 before the patch and 32 after
it**. The test used a mock register. [LED core queue
path](/home/sasha/linux-cve/drivers/leds/led-core.c:312) · [Driver
current write](/home/sasha/linux-cve/drivers/leds/leds-st1202.c:210)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `leds: st1202:`. Action verb **Give**. The
stated intent is to share one channel-current ceiling across brightness,
pattern and blink operations. |
| 1.2 Tags | `Signed-off-by: Manuel Fombuena <fombuena@outlook.com>`,
`Assisted-by: LLM`, `Link:` to the original submission, and `Signed-off-
by: Lee Jones <lee@kernel.org>`. There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by` or stable Cc trailers. [Original
submission](https://patch.msgid.link/GV1PR08MB8497935DA426302FB808A81EC5
BA2@GV1PR08MB8497.eurprd08.prod.outlook.com) |
| 1.3 Body | The author describes an 8-bit current register, a firmware-
supplied maximum and a historical blink bug. The message claims
identical register values after factoring out the limit. It gives no
affected version, crash, or failing example for this commit. |
| 1.4 Hidden fix | The claim holds for pattern, blink and brightness
requests that reach the ordinary core clamp. It fails for a queued
brightness request. The new driver-side clamp enforces the board ceiling
on that path. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/leds/leds-st1202.c`, **+9/−4**. One
new private helper and three modified callbacks. |
| 2.2 Four hunks | **Helper:** `st1202_iled_max()` returns
`min(max_brightness, 255)`. **Brightness:** `st1202_led_set()`
previously capped its input at 255 and now also caps it at the board
maximum. **Pattern:** `st1202_led_pattern_set()` substitutes the helper
for the identical expression used for PWM scaling and channel current.
**Blink:** `st1202_blink_set()` substitutes the helper for the identical
current-register argument. All three call sites are normal operating
paths. |
| 2.3 Mechanism | A range-enforcement bug. The old driver accepted a
callback argument above a configured ceiling below 255. The new
expression enforces both limits at the register write, regardless of how
the core delivered the value. |
| 2.4 Quality | The new bound is representable in `u8`. The patch
preserves register addresses, write order, locking, channel enable logic
and error handling. The behavior change is confined to brightness values
that exceed a sub-255 board ceiling. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Local blame attributes the brightness cap to
`9a3c787e1773`, the pattern cap to `59f5b161bdc4` and the blink cap to
`cf9dcbd303be`. The unchecked core queue assignment comes from
`f92135f10066`, first present in v7.2. On this stable branch,
`b6a6e9be5a2b` made ST1202 brightness updates use the blocking callback.
That combination is present in v7.3.6. |
| 3.2 Fixes target | The candidate has no `Fixes:` target. Blame and the
introducing diffs establish the relevant history independently. |
| 3.3 File history | The preceding fixes addressed three distinct
issues. `9a3c787e1773` stopped brightness wrapping at the 8-bit
boundary, `cf9dcbd303be` made blink honor the board ceiling, and
`0bbbab24054d` programmed current for hardware patterns. None caps a
deferred brightness request at a board limit below 255. |
| 3.4 Author | Manuel Fombuena authored all ten entries in the path-
limited author search, including the brightness and blink fixes. The
local LED subsystem entry lists Lee Jones and Pavel Machek as
maintainers. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:14779) |
| 3.5 Prerequisites | The affected callbacks and the preceding
functional changes are present in `HEAD`. The candidate applies on its
own. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched **v2 13/13** by patch
ID. The series grew from 11 patches in v1 to 13 in v2. The cover letter
identifies this helper as new in v2. The automated Sashiko reply raised
no issue on patch 13. The author addressed a saturation-versus-scaling
concern on patch 12, and Lee Jones acknowledged applying v2 upstream. No
later revision or objection to patch 13 surfaced in the retrieved
thread. [Cover letter](https://lore.kernel.org/linux-leds/GV1PR08MB84976
68D389D43F680D2CE3CC5BA2@GV1PR08MB8497.eurprd08.prod.outlook.com/) ·
[Patch 13 review](https://lore.kernel.org/linux-
leds/20260915130040.486FD1F0089B@smtp.kernel.org/) |
| 4.2 Recipients | `b4 dig -w` listed Manuel Fombuena, Lee Jones, Pavel
Machek, device-binding maintainer Vicentiu Galanopulo, `linux-leds` and
`linux-kernel`. The commit carries Lee’s sign-off. |
| 4.3 Bug report and testing | The link leads to the patch submission.
The author reports testing the series on an LED1202 connected over I²C
to a Linksys MX4200v2 running OpenWrt, including brightness register
values, patterns and timer blinking. The report does not identify a test
of the queued lower-ceiling case. Field incidence is unverified. [Series
test report](https://lore.kernel.org/linux-leds/GV1PR08MB8497668D389D43F
680D2CE3CC5BA2@GV1PR08MB8497.eurprd08.prod.outlook.com/) |
| 4.4 Series context | The author deliberately isolated the 8-bit
saturation fix in patch 12 for backporting and described patch 13 as
consolidation. The retrieved discussion does not address the core’s
pending-work branch. |
| 4.5 Stable discussion | The stable archive contains the separate
brightness-width and blink fixes. I found no reviewer nomination,
objection or stable-specific discussion of patch 13’s deferred-write
effect. [Brightness-width fix](https://lore.kernel.org/stable/2026111815
0311.636994800@linuxfoundation.org/) · [Blink fix](https://lore.kernel.o
rg/stable/20261118150311.600375653@linuxfoundation.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `st1202_iled_max()` is new. Its only callers are
`st1202_led_set()`, `st1202_led_pattern_set()` and `st1202_blink_set()`.
|
| 5.2 Callers | `st1202_dt_init()` installs these callbacks as
`brightness_set_blocking`, `pattern_set` and `blink_set`. Brightness can
arrive through the LED worker or the synchronous setter. The hardware-
pattern trigger dispatches `pattern_set`. The timer trigger reaches
`blink_set` through `led_blink_set()` and `led_blink_setup()`. [Driver
registration](/home/sasha/linux-cve/drivers/leds/leds-st1202.c:437) ·
[Pattern dispatch](/home/sasha/linux-cve/drivers/leds/trigger/ledtrig-
pattern.c:170) · [Blink dispatch](/home/sasha/linux-
cve/drivers/leds/led-core.c:220) |
| 5.3 Callees | The brightness callback sets the PWM slots to full
scale, writes the current byte through `st1202_write_reg()` and enables
the channel for a nonzero request. The register helper uses
`i2c_smbus_write_byte_data()`. An excessive byte therefore changes the
programmed output current. [Brightness callback](/home/sasha/linux-
cve/drivers/leds/leds-st1202.c:189) · [Register
writer](/home/sasha/linux-cve/drivers/leds/leds-st1202.c:78) |
| 5.4 Reachability | `brightness_store()` passes the parsed request to
`led_set_brightness()`. Normally `led_set_brightness_nosleep()` clamps
it. If `LED_SET_BRIGHTNESS` is already pending, `led_set_brightness()`
copies the new request directly into `delayed_set_value` and returns.
The worker passes that value to the blocking callback without another
clamp. Two successive requests can take this path without software
blinking. [Sysfs store](/home/sasha/linux-cve/drivers/leds/led-
class.c:47) · [Pending branch](/home/sasha/linux-cve/drivers/leds/led-
core.c:312) · [Worker dispatch](/home/sasha/linux-cve/drivers/leds/led-
core.c:177) · [Ordinary clamp](/home/sasha/linux-cve/drivers/leds/led-
core.c:368) |
| 5.5 Similar paths | Both sibling operations already use the board-and-
register minimum. Pattern clear writes zero. The synchronous brightness
setter also clamps before dispatch. [Pattern cap](/home/sasha/linux-
cve/drivers/leds/leds-st1202.c:261) · [Blink cap](/home/sasha/linux-
cve/drivers/leds/leds-st1202.c:386) · [Synchronous
setter](/home/sasha/linux-cve/drivers/leds/led-core.c:379) |

### Phase 6 — Local tree

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. Both the raw queued assignment and
the driver’s 255-only cap are in this checkout. The switch to the
blocking-only ST1202 brightness path first appears in v7.3.6 on this
branch. |
| 6.2 Applicability | The standard Git diff passed both working-tree and
index `git apply --check`. The supplied 20-line-context rendering fails
on older neighboring type and prescaler spellings. Applying the commit’s
standard diff in a temporary copy succeeded without edits or
prerequisite cleanup. |
| 6.3 Existing fixes | The tree already handles 8-bit saturation and the
blink ceiling. The before-patch register test confirms that it still
exceeds a lower ceiling on the deferred brightness path. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral.** The change is private to the
STMicroelectronics LED1202 I²C driver. The affected hardware setting is
per-channel output current. [Device binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/leds/st,led1202.yaml:10) |
| 7.2 Activity | The last 20 path-limited LED subsystem commits include
ST1202 callback and current fixes, LED-class changes, and fixes to other
drivers. The relevant code has recent functional history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | LED1202 systems using `CONFIG_LEDS_ST1202` with an
effective board ceiling from 1 through 254. The driver defaults to 255
and LED-class registration reads the firmware override.
[Kconfig](/home/sasha/linux-cve/drivers/leds/Kconfig:993) · [Firmware
limit](/home/sasha/linux-cve/drivers/leds/led-class.c:522) |
| 8.2 Trigger | An above-ceiling, nonzero request arrives while an
earlier brightness update is pending. The direct sysfs path requires
write access to `brightness`, mode 0644 by default. Kernel triggers can
also supply `LED_FULL`. Frequency in deployed systems and an
unprivileged trigger on a particular board are unverified. |
| 8.3 Severity | **Medium, hardware-specific.** A valid lower board
ceiling can be exceeded up to full-scale current. The binding explicitly
identifies protection against excessive brightness as a reason for that
ceiling. The evidence establishes an incorrect register value. Physical
damage on an affected board is unverified. [Binding
rationale](/home/sasha/linux-
cve/Documentation/devicetree/bindings/leds/common.yaml:176) |
| 8.4 Trade-off | **Concrete benefit, low regression risk.** The patch
enforces a configured hardware-output limit. The comparison tests
preserved in-range values, ordinary clamped writes and saturation at 255
for boards declaring a larger maximum. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a reachable callback path, a demonstrated out-
of-range register write, a board-defined limit, a small patch and clean
application. **Against:** limited hardware population, timing-dependent
exposure and two behavior-preserving hunks. **Unresolved:** field
frequency, physical consequences and an on-device test of this exact
case. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Source trace,
before/after callback test and author-reported series hardware testing.
**2. Real bug — PASS.** The old callback writes above the board ceiling.
**3. Important issue — PASS.** The patch restores a hardware-output
limit with a documented protective purpose. **4. Small and contained —
PASS.** One driver, +9/−4. **5. No new feature or API — PASS.** One
private helper. **6. Applies locally — PASS.** The standard diff applies
directly. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | No exception is needed. This qualifies as a driver
correctness fix. |
| 9.4 Decision | Backport the candidate for the deferred brightness
path. The prior blink and register-width fixes address different cases.
|

### Verification

- **Phase 1.** Resolved the supplied subject and blob IDs to
  `e264a106d8fc`, read the full commit and checked its trailers. An
  initial `git describe` invocation used an unsupported option. Plain
  `git describe HEAD` succeeded and matched the Makefile.
- **Phase 2.** `git show --numstat`, the four-hunk diff and the parent
  driver source established the scope, both formulas and the register
  write order.
- **Phase 3.** Ran bounded blame on the upstream parent and `HEAD`,
  file- and author-limited history searches, introducing-commit
  inspection, release-tag source comparisons and ancestry checks. These
  identified the earlier caps, the pending-work assignment and the local
  switch to blocking brightness. The candidate is in the local Torvalds
  `origin/master` history.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w` and `-m`. Read the 30-message
  recovered thread, cover letter and replies. Some direct archive
  requests returned 403 or 503, and two mirrors refused connections. The
  Linux LED and stable Atom searches succeeded and supplied the archive
  results reported above.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced sysfs, trigger dispatch, both core brightness
  branches, worker flags, callback registration and the SMBus write. The
  input-events trigger supplies a concrete in-tree `LED_FULL` caller.
  [Trigger call](/home/sasha/linux-cve/drivers/leds/trigger/ledtrig-
  input-events.c:61) · [Trigger dispatch](/home/sasha/linux-
  cve/drivers/leds/led-triggers.c:436)
- **Phase 6.** Compared `HEAD` with the candidate parent, checked that
  the relevant working files matched `HEAD`, tested ordinary and
  expanded diff context, and applied the ordinary diff to a temporary
  copy.
- **Phase 7.** Read the driver Kconfig, device binding, `MAINTAINERS`
  and the last 20 LED subsystem commits.
- **Phase 8.** Compiled the local LED core and brightness callback
  function bodies before and after the patch in a userspace harness. The
  harness controlled worker scheduling and recorded register writes. All
  16 assertions about register values passed. Each pair below gives
  **before → after**.

  | Board ceiling | Request | Idle queue | Earlier brightness pending |
  |---:|---:|---:|---:|
  | 32 | 255 | 32 → 32 | **255 → 32** |
  | 32 | 15 | 15 → 15 | 15 → 15 |
  | 255 | 255 | 255 → 255 | 255 → 255 |
  | 512 | 256 | 255 → 255 | 255 → 255 |

- **Phase 9.** Checked the finding against the local stable rules. The
  recommendation rests on the verified register-value difference. I did
  not run a full kernel build or exercise physical hardware.

**YES**

 drivers/leds/leds-st1202.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/leds-st1202.c b/drivers/leds/leds-st1202.c
index 2d34f9d06f607..930fc96662613 100644
--- a/drivers/leds/leds-st1202.c
+++ b/drivers/leds/leds-st1202.c
@@ -92,6 +92,12 @@ static uint8_t st1202_prescalar_to_miliseconds(unsigned int value)
 	return value / ST1202_MILLIS_PATTERN_DUR_MIN;
 }
 
+/* The channel current register is 8 bits wide, whatever max-brightness says */
+static u8 st1202_iled_max(struct led_classdev *led_cdev)
+{
+	return min_t(unsigned int, led_cdev->max_brightness, U8_MAX);
+}
+
 static u16 st1202_brightness_to_pwm(int brightness, unsigned int max_brightness)
 {
 	if (!max_brightness)
@@ -208,7 +214,7 @@ static int st1202_led_set(struct led_classdev *ldev, enum led_brightness value)
 	}
 
 	ret = st1202_write_reg(chip, ST1202_ILED_REG0 + led->led_num,
-				min_t(unsigned int, value, U8_MAX));
+				min_t(unsigned int, value, st1202_iled_max(ldev)));
 	if (ret)
 		return ret;
 
@@ -258,7 +264,7 @@ static int st1202_led_pattern_set(struct led_classdev *ldev,
 	unsigned int max_brightness;
 	int ret;
 
-	max_brightness = min_t(unsigned int, ldev->max_brightness, U8_MAX);
+	max_brightness = st1202_iled_max(ldev);
 
 	if (len > ST1202_MAX_PATTERNS)
 		return -EINVAL;
@@ -383,8 +389,7 @@ static int st1202_blink_set(struct led_classdev *led_cdev,
 	if (ret)
 		return ret;
 
-	ret = st1202_write_reg(chip, ST1202_ILED_REG0 + led->led_num,
-				min_t(unsigned int, led_cdev->max_brightness, U8_MAX));
+	ret = st1202_write_reg(chip, ST1202_ILED_REG0 + led->led_num, st1202_iled_max(led_cdev));
 	if (ret)
 		return ret;
 
-- 
2.53.0

