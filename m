Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874998;
	b=2ZorXlIhAsMoqjOfg2xGpoll7//SDwunbOwQ6Yz9ojExhgPc+8u2HEUDJk0ZBMd63TOb
	 cBF+C+sgscnNxtXOJkfrHTlso+TKG2s/C68MaE1K+AnouiI8ODmEUtkfAxRHpyfSh5uEj
	 cbo9uSYjh8AA3B6dWbyMw9oY/OTW7JCSON6wejH1DgrylspZt7MbHenMLlKog+XHK4j8o
	 NZfJ3YHHhK/rBMXhWjwvm8+HJJsmNKj9DF9fS9gvEJUW7eIOHuZ90gs50uBFdomR4C91+
	 rktcRJjZe6AQK3Cz5wpNg0BY6c9eouxedOVl7vjopoQTj8a9RAjecwIqf6NJHoWj/bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eleh6jaihAzByzYl21vt36wwY1dlelV1XINSa0NjBg4=;
	b=NXPhIxrVphtpgh8EWg1XhRFSOHNXn++7QJeCq18GXrjA71auu87fUPXqCC+DWEU++8OR
	 yKTMecyBmgIR2pshsdcWjbl/lEFQzpLJ+PGpu0pfWoD617pno4CuSdpADgySBjqzrb7II
	 vGsWLQn2GTqIvPT0tVvpUwBUh87E3mtzrtiPqxzmI1zNKxegIRpah31BPZIKyuhSZx7+W
	 WH0OKLvcnyLmgsFThJN7T88ggwjhzeA8uO223w7kFqqNZbhkO7zdN4aQthMxlXvXtFfKm
	 GjERIiLjv5LcyrEEIZz5xHZHycRaItnCo2adFB4oHkpq8t3wdINoaJLFgCqbufsq0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Qu5x3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9B960C6564;
	Mon, 21 Dec 2026 17:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Qu5x3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8B41F000E7;
	Mon, 21 Dec 2026 17:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874998;
	bh=eleh6jaihAzByzYl21vt36wwY1dlelV1XINSa0NjBg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M5Qu5x3POJYCwOHbHKQ8neCEkO1eUytn7bGBy9mSdtN5XA6tGbCdfjM8sEp0UhbXf
	 mfybWY3UabRhEOJxztaty9yr+xWsgQoDrhedHLjPHDyXDY9MuZHieZf0PO7GWgxp8P
	 lUUYpXF/Vzm1Zk5b2ILh124LDoZKNLX0HyY47VBXh2tuNbf+i7rnc2jugTQ6fy58t3
	 AjxAd30sk396nDcpDbc3uiE2lQtH++KRHOH2R9EqIlb6ilRCCWnBfIsBvsCunl1qBg
	 OcbhNemNzLrG+ZSmalbBMxj8l5fddfe1FU3FNoqinJ7+0W+cZ8DIH6l0GXUC4WZ2uQ
	 98cVradb/8Vqg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	a.zummo@towertech.it,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] rtc: pcf85063: do not clear AIE in the interrupt handler
Date: Mon, 21 Dec 2026 12:04:59 -0500
Message-ID: <20261221171316.1184659-984-sashal@kernel.org>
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

[ Upstream commit 75ba9f3a6a0bb2153a97e5d9c3d186b6c6e517af ]

The interrupt handler cleared the alarm interrupt enable (AIE) bit while
acknowledging the alarm flag (AF). This races with process-context updates
of AIE in pcf85063_rtc_alarm_irq_enable() and pcf85063_rtc_set_alarm():
a handler running concurrently can clobber an AIE change.

