Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875367;
	b=bpP4+6Y5J+UtOg0XkBRRaqq3i7Lf60febnE4yT5cI3ZO6Gr9sI2naOnTP7HiQgJDAg6+
	 09KNz/2YIhPzQFrFsMLpXJ7kyshb1LIx2LC000EMhEkARdCnV534DRSoeA7hc3cDUJOiL
	 YFVxAb+upSgeUUN/MFQnzH6JPPqmgglK7jNet+EqK0hsQZ0BI6sjPik7EzTVqgAxvg8G8
	 H2mAI9TXUgladHTbRH0o/45Md6b+CZc/x0WnjzVDSvDO1MwSrJg4YvrylTIFptWjvgH0T
	 LGRrx72ofAI3SPZan3IbjyBGL3OxVghpuYZmKv/HBmzfjJEGx3rdXCPguIsmDKQbR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y5jchqIzW7ezoF5YlLcgU9qelKUDUfngeMt6sdAY0sM=;
	b=QJ0NF8DTOS0GQk6ALNCn15caCzDCtIzMN6Cat5R6L7NRi1ZzqIEx8etVPbwx3li6UyOq
	 +xaKNMv4PTq3HTQ29VO8sfSb8dWRzVWIEte31JDTxmNxSTWqUigrXgIdDSlZzSfmtm6Nk
	 5Y7On80MQOoen6q0+crvPQ06IndnWnXzMICyTsFvPoL7Y4J8VF2dnQg9mILyJ/ap4QgkH
	 jZAwxa8z7Qz6B6+gfnMbj9oOeDCqRV2IeunuBfamBdY6tarDmrowJ7EkkKYu79a2WQt1d
	 lW+66iPk0zHg/iJWCButfanl4RQt8dr+RMAXRpVKYz1wBOnC9FYVNekJLp6MtusmxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpHAyLNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196D96075423;
	Mon, 21 Dec 2026 17:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpHAyLNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1F41F000DC;
	Mon, 21 Dec 2026 17:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875367;
	bh=Y5jchqIzW7ezoF5YlLcgU9qelKUDUfngeMt6sdAY0sM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpHAyLNeRuCdiKb8sVvXDrWWy/YkuzJF0PYp9vedsOpndjTT9XjR8rSEu3l4Rv5sq
	 SMgRcV4odbDaQMj0twyTwIr5BG1+7kMNtppTW5wy2hj5UKUnXCbXuxfTrk/rVLT4mQ
	 4GsMn7hgk9xUbp+9MZ5zWjpZ9u920Yz4prayJJyEexmWZ4Ep5mF591YeArqrwubjk1
	 y12sulv4K8f84BhYouMDBRt1PFxaBVQGQoho5sklt4hJzuzBoAQaczfdWTX1gmdcvb
	 CWnk/BLDrPbgjNlCu0vooLoba3kWp3NcLGyGxJOGjmofyXcEFl9mCMmt87LvJt7WP7
	 LVh1coXE3/BEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] serial: amba-pl011: drive the bus during break in RS485 mode
Date: Mon, 21 Dec 2026 12:08:17 -0500
Message-ID: <20261221171316.1184659-1182-sashal@kernel.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit 1b6d660e038b6ba0db07e0f3413c1857073adbba ]

In RS485 mode the transceiver is enabled only while data is sent. A
break set with TIOCSBRK therefore never reaches the bus, and protocols
that start each frame with a break, like DMX512, do not work.

Handle an active break like a transmission. Enable the transceiver
before setting the break, after delay_rts_before_send if one is
configured. When the break ends, stop transmitting unless the TX path
is still sending data.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Link: https://patch.msgid.link/20261013-devel-pl011-rs485-break-v2-1-31c9f80d3e3d@tipi-net.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "serial: amba-pl011: drive the bus during break in RS485 mode"
(mainline 1b6d660e038b6) go to 7.3.y?

Yes. The tree is v7.3.6 and the patch fixes a real, long-standing bug:
on a PL011 in RS485 mode, a break requested with TIOCSBRK never reaches
the bus, so break-led protocols like DMX512 don't work. The commit
applies cleanly, the two RS485 fixes it sits on are already in this
tree, and the same bug in max310x was already fixed in this tree.

## Phase 1: Commit message

- **1.1 Subject.** Record: `serial: amba-pl011`, verb "drive". Intent:
  make the transceiver drive the bus while a break is active in RS485
  mode. Not worded as a fix, but it describes broken behaviour.
