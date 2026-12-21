Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874896;
	b=IcP6WNKd3kh2Il2Jv4lHVD9+52s69RRk8lcFjf26mxhrM5lnGh9UdMkpKL7b4+g2S3Ch
	 RI0/GKeNZ7AVNC5u8w7SekrzkyTXE6copiTvfWGUrx6FMvOsoXCoUVFZvtFL+ylrShYsk
	 cpe0EMXH5JKX50c1PQBkNfKibtwb4pOfOzYgK98EC5QzhpS/nhAlg077dc7uqJXaamuyE
	 Lrn78aBNJMY48ggOIa0924PZSBrvIOuufN4MRg42aZFKSTJDPBtA3WZFyUo+pYdPoKWZn
	 rgrKl33eZjvyEaWps+QAkpuaOqPAzzXmDWKEBchDYQM3kSgtbf6Rji56cNx/AiraAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6C4RXpHGbjlAt23r4NrI/Q37qBXKkrjg0f43sc/Amag=;
	b=Ip2RQ925tjOscbLAjJe8cpwQ4HiL1TxatIdLK4SKtA9tuhF0PatzHu67OW088szFxbCX
	 rnwuqHRF582DijHKx0jHZFWZVED7Ksv42feRDusN9lTsjRl71mspPHicERfbXqq1Wyz7T
	 hs6t3ubKQe/z3VQ99S25heaDM6/JJewA5tD3HMm17tIgqUjAXi25pmEFGEOL5Cr4NDkLd
	 u+5jRE1n9O3DXXBLWq5G/L26hu+h13GBXIEGhs22NyEWDCd4fIWDvpJQVAqgZqSeR4kaA
	 tWHFlwJW8N92hsiCSa0lKi777iUPpVuVewWekHfLvfmnluxBlJJYHKYJV+5lRVcL8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZwzG4zL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611C8615D01D;
	Mon, 21 Dec 2026 17:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwzG4zL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7381F000DD;
	Mon, 21 Dec 2026 17:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874896;
	bh=6C4RXpHGbjlAt23r4NrI/Q37qBXKkrjg0f43sc/Amag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwzG4zL/AdFr1oAQz+4y1KnSt/Lrh7d7BbjIz+4qQ9T75Y4hDTS89yaUBgmVTJR9M
	 EI5xgYRwmvgSUBwZUpAdCxK2pJnfapKfyFrs4Z+ElsyMLJWJTniy4N0RPyMaoL4wWx
	 HB00nRKUWZMbuN3Zy71OPdWaSp394UshaeuTXdYNNVijfveFwd115eCLBidMpdLF2A
	 Tt7VD+LAK7AtRHbN9bwBH+5xj/xYL+6I6F1fcN51+VgikjXhCuoBm/6o+xDZ5MJLVp
	 A77ks767HxncPMJyKwZmqI8ay0cRTIq1zdfF7XrYGf13DVY7rVZkBOxPN4MoV9akO7
	 BIM/bjRBjghew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Imre Kaloz <kaloz@kernel.org>,
	Joshua Kinard <linux@kumba.dev>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	kumba@gentoo.org,
	a.zummo@towertech.it,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] rtc: ds1685: keep setting PAB until power is removed
Date: Mon, 21 Dec 2026 12:03:59 -0500
Message-ID: <20261221171316.1184659-924-sashal@kernel.org>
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

From: Imre Kaloz <kaloz@kernel.org>

[ Upstream commit 3b6cdc36553b1fe627f782a7f5efe5ffc806faa1 ]

