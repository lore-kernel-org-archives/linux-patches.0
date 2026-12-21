Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874111;
	b=H9x3QO6fsMKygvU75CYCNYJO/enDaQZhAAo9GxmTG/qWqMIcc0p27fIcu3DvmrVZqUZ8
	 zMfXZLCpGqcSzEBV+SEItRTgUMrJqw82QB8ROMcgUStvty4wmEY7B4MHJUcDEj6Nx35Gf
	 orYAzYEkTizuNu5hHn3wtBeiyTK1ET/v9dL7R3IYggRuCeDLeh2EMMAJLAWuUB9Qo5Pno
	 HcdSSd1isQzd+KJYstidc0dLdRLRObAhz1RdSyNklgSFgAgZfuhhJaRL27IdwtP66IWXi
	 QURnldg9wMRNyk5UHJtYMqhoSVybZqAFEsLAQTyk70qop1Db7ImXAWkJHhvdzGACe5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QS0QY0/RmkF8qTrDNnGBc7mcONvTeeK2Om0tykQlXwU=;
	b=iWjftu1E9OoDu2qafBMh1rY7yFfxOveNYvssm6gG4FZ5GNxnp6GJOxOR+Vi7w/sicygg
	 g157Dyz+FeLUOXSk5jVuMoHTevXzzLrMfhCTGEbbD2KmWFABY2y0xZZGkZOYr6NKC9cVY
	 9xmiIPsr8kL5hzFZ0gBms/+X4wy4Axb4Bd6Zk2epcbK+81xglA91r+3hBROsf+TYlSQTZ
	 TblQJ6VPQRIaibXQDF7eUaklqgAOQjeWIPgkAlRKOd/TGLwzWmNxRcS8s+NrrzREd+Q6H
	 V/0UNwTKjifXKGI/RvciPgx1RMdfaDkmaeJU+130pnKMAIn8ezUeE52WAxG5MWk7vCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b9/gymU3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9BC60A44FE;
	Mon, 21 Dec 2026 17:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9/gymU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F171F000DC;
	Mon, 21 Dec 2026 17:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874111;
	bh=QS0QY0/RmkF8qTrDNnGBc7mcONvTeeK2Om0tykQlXwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b9/gymU3A0MAS1EKolMbioKImX/7IElLM3l3eramyQWNUp6Wq7iXx8d6Ut36/KP+H
	 nPfSYkDringQjAaHtr3YPYC5tF+Z/QLnU2FqZa2pY0R69F9kiQljq0HaqSeDLjcwK2
	 fb8DNtQOw1zvW3xBgzeYuSZO9YkA/4QOG6x99O1BUruJPQWSV+iwjSRk9Vnd4V4lg6
	 9OgOt0cHc+BUvha7wHOW/UAfR/CyIIo/Xop2Xs1u3PlENU7TJzlVlkyhkd0/HuEGdi
	 aqJjr0c0R0Hc+8qNCUGgJO/9p/X02UYLwGAgVzcsNAL2rZQvSP4mJRqxpfVXyrEL9Z
	 yxGjtMDFsXTkQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] Bluetooth: L2CAP: make concurrent l2cap_set_timer() refcounting safe
Date: Mon, 21 Dec 2026 11:56:41 -0500
Message-ID: <20261221171316.1184659-486-sashal@kernel.org>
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

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit aba67d585b993a5a2d6c93181bd2ec50a25cf4c7 ]

Since l2cap_set_timer() does not check return value of
schedule_delayed_work(), two concurrent calls may result to l2cap_chan
refcount leak.

Change the refcounting by using mod_delayed_work() and checking its
return value.

Code paths aside from l2cap_chan_busy() hold chan->lock, so this has
little correctness impact.

Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES for 7.3.y.** It fixes a real but narrow refcount
leak in a path userspace can reach. The change is four lines, applies
cleanly to v7.3.6 with no prerequisites, and the rest of its series is
already here.

## Phase 1: Commit message

- **1.1 Subject.** "Bluetooth: L2CAP:", verb "make … safe". It hardens
  timer refcounting against concurrent callers.
- **1.2 Tags.** Author SoB is Pauli Virtanen. Committer SoB is Luiz
  Augusto von Dentz, the Bluetooth maintainer. There are no Reported-by,
  Tested-by, Reviewed-by, Fixes, Link or Cc: stable tags.
- **1.3 Body.** `l2cap_set_timer()` ignores the return value of
  `schedule_delayed_work()`. Two concurrent calls can each take a
  channel reference while only one work item ends up queued, so one
  reference leaks. The author says every caller except
  `l2cap_chan_busy()` holds `chan->lock`, so the impact is small. No
  symptom, stack trace or version is mentioned.
- **1.4 Hidden fix?** Yes. This is a refcount-leak fix written up as a
  safety improvement.

## Phase 2: Diff

- **2.1 Scope.** One file, `include/net/bluetooth/l2cap.h`, +4/−5, only
  in the inline `l2cap_set_timer()`. A single-function surgical change.
