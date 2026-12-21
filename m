Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873865;
	b=M8Z7n8tv/c1uOcVsm6GBSi0DCKp8zJ2hMTCxTGpeaF1JxXgiciYTb2Pf8chI0KuIEMAz
	 gBqCee+3qvyJi38G0omxy7bHvGLVoH/Z15P6AMaiCOWMqXBoxWI36So5sfl4HOnDbW3wc
	 c3k93TqPaVyRzQR+ZXgw6dbSPRyhzTfHF46ZdZuohWK+eF+VYIr9/wEXemnwPJ1XtxxUO
	 R0Al6Qc/A2iqkb/awqmYPGXjfe/h5Nnpo1jtnY0ut0H8djFndihe/0TXmfzS9G44w2zAJ
	 b3K1hgUmThwekq6pxtuk+Cg4BePstsanWAs5h//fE7sAY4u7dnqrOfq0HOtu8lY1bvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IXsugvd4usizDc1EG8SbqyKHUkg6XhidWfhTT7XTB/8=;
	b=1/EBBz4PjrKzbb46rbrCln0UzOoB5+kxNjZS36xavApYgSF7SYm7HULMOxiLPZlD422R
	 bb9BpGWHB1l3XtsM/a3SURk/QW3mkC8yHx+OfA0sbzpwdSLcQBqt1HP2tdSpQ4lNzwpCC
	 yGhWoEIvwVeNmBe34gxYovV/lpYg1VE3M543BPawpQcmSHWF5n4pvSsBXMB4Ze98k00nB
	 gaPvFwM//u5ii3j4G0uUE2RFD96IvIfMmHC7gCxhoFby/Cpi4kg3Dc8zWk4COg6kC+TPm
	 Kx/CGUt308uhJ10D5MEgoo6Qm09Je3hUGm85t+0xj2hQznmKXkqEt02IC5OxxLK15xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ftr0UFX8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB8160C40F0;
	Mon, 21 Dec 2026 17:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ftr0UFX8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49ABB1F00AEB;
	Mon, 21 Dec 2026 17:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873865;
	bh=IXsugvd4usizDc1EG8SbqyKHUkg6XhidWfhTT7XTB/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ftr0UFX8bfq7M1A3VegVlXTDOiC746ZrqJklP4YbbCjhhLPcEm1KqOvoUq9ULmfWE
	 wm5v91wj96dGc+xLZXUYBd7bKzr8jGeRtfxxep3RwlWUQca/F26LOamjeyHJ3THC+x
	 q7Hv7y4br12KzYY99QmaahNxktpmjVQgv/QCMnggVA7aQXDRPwRWVRkXRRfLIoTxI0
	 X0+CUXWPPyqqhFfXpeI3JURcBxS9Qk5iYGCH3aMtEPgn4gwR5U1mmFbDnGmZnvkfdN
	 w8Sb88P+BsgnklF5fNZ5MFeif9GVXZq6Bi5DTp1wrBSM2Uh/3tdys6IT5iLvisVcmn
	 oWQ7S9HVG9X1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Moteen Shah <m-shah@ti.com>,
	Udit Kumar <u-kumar1@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	ilpo.jarvinen@linux.intel.com,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] serial: 8250_dw: Add ti,tda54-uart quirk to skip empty FIFO read
Date: Mon, 21 Dec 2026 11:54:39 -0500
Message-ID: <20261221171316.1184659-364-sashal@kernel.org>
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

From: Moteen Shah <m-shah@ti.com>

[ Upstream commit 3f4e6289053c72a22f058ec60478daa9931fed53 ]

dw8250_handle_irq() does a bogus RX read on RX_TIMEOUT with no data
present, to avoid an interrupt storm. On the IP version used in
TDA54, that interrupt storm no longer occurs, but reading an empty
RX FIFO instead triggers a data abort.

Add a DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ quirk for ti,tda54-uart to
skip that read and avoid the data abort.

