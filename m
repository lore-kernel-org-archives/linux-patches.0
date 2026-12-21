Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874668;
	b=B9vtLo+HnNwQ9KIG2GnLqasVHLP5wn/aWlMXGx5Otf4383RDB1bA1uFFdMQk8miTq4v8
	 8PcqaESFAZXg2TH68OOHhO6jNSOEdcLsGAZ8lXKDlQobVwpuEi6z3D1nu4TDiZjKmH0IL
	 ktzstB7ib1LdhLYVGbQU9ByQTyjfO9Gs+XwneAZJlqA7Rtd5iEvWDu3fTLpzU1XnnNl/w
	 bg4AECva8kTbZC9hfQJhvhxKmMzdLZ3CJCgFHWl1S4+NnBoagh23pijZb0/96IRX7ZHmO
	 nmcBC5o29/XdouKKRgiUj1JIvAOHp+39iZjjZDEixoef7bdgyNhsygEf92bKCTpqo9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JHHBOUdL0nS/Y353I7LxpPo+QQPfgbDdu3OSOJXdo8g=;
	b=amhxVgGhvn0TqWBdmoIPZbRs9iB4SlyM4yGFlaeurYKG+r/hUz/GPDRHsBDNdLYGhKSl
	 vd2ZePa9QSOhQ5pZOkSB8wtILkyBbNODLRfm48NkzLVQ1xtujXNZ8MERx3uBNZdJF4skl
	 ZLBuDaqW1PAV4bB6gcBAeTezLOTA4pqcxTLk2cJCXY662/YBq5vO48v+m71FX1dXLDstZ
	 d4syKlT9peYTgbJqvUx6nNpW5Agr0oAyoUnz+x63d09+HQ+yB5P5pblkEelzIXay3+jwe
	 ao+6MhUrOBZ00K8GJ1hfuDgnaZPWA33vEJ9TvqRPcEQKIn/U7mP06oVgRtJYpaAYuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKpVhrzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BF26081470;
	Mon, 21 Dec 2026 17:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKpVhrzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195B51F000DB;
	Mon, 21 Dec 2026 17:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874668;
	bh=JHHBOUdL0nS/Y353I7LxpPo+QQPfgbDdu3OSOJXdo8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IKpVhrzojA6LjHGjC9anNSAo9IcMtTUvauOIBniIpk0EHFn3E8bnIvZyGJZRKdAfq
	 TpeWVQLrImYBBqAITcSCBepi1P1ICP+nXFpuKGEFBOTt4PTpxWVOKylr63WH9Ta9xO
	 jS40MiMKaku73CQqNSTAePkdActDc5tL+4A+gt4zyfbAhdsIqPibg5aEoLwQrNOAdR
	 jdNVAVJDsicF/El3C5L6OYKtr0bMu4ZuyITwoOMQX8loo1MFnMxLNqaqAgDDlk27N+
	 IpPd/Bq3cksp3jUJKldDZ/E4WPxg4kwzqrjP9aMNxzr7OVzOWgyyQY165dSXyNKsIl
	 0N13EncNwc3FA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	wens@csie.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] clk: sunxi-ng: ccu_common: Use readl_relaxed_poll_timeout_atomic for PLL lock
Date: Mon, 21 Dec 2026 12:01:51 -0500
Message-ID: <20261221171316.1184659-796-sashal@kernel.org>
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

From: Alastair D'Silva <alastair@d-silva.org>

[ Upstream commit 9ef62592b80c7ffb8cd987d889f659c1dc4f9f16 ]

The Allwinner sunxi-ng CCU driver currently uses
readl_relaxed_poll_timeout() in ccu_helper_wait_for_lock() to wait for
PLLs to lock.

This non-atomic poll macro relies on ktime_get() and the kernel
timekeeping infrastructure. During early boot or sensitive clock
transitions (such as CPUfreq DVFS scaling) where timer interrupts or
timekeeping may be suspended or unstable, ktime_get() fails to advance.
This turns the timeout calculation into an infinite busy-wait loop,
causing RCU stalls and system freezes if the PLL lock bit does not
assert immediately.

