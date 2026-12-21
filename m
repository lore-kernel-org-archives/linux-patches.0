Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873892;
	b=iD/0dT0YY3XcFmlrglSuwmc8oKlhuA6WdGvKMY5aMtp20VYC5FAUyU7YaH1EU9h16BFF
	 XIpfTf320wWXMvKRokIrDiBPJQs7+fVJxZfpcvlOod5nOhp/25a8+zJ+BgrPmLbQDwCza
	 ZCHJxEIzZPBAoCLG1TRRQgKJEzN/KPIJz6aPgjv4RHXq/OHfbVV+fL773aPHf8wP5Kbp2
	 Y8+Wyc2PROh0ZWEvjuJPjeAgg/b9Aa9Q2jIPxWyk4Eb9kT3k6sVjwRY+DmMVsge4gefCp
	 awCu05S8YxfI947648kNmP1BACERefGyCnUa97qQt3pqYcP1zizVMnCQQQTriZwfgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EGPIzIUk0ihSflvd3MgGJ+asChC+z9P3VEDbkorerqw=;
	b=V0ocyTwEoYoQSYROsil+wl1SYa6njZb6wnw9w2LAdXE+NKL3cBsmQFsIzrmjJagTfpK5
	 Iuq66eq+FmrMq02yQv3DeljUzTWUxwa/bfyX6gVIMYa8kl2WuEYAszpOXhSsxmO4YWkit
	 6l5cmmtwdphW3CalYo3EyIRY1ZOA8lDDVZ+emVGrVUvQS+T84af84HeX+U8Eexwgeq9DO
	 nq/HcdxCXABuiXgJi2akoq+YLmMJPEzZGUw+bn2x59kepU10SqLrZM25vipTYsP1NoYRa
	 8JhIVn8qlgBNX154Kc0UIibX9eiTUtuimY237PzFoS9jAXfIvCuoK2d5GzPNoka9LtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB0Oib1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5597B60C8560;
	Mon, 21 Dec 2026 17:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB0Oib1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1263E1F000DB;
	Mon, 21 Dec 2026 17:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873891;
	bh=EGPIzIUk0ihSflvd3MgGJ+asChC+z9P3VEDbkorerqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KB0Oib1jbzrKUi9L3DC0cNVe5yTcPA8fXtX/9sUHXSI+5fhYl/jT8ODKxpwdxec7g
	 DDkrU4L9+5J7xqvzoX7KcOEeU7n9rOUszvDcpkpMLv4x1ZhMf2O3BDvw8x0AWaUWKw
	 ly7f5C4yHITcSz76glvUAbA8TjYy9m60GuUSWfRAbRIxjXPvjoXxc02gOE4BeVYZEL
	 B3QnRZldKlcnl/1HgKJYT8SF6eyfbkGprCqmtT+VION2ShoU4vbHJoWbRtatdm9WmM
	 gHCCMY0Q2YiPVKiPhojfLUBvMvauzdcuI945MMuqlG8U+5dLbEqfyI501V71W1K2nj
	 D42bhTS22fp+g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>,
	stefanr@s5r6.in-berlin.de,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] firewire: core: consolidate lock scopes for event waiting in dequeue function
Date: Mon, 21 Dec 2026 11:54:51 -0500
Message-ID: <20261221171316.1184659-376-sashal@kernel.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit e64f2d4de1f344b84c0fa0bebf3102a8fac48b33 ]

Current implementation uses the spinlock in the card structure to
serialize accesses to the event list. The dequeue_event() function yields
the CPU while waiting for the condition to become true, but checks the
list without acquiring the spinlock. It acquires the spinlock when
operating the list, however it assumes that the list has at least one
entry.

This can cause problems when multiple threads execute read(2) system calls
concurrently, since the list can become empty after rescheduling but before
the list operation, depending on the scheduling order of the two threads.

Use a wait_event variant that reacquires the lock after being
rescheduled, before checking the condition.