- **1.2 Tags.** Record: author Nicolai Buchwitz, SoB Greg Kroah-Hartman,
  Link to the v2 posting. There is no Fixes:, Reported-by:, Tested-by:,
  Reviewed-by:, Acked-by: or Cc: stable.
- **1.3 Body.** Record: in RS485 mode the transceiver is enabled only
  while data is sent, so TIOCSBRK never reaches the bus and "protocols
  that start each frame with a break, like DMX512, do not work". The
  symptom is a silent functional failure: the break is set in the
  register but nothing appears on the wire. The fix treats the break as
  a transmission:
  - enable the transceiver first, waiting out `delay_rts_before_send`;
  - when the break ends, stop transmitting unless the TX path is still
    busy.
  - The posting notes say it was found and tested on a CM5 driving a
    DMX512 fixture.
- **1.4 Hidden fix?** Record: yes. A break that never reaches the wire
  is broken TIOCSBRK behaviour, not a new feature. The max310x commit
  for the same problem was titled "fix breaks not reaching the wire in
  RS485 mode" and carried a Fixes: tag.

## Phase 2: Diff

- **2.1 Inventory.** Record: one file, +64/−1. Changes:
  - a new `rs485_break` field;
  - a `pl011_dma_tx_queued()` helper (DMA and non-DMA versions);
  - early return in `pl011_rs485_tx_stop()`;
  - a `uart_tx_stopped()` check in `pl011_trigger_start_tx()`;
  - RS485 handling in `pl011_break_ctl()`;
  - resetting the flag in `pl011_shutdown()` and `pl011_rs485_config()`.

  It is a single-driver surgical change.
- **2.2 Flow.** Record:
  - **Before:** `break_ctl` only toggled LCRH.BRK. With RS485 idle, TXE
    and RTS/DE stay deasserted, so the break goes nowhere.
  - **After, break on:** if the state is not already SEND or
    WAIT_AFTER_RTS, call `pl011_rs485_tx_start()`. If that leaves the
    state at WAIT_AFTER_RTS, drop the lock,
    `msleep(delay_rts_before_send)`, re-lock, and move to SEND if the
    timer hasn't already. Then set BRK.
  - **During the break:** `rs485_tx_stop()` is a no-op, so an empty TX
    path cannot drop the transceiver mid-break.
  - **Break off:** clear the flag. If TX is stopped, or there is no
    queued DMA and the xmit FIFO is empty, run the normal
    `rs485_tx_stop()` sequence (drain plus `delay_rts_after_send`).
  - The `trigger_start_tx` timer no longer restarts TX while the tty is
    stopped.
- **2.3 Category.** Record: logic/correctness bug in the RS485 TX state
  machine. Break is not treated as transmit activity, so the transceiver
  is never enabled for it.
- **2.4 Quality.** Record: the code is careful. Every exit path clears
  the flag (break end, shutdown, rs485_config). `msleep` is legal
  because `uart_break_ctl()` runs under `guard(mutex)(&port->mutex)`
  (checked in `serial_core.c`). Non-RS485 ports see no change:
  `rs485_break` is only set when `SER_RS485_ENABLED`. The only change
  outside break handling is the `uart_tx_stopped()` check in
  `trigger_start_tx`. In normal operation `stop_tx` already moves the
  state out of WAIT_AFTER_RTS when TX stops, so that check rarely fires.
  Regression risk is low to medium and confined to RS485 plus break.

## Phase 3: Git history

- **3.1 Blame.** Record: `pl011_break_ctl()` dates back to 2005, with
  2014/2015/2023 edits. The RS485 state machine came from 8d479237727c
  ("add RS485 support", v5.15 merge window). The bug has existed since
  RS485 support was added.
- **3.2 Fixes: tag.** Record: none. The effective origin is
  8d479237727c, which is in this tree.
- **3.3 File history.** Record: upstream order is 8a9750209596b (honour
  `delay_rts_before_send` for every write), then 97f85204275ae (keep
  transmitter enabled when disabling RS485), then this commit. v2 was
  explicitly "rebased onto tty-testing, which has the RS485 TXE and
  delay_rts_before_send fixes". Both are in 7.3.6 as 86e5bd2e911ad and
  7a74f375e55db. No later fix for this commit exists in origin/master
  (v7.4-rc5).
- **3.4 Author.** Record: Nicolai Buchwitz wrote the two sibling RS485
  fixes (both tagged Fixes/Cc: stable and both already in 7.3.6). The
  author is not the maintainer. Greg applied all three.
