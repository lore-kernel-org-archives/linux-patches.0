Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875408;
	b=TPH4AyY7lshp4kCAFmlDAVq9jOiQ13jY6n7EIMNzxnt4SOgi96R97s0tzQoe0GEQMaWJ
	 PVPoBQ+IQZS0Gh8HFca4QBQTSGi4MhGoW8aROgOMuezj15XITSXF6i9H1Gbe2tcxa9C3o
	 shOVmVm431SXY8lyFltPOW7EKBCOh2dcxGgEz0/pXknU53M+rDLDFaXq6TPRNCmPBNMP2
	 BFXhXlcYY8aovasieopjDqufDeHVUO/mDH7wHDe+H4/+ZMeB9WuvxvTazd5TDlTtjixAL
	 NnXXXO1dEq5g+PWT4ZuazYyJIqzZsMZr0kpbVBc95qvNUtfnsYB2Qh0UKed7nK9MzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=36HoBbmbJQ54RwSwcaf/99tiO18ZsCoPmnk5fgGW6DY=;
	b=agCrrKUEuvw0bKRrhHxGN6D1bUUvtGVYpQ1gJESUh/1K3aA2XXLMnd+Hm2Tm4jQW5V+v
	 iLf9n/JjX0FQEnVjv/dSmZdvUu0aJ+TH2TZtzrO08DwlVvm5ukeiBvaxJYWUPVOfozH0L
	 p5UdC4MLfX84kAksKSrdAnIJedGq76SKJbxBUCmnonNosZHt4Cz52mE/ZW54rWek9v/kc
	 y2mUx0F0jokBd7i2DgQHQ4C8pkdF26yPavE8Be8IPvkL3g0SQCFhAx+SjrSaAQXpvGh3s
	 VS1prqVhAXpn0CxIGKgbeL+YjKwtRESnu+E90a8tfzefYNjZBijBUHlZlqiYlKiiAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwGRGSI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39AD6075434;
	Mon, 21 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwGRGSI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68DB1F000D9;
	Mon, 21 Dec 2026 17:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875408;
	bh=36HoBbmbJQ54RwSwcaf/99tiO18ZsCoPmnk5fgGW6DY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwGRGSI1c52LZFIoXcuLF3hY7ep+sGvCATz2B8x4AZSm1qOHutly+L3mdBS0Rt3FQ
	 eO2fU54Mf854muZRDaQdiUXyPQtNU0QUgLm/S4USgx3SwQt4IiVYuzKoh6ZQPWNsd/
	 u2UWZ1NxFpORAAW2iWwIRwNuSrG4ohFVJnWoapyTQcQv27q2UmXDrrPs2lBm8p3xGO
	 Y+9BbNpso3sqHSCYBFFX8XOcH2N+bTf3ff5TIo9ki7Qwwx9O1xFeG4Eg7lXSE8kI+I
	 ReWE80pQFPN2baRK8rOnFecnipUFW0L664aB8YnUZEdSkL4E5+JW8VWqh8p38SGxJW
	 MO8r8FiCHI/Uw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	a.zummo@towertech.it,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] rtc: pcf85063: preserve the alarm flag in clkout register updates
Date: Mon, 21 Dec 2026 12:08:39 -0500
Message-ID: <20261221171316.1184659-1204-sashal@kernel.org>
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

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

[ Upstream commit 09f5d9b8caafdfed36fb8115348e2cf1f1c31793 ]

The clkout rate and enable/disable helpers update CTRL2 with
regmap_update_bits() but leave the alarm flag (AF) out of the mask. AF is
write-0-to-clear, so an AF that gets asserted between the read and the
write of the read-modify-write is written back as 0 and the pending alarm
interrupt is lost.

Add AF to the mask and write it back as 1 (write-1-to-preserve) so a
concurrently asserted alarm flag survives a clkout reconfiguration.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Link: https://patch.msgid.link/20260828164445.3907839-4-alexander.sverdlin@siemens.com
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `09f5d9b8caaf` to the checked-out **Linux v7.3.6** tree. Both
clock-output helpers can erase a newly asserted alarm before the IRQ
handler sees it. The patch applies cleanly, and a register-model test of
the actual helper code showed alarm loss on rate changes, enable, and
disable before the patch. All three paths preserved the alarm after the
patch.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `rtc: pcf85063`. Action `preserve`. The
  intent is to keep a pending hardware alarm intact while changing the
  clock output.
