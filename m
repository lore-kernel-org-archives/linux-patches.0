Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873734;
	b=enhTTFe1ZipjgARAY9af222Vc3wjnzshBqNs2W1B9lIxP9pdRxMXaqmEznXDc9IRy7hR
	 n7DqYwBGb7c95McZv4BYLfnCZVWPlMVJXJm9LdxVqnXft5Z6U6u69AXBSjXIjzapP8p4k
	 bFm0X63STvhNtZ67xx7psbQbiG/uxVdNnml393KXrx9S2YMQg+qxsjzqhC0O1DV3lJN0x
	 KWwHfZ6xtLwxijeGh2WrLpgVdSIVcBPez21pEV/AD8AQgApj7QNFHo6mA1n7jm5bUReng
	 3ARHSSNfSv9QpeTozfVsSlZnFjo2fjBYTINeuUAKaDJXgbC/+NdqCL2EBDztfqryKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jWfVOJ3Xp7+Isku2elxHjIJugBDcBbvLgeGwWmF4iYg=;
	b=hNPZWWgfiZpnrhzO5h+NRp9zUvwvt4iiPCSVr/eKX28dxzJ+JBdEiVhcExlVhnIED1+5
	 uJfCbV7R1m4dSZaRnJ7+gYKsHXBJeHfQ5pjPawzztkz3dVw4hMWwycfdCLFmGu0ekx3Js
	 DnkSIvJ4Y23B/cZkLDgxiJyI0z87T1fKuq7ytmxnqbUHyOiEiyTck+ito01hkydyuS/cn
	 i9Xik1fnQ80o2hh1eY/XcZnX9IFUe94bFGSNmeNVOwwK6aSSmKppMsrphw8VkFzdI23VK
	 33jcyaZRTIbgX6/2NdacA1WJQRzXrdXbtYKqMrgzgX8OFBJk9Jcbl+YIASza/hY8Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l52KIu+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D2260AE6FE;
	Mon, 21 Dec 2026 17:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l52KIu+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3EB1F00AE8;
	Mon, 21 Dec 2026 17:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873733;
	bh=jWfVOJ3Xp7+Isku2elxHjIJugBDcBbvLgeGwWmF4iYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l52KIu+autW4PsC3ZObZJSLg3LV7QJkYz1wuYUOImPkpMsVBhlK7A+DboSXb+TR56
	 ovHH4F79AR/TrGqWaRPfVu0sE9cF6YeyIm7xXY7rO6+r+usmnskZqGBexSpiRNge92
	 mR1GhFi57/gpj5qUiGkffJT82v/27jzhmpnG1BqkSqN5Mp1TfwdP1t6iUaVlgA1w77
	 e3zs9A0po84/v2NxpUwDdNK93Wf+slpo2OZ4qwHQzNR1m/aH/3L/tW34THd60JawBz
	 mMUcxE1xMRMzVM1pmEjoMiz4P/7lWdxCAy01LT6VTcojNYqjBnchww7L2Yzx/TSZFg
	 QMthx4+KXK0vQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Beleswar Padhi <b-padhi@ti.com>,
	Andrew Davis <afd@ti.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] mailbox: ti-msgmgr: Do not report rx poll timeout as a send failure
Date: Mon, 21 Dec 2026 11:53:28 -0500
Message-ID: <20261221171316.1184659-293-sashal@kernel.org>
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

From: Beleswar Padhi <b-padhi@ti.com>

[ Upstream commit bbf7f0d6162fc68af1fc0c7ad1c5e35a3e64010a ]

In polled rx mode, used from system suspend until resume,
ti_msgmgr_send_data() writes the message to the tx queue and then
waits for the response. If no response arrives in time it returns
the poll error.

The mailbox core treats a ->send_data() error as a send failure.
So, it leaves the message queued without making it the active request,
and mbox_send_message() still returns success. The message is then
submitted again on the next tx_tick() or mbox_send_message(), after the
client has probably timed out and moved on. So, the firmware receives
the same message twice, and later requests are sent late and can have
responses matched to the wrong request.

The message has already been transmitted at this point, so return 0
and only log the missing response. The client detects this case with
its own response timeout anyways.

Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
Acked-by: Andrew Davis <afd@ti.com>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "mailbox: ti-msgmgr: Do not report rx poll timeout
as a send failure" for v7.3.6