The RTC core already disables the alarm interrupt after a one-shot alarm
via the .alarm_irq_enable callback, so the handler does not need to touch
AIE at all. Acknowledge AF only and leave AIE management to the core.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Link: https://patch.msgid.link/20260828164445.3907839-3-alexander.sverdlin@siemens.com
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `75ba9f3a6a0b` to the checked-out v7.3.6 tree.** The handler
for an earlier alarm can disable the interrupt for the next alarm after
the RTC core has armed it. On a system using that interrupt for wakeup,
this can mean sleeping past the requested time. The patch applies
cleanly, and a register-model test confirmed that it preserves the new
alarm enable while acknowledging the old alarm flag.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `rtc: pcf85063`. Action “do not clear.” The
handler should acknowledge the alarm flag (AF) while preserving the
alarm interrupt enable (AIE). |
| 1.2 Tags | `Signed-off-by: Alexander Sverdlin
<alexander.sverdlin@siemens.com>`; `Link:` to the original submission;
`Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
stable `Cc` appears. [Original submission](https://patch.msgid.link/2026
0828164445.3907839-3-alexander.sverdlin@siemens.com) |
| 1.3 Body | The author identifies two competing AIE writers,
`pcf85063_rtc_alarm_irq_enable()` and `pcf85063_rtc_set_alarm()`. A late
IRQ acknowledgement can overwrite their enable. The message gives no
affected version, crash trace, hardware reproduction, or incident count.
|
| 1.4 Hidden fix | The race is explicit. The submission changelog
identifies it as a pre-existing issue found during Sashiko review. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk. `drivers/rtc/rtc-
pcf85063.c` gains one line and loses two in `pcf85063_rtc_handle_irq()`.
|
| 2.2 Before and after | On the normal AF-set path, the handler calls
`rtc_update_irq()` and then writes zero under a register mask. The old
mask covers `AIE \| AF`. The new mask covers only `AF`. The read-error
and AF-clear paths still return `IRQ_NONE`. [Local
handler](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:228) |
| 2.3 Mechanism | This is a lost enable. Regmap serializes each masked
update, but the handler can acquire the regmap lock **after** a
successful rearm. The old mask then explicitly clears AIE. NXP specifies
that AIE gates interrupt generation and that writing zero to AF
acknowledges the flag. [Regmap implementation](/home/sasha/linux-
cve/drivers/base/regmap/regmap.c:3252) · [NXP datasheet,
§7.2.2](https://www.nxp.com/docs/en/data-sheet/PCF85063A.pdf#page=11) |
| 2.4 Quality | The change removes one bit from the acknowledgement
mask. It preserves event reporting and adds no locking or I/O. One
qualification is that one-shot disable now depends on the core worker
reaching its empty-queue branch. The worker can return early on an RTC
read error. [RTC worker](/home/sasha/linux-
cve/drivers/rtc/interface.c:968) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `05cb3a56ee8c`, “rtc: pcf85063: add alarm support,”
introduced the combined clear in 2019. Ancestry checks place its first
mainline release at v5.2. It is an ancestor of this checkout. |
| 3.2 Fixes target | No `Fixes` tag to follow. Inspecting the blame-
identified commit independently confirmed that it added both the handler
and the process-context AIE writers. |
| 3.3 File history | Recent local changes include `a6ceee26fd5e` for
alarm readback and `7e815272c8d0` for IRQ trigger flags. The combined
clear survives both. The candidate was submitted as patch 2/4. |
| 3.4 Author | Alexander Sverdlin authored all four pcf85063 changes in
the series. The listed RTC maintainer is Alexandre Belloni, who signed
and committed the candidate. [RTC maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:22957) |
| 3.5 Prerequisites | The preceding series commit changes clock-provider
registration. Comparing the candidate’s parent with local `HEAD` showed
that their driver differences are confined to that clock code. The alarm
hunk applies independently. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v3 2/4**. The broader UIE proposal had v1 and v2 submissions. This
standalone race fix first appeared in v3, the latest revision found. The
automated reply on 2/4 raised a pre-existing SPI wake-IRQ teardown
concern. The retrieved thread contains no objection to the AF-only mask.
[Patch](https://patch.msgid.link/20260828164445.3907839-3-
alexander.sverdlin@siemens.com) · [Review
reply](https://lore.kernel.org/linux-
rtc/20260828170523.6FF0D1F000E9@smtp.kernel.org/) |
| 4.2 Recipients | `b4 dig -w` identified Sverdlin, Belloni, `linux-
rtc`, and `linux-kernel`. Belloni confirmed application to his
maintainer tree. [Maintainer reply](https://lore.kernel.org/linux-
rtc/179326945279.872181.7368976629277935202.b4-ty@b4/) |
| 4.3 Bug report | The linked submission credits review discovery. I
found no independent field report or hardware test of this race. Its
frequency and affected-user count are unverified. |
| 4.4 Series | Patch 1 addresses clock-provider lifetime, patch 3
addresses AF preservation during clock-output writes, and patch 4 adds 1
Hz update interrupts. Patch 2 fixes an alarm race already present
without those changes. [Series cover
letter](https://lore.kernel.org/linux-
rtc/20260828164445.3907839-1-alexander.sverdlin@siemens.com/) |
| 4.5 Stable discussion | No nomination or rejection appeared in the
retrieved review thread. The broader stable-list search returned other
pcf85063 alarm work. Exact-subject requests returned HTTP 404, so
archive-wide absence is unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Only `pcf85063_rtc_handle_irq()` changes. |
| 5.2 Callers | `pcf85063_probe()` registers it as the threaded handler
with `IRQF_ONESHOT` when the variant supports alarms and has a usable
IRQ. The I²C and SPI probes both reach this common registration. [IRQ
registration](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:596) |
| 5.3 Callees | The handler calls `regmap_read()`, `rtc_update_irq()`,
and `regmap_update_bits()`. Crucially, `rtc_update_irq()` **queues work
and returns**. The handler takes no `rtc->ops_lock` across notification
and acknowledgement. [RTC notification](/home/sasha/linux-
cve/drivers/rtc/interface.c:751) |
| 5.4 Reachability | `RTC_WKALM_SET` reaches `rtc_set_alarm()` and, for
a new earliest enabled timer, the driver’s `.set_alarm`. `RTC_AIE_ON`
reaches `.alarm_irq_enable`. The core worker also programs the next
queued alarm, or calls `.alarm_irq_enable(false)` when the queue is
empty. A worker can therefore finish rearming before the earlier IRQ
thread performs its final write. [RTC ioctls](/home/sasha/linux-
cve/drivers/rtc/dev.c:356) · [Timer enqueue](/home/sasha/linux-
cve/drivers/rtc/interface.c:870) · [Worker rearm and
disable](/home/sasha/linux-cve/drivers/rtc/interface.c:1010) |
| 5.5 Similar patterns | The sibling PCF8523 handler also clears AF
without explicitly disabling its alarm interrupt. In the target driver,
the combined clear at the **start of alarm programming** serves a
separate purpose and is outside the patch. [PCF8523
handler](/home/sasha/linux-cve/drivers/rtc/rtc-pcf8523.c:78) · [PCF85063
alarm programming](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:191)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. The combined clear is present at line 241. [Local
source](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:241) |
| 6.2 Backport difficulty | Clean application. `git apply --check
--index` passed with the exact upstream diff. A patched copy of the
local driver compiled to an x86-64 object against this checkout. |
| 6.3 Equivalent fixes | The local handler still clears AIE, and its
notification still queues asynchronous work. File history and the
current code show no equivalent fix for this ordering. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to hardware served by this
RTC driver. The affected function delivers hardware alarm interrupts and
can participate in system wakeup. |
| 7.2 Activity | The local `drivers/rtc/` history shows active
maintenance, including recent alarm-disable, wakeup, and IRQ-handling
fixes. Blame dates this particular handler behavior to the original
alarm support. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_RTC_DRV_PCF85063` with a
successfully registered alarm IRQ. Local alarm-capable configurations
include PCF85063A, PCA85073A, RV8263, and SPI RV8063. [I²C
configurations](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:648) ·
[SPI configuration](/home/sasha/linux-cve/drivers/rtc/rtc-
pcf85063.c:739) |
| 8.2 Trigger | An earlier IRQ is still being acknowledged when the next
alarm is enabled. The RTC ioctls involved have no capability check of
their own, so a process with access to the RTC device can reach the
path. Trigger frequency is unknown. [RTC permission
checks](/home/sasha/linux-cve/drivers/rtc/dev.c:227) |
| 8.3 Severity | **MEDIUM** overall. A programmed alarm can lose its
hardware interrupt. Where the platform uses that IRQ as its wake source,
a scheduled wake can be missed. The driver associates the IRQ with
device wakeup. This consequence follows from the code and chip
specification; I found no measured board failure. [Wake IRQ
setup](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:610) · [NXP
interrupt semantics](https://www.nxp.com/docs/en/data-
sheet/PCF85063A.pdf#page=12) |
| 8.4 Trade-off | Meaningful benefit for affected systems and low
regression risk. The fix preserves the core’s most recent enable
decision, acknowledges the pending flag, and requires no companion
change. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reachable ordering
in v7.3.6, the hardware meaning of AIE, the independent one-hunk fix,
and the successful build and register-model test. The limitations are
the absence of a target-board test or field incidence data, and the core
worker’s existing read-error exit.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** Verified the mask against
NXP’s register definition, compiled the patched driver, and exercised
the actual handler body with a mocked register. |
| Fixes a real user-affecting bug | **PASS.** The original handler
cleared AIE after an intervening enable in the test. The patched handler
preserved it. |
| Important issue | **PASS.** Loss of a programmed alarm interrupt can
defeat a scheduled wakeup. |
| Small and contained | **PASS.** One driver function, +1/−2 lines. |
| No new feature or API | **PASS.** Only the existing acknowledgement
mask changes. |
| Applies to this tree | **PASS.** Exact diff passed the index and
worktree applicability check. |

**9.3 Record:** No exception is needed. This is a driver correctness
fix.

**9.4 Record:** The loss of alarm delivery and the existing RTC core
rearm/disable logic justify taking this commit alone for v7.3.6.

### Verification

- **Phase 1.** Located the subject with a path-limited `git log`, then
  read the full commit and trailers with `git show`. The project-
  specific memory directory had no memory index to consult.
- **Phase 2.** Inspected `git show --numstat --patch`, the local
  handler, regmap’s locked masked-update implementation, and NXP’s
  Control_2 table. These establish the hunk count, write ordering, and
  bit meanings.
- **Phase 3.** Ran line-limited `git blame`, inspected `05cb3a56ee8c`,
  and checked ancestry against `HEAD`, v5.1, v5.2-rc1, and v5.2. Path-
  limited file, function-name, and author histories plus the parent-
  to-`HEAD` comparison established provenance and independence from the
  clock change.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the
  saved v3 thread, the v2 thread, and RTC-list revision search results.
  Direct web fetches failed and the HTML queries returned HTTP 403. The
  `b4` and `liblore` retrievals supplied the messages. Exact stable-list
  searches returned 404; the broader stable search succeeded.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  reads traced both bus probes, the threaded handler, alarm callbacks,
  RTC ioctls, `wakealarm`, work initialization, timer enqueue, expiry,
  rearm, and disable. Compared sibling PCF8523 and PCF8563 IRQ handlers.
- **Phase 6.** Verified the release using both `git describe HEAD` and
  the Makefile. Checked the local handler and recent driver history,
  dry-applied the exact patch, then compiled a patched copy in `/tmp`.
  `nm` confirmed the resulting object contains the handler and both
  alarm callbacks.
- **Phase 7.** Read the RTC entry in `MAINTAINERS`, the driver Kconfig
  and variant tables, and the latest 20 path-limited RTC subsystem
  commits.
- **Phase 8.** Ran the original and patched handler bodies through
  **1,536 register-model cases each**, covering every initial register
  byte, an intervening enable, disable, or no change, and read success
  or failure. In the rearm case, the original ended with `AF=0, AIE=0`;
  the patch ended with `AF=0, AIE=1`. The only exposed RTC was
  `rtc_cmos`, so physical interrupt delivery and suspend/resume remain
  unverified.
- **Phase 9.** Compared these results with the checkout’s stable rules.
  The verdict relies on the local code, documented hardware behavior,
  and functional test. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

**YES**

 drivers/rtc/rtc-pcf85063.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-pcf85063.c b/drivers/rtc/rtc-pcf85063.c
index ac9ab1c376c0b..af900fe8ae15e 100644
--- a/drivers/rtc/rtc-pcf85063.c
+++ b/drivers/rtc/rtc-pcf85063.c
@@ -238,8 +238,7 @@ static irqreturn_t pcf85063_rtc_handle_irq(int irq, void *dev_id)
 	if (val & PCF85063_CTRL2_AF) {
 		rtc_update_irq(pcf85063->rtc, 1, RTC_IRQF | RTC_AF);
 		regmap_update_bits(pcf85063->regmap, PCF85063_REG_CTRL2,
-				   PCF85063_CTRL2_AIE | PCF85063_CTRL2_AF,
-				   0);
+				   PCF85063_CTRL2_AF, 0);
 		return IRQ_HANDLED;
 	}
 
-- 
2.53.0