Signed-off-by: Udit Kumar <u-kumar1@ti.com>
Signed-off-by: Moteen Shah <m-shah@ti.com>
Link: https://patch.msgid.link/20260918100346.4044899-3-m-shah@ti.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3f4e6289053c` to the checked-out v7.3.6 tree.** Its
DesignWare UART interrupt handler reads `UART_RX` when a receive timeout
arrives with an empty FIFO. TI reports that this read causes a data
abort on TDA54. The quirk prevents that specific access, and the generic
8250 handler still services real receive data. I verified a clean three-
way application, compiled the resulting driver object, and tested the
changed condition. Physical TDA54 testing remains unverified. [Local IRQ
handler](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:439) ·
[TI’s patch submission](https://lore.kernel.org/linux-
serial/20260918100346.4044899-3-m-shah@ti.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `serial: 8250_dw`. Action `Add`. The intent
  is to exempt TDA54 from the empty-FIFO read used to clear stuck
  receive-timeout interrupts on other DesignWare UARTs.
- **1.2 Record:** The complete trailer list, in order, is `Signed-off-
  by: Udit Kumar <u-kumar1@ti.com>`, `Signed-off-by: Moteen Shah
  <m-shah@ti.com>`, `Link:
  https://patch.msgid.link/20260918100346.4044899-3-m-shah@ti.com`, and
  `Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>`.
  There is no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, or stable `Cc` trailer on the driver commit.
- **1.3 Record:** TI identifies both the failing access and the hardware
  difference. Reading an empty receive FIFO causes a data abort on
  TDA54, and its UART IP does not exhibit the interrupt storm that
  justified the read. The message gives no affected kernel version,
  crash trace, or reproduction frequency. [Original
  submission](https://lore.kernel.org/linux-
  serial/20260918100346.4044899-3-m-shah@ti.com/)
- **1.4 Record:** This is an explicit hardware fault fix. “Add”
  describes the implementation of the quirk.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/tty/serial/8250/8250_dw.c`, with 8
  insertions and 1 deletion. `dw8250_handle_irq()` is the only function
  modified.
- **2.2 Record:** The definition hunk assigns the unused `BIT(7)`. The
  IRQ hunk adds a quirk check before the status check and dummy read.
  The platform-data hunk gives TDA54 the standard `DW_UART_USR` offset
  and the new flag. The OF table hunk selects that data for
  `ti,tda54-uart`.
- **2.3 Record:** The bug is a hardware-specific register-access error.
  On this checkout, non-DMA `RX_TIMEOUT` with both `UART_LSR_DR` and
  `UART_LSR_BI` clear causes a read of `UART_RX`. The new guard skips
  that workaround for TDA54. [Local failing read](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_dw.c:443)
- **2.4 Record:** The change is narrowly scoped. Other matches retain
  the existing storm workaround. TDA54 still reaches
  `serial8250_handle_irq_locked()`, which checks line status itself and
  services receive data or a break. The patch introduces no locking,
  allocation, or IRQ return-value change. [Generic receive
  handling](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_port.c:1847)

### Phase 3 — Git history

- **3.1 Record:** Blame and the original diff trace the dummy read to
  `424d79183af0`. It addressed a documented interrupt storm and soft
  lockup on RK3399. It first appeared in mainline v4.11 and is an
  ancestor of this checkout. That dates the workaround, not the first
  use of TDA54 hardware.
- **3.2 Record:** There is no `Fixes` trailer to follow. I verified the
  workaround’s origin directly.
- **3.3 Record:** The relevant neighboring changes are `a198cfbc91b0`,
  which documents the TDA54 compatible, and `7c08f3c4da92`, which
  prefers a shadow receive register when available. Local file history
  also includes IRQ locking and SysRq changes. The current handler still
  contains the dummy read.
- **3.4 Record:** Git identifies Moteen Shah as the author. His serial
  history includes two earlier OMAP UART changes, `a5fd8945a478` and
  `623b07b370e9`. `MAINTAINERS` lists Ilpo Järvinen as DesignWare UART
  maintainer and Andy Shevchenko as reviewer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:26500)
- **3.5 Record:** Neither the shadow-register commit nor the binding
  change is a runtime prerequisite for the driver fix. The new condition
  uses the existing `quirks` value and encloses the local `UART_RX`
  read. TI also confirmed that TDA54 lacks shadow registers. [TI’s
  confirmation](https://lore.kernel.org/linux-
  serial/307c005e-9a37-41cc-871a-6167a54d3a37@ti.com/)

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the upstream diff by patch ID to v3,
  patch 2/2. It found v1 on September 11, v2 on September 16, and v3 on
  September 18, 2026. V2 extended the change to generic startup and
  shutdown. After discussion of capability naming, shadow-register
  availability, and FIFO-disabled reads, v3 returned to a driver-local
  IRQ quirk. The author cited `7f8fdd4dbffc` for the separate startup
  issue. That fix is in local `HEAD`. [V2
  discussion](https://lore.kernel.org/linux-
  serial/20260916085520.2259420-3-m-shah@ti.com/) · [V3 cover
  letter](https://lore.kernel.org/linux-
  serial/20260918100346.4044899-1-m-shah@ti.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Ilpo Järvinen, Greg Kroah-
  Hartman, Jiri Slaby, and the serial, kernel, and devicetree lists were
  included. Ilpo asked whether a shadow-register read would work and
  accepted TI’s explanation that the register is absent. Krzysztof
  Kozlowski’s formal ack applies to the binding patch. [Maintainer
  reply](https://lore.kernel.org/linux-
  serial/ee666d60-1838-c54a-375b-1173b8140c01@linux.intel.com/) ·
  [Binding patch](https://lore.kernel.org/linux-
  serial/20260918100346.4044899-2-m-shah@ti.com/)
- **4.3 Record:** The archive search for TDA54 and the data abort found
  the submission and review discussions. TI is the source for the
  hardware symptom. I found no independent incident report, crash trace,
  affected-user count, or hardware test result.
- **4.4 Record:** The companion binding specifies `ti,tda54-uart`
  followed by `snps,dw-apb-uart`. This matters for stable: the existing
  driver can already bind through the generic fallback, and the patched
  driver can select the more-specific quirk when firmware supplies both
  strings. [Binding submission](https://lore.kernel.org/linux-
  serial/20260918100346.4044899-2-m-shah@ti.com/) · [Local OF match
  scoring](/home/sasha/linux-cve/drivers/of/base.c:368)
- **4.5 Record:** I found no stable nomination or NAK in the retrieved
  threads. Direct searches of the stable archive returned HTTP 403,
  including on retry, so separate stable-list discussion remains
  unverified.

### Phase 5 — Code semantics

- **5.1 Record:** `dw8250_handle_irq()` is the sole changed function.
  The other changes define and select its platform data.
- **5.2 Record:** `dw8250_probe()` assigns the handler when match data
  exists and `snps,uart-16550-compatible` has not selected the generic
  handler. The 8250 core invokes the callback from
  `serial8250_interrupt()`. Its no-IRQ polling timer can also call it.
  [Probe](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:743) ·
  [IRQ dispatch](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:86) · [Polling
  dispatch](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_core.c:209)
- **5.3 Record:** The relevant callees are `serial_lsr_in()` for status,
  `serial_port_in()` for the dummy receive-register access, and
  `serial8250_handle_irq_locked()` for regular interrupt service.
  [Handler](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:395)
- **5.4 Record:** The verified path is port startup → IRQ setup →
  `serial8250_interrupt()` → the DW callback → dummy read. Startup
  explicitly falls back to non-DMA operation for a kernel console or
  after DMA allocation fails. No deterministic unprivileged trigger was
  established. [8250 startup](/home/sasha/linux-
  cve/drivers/tty/serial/8250/8250_port.c:2351)
- **5.5 Record:** The local LPC32xx handler deliberately reads an empty
  FIFO to clear its own stuck timeout. This provides a concrete reason
  to retain the workaround for other hardware. [LPC32xx
  handler](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_of.c:85)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The faulty read is present. A search of the
  architecture device-tree sources found no TDA54 node. Activation
  therefore requires firmware to supply the TDA54-specific compatible.
  Firmware advertising only the generic compatible will continue to
  select generic behavior.
- **6.2 Record:** Plain `git apply --check` failed on context from the
  upstream shadow-register change. In an isolated repository containing
  the exact local driver file, `git apply --3way` succeeded without
  conflict. The resulting diff was exactly `+8/−1` and guarded the local
  `UART_RX` read. The backported driver object compiled successfully on
  x86-64.
- **6.3 Record:** The local driver has neither the TDA54 match nor an
  equivalent guard. Its existing `7f8fdd4dbffc` startup fix does not
  cover this IRQ path. The binding and shadow-register commits are
  absent from `HEAD`.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with platform-specific impact. This is
  the DesignWare 8250 serial driver, selected by
  `CONFIG_SERIAL_8250_DW`. The local arm64 defconfig enables it. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/tty/serial/8250/Kconfig:395) ·
  [arm64 defconfig](/home/sasha/linux-
  cve/arch/arm64/configs/defconfig:565)
- **7.2 Record:** The local 8250 subsystem is actively maintained. Its
  last 20 path-limited commits include November fixes for port matching,
  interrupt handling, and module builds. Blame independently establishes
  the much older origin of this workaround.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is TDA54 users running the
  DesignWare handler in non-DMA mode. The fix benefits systems whose
  device tree identifies the TDA54 UART.
- **8.2 Record:** The trigger is a receive-timeout interrupt with
  neither data-ready nor break status set. Trigger frequency and
  unprivileged reproducibility are unknown.
- **8.3 Record:** **HIGH.** TI reports a hardware data abort from a
  kernel register access during IRQ handling. The available TDA54
  evidence does not establish a system-wide panic rate. [TI’s fault
  description](https://lore.kernel.org/linux-
  serial/20260918100346.4044899-3-m-shah@ti.com/)
- **8.4 Record:** **High benefit on matching hardware, low regression
  risk.** The fix removes the reported faulting access while retaining
  the workaround elsewhere. A test of the actual old and backported code
  blocks passed all 32 combinations of quirk state, DMA state, timeout
  state, and data-ready/break status.

### Phase 9 — Synthesis

- **9.1 Record:** The local faulting instruction, TI’s hardware
  explanation, the existing generic DT fallback, and successful backport
  checks support inclusion. The practical limitations are the need for
  the specific firmware compatible and the lack of a physical TDA54
  test. The raw patch-context mismatch was resolved by three-way
  application.
- **9.2 Record:** The six requested stable checks are below. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The guard excludes the faulting
access. Driver-object build and 32 logic cases passed. Hardware testing
is unverified. |
| Fixes a real user-affecting bug | PASS | TI identifies the offending
read and its hardware consequence. The read exists locally. |
| Important issue | PASS | Data abort during UART interrupt handling. |
| Small and contained | PASS | One driver file, `+8/−1`, one runtime
condition. |
| No new feature or userspace API | PASS | One device-specific quirk in
an existing driver. |
| Applies to this tree | PASS | Clean three-way application to the exact
v7.3.6 file, followed by compilation. |

- **9.3 Record:** The applicable stable exception is a hardware-specific
  quirk for an existing driver.
- **9.4 Record:** Recommend inclusion in this checkout. The IRQ fix can
  be taken independently of the shadow-register change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited subject search. `git show
--format=fuller` verified its identity, author, message, and trailers. |
| 2 | Compared the parent and candidate diffs, function context, and
numstat. Read the local DW and generic IRQ handlers to verify the
register access and subsequent receive handling. |
| 3 | Blamed both the local and upstream-parent IRQ blocks. Inspected
the original workaround and neighboring commits. `git merge-base --is-
ancestor` placed the workaround after v4.10 and in v4.11-rc1 and local
`HEAD`. Path-limited file, author, and function-history searches
established the related changes. |
| 4 | Ran `b4 dig` by commit, with `-a`, `-w`, and `-m`. Read the v1–v3
mailboxes and searched the archive by subject and fault description.
Browser access failed, but the mailboxes were retrievable. Direct
stable-list searches remained unavailable. |
| 5 | Semcode was unavailable. Source searches and direct reads traced
probe, callback registration, IRQ and timer dispatch, DMA fallback,
generic receive handling, and the LPC32xx comparison. |
| 6 | Checked the HEAD tag, SHA, Makefile version, driver, DT sources,
OF matching, and relevant commit ancestry. Tested plain and three-way
application. Compared the merged source byte-for-byte with an
independent three-way merge. An initial temporary build lacked a
relative header. Reproducing the driver’s header layout fixed the build.
The checkout’s driver file was unchanged. |
| 7 | Read the driver Kconfig, Makefile, arm64 defconfig, and maintainer
entries. Examined the latest 20 local 8250 subsystem commits. |
| 8 | Compiled and ran the old and backported workaround blocks with
instrumented register reads. All 32 paired cases passed. Physical
behavior is attributed to TI. |
| 9 | Checked the local stable rules against the diff, application test,
build, and logic test. Unverified items are physical TDA54 testing,
deployed DT coverage, incident frequency, unprivileged triggering, and
separate stable-list discussion. |

**YES**

 drivers/tty/serial/8250/8250_dw.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 964c268670eaf..0ab5582303707 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -51,6 +51,7 @@
 #define DW_UART_QUIRK_APMC0D08		BIT(4)
 #define DW_UART_QUIRK_CPR_VALUE		BIT(5)
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
+#define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
@@ -436,7 +437,7 @@ static int dw8250_handle_irq(struct uart_port *p)
 	 * This problem has only been observed so far when not in DMA mode
 	 * so we limit the workaround only to non-DMA mode.
 	 */
-	if (!up->dma && rx_timeout) {
+	if (!(quirks & DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ) && !up->dma && rx_timeout) {
 		status = serial_lsr_in(up);
 
 		/*
@@ -895,6 +896,11 @@ static const struct dw8250_platform_data dw8250_ultrarisc_dp1000_data = {
 	.quirks = DW_UART_QUIRK_CPR_VALUE,
 };
 
+static const struct dw8250_platform_data dw8250_tda54 = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ,
+};
+
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
@@ -902,6 +908,7 @@ static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },
 	{ .compatible = "sophgo,sg2044-uart", .data = &dw8250_skip_set_rate_data },
 	{ .compatible = "starfive,jh7100-uart", .data = &dw8250_skip_set_rate_data },
+	{ .compatible = "ti,tda54-uart", .data = &dw8250_tda54 },
 	{ .compatible = "ultrarisc,dp1000-uart", .data = &dw8250_ultrarisc_dp1000_data },
 	{ /* Sentinel */ }
 };
-- 
2.53.0