- **2.2 Before and after.**
  - Before: `if (!cancel_delayed_work(work)) hold(chan);
    schedule_delayed_work(work, timeout);`. Cancel and schedule are two
    separate steps.
    - If two callers both see "not pending", both take a reference, but
      the second `schedule_delayed_work()` returns false. That leaves 2
      references for 1 queued work, which is a leak.
    - The same happens if one caller's cancel succeeds (it keeps the old
      reference) while the other's cancel fails (it takes a new one).
  - After: take the reference first, then call `mod_delayed_work()`. If
    it returns true, the work was already pending and already owned a
    reference, so the new one is dropped. `mod_delayed_work()` grabs the
    pending bit and requeues as one step (`work_grab_pending` with
    interrupts disabled), so concurrent callers keep exactly one
    reference per queued work.
- **2.3 Bug class.** Reference counting: an extra `l2cap_chan_hold()`
  with no matching put, so the channel is never freed.
- **2.4 Fix quality.** Obviously correct. `l2cap_clear_timer()` already
  uses the same "hold per queued instance" rule.
  - The workqueue is unchanged: in this tree `schedule_delayed_work()`
    already queues on `system_percpu_wq`.
  - Disabled work behaves the same as before. Channel timers are never
    disabled anyway; `disable_delayed_work_sync` is only used on the
    conn timers, at l2cap_core.c:1886-1887.
  - No new locking. Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame.** The hold/cancel/schedule logic comes from c2ec9c1bbd17,
  371fd8356325, 17cd3f374be6 and 6f74b6f36fc0 (2011-2012, around v3.3).
  The pattern has been in every tree since.
- **3.2 Fixes tag.** None, so there is nothing to follow.
- **3.3 Series.** This is patch 14/16 of "Bluetooth: L2CAP: fix and
  annotate l2cap_conn::chan_l locking". Upstream it is aba67d585b993.
  - Nine series members are already in v7.3.6: patches 01–04, 06, 07
    (878dd63b2828), 08, 11 and 16.
  - Patches 10 and 15 are absent, and 05/09/12/13 were not checked.
    Patch 14 does not depend on any of them; it only touches the inline
    helper.
- **3.4 Author.** Regular Bluetooth contributor with many L2CAP locking
  fixes in this cycle; the maintainer applied it.