The answer is YES. The fix is small and applies cleanly to v7.3.6, and
it closes a real bug in the TI K3/Keystone mailbox that has been present
since v5.18. Before the fix, a single missed firmware response during
suspend could leave every later TI SCI request permanently one message
behind.

## Phase 1: Commit message

**Step 1.1.** The subsystem is `mailbox: ti-msgmgr:`. The action is "Do
not report…", which means it stops wrong error reporting. The stated
intent is that an rx poll timeout should no longer be reported as a send
failure, because that causes the message to be sent again.
Record: [mailbox/ti-msgmgr] [do not report] [poll timeout causes re-send
and a desynced queue]

**Step 1.2.** Tags:
- Signed-off-by: Beleswar Padhi (TI)
- Acked-by: Andrew Davis (TI, a regular reviewer of TI K3 code)
- Signed-off-by: Jassi Brar (mailbox maintainer)
- There is no Fixes:, Reported-by:, Tested-by: or Link: tag.

Record: maintainer-applied and acked by a TI reviewer; no reporter, so
it was found by code inspection.

**Step 1.3.** The commit describes this sequence:
1. In polled rx mode (from suspend until resume), `send_data()` returns
   the poll error.
2. The mailbox core treats that as a failed send. The message stays
   queued, but `mbox_send_message()` still returns success.
3. The message is sent again on the next `tx_tick()`.
4. The firmware sees duplicates, later requests go out late, and
   responses can be matched to the wrong request.

Record: a duplicate transmit plus a queue that stays one message behind,
leading to responses landing on the wrong request.

**Step 1.4.** This is an explicit bug fix, not hidden.
Record: a real fix with a clear mechanism.

## Phase 2: Diff analysis

**Step 2.1.** One file changes, `drivers/mailbox/ti-msgmgr.c`, with 15
lines added and 3 removed. Most of the added lines are a comment. The
only function touched is `ti_msgmgr_send_data()`.
Record: single-file, surgical.

**Step 2.2.**
- **Before:** in polled mode, the poll result (`-ETIMEDOUT`) was
  returned from `send_data`.
- **After:** a timeout is only logged with `dev_err`, and the function
  returns 0. Only the polled-mode exit path changes. Earlier returns
  (`-EINVAL`, the error-queue return) are untouched.

**Step 2.3.** This is a logic fix in how the driver talks to the mailbox
core.

I verified the core behaviour in this tree:
- In `msg_submit()` (`drivers/mailbox/mailbox.c:70-74`), only `!err`
  sets `active_req` and decrements `msg_count`.
- `mbox_send_message()` returns `t` (the queue index), not the
  `send_data` error (`mailbox.c:281-307`).
- TI SCI sets `cl->tx_block = false` and `knows_txdone = true`
  (`ti_sci.c:4152-4154`). It waits on its own completion and then calls
  `mbox_client_txdone()` (`ti_sci.c:458`).

That `txdone` call runs `tx_tick()`, which calls `msg_submit()` again
and re-sends the stale message A. A then becomes `active_req`, and
because the `tx_tick` caller had captured `MBOX_NO_MSG`, nothing ever
clears it.

Each later request B is queued behind A and is only sent after B's own
timeout. The pattern is permanent: every request after that sees the
previous request's response.

TI SCI reuses xfer slots through `find_first_zero_bit()`
(`ti_sci.c:344`) and matches responses only by `hdr->seq`
(`ti_sci.c:262-273`). So a late response can complete a different
request that reused the same slot. That confirms the "wrong request"
claim.

**Step 2.4.** The fix is obviously correct, because the message really
was written to the hardware before the poll. TI SCI still detects the
missing response through its own timeout (`ti_sci.c:432-450`). The only
behaviour change is that the core now accepts the message as sent, which
is the truth. Regression risk is very low.

## Phase 3: Git history

**Step 3.1.** `git blame` shows the polled-mode return lines (`ti-
msgmgr.c:454-459`) come from df227dc8a68d8, "Operate mailbox in polled
mode during system suspend" (Dave Gerlach, 2022). That commit merged for
v5.18.
Record: the bug has been present since v5.18 and is in this tree.

**Step 3.2.** There is no Fixes: tag. The effective origin is
df227dc8a68d8, which is present here.

