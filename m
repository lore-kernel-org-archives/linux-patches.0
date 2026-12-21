Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874555;
	b=T3SaWbv0KzN9yGj+8LI1u42tvGnenyWBC2FtGGDmwwRuutWdF9ca96CW23cujZ5Z8CjU
	 56AzA1sUeIGmDuPUuoBQ2WwxsYUQU97sivNOtluDWP/7/jWioQbRmnexLP3502sCgrKYa
	 CayNHLPVhestApNEoRhozsCUd1kNRbjPhwmp/kwLe5tOAVQjUup+8F+9mJ0ORombw0scM
	 AktIs03UV1woRJY+EYG0mjB3JQ3hnbUS4hXMUu08ShyzXyf6e4wmjJCaLDWfurlvkNQbW
	 fLQsDt5UIiSxpBjEq8Y+n8U2cO3tCx38S9H5teuvPcw66DcbxZZRTbuH8ij/AMI/bfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=koHGyOL5U//wG7HFg+73pfjDhyqwoBUw5Vn0dlDTCZQ=;
	b=RPTLnJfRsqKwMh9oGfiKAjcjhrki10h4jHbkBcx/3nC1xEdbgNdRsOS4TFdBxW2V1CkQ
	 9G0iQT+2Bsb69Svz/GZngONtgTuew6vsXsvyYOq7niShLFhkwqLFImQF6wV9DYa+YXjWD
	 f/e1L0JKByKm+issbyolke4KI06wgZOxqlDeE9JgcAKZunDCFZxguIQKrZH35UL31Qb2C
	 s3ZiorB4r7gGieZFQcWshbssvlWVxVgJYSzQzROvt+pLlKxUjjyAH/6e+moVTbAPalmlu
	 z46dTkOx5TvokNpgLPAmOLBoLkG5ynaNQiqyN2pJqzfKLmR1Oxp2MqXooNbQpJCdWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsczy6FQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90486606A624;
	Mon, 21 Dec 2026 17:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsczy6FQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439201F000D9;
	Mon, 21 Dec 2026 17:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874555;
	bh=koHGyOL5U//wG7HFg+73pfjDhyqwoBUw5Vn0dlDTCZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gsczy6FQPf2SVpCJZaGQAqYl8mYlxWP/L2iTcIYZ81zRZkDQdl/kQHgjVjj6vYUlj
	 XeqZqwKLBd7+NbHGGFXxPY1ac7dy+Xloaq6mAawzm8X90X5ERx9YZXP1NwcmegBqCR
	 pcP5wBfchv5ZtOoQuBlLJ3eIh4dYH1A9t3/g38yLNOBjO8JDJ8OfwgJPV/BohkmEP+
	 NkRdcIil9G6Q75mpGcf0OJqy0aJYkEQYKhGLYYVruIMfTkmm7MkyHTnKvLpy06kKfR
	 /+g9bIbKzloIMfs71aimLONeRi6gp6oCiC4SAahqxTLZs51pMZ5TkCP30cDEsq1fHZ
	 4xlZywPfihkVw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yicong Yang <yang.yicong@picoheart.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	ilpo.jarvinen@linux.intel.com,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] serial: 8250_dw: Prefer SRBR in bogus RX timeout workaround if available
Date: Mon, 21 Dec 2026 12:00:48 -0500
Message-ID: <20261221171316.1184659-733-sashal@kernel.org>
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

From: Yicong Yang <yang.yicong@picoheart.com>

[ Upstream commit 7c08f3c4da9205fc64a9c99180f9cffc3e435f7f ]

The DW uart could get into the cases where a bogus RX timeout
interrupt is asserted but no available data. This could be
workaround by doing a bogus read.