- **3.5 Dependencies.** `system_percpu_wq` exists in this tree
  (workqueue.h:466). `git apply --check` succeeds cleanly on v7.3.6.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` finds https://patch.msgid.link/c7b6bea07c6617
  1e17ead1faeec6a9b07d307e00.1788013041.git.pav@iki.fi. There is a
  single revision (v1).
  - The only replies are BlueZ CI (build, sparse and l2cap-tester pass;
    checkpatch notes are on other patches), the patchwork applied
    notice, and a maintainer note about conflicts in other patches.
  - No NAKs and no comments on patch 14.
- **4.2 Reviewers.** Sent to linux-bluetooth and applied by the
  maintainer. No explicit Reviewed-by.
- **4.3 Bug report.** None. The cover letter says the bugs were found by
  adding context-analysis lock annotations.
- **4.4 Series.** See 3.3. Patch 14 stands alone.
- **4.5 Stable list.** A `lei` search for `l2cap_set_timer` finds only
  this patch and a 2012 jiffies fix. No stable discussion.

## Phase 5: Code semantics

- **5.1 Function.** `l2cap_set_timer()`, reached through
  `__set_chan_timer`, `__set_ack_timer`, `__set_retrans_timer` and
  `__set_monitor_timer`. About 30 call sites in l2cap_core.c, plus
  l2cap_sock.c:1605.
- **5.2 Unlocked caller.** Verified: `l2cap_sock_recvmsg()` holds only
  `lock_sock` and calls `l2cap_chan_busy(pi->chan, 0)` at
  l2cap_sock.c:1347.
  - That calls `l2cap_tx(LOCAL_BUSY_CLEAR)`. If `CONN_RNR_SENT` is set,
    it calls `__set_monitor_timer()` without `chan->lock`
    (l2cap_core.c:2917-2933 and 2985-2998).
  - Mainline still has this unlocked call.
- **5.3 Racing callers.** These hold `chan->lock` and can set the same
  timers concurrently:
  - `l2cap_monitor_timeout()` takes the lock and drives `MONITOR_TO`,
    which calls `__set_monitor_timer`.
  - Receive-path `RECV_FBIT` handling calls `__set_retrans_timer`.
- **5.4 Reachability.** Requires an ERTM channel, the local-busy state
  (socket receive buffer was full), a userspace `recvmsg()`, and
  incoming frames or a timer expiring at the same moment. A local
  process can trigger it; the timing window is narrow.
- **5.5 Similar patterns.** `l2cap_clear_timer()` already conditions its
  put on the `cancel_delayed_work()` return value. Only the set side was
  unsafe.

## Phase 6: This tree

- **6.1** The tree is v7.3.6 (Makefile 7.3.6). The buggy code is present
  at l2cap.h:844-856.
- **6.2** Clean apply verified. Mainline's version is identical to the
  patch, with no later changes.
- **6.3** No other fix for this race is present, and mainline has no
  follow-up fixing aba67d585b993.

## Phase 7: Subsystem

- **7.1** Bluetooth L2CAP is IMPORTANT: it is used widely on laptops,
  phones and embedded devices. ERTM users include classic profiles such
  as OBEX/GOEP over L2CAP; that profile list is from memory, not
  verified.
- **7.2** The subsystem is very active, with heavy locking-fix churn
  this cycle, much of it already in 7.3.y.

## Phase 8: Impact and risk

- **8.1 Affected users.** Bluetooth users with ERTM channels.
- **8.2 Trigger.** A race between userspace `recvmsg()` clearing local
  busy and the locked receive or timer paths. It is rare, can be driven
  by an unprivileged local socket user, and depends on timing.
- **8.3 Failure mode.** An `l2cap_chan` reference leaks and the channel
  is never released. That is a memory/resource leak per hit, not a
  crash. Severity is LOW-MEDIUM.
- **8.4 Risk vs. benefit.** Benefit is low-moderate: it closes a real
  refcount leak on a userspace-reachable path. Risk is very low: a four-
  line inline change using standard workqueue semantics. The balance
  favours backporting.

## Phase 9: Synthesis

**For:**
- A verified unlocked concurrent caller exists in this tree, so the
  refcount bug is real.
- The fix is tiny, obviously correct, maintainer-applied and CI-tested.
- No dependencies, clean apply, and the code has been there since around
  v3.3.
- The rest of the series is already in 7.3.6.

**Against:**
- The author says it has "little correctness impact".
- There is no report or reproducer.
- The worst outcome is a leak, not a crash.

**Unresolved:** how often this happens in practice is unknown.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (CI l2cap-tester; in mainline
since Sept 2026) |
| 2. Fixes a real bug | PASS (verified unlocked caller) |
| 3. Important issue | PASS, marginally (refcount leak) |
| 4. Small and contained | PASS (+4/−5, one function) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (`git apply --check`) |

**Exception categories:** none.

**Decision:** the fix is small and safe, has no dependencies, and closes
a real refcount leak in a path userspace can reach. It also keeps 7.3.y
consistent with the rest of this series, which is already here.

## Verification

- [Phase 1] Read the upstream commit aba67d585b993 via `git show`: tags
  are the two SoBs only.
- [Phase 2] Diff is +4/−5 in `l2cap_set_timer()`. Confirmed
  `schedule_delayed_work()` uses `system_percpu_wq` in this tree
  (workqueue.h:857).
- [Phase 3] `git blame` puts the code in 2011-2012 (c2ec9c1bbd17,
  17cd3f374be6, 371fd8356325, 6f74b6f36fc0).
- [Phase 3] Subject search over v7.3..HEAD: nine of the eleven series
  patches checked are present (07/16 is 878dd63b2828). Patches 10 and 15
  are absent.
- [Phase 3] `git apply --check` of the format-patch succeeds on v7.3.6.
- [Phase 4] `b4 dig` and the saved thread: single v1, patch 14/16, no
  reviewer comments or NAKs, CI passed (including l2cap-tester), applied
  to bluetooth-next by Luiz.
- [Phase 4] `lei` lore search for `l2cap_set_timer`: no stable requests
  or related reports.
- [Phase 5] Verified `l2cap_sock_recvmsg()` calls `l2cap_chan_busy(…,
  0)` under `lock_sock` only. Verified `l2cap_tx` LOCAL_BUSY_CLEAR calls
  `__set_monitor_timer()`. Verified `l2cap_monitor_timeout()` takes
  `chan->lock`.
- [Phase 5] Channel timers are never disabled; only the conn timers use
  `disable_delayed_work_sync`.
- [Phase 6] Mainline `l2cap_set_timer()` matches the patch, and there is
  no follow-up fix.
- UNVERIFIED: what else a leaked `l2cap_chan` keeps alive (for example
  its membership in the global channel list).
- UNVERIFIED: how often the race happens in practice; no reports were
  found.

**YES**

 include/net/bluetooth/l2cap.h | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 9dc7fc5b2a275..84d024900385d 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -853,12 +853,11 @@ static inline void l2cap_set_timer(struct l2cap_chan *chan,
 	BT_DBG("chan %p state %s timeout %ld", chan,
 	       state_to_string(chan->state), timeout);
 
-	/* If delayed work cancelled do not hold(chan)
-	   since it is already done with previous set_timer */
-	if (!cancel_delayed_work(work))
-		l2cap_chan_hold(chan);
+	l2cap_chan_hold(chan);
 
-	schedule_delayed_work(work, timeout);
+	/* put(chan) if timer was already queued so it already has a ref */
+	if (mod_delayed_work(system_percpu_wq, work, timeout))
+		l2cap_chan_put(chan);
 }
 
 static inline bool l2cap_clear_timer(struct l2cap_chan *chan,
-- 
2.53.0