**Step 3.3.** This is patch 1/2 of the series "Fixes for polled rx and
trailing bytes". Patch 2/2 (645ae2edd5597) is already in this tree as
3a443fe1b9814, backported to 7.3.y. The cover letter says the two are
independent.

**Step 3.4.** The author is a TI engineer and found this while
refactoring the TI SCI client. The patch went through the mailbox
maintainer.

**Step 3.5.** There are no dependencies. Every symbol it uses (`dev`,
`qinst->name`, `ti_msgmgr_queue_rx_poll_timeout`) exists in this tree.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig -a` shows v1 (Sep 30) and v3 (Oct 1), message ID
20260930200158.174118-2-b-padhi@ti.com. Patch 1/2 is identical in v1 and
v3; the revisions only changed patch 2/2 (memcpy for endianness, then
adding the Fixes: tag). The applied version is the latest.

**Step 4.2.** Andrew Davis acked both patches. Jassi Brar applied them
to mailbox/for-next on Oct 11. The patches were boot-tested on all TI K3
SoCs and K2G EVMs.

**Step 4.3.** There is no bug report; the problem was found by code
inspection.

**Step 4.4.** The companion patch is already backported, and the series
is stated to be independent.

**Step 4.5.** Two lei searches of lore for stable-list discussion found
nothing. These searches look unreliable, since they also missed the
known patch posting. Treat this as UNVERIFIED.

## Phase 5: Semantics

**Step 5.1.** The only function changed is `ti_msgmgr_send_data()`.

**Step 5.2.** It is called as `->send_data` through `msg_submit()`, from
both `mbox_send_message()` and `tx_tick()`. The only client of
`ti_msgmgr_message` is `drivers/firmware/ti_sci.c`.

**Step 5.3.** Callees are `ti_msgmgr_queue_rx_poll_timeout()` (a
`readl_poll_timeout_atomic` on queue state, then rx dispatch) and
`dev_err`.

**Step 5.4.** The path runs: system suspend → `ti_msgmgr_suspend` sets
polled mode → TI SCI calls from late suspend, noirq, genpd, or clock
code → `ti_sci_do_xfer` → `mbox_send_message` → `send_data`. Every K3
suspend/resume cycle goes through this. A timeout needs the firmware to
stay silent for `max_rx_timeout_ms` (1 s on K2G, 10 s on AM654-class).

**Step 5.5.** The idle-mode path already returns 0 after the write, so
this change makes the polled path consistent with it.

## Phase 6: Local tree

**Step 6.1.** The tree is v7.3.6, and the buggy code is present at `ti-
msgmgr.c:454-459`.

**Step 6.2.** `git apply --check` succeeds with a 6-line offset. The
offset comes from the trailing-bytes backport already in the tree.

**Step 6.3.** Since v7.3, the only related change to `ti-msgmgr.c`,
`mailbox.c` or `ti_sci.c` is 3a443fe1b9814 (patch 2/2). There is no
earlier fix for this bug.

## Phase 7: Subsystem

**Step 7.1.** The subsystem is a platform mailbox driver used by TI K3
and Keystone SoCs (AM62x, AM64x, J7 family, K2G). TI SCI drives clocks,
power domains and resources through it, so on those platforms it is
critical to system function.
Record: PERIPHERAL in user population, IMPORTANT on those platforms.

**Step 7.2.** The driver itself is mature and sees little churn.

## Phase 8: Impact and risk

**Step 8.1.** Affected users are those on TI K3/Keystone SoCs who use
system suspend. These are embedded and industrial systems that commonly
run stable kernels.

**Step 8.2.** The trigger is a single firmware response timeout while in
polled mode. It is uncommon, but once it happens the corruption lasts
until reboot. It cannot be triggered by an unprivileged user.

**Step 8.3.** The failure mode is that the firmware gets duplicate
commands. After that, every later TI SCI request is delayed by one
message and can be completed with the previous request's response data.
The result is wrong clock and power state and failed device operations
after resume.
Record: severity HIGH. A transient timeout becomes permanent breakage of
firmware communication.

**Step 8.4.** Benefit is moderate to high for affected users. Risk is
very low: a return-value change on one error path, with a log line
added.

## Phase 9: Synthesis

**For backporting:**
- The bug mechanism is real and I checked it against this tree's
  `mailbox.c` and `ti_sci.c`.
- A one-off error turns into a lasting request/response mismatch with
  the firmware.
- The fix is tiny, obviously correct, acked, applied by the maintainer,
  and tested on K3 and K2G.
- It applies cleanly, the bug is present since v5.18, and patch 2/2 of
  the same series is already in this tree.

**Against backporting:**
- No user report; it was found by code inspection.
- The trigger needs a firmware timeout during suspend, which is
  uncommon.

**Unresolved:** whether the stable list discussed it (the lore search
was inconclusive).

**Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (code check, K3/K2G testing) |
| 2 | Fixes a real bug | PASS (verified mechanism) |
| 3 | Important issue | PASS (lasting firmware-communication corruption,
wrong responses) |
| 4 | Small and contained | PASS (3 functional lines plus a comment) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to the local tree | PASS (`git apply --check` succeeds,
offset 6) |

**Step 9.3.** No exception category applies; it qualifies as an ordinary
bug fix.

## Verification
- [Phase 1] Parsed tags: Acked-by Andrew Davis, SoB Jassi Brar; no
  Fixes:, Reported-by: or Link:.
- [Phase 2] Read `ti_msgmgr_send_data()` in the tree; the poll result is
  returned at line 459.
- [Phase 2] `mailbox.c:70-74`: `send_data` error leaves the message
  queued and `active_req` unset. `mbox_send_message` returns `t` (lines
  281-307). `tx_tick` calls `msg_submit` (lines 84-104).
- [Phase 2] `ti_sci.c:4152-4154` (`tx_block=false`, `knows_txdone`),
  `426-458` (own timeout plus `mbox_client_txdone`), `262-273` (seq-only
  matching), `344` (`find_first_zero_bit` slot reuse).
- [Phase 3] `git blame`: lines from df227dc8a68d8 (2022); `git describe
  --contains` gives core-urgent-2022-04-03, so v5.18.
- [Phase 3] The upstream commit is bbf7f0d6162fc in `linux-next/stable`
  (v7.4-rc2); 645ae2edd5597 is already in the tree as 3a443fe1b9814.
- [Phase 3] `git log v7.3..HEAD` on the three files shows only
  3a443fe1b9814. No follow-up that references bbf7f0d6162f is in linux-
  next.
- [Phase 4] `b4 dig -a`: v1 and v3, patch 1/2 unchanged. Thread read via
  lei: Andrew Davis acked v3, Jassi applied it Oct 11, no objections, no
  stable nomination.
- [Phase 5] `git grep`: `ti_sci.c` is the only `ti_msgmgr_message` user.
- [Phase 6] `git describe HEAD` = v7.3.6; `git apply --check` succeeds
  (hunk at 451, offset 6).
- UNVERIFIED: stable-list discussion (the lore searches returned no
  matches, even for the known patch).
- UNVERIFIED: how often firmware timeouts really happen during suspend
  in the field.

**YES**

 drivers/mailbox/ti-msgmgr.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index fb3f7e41ac36b..e04b7f721ac8e 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -451,12 +451,24 @@ static int ti_msgmgr_send_data(struct mbox_chan *chan, void *data)
 		data_reg += sizeof(u32);
 	}
 
-	/* If we are in polled mode, wait for a response before proceeding */
-	if (ti_msgmgr_chan_has_polled_queue_rx(message->chan_rx))
+	/*
+	 * If we are in polled mode, wait for a response before proceeding.
+	 *
+	 * The message has already been transmitted at this point, so do not
+	 * report a missing response as a send failure. Doing so would make
+	 * the mailbox core keep the message queued and submit it again later,
+	 * after the client has possibly given up on it. The client detects the
+	 * missing response by itself timing out.
+	 */
+	if (ti_msgmgr_chan_has_polled_queue_rx(message->chan_rx)) {
 		ret = ti_msgmgr_queue_rx_poll_timeout(message->chan_rx,
 						      message->timeout_rx_ms * 1000);
+		if (ret)
+			dev_err(dev, "Queue %s timed out waiting for response: %d\n",
+				qinst->name, ret);
+	}
 
-	return ret;
+	return 0;
 }
 
 /**
-- 
2.53.0