Currently the driver's using the standard RBR (receive buffer
register) for this bogus read. However the reading of RBR
in this case is allowed to raise a hardware error if vendor
choose to implement in this way (our platform). It's also
allowed to do the bogus read using SRBR (shadow RBR) for
workaround which won't raise the hardware error. So change
to use the SRBR to workaround the issue if it's available.

Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
Link: https://lore.kernel.org/linux-serial/20260907074035.77796-1-yang.yicong@picoheart.com/
Link: https://lore.kernel.org/linux-serial/20260629075510.32854-1-yang.yicong@picoheart.com/
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20260908141524.20302-1-yang.yicong@picoheart.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7c08f3c4da92` to the checked-out v7.3.6 tree.** Its
DesignWare UART driver still reads the ordinary Receive Buffer Register
(RBR) to clear a timeout when the receive FIFO is empty. The author
traced a boot-time system error to that read. The patch preserves the
interrupt-clearing read and selects the hardware-documented shadow
register when available. It applies cleanly, both modified C files
compile against v7.3.6, and the author reported about 48,000 patched
reboots without recurrence. [Hardware
report](https://lore.kernel.org/linux-
serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/) · [Test
results](https://lore.kernel.org/linux-
serial/20260908141524.20302-1-yang.yicong@picoheart.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `serial: 8250_dw`, verb `Prefer`. Use the
  Shadow Receive Buffer Register (SRBR) for the bogus RX timeout
  workaround when the UART implements it.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Yicong Yang <yang.yicong@picoheart.com>`, `Link:` to v2, `Link:` to
  v1, `Reviewed-by: Andy Shevchenko
  <andriy.shevchenko@linux.intel.com>`, `Link:` to v3, and `Signed-off-
  by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>`. There is no
  `Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or stable `Cc:`
  trailer. The author supplied the report and testing in the discussion.
  [v2](https://lore.kernel.org/linux-
  serial/20260907074035.77796-1-yang.yicong@picoheart.com/) ·
  [v1](https://lore.kernel.org/linux-
  serial/20260629075510.32854-1-yang.yicong@picoheart.com/) · [v3](https
  ://patch.msgid.link/20260908141524.20302-1-yang.yicong@picoheart.com)
- **1.3 Record:** The message describes a UART asserting RX timeout with
  no data available. The existing workaround acknowledges it with a
  dummy read. On the author’s platform an empty RBR read can raise a
  hardware error. The body gives no kernel version, stack trace, or
  reproduction instructions. [Commit](https://git.kernel.org/linus/7c08f
  3c4da9205fc64a9c99180f9cffc3e435f7f)
- **1.4 Record:** Despite the verb *prefer*, this is a hardware
  correctness fix. The two register choices have different error
  behavior under a condition the driver deliberately enters. [Author’s
  explanation and vendor guidance](https://lore.kernel.org/linux-
  serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/)

### Phase 2 — Diff

| Step | Record |
|---|---|
| **2.1 Record:** | `8250_dw.c` +8/−1 in `dw8250_handle_irq()`;
`8250_dwlib.c` +5/−0 in `dw8250_setup_port()`; `8250_dwlib.h` +5/−0.
Total **18 additions and one deletion**, contained within the DesignWare
8250 driver and its private library. |
| **2.2 Record:** | The IRQ hunk replaces the hard-coded `UART_RX`
argument with the cached register index. The setup hunk chooses
`DW_UART_SRBR_0` when the effective Component Parameter Register (CPR)
advertises `DW_UART_CPR_SHADOW`, and `UART_RX` otherwise. The two header
hunks define index `0x0c` and add the private `int srbr` field. |
| **2.3 Record:** | Hardware workaround. The author quoted a Synopsys
issue report specifying that either read clears this condition, but an
empty RBR read can assert the peripheral bus error `PSLVERR` when
`REG_TIMEOUT_WIDTH` is zero. SRBR avoids that error. [Vendor guidance
quoted on-list](https://lore.kernel.org/linux-
serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/) |
| **2.4 Record:** | The fallback also works when setup is skipped or
returns early because CPR is unavailable. Probe zero-allocates the
private data, and `UART_RX` is register index zero. The MMIO accessors
apply `regshift` to the index. The patch adds no access, lock, or branch
to the IRQ path. [Port allocation]( /home/sasha/linux-
cve/drivers/tty/serial/8250/8250_dw.c:647) · [CPR
fallback](/home/sasha/linux-
cve/drivers/tty/serial/8250/8250_dwlib.c:229) · [Register
definition](/home/sasha/linux-cve/include/uapi/linux/serial_reg.h:21) |

### Phase 3 — History

- **3.1 Record:** Blame and the original diff trace the empty RBR read
  to Douglas Anderson’s `424d79183af0`. It first appeared in mainline
  v4.11, was present by v4.11-rc1, and is an ancestor of this checkout.
  `dbd26a886e94` later changed the accessor spelling. The original
  report documented repeated interrupts and a soft lockup when the
  timeout went uncleared. That establishes why this fix must preserve
  the dummy read. [Original workaround](https://git.kernel.org/linus/424
  d79183af07fbcb8059f9e86efc9ff8b346c75)
- **3.2 Record:** There is no `Fixes:` target to follow. The original
  workaround was identified directly from blame and verified by
  ancestry.
- **3.3 Record:** Recent file history includes `883c5a2bc934` for IRQ
  locking and IIR handling, `2e211723953f` for SysRq dispatch, and
  `6d7f4890bbb6` for moving register definitions into the shared header.
  The timeout read survived those changes. The candidate was submitted
  as one patch.
- **3.4 Record:** Yicong Yang had a prior serial-core contribution,
  `43066e32227e`, concerning suspension of a busy port. The local
  `MAINTAINERS` entry names Ilpo Järvinen as DesignWare maintainer and
  Andy Shevchenko as reviewer. Yang supplied the affected-platform
  evidence. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:26500)
- **3.5 Record:** The shadow capability bit, CPR fallback, private port
  data, and register accessor all exist locally. No prerequisite
  backport was identified. The clean application and object builds
  independently confirm that the needed interfaces are present.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched v3 by exact patch ID. `-a` found v1
  on June 29, v2 on September 7, and v3 on September 8, 2026. Ilpo
  initially questioned whether SRBR was a documented workaround. Yang
  supplied the vendor guidance. Andy proposed caching the register
  offset at setup, then requested the field type and comment changes
  included in v3. He explicitly reviewed v3. A bot flagged pre-existing
  runtime-PM ordering, outside the diff. I found no NAK or stable
  nomination in the retrieved threads. [v1
  discussion](https://lore.kernel.org/linux-
  serial/20260629075510.32854-1-yang.yicong@picoheart.com/) · [v2
  feedback](https://lore.kernel.org/linux-
  serial/ap_ik82SVnEGkBPU@ashevche-desk.local/) · [v3
  review](https://lore.kernel.org/linux-
  serial/aqAwmQpO_6e2oQZx@ashevche-desk.local/)
- **4.2 Record:** `b4 dig -w` confirmed that Ilpo, Andy, Greg Kroah-
  Hartman, Jiri Slaby, `linux-serial`, and `linux-kernel` were
  recipients. Ilpo participated in technical review. Andy supplied the
  `Reviewed-by`. [DesignWare maintainers](/home/sasha/linux-
  cve/MAINTAINERS:26500) · [TTY maintainers](/home/sasha/linux-
  cve/MAINTAINERS:27828)
- **4.3 Record:** Yang reported one failure in several hundred reboots
  and located the read from the system-error backtrace. The revised
  submission reported about 48,000 patched reboots without recurrence.
  This verifies one affected platform by author report. The exact number
  of times the patched branch executed was not published. [Failure
  report](https://lore.kernel.org/linux-
  serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/) ·
  [Discussion of test coverage](https://lore.kernel.org/linux-
  serial/ce31a5fe-8b6e-62af-038b-4e65cb94493d@linux.intel.com/) ·
  [Reboot results](https://lore.kernel.org/linux-
  serial/20260907074035.77796-1-yang.yicong@picoheart.com/)
- **4.4 Record:** The three submissions are revisions of the same
  standalone change. Udit Kumar also asked about empty reads during port
  startup. Yang distinguished FIFO-disabled reads and cited the separate
  startup fix `7f8fdd4dbffc`. A later TI-specific commit,
  `3f4e6289053c`, skips the read entirely on TDA54 because that IP no
  longer has the interrupt storm. It is a separate hardware case and
  supplies no prerequisite for this candidate. [Startup
  discussion](https://lore.kernel.org/linux-
  serial/ab256e4a-a9cc-410e-b889-f75fb01e77c7@picoheart.com/) · [TDA54 c
  hange](https://git.kernel.org/linus/3f4e6289053c72a22f058ec60478daa993
  1fed53)
- **4.5 Record:** The serial review threads contained no stable-specific
  objection or request. A broader stable-list search remains
  **unverified**. Direct archive queries returned HTTP errors and the
  web index returned no matching result. This carries no weight in the
  verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The two modified functions are `dw8250_setup_port()`
  and `dw8250_handle_irq()`. The header changes support those functions.
  [Setup](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dwlib.c:193) · [IRQ
  handler](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:395)
- **5.2 Record:** `dw8250_probe()` and `lpss8250_probe()` call the
  shared setup function during enumeration. The DesignWare platform
  probe installs the affected IRQ callback when platform data is present
  and the `uart_16550_compatible` flag is clear. The 8250 core
  dispatches it from `serial8250_interrupt()` or from
  `serial8250_timeout()` during polling. [Platform
  probe](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:748) ·
  [LPSS probe](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_lpss.c:354) · [IRQ
  dispatch](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:86) ·
  [Polling](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:209)
- **5.3 Record:** Setup reads CPR through `dw8250_readl_ext()` and uses
  `pd->cpr_value` if the hardware returns zero. The handler reads the
  interrupt ID, checks line status with `serial_lsr_in()`, performs the
  dummy read through `serial_port_in()`, then calls
  `serial8250_handle_irq_locked()`. Register selection occurs before
  port registration. [CPR lookup](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dwlib.c:229) ·
  [Handler](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:395)
- **5.4 Record:** The verified path is port registration → 8250 IRQ
  dispatch → DesignWare handler → non-DMA RX timeout → neither data-
  ready nor break indicated → dummy read. The author observed it at
  boot. I found no evidence of a direct or reliable unprivileged
  trigger. [Local timeout branch](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dw.c:439) · [Boot
  report](https://lore.kernel.org/linux-
  serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/)
- **5.5 Record:** The nearby `dw8250_idle_enter()` reads `UART_RX` only
  when data-ready is set. The candidate addresses a branch whose purpose
  requires reading **when data-ready is clear**. History also contains
  `4f4e670342b1` for the forced-idle path and `7f8fdd4dbffc` for
  startup. Neither changes this timeout read. [Idle-path
  check](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:173) ·
  [Startup fix](https://git.kernel.org/linus/7f8fdd4dbffc)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The affected branch still calls
  `serial_port_in(p, UART_RX)`. [Makefile](/home/sasha/linux-
  cve/Makefile:2) · [Affected read](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dw.c:443)
- **6.2 Record:** `git apply --check --verbose` accepted all three
  files. Comparing them with the candidate’s parent found one unrelated
  ACPI ID line of divergence. I applied the patch to temporary copies
  and compiled `8250_dw.o` and `8250_dwlib.o` against the checkout’s
  v7.3.6 build headers. Both succeeded without a backport adjustment.
- **6.3 Record:** The two earlier `PSLVERR` fixes address other paths.
  Direct inspection confirms that v7.3.6 still lacks register selection
  in this handler.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide scope. The change is in
  the Synopsys DesignWare 8250 serial driver. Its reliability matters on
  affected machines, including during boot. [Driver
  configuration](/home/sasha/linux-
  cve/drivers/tty/serial/8250/Kconfig:395)
- **7.2 Record:** The subsystem is active. The last 20 local 8250
  commits include IRQ, initialization, console, and build fixes. The
  specific empty-read behavior has nevertheless survived since the
  original v4.11 workaround.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hardware- and
  configuration-specific. A kernel must use the DesignWare handler on a
  UART whose empty RBR read can raise the error. The patch helps when
  shadow registers are advertised. The checkout’s saved `.config` has
  `CONFIG_SERIAL_8250_DW` disabled, so that particular configuration
  does not exercise the handler. The source tree supports enabling it.
  [Kconfig](/home/sasha/linux-cve/drivers/tty/serial/8250/Kconfig:395)
- **8.2 Record:** The verified trigger requires a non-DMA RX timeout
  with both `UART_LSR_DR` and `UART_LSR_BI` clear. It was rare in the
  reporter’s reboot testing. Neither its fleet-wide frequency nor
  unprivileged control is established. [Trigger](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dw.c:439) · [Observed
  frequency](https://lore.kernel.org/linux-
  serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/)
- **8.3 Record:** **HIGH** for the reported platform. The author traced
  a boot-time system error to a peripheral bus fault. The older
  workaround’s soft lockup and the separate startup path’s panic have
  their own evidence. The report for this candidate establishes a system
  error without specifying a panic. [Incident
  report](https://lore.kernel.org/linux-
  serial/877fc902-7b8d-454c-8346-de1087edcdc4@picoheart.com/)
- **8.4 Record:** **High benefit on affected hardware, low regression
  risk.** The fix removes a documented bus-error source while retaining
  the read that clears the interrupt. Exposure is bounded by the
  existing timeout condition and the CPR capability check. Cross-
  platform runtime coverage remains incomplete.

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the observed hardware
fault, its match to the vendor guidance, extensive author-reported
reboot testing, review by the listed driver reviewer, and a clean local
application and compilation. The limits are the narrow affected
population, the absence of published branch-hit counts, and lack of a
local hardware run. No technical dependency or conflict was found.

**9.2 Record:** Applying the requested criteria to this checkout gives
the following results. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Documented register
behavior, verified fallback, reviewer approval, and about 48,000 author-
reported patched reboots. |
| Fixes a real user-affecting bug | **PASS** | The author traced an
observed boot-time system error to the empty read. |
| Important issue | **PASS** | A peripheral bus error during boot
warrants a stable hardware workaround. |
| Small and contained | **PASS** | +18/−1 across three private driver
files, with one changed IRQ operation. |
| No new feature or public API | **PASS** | The new constant and cached
register index are internal to the existing workaround. |
| Applies to the local tree | **PASS** | Clean apply and successful
compilation of both changed translation units. |

**9.3 Record:** The applicable exception is a **hardware workaround** in
an existing driver.

**9.4 Record:** The observed fault, documented replacement read, and
verified compatibility justify backporting this commit to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse`,
and the Makefile. Located the upstream commit by a path-limited subject
search and read its complete message and trailers with `git show`. |
| 2 | Read the full diff and `--numstat`. Checked the local CPR bit,
zero allocation, early return, `UART_RX` definition, and register-
shifting accessors. |
| 3 | Ran line-limited blame on all three files, inspected the original
workaround and accessor conversion, and checked ancestry against v4.10,
v4.11-rc1, v4.11, and `HEAD`. Reviewed path-limited file, function, and
author history, plus `MAINTAINERS`. Initial sandbox mount failures were
recovered by rerunning the read-only checks. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 11-message v1,
four-message v2, and six-message v3 threads. Direct web fetches failed,
but `b4` recovered all three serial discussions. Read the subsequent TI
quirk and the startup fix cited in review. **Unverified:** wider stable-
list discussion, because stable archive searches returned HTTP errors. |
| 5 | Used `git grep`, `rg`, and source inspection to trace both probe
callers, callback installation, IRQ and timer dispatch, the MMIO
accessor, and adjacent empty-FIFO handling. |
| 6 | Compared the three preimage files, ran the clean-apply check,
applied the patch to temporary copies, and built both x86-64 objects.
Checked that the three checkout files had no modifications.
**Unverified:** local runtime behavior on the affected UART. |
| 7 | Checked Kconfig, Kbuild, `MAINTAINERS`, and the last 20 path-
limited 8250 commits for scope, ownership, and activity. |
| 8 | Cross-checked the actual timeout predicate, saved configuration,
author’s fault report, and reboot results. **Unverified:** exact patched
branch-hit count, broader incidence, and unprivileged triggerability.
None was assumed in assessing severity. |
| 9 | Compared the verified findings with the checkout’s stable-kernel
rules and confirmed the candidate exists in mainline history. All six
requested criteria pass for v7.3.6. |