Switch to readl_relaxed_poll_timeout_atomic(). This atomic variant relies
on udelay() rather than timekeeping, making it safe to execute even when
timekeeping is suspended or uninitialized.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Link: https://patch.msgid.link/20260916042910.382744-1-alastair@d-silva.org
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9ef62592b80c7` to the checked-out v7.3.6 tree.** The local
driver still uses a sleepable, timekeeping-dependent timeout for PLL
lock. The author reports that the replacement resolved intermittent boot
freezes and CPU-frequency lockups on Allwinner H616 and H618 hardware.
The patch applies cleanly, and the local atomic polling implementation
has the required timeout semantics. [Hardware test
report](https://lkml.iu.edu/2609.2/00023.html) · [Local PLL
wait](/home/sasha/linux-cve/drivers/clk/sunxi-ng/ccu_common.c:25) ·
[Local atomic polling implementation](/home/sasha/linux-
cve/include/linux/iopoll.h:85)

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `clk: sunxi-ng: ccu_common`. Action verb
`Use`. The intent is to make the PLL lock wait expire even when kernel
timekeeping cannot provide a deadline. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Alastair D'Silva
<alastair@d-silva.org>` · `Link:
https://patch.msgid.link/20260916042910.382744-1-alastair@d-silva.org` ·
`Signed-off-by: Chen-Yu Tsai <wens@kernel.org>`. These are all four
trailers. Testing is documented in the submission notes. |
| 1.3 Body | The author describes RCU stalls and freezes during boot or
CPU-frequency changes. The proposed cause is a deadline based on
`ktime_get()` that cannot expire if observed time stops advancing. The
message gives no affected kernel version, stack trace, or reproducer. |
| 1.4 Hidden fix | The neutral subject describes a real hang fix. The
hardware observations appear below the `---` in the original submission,
which explains why they are absent from the Git commit body. [Original
v2 submission](https://lkml.iu.edu/2609.2/00023.html) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/clk/sunxi-ng/ccu_common.c`. One
insertion and one deletion in `ccu_helper_wait_for_lock()`. |
| 2.2 Hunk | Previously, the helper read the register immediately and
could sleep for 26–100 µs between unsuccessful reads, checking a
`ktime_get()` deadline. The replacement also reads immediately, then
uses `udelay(100)` and deducts each delay from a local budget. The
register choice, lock mask, 70,000 µs parameter, zero-mask early return,
and timeout warning are identical. [Polling macros](/home/sasha/linux-
cve/include/linux/iopoll.h:34) |
| 2.3 Mechanism | This is a timeout-progress bug. The old code can wait
indefinitely if the bit stays clear and the deadline or timer-backed
sleep cannot progress. The commit’s phrase “infinite busy-wait” is
imprecise because the old loop calls `usleep_range()`. A late lock bit
alone also does not establish a hang. [Sleep
implementation](/home/sasha/linux-cve/kernel/time/sleep_timeout.c:362) |
| 2.4 Quality and risk | The replacement directly removes both
dependencies. Its cost is CPU time during unsuccessful polling. In a
local test of the patched helper, an immediately locked PLL incurred
zero delays, and a permanently clear bit produced 700 delays before the
warning condition. The 70 ms is a nominal delay budget, not a measured
wall-clock bound. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame attributes today’s line to `3de64bf187ce8`, which
added a separate lock-status register. Its parent already used the
sleepable poll. `1d80c14248d60` introduced that choice, and
`156ad0d7eae48` corrected the lock-bit polarity. Both changes were
present in the first released v4.8 and are ancestors of local `HEAD`. |
| 3.2 Fixes tag | The candidate has no `Fixes:` trailer. The introducing
commit and polarity correction were verified directly from their diffs.
|
| 3.3 File history | The polarity correction, separate-register support,
and `02ae2bc6febd9` PLL notifier addition explain the present code.
Recent changes include probe-error cleanup and allocation updates. The
candidate changes none of those paths. |
| 3.4 Author | The path-limited author search through the upstream
release candidate returned this single sunxi-ng commit for Alastair
D’Silva. Chen-Yu Tsai, the committer and final signatory, is a listed
maintainer for `drivers/clk/sunxi-ng/`. [Local MAINTAINERS
entry](/home/sasha/linux-cve/MAINTAINERS:2517) |
| 3.5 Prerequisite | The important prerequisite is `7349a69cf3125`,
which removed timekeeping from `read_poll_timeout_atomic()`. It is an
ancestor of local `HEAD`, and the local header implements the countdown.
The driver change can be taken alone. |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v2 by patch ID. `-a`
found v1 and v2. V1 proposed a handwritten loop with a 100 ms limit.
Sashiko’s review suggested the existing atomic helper. V2 adopted it and
retained the driver’s 70 ms parameter. The retrieved thread contains no
outstanding objection or reviewer stable nomination. [V1 and review](htt
ps://patchwork.armbian.eu/project/patchwork/patch/20260916041104.239999-
1-alastair%40d-silva.org/) · [V2 thread](https://patch.msgid.link/202609
16042910.382744-1-alastair@d-silva.org) |
| 4.2 Recipients | `b4 dig -w` identified sunxi maintainers Chen-Yu
Tsai, Jernej Skrabec, and Samuel Holland, clock maintainers Stephen
Boyd, Brian Masney, and Jerome Brunet, and the clock, sunxi, ARM, and
kernel lists. Chen-Yu replied confirming upstream application. Recipient
status alone establishes no individual review. [V2 and maintainer reply]
(https://patchwork.armbian.eu/project/patchwork/patch/20260916042910.382
744-1-alastair%40d-silva.org/) |
| 4.3 Hardware report | The author reports testing on Armbian with an
H618 Mellow Fly-C5 and H616 boards. The reported outcomes were
resolution of intermittent boot freezes and DVFS lockups. The thread
gives no exact kernel build, occurrence rate, independent tester count,
or trace of the stopped time source. [Author’s test
notes](https://lkml.iu.edu/2609.2/00023.html) |
| 4.4 Series | A standalone patch with two revisions. The maintainer’s
reply identifies it as `[1/1]`. [Maintainer reply](https://patchwork.arm
bian.eu/project/patchwork/patch/20260916042910.382744-1-alastair%40d-
silva.org/) |
| 4.5 Stable discussion | The retrieved thread and stable-specific
searches yielded no separate nomination, objection, or reason to
withhold it. Direct Lore web access was unavailable, so this is limited
to the retrieved messages and indexed searches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `ccu_helper_wait_for_lock()` is the sole modified
function. |
| 5.2 Callers | Seven direct callers in the local source:
`ccu_mult_set_rate`, `ccu_nk_set_rate`, `ccu_nkm_set_rate`,
`ccu_nkmp_set_rate`, `ccu_nm_set_rate`, `ccu_frac_helper_set_rate`, and
`ccu_pll_notifier_cb`. The rate setters release their local register
spinlock before polling. The notifier waits after re-enabling the PLL on
`POST_RATE_CHANGE`. [Multiplier rate setter](/home/sasha/linux-
cve/drivers/clk/sunxi-ng/ccu_mult.c:140) · [PLL
notifier](/home/sasha/linux-cve/drivers/clk/sunxi-ng/ccu_common.c:82) |
| 5.3 Callees | Both versions perform `readl_relaxed()` and feed the
timeout result to `WARN_ON()`. The old path uses `ktime_get()` and
`usleep_range()`. The new path uses `udelay()` and local accounting. On
arm64, `udelay()` itself uses the architectural counter, so the fix
still requires that counter to run. [I/O polling](/home/sasha/linux-
cve/include/linux/iopoll.h:85) · [arm64 delay
implementation](/home/sasha/linux-cve/arch/arm64/lib/delay.c:35) |
| 5.4 Reachability | The local CPUFreq DT target calls
`dev_pm_opp_set_rate()`. The OPP clock setter reaches `clk_set_rate()`,
and the clock core invokes the PLL rate operation. On H616, `CLK_CPUX`
propagates rate changes to its parent, `pll-cpux` uses `ccu_mult_ops`
with lock bit 28, and probe registers a post-change PLL notifier. H618
board DTs use the H616 clock and OPP definitions. This establishes a
concrete DVFS path. [CPUFreq target](/home/sasha/linux-
cve/drivers/cpufreq/cpufreq-dt.c:51) · [H616 CPU PLL](/home/sasha/linux-
cve/drivers/clk/sunxi-ng/ccu-sun50i-h616.c:38) · [H616 notifier
registration](/home/sasha/linux-cve/drivers/clk/sunxi-ng/ccu-
sun50i-h616.c:1239) |
| 5.5 Similar code | The sunxi-ng rate setters converge on this helper.
Samsung’s PLL driver also uses `readl_relaxed_poll_timeout_atomic()` and
documents why its own hardware requires a zero-delay variant. [Samsung
PLL wait](/home/sasha/linux-cve/drivers/clk/samsung/clk-pll.c:79) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. The sleepable poll is present at
line 38. [Local source](/home/sasha/linux-cve/drivers/clk/sunxi-
ng/ccu_common.c:38) |
| 6.2 Application | The local file’s Git blob, `43d8eca6abeed`, exactly
matches the patch preimage. `git apply --check --index` succeeded. No
adaptation is needed. |
| 6.3 Equivalent fixes | The local file history and current source show
the lock-polarity and register-selection fixes. The sleepable wait
remains, so neither addresses this timeout failure. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, platform-specific.** This helper serves
multiple Allwinner PLL types, including the CPU PLL on the tested SoC
family. [sunxi-ng configuration](/home/sasha/linux-
cve/drivers/clk/sunxi-ng/Kconfig:2) |
| 7.2 Activity | The latest 20 local sunxi-ng commits include timer-
clock fixes, mux rate propagation, RTC work, and probe cleanup. The
polling choice itself dates to the original CCU infrastructure. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of Allwinner platforms whose configured CCU
polls a nonzero PLL lock mask. The hardware evidence specifically covers
H616 and H618. |
| 8.2 Trigger | A PLL rate transition reaches the wait while the lock
bit is clear and timekeeping or timer-backed wakeups cannot make
progress. The author calls the freezes intermittent. A CPUFreq policy
write can request a transition with the userspace governor. The relevant
sysfs attribute is mode `0644`; a direct unprivileged trigger was not
established. [CPUFreq attribute permissions](/home/sasha/linux-
cve/include/linux/cpufreq.h:335) |
| 8.3 Severity | **CRITICAL when triggered.** The reported user-visible
failure is a frozen system during boot or frequency scaling. The exact
interrupt state and RCU sequence on the boards remain unverified.
[Hardware report](https://lkml.iu.edu/2609.2/00023.html) |
| 8.4 Trade-off | **High benefit, low regression risk.** A tested one-
line change addresses system freezes. A slow or failed PLL now consumes
CPU in 100 µs delay intervals, and actual elapsed time can exceed the
nominal budget. A PLL already indicating lock returns on the first read.
|

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The strongest evidence for backporting is the reported
hardware result, the verified local DVFS path, and the exact match
between the local file and the patch preimage. The evidence against is
the CPU cost while waiting for slow hardware. Open questions are the
exact time-source failure on the tested systems and worst-case wall-
clock latency. Neither is needed to establish the reported fix or its
applicability.

**9.2 Record:** The six requested criteria pass. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local macro implements the
required countdown. Author reports H616/H618 tests. Five local mocked
cases passed. |
| Real user-affecting bug | PASS | Intermittent boot freezes and DVFS
lockups reported on hardware. |
| Important issue | PASS | System hang. |
| Small and contained | PASS | One replaced line in one driver helper. |
| No new feature or API | PASS | Uses an existing polling macro. |
| Applies to this tree | PASS | Exact preimage, clean indexed
applicability check, prerequisite present. |

**9.3 Record:** Ordinary runtime hang fix. No exception category is
needed.

**9.4 Record:** The hardware evidence and clean local applicability
outweigh the bounded busy-wait cost on a slow PLL.

### Verification

- **Phase 1.** Located the upstream commit by a path-limited subject
  search. Read the full Git message, all trailers, and the original v2
  submission.
- **Phase 2.** Checked `git show --numstat`, the complete hunk, both
  macro expansions, `ktime_get()`, and `usleep_range_state()`. Compiled
  the patched driver object with the checkout’s configured x86-64
  headers. Exercised the patched helper and local `iopoll.h` with mocked
  MMIO and delay calls. Zero mask, immediate lock, delayed lock, final-
  read success, and permanent unlock all passed. The last case returned
  `-ETIMEDOUT` after 701 reads and 700 delays.
- **Phase 3.** Ran line-scoped blame, inspected the introducing and
  intermediate diffs, checked release and `HEAD` ancestry with `git
  merge-base --is-ancestor`, and searched path-limited file, author, and
  polling-header history. Confirmed the timekeeping-independent atomic
  implementation is present.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four
  retrieved messages and cross-checked the original submission in the
  LKML mirror. Direct Lore web fetches failed, and stable-filtered
  archive searches returned no matches. [V2 archive
  copy](https://lkml.iu.edu/2609.2/00023.html)
- **Phase 5.** Used Git grep and source inspection to enumerate the
  seven callers, follow the CPUFreq/OPP/clock path, check H616 PLL and
  notifier definitions, and compare Samsung polling and arm64 delay
  behavior.
- **Phase 6.** Checked `git describe HEAD`, the Makefile, local blob ID,
  file history, and indexed patch applicability. The driver and polling
  header have no local changes.
- **Phase 7.** Read the sunxi and clock framework `MAINTAINERS` entries,
  CCU Kconfig and Makefile, and 20 path-limited subsystem commits.
- **Phase 8.** Checked the CPUFreq attribute mode, userspace governor,
  board DT and OPP wiring, polling bounds, and author’s hardware
  observations. Exact freeze timing, incidence, and any independent
  board reproduction remain **unverified**.
- **Phase 9.** Compared those results with the checked-out stable rules.
  Local testing covered compilation and polling logic. The board-level
  result comes from the author’s report.

**YES**

 drivers/clk/sunxi-ng/ccu_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu_common.c b/drivers/clk/sunxi-ng/ccu_common.c
index 43d8eca6abeed..248e58c9562d8 100644
--- a/drivers/clk/sunxi-ng/ccu_common.c
+++ b/drivers/clk/sunxi-ng/ccu_common.c
@@ -35,7 +35,7 @@ void ccu_helper_wait_for_lock(struct ccu_common *common, u32 lock)
 	else
 		addr = common->base + common->reg;
 
-	WARN_ON(readl_relaxed_poll_timeout(addr, reg, reg & lock, 100, 70000));
+	WARN_ON(readl_relaxed_poll_timeout_atomic(addr, reg, reg & lock, 100, 70000));
 }
 EXPORT_SYMBOL_NS_GPL(ccu_helper_wait_for_lock, "SUNXI_CCU");
 
-- 
2.53.0