- **1.2 Record:** The complete trailers are `Signed-off-by: Alexander
  Sverdlin <alexander.sverdlin@siemens.com>`, `Link:` to the original
  submission, and `Signed-off-by: Alexandre Belloni
  <alexandre.belloni@bootlin.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers. [Original su
  bmission](https://patch.msgid.link/20260828164445.3907839-4-
  alexander.sverdlin@siemens.com)
- **1.3 Record:** The author describes a hardware alarm arriving between
  regmap’s read and write of `CTRL2`. The read sampled the alarm flag,
  AF, as zero. Writing that stale zero clears the newly asserted flag
  and loses the pending interrupt. The message gives no affected
  version, crash trace, or field report.
- **1.4 Record:** This is an explicit correctness fix. Although the
  series cover letter calls it preparatory, the two affected writes
  already exist in v7.3.6 and can lose an alarm independently of the
  series’ new feature. [Series cover
  letter](https://lists.openwall.net/linux-kernel/2026/08/28/1627)

## Phase 2 — Diff and register semantics

| Step | Record |
|---|---|
| 2.1 | **Record:** One file, `drivers/rtc/rtc-pcf85063.c`, with four
insertions and two deletions across two existing functions. |
| 2.2 | **Record:** `pcf85063_clkout_set_rate()` adds AF to the update
mask and to the value containing the rate index.
`pcf85063_clkout_control()` makes the same change when switching the
output on or off. Its initial state check and early returns are intact.
Both hunks affect normal clock operations. |
| 2.3 | **Record:** This is a race between software and hardware. Regmap
constructs the write from a register snapshot. The chip clears AF on a
write of zero and preserves its current state on a write of one.
Including AF in **both** mask and value protects an alarm that arrives
after the snapshot. Writing one also leaves an inactive alarm inactive.
[Regmap implementation](/home/sasha/linux-
cve/drivers/base/regmap/regmap.c:3252) · [NXP PCF85063A datasheet,
§7.2.2](https://www.nxp.com/docs/en/data-sheet/PCF85063A.pdf#page=11) |
| 2.4 | **Record:** The fix is surgical. AF is bit 6 and the clock
selector occupies bits 2–0. One observable cost is that a same-rate
callback can issue an extra register write when AF reads zero, because
the computed write byte now differs from the snapshot. The
enable/disable helper still returns early when the output is already in
the requested state. |

## Phase 3 — Git history

- **3.1 Record:** Blame attributes both faulty writes to `8c229ab6048b`,
  which introduced common-clock support. Ancestry checks place it after
  v5.6 and in v5.7-rc1, v5.7, and local `HEAD`. Hardware alarm support,
  `05cb3a56ee8c`, already existed when those writes were introduced.
- **3.2 Record:** There is no `Fixes:` target to follow. The
  introduction point above comes from blame, the introducing diff, and
  ancestry checks.
- **3.3 Record:** Local commit `c2d12e85336f` corrected which register
  the control helper initially reads. `186ae1869880` corrected maximum-
  rate handling. Both clock-output writes still omit AF after those
  changes.
- **3.4 Record:** Sverdlin authored this patch and the adjacent clock-
  provider and IRQ-handler changes. The local `MAINTAINERS` file names
  Belloni, the committer and final signatory, as RTC maintainer. [RTC
  maintainer entry](/home/sasha/linux-cve/MAINTAINERS:22957)
- **3.5 Record:** Comparing local `HEAD` with the candidate’s parent
  found differences in clock-provider registration and IRQ
  acknowledgement. Neither changes the two helpers, the AF constant, or
  the regmap operation needed here. The fix stands alone.

## Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v3 3/4**. The
  feature proposal had v1 and v2 revisions. The clkout fix first
  appeared as a separate patch in v3, the latest revision found. The
  retrieved thread contains no NAK or stable nomination for this patch.
  [Original patch and changelog](https://lists.openwall.net/linux-
  kernel/2026/08/28/1636)
- **4.2 Record:** `b4 dig -w` identified Sverdlin, Belloni, `linux-rtc`,
  and `linux-kernel` as original recipients. Belloni subsequently
  confirmed upstream application. The thread supplies no independent
  hardware test result for this fix. [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/10/29/1156)
- **4.3 Record:** The commit link leads to the patch. A targeted archive
  search found no separate missed-alarm report. The number of affected
  users and the field frequency are unverified.
- **4.4 Record:** Patch 1 addresses clock-provider teardown, patch 2
  changes IRQ acknowledgement, and patch 4 adds hardware-backed 1 Hz
  update interrupts. An automated review of patch 3 also flagged
  `pcf85063_rtc_alarm_irq_enable()`. Sverdlin replied that he believed
  clearing a pending flag on enable was intended. That discussion
  concerns a separate operation. Clock reconfiguration has no alarm-
  acknowledgement purpose. [Series discussion and author
  reply](https://lore-kernel.gnuweeb.org/linux-
  rtc/1c69cb2bd8cff32853428fedf3773d430c8287b5.camel%40siemens.com/T/)
- **4.5 Record:** Targeted searches of the stable list and stable-
  addressed mail found no matching nomination, objection, or technical
  reason to exclude this fix.

## Phase 5 — Call paths and user impact

| Step | Record |
|---|---|
| 5.1 | **Record:** The changed functions are
`pcf85063_clkout_set_rate()` and `pcf85063_clkout_control()`. [Local
helper definitions](/home/sasha/linux-cve/drivers/rtc/rtc-
pcf85063.c:425) |
| 5.2 | **Record:** The common clock framework invokes the first through
`.set_rate`. The driver’s `.prepare` and `.unprepare` callbacks call the
second. Clock consumers reach these through `clk_set_rate()`,
`clk_prepare()`, and `clk_unprepare()`. The framework can also unprepare
an unused, running clock during late initialization. [Driver
callbacks](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:467) ·
[Clock core](/home/sasha/linux-cve/drivers/clk/clk.c:1515) |
| 5.3 | **Record:** Both helpers call `regmap_update_bits()`. The
control helper first calls `regmap_read()` to decide whether a
transition is needed. The I²C and SPI regmap backends used here take the
generic read/modify/write path. Its software lock cannot prevent the
chip from asserting AF. |
| 5.4 | **Record:** A process with RTC device access can arm an alarm
through `RTC_WKALM_SET`, which reaches the driver’s `.set_alarm` through
the RTC timer queue. The threaded hardware IRQ handler calls
`rtc_update_irq()` only if it reads AF set. If the clock write clears AF
first, the handler returns `IRQ_NONE` and the expected alarm
notification can be missed. [RTC ioctl](/home/sasha/linux-
cve/drivers/rtc/dev.c:379) · [Hardware IRQ handler](/home/sasha/linux-
cve/drivers/rtc/rtc-pcf85063.c:228) |
| 5.5 | **Record:** The final write in `pcf85063_rtc_set_alarm()`
already uses the same AF-preservation convention. The IRQ handler
deliberately clears AF after observing it. The separate alarm-enable
callback updates only AIE, as the reviewer observed. [Local alarm
operations](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:203) |

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6** at
  `1a0388846138`, consistent with the Makefile. Both original masks are
  present in the checkout. [Rate write](/home/sasha/linux-
  cve/drivers/rtc/rtc-pcf85063.c:433) · [Enable/disable
  write](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:463)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  a one-line offset. I also applied the exact diff to a temporary copy
  of the local driver and compiled the patched object with
  `CONFIG_COMMON_CLK` enabled. No backport adjustment was necessary.
- **6.3 Record:** File history, a targeted alarm/clkout history search,
  and the current helper bodies show no equivalent local fix. The
  checkout’s `.config` disables both the driver and common-clock
  support. Exposure depends on the configuration built from this tree.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by reach. The change is confined to one
  RTC driver and its optional clock-output provider.
- **7.2 Record:** The latest 20 local `drivers/rtc/` commits show active
  maintenance, including alarm, wakeup, IRQ, and register-access fixes.
  Blame establishes that these particular writes date back to the
  original clock-provider implementation.

## Phase 8 — Impact and risk

- **8.1 Record:** Exposure requires an alarm-capable supported part, a
  working alarm IRQ, and the driver’s clock provider. The driver enables
  alarms after successful IRQ registration. It skips clock-provider
  registration when firmware supplies a fixed `clock` child. The alarm-
  capable configurations cover PCF85063A, PCA85073A, RV-8263, and
  RV-8063. [Probe and device configurations](/home/sasha/linux-
  cve/drivers/rtc/rtc-pcf85063.c:596)
- **8.2 Record:** The trigger is a hardware alarm match during a clock-
  output read/modify/write that writes the old zero back. A permitted
  RTC client can arm the alarm. Direct unprivileged control of the
  coincident clock operation and the frequency of that overlap on
  deployed boards are unverified.
- **8.3 Record:** **MEDIUM severity.** The verified consequence is loss
  of a requested device event. The driver also supports using this IRQ
  for wakeup, but I found no confirmed suspend-wakeup failure. The
  missed alarm notification is sufficient user impact.
- **8.4 Record:** **Meaningful benefit for affected systems, low
  regression risk.** I tested the actual before-and-after helper bodies
  with the local regmap update logic and a model of the documented
  register semantics. Across 5,120 cases per version, the original code
  lost AF in 896 rate, 16 enable, and 112 disable cases. The patched
  code had zero mismatches. These counts describe the model coverage,
  not field incidence. The alarm-less PCF85063TP documents bit 6 as
  unimplemented. [PCF85063TP register
  map](https://www.nxp.com/docs/en/data-sheet/PCF85063TP.pdf#page=5)

## Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on a documented hardware
rule, two demonstrably faulty local writes, an observable loss of alarm
delivery, a clean application, and a passing build and register-model
test. The counterweights are limited hardware exposure, a narrow timing
window, and the possibility of an extra bus write. Physical-board
testing, deployment frequency, and an actual failed system wakeup remain
unverified.

**9.2 Record:** Applying the requested criteria and the checked-out
stable rules gives the following results. [Local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Vendor-defined write semantics,
patched object build, and before/after register-model test. |
| Fixes a real user-visible bug | PASS | Clearing AF suppresses the
driver’s alarm-reporting path. |
| Important issue | PASS | A requested alarm can be lost entirely. |
| Small and contained | PASS | Four additions and two deletions in two
helpers in one driver. |
| No new feature or API | PASS | Only the mask and outgoing value of
existing writes change. |
| Applies to the local tree | PASS | Both hunks apply to v7.3.6 and the
patched driver object compiles. |

**9.3 Record:** No exception is needed. This qualifies as a functional
hardware-driver fix.

**9.4 Record:** The two clkout changes merit backporting on their own.
The other patches in the submission are unnecessary for this fix.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, `git describe`, and Makefile.
Found the upstream object by path-limited subject lookup and inspected
its full message and trailers. The checkout-specific project directory
had no memory index. |
| 2 | Inspected the upstream diff and `--numstat`, local mask
definitions, clock helpers, regmap wrapper, generic update
implementation, and I²C/SPI backends. Cross-checked AF semantics in the
vendor documentation. [NXP PCF85063A](https://www.nxp.com/docs/en/data-
sheet/PCF85063A.pdf#page=11) · [NXP
PCA85073A](https://www.nxp.com/docs/en/data-sheet/PCA85073A.pdf) ·
[RV-8263 manual](https://www.microcrystal.com/fileadmin/Media/Products/R
TC/App.Manual/RV-8263-C7_App-Manual.pdf) · [RV-8063 manual](https://www.
microcrystal.com/fileadmin/Media/Products/RTC/App.Manual/RV-8063-C7_App-
Manual.pdf) |
| 3 | Ran bounded blame on both writes and the IRQ handler, inspected
the introducing and related commits, checked release and `HEAD` ancestry
with `merge-base --is-ancestor`, read the file and author histories, and
compared the candidate parent with local `HEAD`. These establish v5.7 as
the first release and show no missing prerequisite. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 11-message thread,
earlier revision history, reviewer concern, author response, and
maintainer reply. Direct lore web fetches were blocked. The b4 archive
interface and mailing-list mirrors supplied the thread, and targeted
archive searches found no separate field report or stable-specific
discussion. |
| 5 | No semcode tool was available. Traced the driver, clock core, RTC
ioctl, timer queue, IRQ work, and device read queue in source. Corrected
an initial filename lookup to `drivers/rtc/dev.c`. A supplemental scan
of 25 matching device-tree source files found no same-file labelled
clock consumer, so no particular deployed board is claimed. |
| 6 | Checked driver history and current content, dry-applied the diff,
applied it to a temporary copy, built the object with the clock code
enabled, and confirmed the callback symbols with `nm`. The working-tree
driver remained clean. |
| 7–8 | Checked `MAINTAINERS`, subsystem history, Kconfig, `.config`,
probe conditions, and device match tables. Compiled and exercised both
versions of the helper code against the register model. Only the
original version lost AF. No physical RTC test was performed. |
| 9 | Compared scope, user impact, testing, and applicability against
`Documentation/process/stable-kernel-rules.rst`. The decision relies on
the local code and verified register behavior. |

**YES**

 drivers/rtc/rtc-pcf85063.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-pcf85063.c b/drivers/rtc/rtc-pcf85063.c
index af900fe8ae15e..a3af86456ccfc 100644
--- a/drivers/rtc/rtc-pcf85063.c
+++ b/drivers/rtc/rtc-pcf85063.c
@@ -431,7 +431,8 @@ static int pcf85063_clkout_set_rate(struct clk_hw *hw, unsigned long rate,
 		if (clkout_rates[i] == rate)
 			return regmap_update_bits(pcf85063->regmap,
 				PCF85063_REG_CTRL2,
-				PCF85063_REG_CLKO_F_MASK, i);
+				PCF85063_REG_CLKO_F_MASK | PCF85063_CTRL2_AF,
+				i | PCF85063_CTRL2_AF);
 
 	return -EINVAL;
 }
@@ -460,7 +461,8 @@ static int pcf85063_clkout_control(struct clk_hw *hw, bool enable)
 	}
 
 	return regmap_update_bits(pcf85063->regmap, PCF85063_REG_CTRL2,
-					PCF85063_REG_CLKO_F_MASK, buf);
+				  PCF85063_REG_CLKO_F_MASK | PCF85063_CTRL2_AF,
+				  buf | PCF85063_CTRL2_AF);
 }
 
 static int pcf85063_clkout_prepare(struct clk_hw *hw)
-- 
2.53.0