**YES**

 drivers/tty/serial/8250/8250_dw.c    | 9 ++++++++-
 drivers/tty/serial/8250/8250_dwlib.c | 5 +++++
 drivers/tty/serial/8250/8250_dwlib.h | 5 +++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4588e9cf0389d..964c268670eaf 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -439,8 +439,15 @@ static int dw8250_handle_irq(struct uart_port *p)
 	if (!up->dma && rx_timeout) {
 		status = serial_lsr_in(up);
 
+		/*
+		 * Do the bogus read from Shadow RBR (SRBR) if provided.
+		 * Both RBR and SRBR are supported ways to workaround
+		 * this problem. But read RBR can cause hardware error
+		 * (PSLVERR) if hardware choose to implement in this way
+		 * (implement REG_TIMEOUT_WIDTH to 0), whereas SRBR won't.
+		 */
 		if (!(status & (UART_LSR_DR | UART_LSR_BI)))
-			serial_port_in(p, UART_RX);
+			serial_port_in(p, d->data.srbr);
 	}
 
 	/* Manually stop the Rx DMA transfer when acting as flow controller */
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 8859e66d2d71c..9bb02a4ab11f6 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -247,5 +247,10 @@ void dw8250_setup_port(struct uart_port *p)
 
 	if (reg & DW_UART_CPR_SIR_MODE)
 		up->capabilities |= UART_CAP_IRDA;
+
+	if (reg & DW_UART_CPR_SHADOW)
+		pd->srbr = DW_UART_SRBR_0;
+	else
+		pd->srbr = UART_RX;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 1fe52332e774b..ee7a07fac0f62 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -13,6 +13,7 @@
 #include "8250.h"
 
 /* Offsets for the DesignWare specific registers */
+#define DW_UART_SRBR_0	0x0c /* Shadow Receive Buffer Register */
 #define DW_UART_USR	0x1f /* UART Status Register */
 #define DW_UART_DMASA	0xa8 /* DMA Software Ack */
 #define DW_UART_TCR	0xac /* Transceiver Control Register (RS485) */
@@ -90,6 +91,10 @@ struct dw8250_port_data {
 
 	/* RS485 variables */
 	bool			hw_rs485_support;
+
+	/* Register offsets */
+	/* Shadow RBR (if not defined RBR will be used) */
+	int		srbr;
 };
 
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-- 
2.53.0