- **3.5 Dependencies.** Record: the code depends on the WAIT_AFTER_RTS
  handling from 8a9750209596b and the `rs485_config` disable path from
  97f85204275ae; both are present. `uart_tx_stopped`, `kfifo_is_empty`,
  `msleep` (via `linux/delay.h`) and `dmatx.queued` all exist here. It
  works standalone in this tree.

## Phase 4: Mailing list

- **4.1 Submission.** Record: `b4 dig -a` found v1 (2026-10-11) and v2
  (2026-10-13); v2 is what was applied. The v1→v2 change was a rebase
  only.
- **4.2 Reviewers.** Record: sent to Russell King, Greg KH and Jiri
  Slaby, Cc Lino Sanfilippo (the RS485 author), linux-serial and LKML.
  The only replies were Sashiko ("no issues") on both versions and
  Greg's "Does not apply to the tty-testing branch" on v1. There was no
  human code review and no NAK.
- **4.3 Bug report.** Record: none external; the author found it on
  hardware (CM5 DMX master). They also note the 8250 em485 code probably
  has the same issue.
- **4.4 Series.** Record: single patch. The related RS485 fixes are
  separate patches already in the tree.
- **4.5 Stable discussion.** Record: none found. Related precedent:
  max310x commit 4efacb600bf98 (same bug class) is in 7.3.y as
  8b8ef09b1340a.

## Phase 5: Code semantics

- **5.1 Functions.** Record: `pl011_break_ctl`, `pl011_rs485_tx_stop`,
  `pl011_trigger_start_tx`, `pl011_shutdown`, `pl011_rs485_config`, and
  the new `pl011_dma_tx_queued`.
- **5.2 Callers.** Record: `break_ctl` is reached from the
  TIOCSBRK/TIOCCBRK/TCSBRK ioctls (`tcsendbreak`) through
  `uart_break_ctl()` under the port mutex. `rs485_tx_stop` is reached
  from `pl011_stop_tx()` (TX IRQ, DMA completion, flow control) and the
  stop hrtimer.
- **5.3 Callees.** Record: `pl011_rs485_tx_start` (TXE/RTS plus the
  start hrtimer), `pl011_start_tx`, `hrtimer_try_to_cancel`, `msleep`.
- **5.4 Reachability.** Record: any user with the tty open can call
  `tcsendbreak()`; the fix only matters when RS485 is enabled via DT or
  TIOCSRS485.