Link: https://lore.kernel.org/r/20260920104745.212753-1-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e64f2d4de1f34` to the checked-out v7.3.6 tree with one
adjustment.** Take `client->lock` across the wait-condition check and
event removal. After the wait succeeds, use `if
(list_empty(&client->event_list))` for the `-ENODEV` branch. At that
point the lock is held, so an empty queue means shutdown satisfied the
wait. This closes the concurrent-read race and lets applications drain
events queued before device removal.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`firewire: core` · `consolidate`.** The stated intent is to
check event availability and remove the event under the same lock. |
| 1.2 | The complete trailers are `Signed-off-by: Takashi Sakamoto
<o-takashi@sakamocchi.jp>` and the [submission link](https://lore.kernel
.org/r/20260920104745.212753-1-o-takashi@sakamocchi.jp). There is no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
stable `Cc` trailer. |
| 1.3 | The author describes concurrent reads observing an available
event before either reader has secured it. The message gives no affected
version, observed crash, or stack trace. It calls the lock a card lock.
The code identifies it precisely as `client->lock`, which protects the
per-open event queue. |
| 1.4 | This is a synchronization fix behind a refactoring-style
subject. The old critical section protects removal but leaves a gap
between determining that an event exists and taking it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/firewire/core-cdev.c`, with **17 additions
and 9 deletions**. Only `dequeue_event()` changes. |
| 2.2 | The single hunk replaces the unlocked wait with
`wait_event_interruptible_lock_irq()`. A reader holds the client lock
while checking the condition, releases it to sleep, reacquires it on
waking, and retains it through removal. Signal and shutdown exits
unlock. The event copy and free occur after unlocking. |
| 2.3 | The old code allows another reader to consume the last event
before removal. `list_first_entry()` requires a nonempty list. Violating
that precondition causes the dequeue path to treat the queue head as
part of an event and operate on it. That is a concrete kernel-memory
correctness bug. |
| 2.4 | The locking change is correct. The submitted hunk also gives
shutdown unconditional priority over queued events. On v7.3.6, those
events remain readable, and `poll()` can report both readable and hung
up. The one-line adjustment preserves that behavior. [Local dequeue
implementation](/home/sasha/linux-cve/drivers/firewire/core-cdev.c:352)
· [Local poll implementation](/home/sasha/linux-
cve/drivers/firewire/core-cdev.c:1966) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `2603bf219e9be` introduced the race by replacing a counting
semaphore with the unlocked queue predicate. It also introduced the rule
allowing queued events to drain on shutdown. It is absent from v2.6.21,
present by v2.6.22-rc1, and an ancestor of this checkout. The first
final release containing it was **v2.6.22**. |
| 3.2 | There is no `Fixes` trailer to follow. Inspection of the
introducing diff established the origin independently. Later blame
entries `2dbd7d7e2327b` and `4f1f91aeca50c` renamed a variable and
converted the removal lock to a scoped guard, respectively. Both
retained the race. |
| 3.3 | The preceding upstream change, `ab2a823af3d4b`, tests the layout
of the bus-reset event structure. It is independent of dequeue locking.
The later client-mutex conversion, `930960ee371ed`, builds on the
candidate and is unnecessary for this backport. |
| 3.4 | Takashi Sakamoto is the listed FireWire subsystem maintainer.
His nearby commits cover FireWire cdev locking, `GET_INFO`, and event-
layout tests. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:10174) |
| 3.5 | The candidate references no prerequisite commit. The client
spinlock, wait queue, and lock-aware wait helper all exist locally. The
fix can stand alone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. It found one
revision, **v1**, dated September 20, 2026. The archived thread contains
the submission and the maintainer’s reply recording application to `for-
next`. Neither message contains an objection, independent test result,
or stable nomination. [Original submission](https://lore.kernel.org/r/20
260920104745.212753-1-o-takashi@sakamocchi.jp) · [Maintainer’s
reply](https://lists.openwall.net/linux-kernel/2026/09/21/160) |
| 4.2 | `b4 dig -w` identified Sakamoto,
`linux1394-devel@lists.sourceforge.net`, and `linux-
kernel@vger.kernel.org`. The maintainer authored the patch. The thread
contains no independent review. |
| 4.3 | The `Link` leads to the patch submission. I found no separate
incident report in the thread. The number of affected users and any
crash observed in the field are unverified. |
| 4.4 | `b4 dig -a` identified a standalone `[PATCH]`. The adjacent
event-layout KUnit change came from a different submission. |
| 4.5 | The stable archive returned “No results found” for the subject
phrase. Broader archive queries encountered HTTP 403 or 503, so prior
stable discussion under another subject remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `dequeue_event()` is the only modified function. |
| 5.2 | Its sole direct caller is `fw_device_op_read()`, the registered
FireWire character-device `.read` operation. `open()` creates one client
per open file description and stores it in `file->private_data`.
Concurrent readers sharing that file reach the same queue. |
| 5.3 | `queue_event()` appends under `client->lock` and wakes the wait
queue. The new wait helper reacquires that same lock before rechecking.
`fw_device_is_shutdown()` reads the atomic device state. The dequeue
path removes an event under the lock, then calls `copy_to_user()` and
`kfree()` outside it. [Queue producer](/home/sasha/linux-
cve/drivers/firewire/core-cdev.c:334) · [Wait helper](/home/sasha/linux-
cve/include/linux/wait.h:1098) |
| 5.4 | The verified path is `read(2)` → `ksys_read()` → `vfs_read()` →
`fw_device_op_read()` → `dequeue_event()`. The VFS file-position lock
does not serialize reads on this character device. [VFS read
dispatch](/home/sasha/linux-cve/fs/read_write.c:572) · [File-position
locking](/home/sasha/linux-cve/fs/file.c:1227) |
| 5.5 | `fw_device_op_poll()` also checks queue availability, but only
to report readiness. Device removal wakes readers without draining their
queues. Together these paths establish why queued events can coexist
with shutdown and remain visible to `poll()`. [Removal
wakeup](/home/sasha/linux-cve/drivers/firewire/core-cdev.c:460) ·
[Device shutdown](/home/sasha/linux-cve/drivers/firewire/core-
device.c:939) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138e`.
This checkout has the unlocked availability check and separately locked
removal. [Affected lines](/home/sasha/linux-cve/drivers/firewire/core-
cdev.c:359) |
| 6.2 | `git apply --check --verbose` passed. I compiled both the
submitted hunk and the adjusted backport as x86-64 `core-cdev.o` objects
against the checkout’s prepared headers. The adjustment addresses
behavior, with no textual conflict to resolve. |
| 6.3 | Path-limited history and direct inspection found no equivalent
dequeue fix in `HEAD`. The local config has FireWire disabled, but the
affected code is present and selectable for builds of this tree. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL.** This is the FireWire character-device interface
used by IEEE 1394 userspace drivers. [Stable ABI
documentation](/home/sasha/linux-cve/Documentation/ABI/stable/firewire-
cdev:6) |
| 7.2 | The subsystem is actively maintained. Recent local history
includes fixes for split-transaction locking, isochronous resource
management, and big-endian source bus ID handling. The dequeue bug
itself dates to the original release of this ABI. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are applications with a readable FireWire device
file on kernels built with `CONFIG_FIREWIRE`. Independently opened files
have separate client queues. |
| 8.2 | The race requires overlapping reads on the same open file
description while the available queue can be exhausted. The read handler
has no capability check, so a caller with device-file access can reach
it without an additional privilege. Its frequency in deployed systems is
unverified. |
| 8.3 | **CRITICAL potential severity.** An empty-list dequeue can
corrupt kernel list state and pass an invalid event pointer into
subsequent processing. The code establishes the invalid operation. An
actual panic or security exploit was not verified. |
| 8.4 | **High benefit for affected users, low backport risk with the
adjustment.** The fix prevents invalid queue operations in a userspace-
reachable path. The remaining critical section ends before the userspace
copy. The submitted hunk’s main regression risk is concrete: it makes
queued events unreadable at shutdown. |