A kickstart or wake-up flag set while its interrupt is enabled (KF with
KSE, WF with WIE) clears PAB, and the system stays powered. Clear the
event flags together with setting PAB, and repeat the write until power
is gone.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Acked-by: Joshua Kinard <linux@kumba.dev>
Link: https://patch.msgid.link/20261013120208.11268-4-kaloz@kernel.org
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3b6cdc36553b1` to the checked-out Linux v7.3.6 tree
(`1a0388846138e`).** Its DS1685 driver makes one power-off request and
then spins forever. The RTC can cancel that request if an enabled
kickstart or wake-up event arrives while power is still present. The
patch gives the driver a way to recover. It applies cleanly, and the
author reported testing the full series on an SGI Octane. [Local power-
off handler](/home/sasha/linux-cve/drivers/rtc/rtc-ds1685.c:1427) ·
[Chip data sheet, pp. 20–22](https://www.analog.com/media/en/technical-
documentation/data-sheets/ds1685-ds1687.pdf#page=20) · [Hardware test re
port](https://lore.kernel.org/all/20261013120208.11268-1-
kaloz@kernel.org/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `rtc: ds1685`. The action is “keep setting
PAB.” The intent is to sustain the RTC’s power-off request until the
supply shuts down. |
| 1.2 Tags | `Signed-off-by: Imre Kaloz <kaloz@kernel.org>`; `Acked-by:
Joshua Kinard <linux@kumba.dev>`; `Link:
https://patch.msgid.link/20261013120208.11268-4-kaloz@kernel.org`;
`Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>`.
These are the complete trailers. Hardware testing is documented in the
cover letter. |
| 1.3 Body | The author identifies two conditions that clear the Power-
Active Bar bit, PAB: kickstart flag KF with enable KSE, or wake-up flag
WF with enable WIE. The visible symptom is a machine that stays powered
after shutdown. The message gives no affected release, crash trace, or
failure rate. |
| 1.4 Hidden fix | This is an explicit hardware correctness fix. The
subject describes the retry, and the body identifies the failed
operation it repairs. [Original submission](https://lore.kernel.org/all/
20261013120208.11268-4-kaloz@kernel.org/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/rtc/rtc-ds1685.c`, **13 insertions
and 7 deletions**. The single hunk changes `ds1685_rtc_poweroff()`. |
| 2.2 Before and after | After the existing 20 ms delay, v7.3.6 writes
PAB from a cached Control 4A value and enters an empty loop. The patch
reads Control 4A afresh, clears RF/WF/KF and sets PAB in one write, then
busy-waits 100 ms before retrying. The first attempt still occurs
immediately after the original 20 ms delay. |
| 2.3 Mechanism | This is a timing-dependent interaction with the RTC.
PAB set releases the power-control output. An enabled kickstart or wake-
up event can clear PAB and assert that output again. If that happens
before power disappears, the old loop makes no further attempt. The new
loop clears the pending flags and reissues the request. [Register
definitions](/home/sasha/linux-cve/include/linux/rtc/ds1685.h:203) ·
[Manufacturer’s register
description](https://www.analog.com/media/en/technical-
documentation/data-sheets/ds1685-ds1687.pdf#page=21) |
| 2.4 Quality | The write preserves the other Control 4A bits as read.
It leaves the wake-enable policy in Control 4B intact. The added busy-
wait is valid in the atomic power-off path. The extra register traffic
occurs only while a machine in its terminal shutdown handler still has
power. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `aaaf5fbf56f16` introduced the single PAB write with the
driver. It first appeared in the v4.0 release cycle. `19105f424b803`
later made the intended terminal spin explicit. Both the write and the
spin are visible at local HEAD. |
| 3.2 Fixes tag | The candidate has no `Fixes:` trailer. Blame, the
original driver source, and release ancestry independently establish the
origin of the single-write behavior. |
| 3.3 File history | The two most recent local driver changes are
`214cd9aea4b00`, which gates wake-up on an armed alarm, and
`df6ddad435d71`, which replaces the initial sleep with `mdelay(20)`.
Neither retries PAB. |
| 3.4 Author | Imre Kaloz authored those two related changes and this
candidate. `MAINTAINERS` lists Joshua Kinard for the DS1685 family and
Alexandre Belloni for RTC. The former acknowledged the series and the
latter signed the commit. [Driver maintainership](/home/sasha/linux-
cve/MAINTAINERS:7174) · [RTC maintainership](/home/sasha/linux-
cve/MAINTAINERS:22957) |
| 3.5 Prerequisites | The candidate was submitted as v2 patch 3/3. The
first two changes are present in this checkout. All register
definitions, accessors and delay primitives used by patch 3 exist here.
It can be taken on its own against this HEAD. |

### Phase 4 — Mailing-list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the commit by patch ID
to v2 3/3. It found v1 and v2. In v1, an automated reviewer flagged the
sleeping retry in atomic context. V2 uses `mdelay(100)` and fixes the
pre-existing 20 ms sleep in a separate patch. I found no objection to
the revised retry. [V1 review](https://lore.kernel.org/all/sashiko-
outbox-169477@kernel.org/) · [V2 changes](https://lore.kernel.org/all/20
261013120208.11268-1-kaloz@kernel.org/) |
| 4.2 Recipients and review | `b4 dig -w` identified Kaloz, Kinard,
Belloni, `linux-rtc`, and `linux-kernel`. Kinard explicitly acknowledged
v2. Belloni confirmed application to his maintainer tree. [Kinard’s ackn
owledgment](https://lore.kernel.org/all/c5319ccd-162a-4fe5-ad9f-
046f6aad0c1f@kumba.dev/) · [Belloni’s reply](https://lore.kernel.org/all
/179328288495.935369.10348342357277030630.b4-ty@b4/) |
| 4.3 Bug and testing | Kinard described an existing sporadic Octane
power-off failure and said he could not test the patch himself. Kaloz
reported testing the PAB fix on Octane in v1 and the entire series on
Octane in v2. The O2 test covered patch 1 only. The thread gives no
affected-user count. [Kinard’s observation](https://lore.kernel.org/all/
35a6296a-332a-4e7e-a199-26b99602caed@kumba.dev/) · [V1 test scope](https
://lore.kernel.org/all/20261013094930.574-1-kaloz@kernel.org/) · [V2
test scope](https://lore.kernel.org/all/20261013120208.11268-1-
kaloz@kernel.org/) |
| 4.4 Series context | The three patches address distinct failures:
stale alarms powering a machine back on, sleeping during terminal
shutdown, and loss of the final PAB request. The last failure can still
occur with both earlier fixes present. |
| 4.5 Stable discussion | The stable archive returned the two companion
patches. I found no separate stable nomination, rejection, or technical
objection specific to the PAB retry in the results examined. [Alarm disc
ussion](https://lore.kernel.org/stable/20261118150419.098377580@linuxfou
ndation.org/) · [Delay discussion](https://lore.kernel.org/stable/202611
18150419.127434224@linuxfoundation.org/) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `ds1685_rtc_poweroff()` is the only changed
function. It is exported and declared `__noreturn`. |
| 5.2 Callers | The SGI IP32/O2 `ip32_poweroff()` wrapper resolves and
calls it. The wrapper serves machine halt/power-off, the power-button
shutdown timeout, and the immediate button-shutdown path. The driver
also calls it directly from `ds1685_rtc_extended_irq()` on kickstart
when no platform preparation callback is installed. [IP32
callers](/home/sasha/linux-cve/arch/mips/sgi-ip32/ip32-reset.c:47) ·
[RTC interrupt path](/home/sasha/linux-cve/drivers/rtc/rtc-ds1685.c:580)
|
| 5.3 Callees | The handler obtains driver data, disables the RTC IRQ if
configured, selects bank 1, and uses the existing RTC read/write
callbacks. Those callbacks use byte MMIO, directly or via address/data
registers. The retry adds a register read, a masked write and a busy
delay. [Accessors](/home/sasha/linux-cve/drivers/rtc/rtc-ds1685.c:45) ·
[Handler setup](/home/sasha/linux-cve/drivers/rtc/rtc-ds1685.c:1379) |
| 5.4 Userspace reachability | On IP32, host `reboot(POWER_OFF)` reaches
`kernel_power_off()`, MIPS `machine_power_off()`, the atomic power-off
notifier, the legacy `pm_power_off` callback, `ip32_machine_halt()`, and
finally the RTC handler. The syscall checks `CAP_SYS_BOOT`; child PID
namespaces handle the command separately. [Reboot
syscall](/home/sasha/linux-cve/kernel/reboot.c:740) · [MIPS power-
off](/home/sasha/linux-cve/arch/mips/kernel/reset.c:115) · [IP32
callback registration](/home/sasha/linux-cve/arch/mips/sgi-
ip32/ip32-reset.c:145) |
| 5.5 Similar patterns | The driver already clears these Control 4A
flags in probe, remove, and interrupt handling. A source search found
only one driver write setting PAB: the final write under review.
[Existing flag clearing](/home/sasha/linux-cve/drivers/rtc/rtc-
ds1685.c:1340) |

### Phase 6 — Applicability to the local tree

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, and the
Makefile independently reports `7.3.6`. Lines 1429–1435 contain the
delay, single write and permanent spin. [Local
source](/home/sasha/linux-cve/drivers/rtc/rtc-ds1685.c:1429) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted the supplied-context hunk with a one-line offset and
no edits. I applied it to a temporary copy of the HEAD source and
compiled the patched driver object with the DS1685 subtype using the
checkout’s x86-64 build configuration. |
| 6.3 Equivalent fixes | The local alarm and delay fixes affect the code
leading up to PAB. Source inspection and the file-history search confirm
that neither reasserts PAB once hardware has cleared it. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in reach: a specific RTC family
acting as a platform power controller. On an affected system it controls
whether shutdown physically completes. The IP32 defconfig enables this
driver. [IP32 configuration](/home/sasha/linux-
cve/arch/mips/configs/ip32_defconfig:86) |
| 7.2 Activity | The latest 20 local `drivers/rtc` changes include
alarm, IRQ and register-access fixes across several drivers, plus both
DS1685 companions. Blame dates this particular single-write behavior to
the driver’s introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using the DS1685-family driver for power
control. The O2 platform wiring is directly traceable in this checkout.
The Octane hardware test is documented by the author. [O2 RTC
device](/home/sasha/linux-cve/arch/mips/sgi-ip32/ip32-platform.c:111) ·
[Octane test](https://lore.kernel.org/all/20261013120208.11268-1-
kaloz@kernel.org/) |
| 8.2 Trigger | An enabled kickstart or wake-up event asserts while
shutdown is attempting to remove power. The timing is hardware-
dependent. The maintainer called the symptom sporadic. The verified
software route to host power-off requires `CAP_SYS_BOOT`; the physical
power-button path is separate. |
| 8.3 Severity | **HIGH for affected systems.** Shutdown reaches its
final handler, the machine remains powered, and the kernel spins
indefinitely. The failure established here is loss of power-off
functionality. |
| 8.4 Benefit versus risk | **High benefit on affected machines, low
regression risk.** The retry can recover from a canceled request. Its
cost is another register transaction every 100 ms while power persists
at the end of shutdown. Ordinary timekeeping and alarm programming are
outside the hunk. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the documented chip
behavior, the exact single-write failure in v7.3.6, the maintainer’s
report of a matching symptom, the author’s Octane tests, and the clean
application. The limitations are narrow hardware scope, an unquantified
failure rate, and no reported O2 test of patch 3 itself.

**9.2 Record:** Assessment against the requested criteria and the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The register operation
matches the data sheet. The author tested the revised series on Octane.
|
| Fixes a real user-visible bug | **PASS** | A canceled PAB request
leaves the machine powered, with no recovery in the existing handler. |
| Important issue | **PASS** | The machine can hang at final power-off.
|
| Small and contained | **PASS** | One hunk, one function, 13 lines
added and 7 removed. |
| No new feature or API | **PASS** | The change retries an existing
operation through existing interfaces. |
| Applies to this tree | **PASS** | Clean application to v7.3.6 and
successful driver-object compilation. |

**9.3 Record:** This qualifies as a hardware-specific power-control fix.
The documented shutdown failure also satisfies the ordinary stable bug-
fix rule.

**9.4 Record:** Take the commit unchanged for this checkout. It repairs
a terminal shutdown failure, and the local tree contains its required
context.

### Verification

- **Phase 1:** Located the exact subject in path-limited upstream
  history. `git show -s` confirmed the full commit ID, author, body and
  four trailers.
- **Phase 2:** `git show --numstat` and the parent diff confirmed the
  file, line counts and single hunk. Read both handler versions, the
  mask definitions, and the manufacturer’s Control 4A/4B descriptions.
- **Phase 3:** Ran line-limited `git blame`, inspected `aaaf5fbf56f16`
  and `19105f424b803`, and checked release ancestry. The introduction is
  absent from v3.19 and present in v4.0-rc1. File-, function- and
  author-scoped logs identified the companion commits. Both are
  ancestors of local HEAD.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w` and `-m`, retrieved the v1
  thread, and read both revisions’ cover letters, review feedback and
  maintainer replies. Direct web access to lore failed; `b4` and its
  archive client retrieved the messages and stable-list results. The
  exact-subject stable search returned no match.
- **Phase 5:** Semcode was unavailable. `git grep`, `rg` and direct
  source reads verified both caller paths, IRQ registration, platform
  callbacks, MMIO accessors, capability checking, namespace handling and
  the existing flag-clearing patterns.
- **Phase 6:** Checked the HEAD tag, SHA and Makefile; compared the
  local driver with the candidate parent; ran clean-apply checks; and
  compiled a patched temporary copy. `nm` confirmed the object contains
  `ds1685_rtc_poweroff`. The checked-out driver still matches HEAD.
- **Phase 7:** Read the relevant `MAINTAINERS`, Kconfig, IP32 defconfig
  and platform entries, and inspected the last 20 local RTC commits.
- **Phase 8:** Cross-checked the trigger against the chip data sheet,
  the severity against the terminal loop and maintainer observation, and
  the added work against the patch itself.
- **Phase 9:** Read the checkout’s stable rules and verified that the
  exact candidate is in upstream history. **Unverified:** failure
  frequency, affected-user count, and runtime behavior of this exact
  v7.3.6 build on physical hardware. The local build was an x86-64
  compile check; the runtime evidence comes from the published Octane
  tests.

**YES**

 drivers/rtc/rtc-ds1685.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
index 123ab9fc9c8d4..421936e3bd746 100644
--- a/drivers/rtc/rtc-ds1685.c
+++ b/drivers/rtc/rtc-ds1685.c
@@ -1424,15 +1424,21 @@ ds1685_rtc_poweroff(struct platform_device *pdev)
 			rtc->write(rtc, RTC_EXT_CTRL_4B, ctrl4b);
 		}
 
-		/* Set PAB to 1 in Control 4A to power the system down. */
+		/*
+		 * Set PAB to 1 in Control 4A to power the system down.  PAB
+		 * is cleared again while KF and KSE, or WF and WIE, are set,
+		 * so keep clearing the flags and setting PAB until power is
+		 * gone.  We do not switch back to bank0.
+		 */
 		dev_warn(&pdev->dev, "Powerdown.\n");
 		mdelay(20);
-		rtc->write(rtc, RTC_EXT_CTRL_4A,
-			   (ctrl4a | RTC_CTRL_4A_PAB));
-
-		/* Spin ... we do not switch back to bank0. */
-		while(1);
-		unreachable();
+		while (1) {
+			ctrl4a = rtc->read(rtc, RTC_EXT_CTRL_4A);
+			rtc->write(rtc, RTC_EXT_CTRL_4A,
+				   (ctrl4a & ~RTC_CTRL_4A_RWK_MASK) |
+				   RTC_CTRL_4A_PAB);
+			mdelay(100);
+		}
 	}
 }
 EXPORT_SYMBOL_GPL(ds1685_rtc_poweroff);
-- 
2.53.0