- **5.5 Similar code.** Record: max310x had the same bug and was fixed
  in 7.3.y; 8250 em485 likely has it too (author's claim, not checked).

## Phase 6: This tree

- **6.1 Code present?** Record: yes. The RS485 state machine and
  `break_ctl` are in 7.3.6, and the bug is present.
- **6.2 Backport difficulty.** Record: `git apply --check` succeeds. The
  file differs from the upstream parent only in unrelated DMA API
  conversions (`dmaengine_get_dma_device` and similar), none in the
  patched hunks.
- **6.3 Related fixes already here?** Record: none for pl011 break; the
  two prerequisite RS485 fixes are present.

## Phase 7: Subsystem

- **7.1** Record: TTY serial, PL011 driver. Peripheral, but PL011 is a
  very common ARM UART (Raspberry Pi, many SoCs), and RS485 is used in
  industrial and lighting setups.
- **7.2** Record: active; several pl011 RS485 fixes landed in 7.3 and
  7.4.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: PL011 ports in RS485 mode that use
  breaks (DMX512, LIN-style framing).
- **8.2 Trigger.** Record: every break sent in RS485 mode. It fails
  deterministically, not as a race.
- **8.3 Severity.** Record: total functional failure of break-led
  protocols (no data corruption or crash). MEDIUM-HIGH for affected
  users.
- **8.4 Risk vs benefit.** Record: benefit is that a broken ioctl works
  on the wire; risk is low to medium (65 lines, tested on hardware,
  confined to RS485 plus break). The ratio is favourable.

## Phase 9: Synthesis

- **For:**
  - It is a real, deterministic bug since v5.15: TIOCSBRK does nothing
    on the bus in RS485 mode.
  - It was tested on real hardware.
  - It is a single file, contained to the RS485 break path, and applies
    cleanly.
  - Its prerequisites are already in 7.3.6.
  - The same fix for max310x is already in 7.3.y, which keeps behaviour
    consistent across drivers.
- **Against:**
  - The author tagged the sibling fixes for stable but not this one; the
    branch name is `devel-`.
  - No human Reviewed-by.
  - It adds an `msleep` and lock drop to `break_ctl`, a moderately
    subtle state-machine interaction.
- **Unresolved:** exact PL011 BRK behaviour on the pin while TXE is
  clear (not checked against the TRM).
- **Stable rules checklist:**
  1. Correct and tested: PASS. Tested on hardware; my logic audit found
     no issues.
  2. Fixes a real bug: PASS.
  3. Important: PASS, borderline. It is total failure of a feature for
     RS485 users.
  4. Small: PASS (+64/−1, one file).
  5. No new API: PASS. Existing ioctl semantics, no new uAPI.
  6. Applies: PASS.
- **9.3 Exception category:** none.
- **9.4 Decision:** YES. A user-visible bug with deterministic failure,
  low risk outside RS485 plus break, and a matching max310x fix already
  in this tree.

## Verification

- [Phase 1] Read the upstream message of 1b6d660e038b6: no
  Fixes/Cc/Reported tags; DMX512 symptom described.
- [Phase 2] Read the diff hunks and the in-tree `pl011_rs485_tx_start`,
  `pl011_rs485_tx_stop`, `pl011_stop_tx`, `pl011_start_tx` and
  `pl011_trigger_start_tx`. Walked the state transitions for break
  on/off, stopped tty, and `rs485_config` disabling RS485 mid-break.
- [Phase 2] Read `uart_break_ctl()` in `serial_core.c`: it holds
  `guard(mutex)(&port->mutex)`, so `msleep` is legal.
- [Phase 3] `git blame` on `pl011_break_ctl`: lines from 2005–2023. `git
  describe --contains 8d479237727c` gives the v5.15 merge window.
- [Phase 3] `git merge-base --is-ancestor`: 86e5bd2e911ad, 7a74f375e55db
  and 8b8ef09b1340a are all in HEAD.
- [Phase 3] `git log origin/master -- amba-pl011.c`: no follow-up fix
  after 1b6d660e038b6 up to v7.4-rc5.
- [Phase 4] `b4 dig -a`: v1 (2026-10-11) and v2 (2026-10-13); v2
  applied.
- [Phase 4] `lei q` on both message-ids: only Sashiko "no issues"
  replies and Greg's "does not apply" on v1; no NAK or human review.
- [Phase 5] `git log --grep` found max310x 4efacb600bf98 (same bug
  class, Fixes: tag), present here as 8b8ef09b1340a.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 6] `git apply --check` of the format-patch succeeds.
- [Phase 6] Diff of the file from the upstream parent to HEAD: only DMA
  API hunks, none overlapping the patch.
- UNVERIFIED: whether 8250 em485 has the same bug (author's claim).
- UNVERIFIED: PL011 pin behaviour with BRK set and TXE clear.
- UNVERIFIED: the hardware test; I relied on the author's statement.
- NOT RUN: a compile test. The touched code and every symbol it uses are
  identical to the upstream parent.

**YES**

 drivers/tty/serial/amba-pl011.c | 65 ++++++++++++++++++++++++++++++++-
 1 file changed, 64 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index c5e3b120060f9..5e1a6122cd177 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -327,6 +327,7 @@ struct uart_amba_port {
 	char			type[12];
 	ktime_t			rs485_tx_drain_interval; /* nano */
 	enum pl011_rs485_tx_state	rs485_tx_state;
+	bool			rs485_break;
 	struct hrtimer		trigger_start_tx;
 	struct hrtimer		trigger_stop_tx;
 	bool			console_line_ended;
@@ -1280,6 +1281,11 @@ static inline bool pl011_dma_rx_running(struct uart_amba_port *uap)
 	return uap->using_rx_dma && uap->dmarx.running;
 }
 
+static inline bool pl011_dma_tx_queued(struct uart_amba_port *uap)
+{
+	return uap->dmatx.queued;
+}
+
 #else
 /* Blank functions if the DMA engine is not available */
 static inline void pl011_dma_remove(struct uart_amba_port *uap)
@@ -1331,6 +1337,11 @@ static inline bool pl011_dma_rx_running(struct uart_amba_port *uap)
 	return false;
 }
 
+static inline bool pl011_dma_tx_queued(struct uart_amba_port *uap)
+{
+	return false;
+}
+
 #define pl011_dma_flush_buffer	NULL
 #endif
 