### Phase 9 — Synthesis

**9.1 · Record:** The evidence for backporting is a long-standing
reachable race, a violated list precondition, an existing lock designed
to protect this queue, and a small change that applies and compiles
locally. The evidence against a verbatim cherry-pick is the verified
shutdown behavior change. Independent runtime testing on FireWire
hardware, field incidence, and broader stable-list discussion remain
unverified.

**9.2 · Record:** The stable criteria apply as follows. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **FAIL as submitted.** The shutdown
regression is observable in a focused test. The adjusted form compiled
and matched v7.3.6 in all four modeled queue/shutdown states. Hardware
concurrency testing remains unverified. |
| 2. Fixes a real user-affecting bug | **PASS.** Concurrent reads share
the queue and can invalidate the old availability check. |
| 3. Important issue | **PASS.** Removing from an empty queue can
corrupt kernel memory. |
| 4. Small and contained | **PASS.** One function, 17 additions, 9
deletions. |
| 5. No new feature or API | **PASS.** The adjusted backport uses the
existing wait API and preserves the local read behavior. |
| 6. Applies to this tree | **PASS.** Clean application and successful
object builds against v7.3.6. |

**9.3 · Record:** No exception category applies. This qualifies as a
driver synchronization and memory-correctness fix.

**9.4 · Record:** Backport the locking change to v7.3.6 with the locked
`list_empty()` test. That gives stable users both guarantees: each
dequeued event belongs to one reader, and queued events remain readable
after shutdown.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` and inspected the
full commit message, author, and trailers. Checked its lock description
against `struct client` and `queue_event()`. |
| 2 | Read the complete diff, `--numstat`, wait macros, list helpers,
and poll implementation. Verified the lock boundaries, empty-list
precondition, and change in shutdown priority. |
| 3 | Ran line-limited blame, inspected the introducing and intervening
commits, and checked ancestry against v2.6.21, v2.6.22-rc1, v2.6.22, and
`HEAD`. Read the v2.6.22 implementation directly. Checked path-limited
file and author history, the neighboring KUnit change, the later mutex
conversion, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both messages in
the saved thread. Direct web access to lore failed, but the maintainer
reply was also available through an archive mirror. The exact stable-
subject query returned no results. Broader searches were inconclusive. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace character-device registration, open, VFS dispatch, read, queue
insertion, device shutdown, wakeup, poll, and release. Checked VFS file-
position locking and searched neighboring FireWire list operations. |
| 6 | Verified the tag, commit, Makefile version, local source, config,
and path history. Ran the clean-apply check. Built both patch variants
in temporary directories and verified both ELF objects. The checkout’s
reviewed source files had no diff afterward. |
| 7 | Read FireWire Kconfig, Kbuild, the stable ABI documentation, and
the latest 20 local subsystem commits to verify build scope, userspace
exposure, and maintenance activity. |
| 8 | Compared the extracted dequeue function from v7.3.6, the submitted
patch, and the adjusted patch in a userspace harness with stubbed kernel
primitives. Tested empty and queued states with the device live and shut
down, modeling interruption for the empty/live wait. Only the submitted
form refused the queued shutdown event. The harness did not exercise
scheduler concurrency. No FireWire device was available for a hardware
test. |
| 9 | Compared the code, application check, object builds, and
behavioral test results with the local stable rules. The recommendation
relies on the verified race and shutdown behavior. |

**YES**

 drivers/firewire/core-cdev.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 664952a67a11a..d00bb11706249 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -356,19 +356,27 @@ static int dequeue_event(struct client *client,
 	size_t size, total;
 	int i, ret;
 
-	ret = wait_event_interruptible(client->wait,
-			!list_empty(&client->event_list) ||
-			fw_device_is_shutdown(client->device));
-	if (ret < 0)
-		return ret;
+	// After the following block, the event pointer above is guaranteed to have a correct value.
+	{
+		spin_lock_irq(&client->lock);
 
-	if (list_empty(&client->event_list) &&
-		       fw_device_is_shutdown(client->device))
-		return -ENODEV;
+		int ret = wait_event_interruptible_lock_irq(client->wait,
+			!list_empty(&client->event_list) || fw_device_is_shutdown(client->device),
+			client->lock);
+		if (ret < 0) {
+			spin_unlock_irq(&client->lock);
+			return ret;
+		}
+
+		if (fw_device_is_shutdown(client->device)) {
+			spin_unlock_irq(&client->lock);
+			return -ENODEV;
+		}
 
-	scoped_guard(spinlock_irq, &client->lock) {
 		event = list_first_entry(&client->event_list, struct event, link);
 		list_del(&event->link);
+
+		spin_unlock_irq(&client->lock);
 	}
 
 	total = 0;
-- 
2.53.0