@@ -1358,6 +1369,10 @@ static void pl011_rs485_tx_stop(struct uart_amba_port *uap)
 {
 	struct uart_port *port = &uap->port;
 
+	/* pl011_break_ctl() stops the transmission when the break ends */
+	if (uap->rs485_break)
+		return;
+
 	if (uap->rs485_tx_state == SEND)
 		uap->rs485_tx_state = WAIT_AFTER_SEND;
 
@@ -1480,7 +1495,9 @@ static enum hrtimer_restart pl011_trigger_start_tx(struct hrtimer *t)
 	uart_port_lock_irqsave(&uap->port, &flags);
 	if (uap->rs485_tx_state == WAIT_AFTER_RTS) {
 		uap->rs485_tx_state = SEND;
-		pl011_start_tx(&uap->port);
+		/* A break can arm the timer while TX is stopped */
+		if (!uart_tx_stopped(&uap->port))
+			pl011_start_tx(&uap->port);
 	}
 	uart_port_unlock_irqrestore(&uap->port, flags);
 
@@ -1773,16 +1790,60 @@ static void pl011_break_ctl(struct uart_port *port, int break_state)
 {
 	struct uart_amba_port *uap =
 	    container_of(port, struct uart_amba_port, port);
+	struct tty_port *tport = &port->state->port;
+	bool rs485 = port->rs485.flags & SER_RS485_ENABLED;
 	unsigned long flags;
 	unsigned int lcr_h;
 
 	uart_port_lock_irqsave(&uap->port, &flags);
+
+	/*
+	 * In RS485 mode the transceiver only drives the bus while
+	 * transmitting. Treat a break as a transmission.
+	 */
+	if (rs485 && break_state == -1 && !uap->rs485_break) {
+		uap->rs485_break = true;
+
+		/* Pending data already enabled the transceiver */
+		if (uap->rs485_tx_state != SEND &&
+		    uap->rs485_tx_state != WAIT_AFTER_RTS)
+			pl011_rs485_tx_start(uap);
+
+		/*
+		 * Wait out delay_rts_before_send before starting the break.
+		 * The state stays WAIT_AFTER_RTS, so the TX path behaves as
+		 * without a break. Start it here if trigger_start_tx is late.
+		 */
+		if (uap->rs485_tx_state == WAIT_AFTER_RTS) {
+			uart_port_unlock_irqrestore(&uap->port, flags);
+			msleep(port->rs485.delay_rts_before_send);
+			uart_port_lock_irqsave(&uap->port, &flags);
+
+			if (uap->rs485_tx_state == WAIT_AFTER_RTS) {
+				hrtimer_try_to_cancel(&uap->trigger_start_tx);
+				uap->rs485_tx_state = SEND;
+				if (!uart_tx_stopped(port))
+					pl011_start_tx(port);
+			}
+		}
+	}
+
 	lcr_h = pl011_read(uap, REG_LCRH_TX);
 	if (break_state == -1)
 		lcr_h |= UART01x_LCRH_BRK;
 	else
 		lcr_h &= ~UART01x_LCRH_BRK;
 	pl011_write(lcr_h, uap, REG_LCRH_TX);
+
+	if (break_state == 0 && uap->rs485_break) {
+		uap->rs485_break = false;
+		/* An active TX path stops the transmission when it is done */
+		if (rs485 && (uart_tx_stopped(port) ||
+			      (!pl011_dma_tx_queued(uap) &&
+			       kfifo_is_empty(&tport->xmit_fifo))))
+			pl011_rs485_tx_stop(uap);
+	}
+
 	uart_port_unlock_irqrestore(&uap->port, flags);
 }
 
@@ -2103,6 +2164,7 @@ static void pl011_shutdown(struct uart_port *port)
 	hrtimer_cancel(&uap->trigger_stop_tx);
 
 	uart_port_lock_irq(port);
+	uap->rs485_break = false;
 	if (uap->rs485_tx_state != OFF)
 		pl011_rs485_tx_stop_now(uap);
 	uart_port_unlock_irq(port);
@@ -2399,6 +2461,7 @@ static int pl011_rs485_config(struct uart_port *port, struct ktermios *termios,
 	struct uart_amba_port *uap =
 		container_of(port, struct uart_amba_port, port);
 
+	uap->rs485_break = false;
 	if ((port->rs485.flags & SER_RS485_ENABLED) &&
 	    !(rs485->flags & SER_RS485_ENABLED)) {
 		bool tx_pending = uap->rs485_tx_state == WAIT_AFTER_RTS;
-- 
2.53.0

