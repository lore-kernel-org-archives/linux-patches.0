Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873326;
	b=0QXdhfSlUQtAn1ZH+XHdXifjWISaIT1abTO5BNuvPyiPMfqv7Y1lOzqtVvJycm+HKVtU
	 VTiWofjDGr8mLMieqj78MIGG+gjoBupZZKWd/YjnykGa3vXF06lBmQCB/wsFSwnA6Lb1I
	 pcA0MtJpka4ELMR5nPndnbePGCl1aAUExfTAu59IZP6As2Zccon44N1GR0ftc6wlsTOrl
	 6jvEDx2EZCz2d7wrnZWmFKEtgIxmY7TYyJ93nUTsbyYMUXucXYYCjcYL50KRnn7yMp0J6
	 1lpi6gCNqy/W5fMs56Tc4hXiEoUIoZ3aQsIG1RZoVPoyCoIAyVrOViFCusTBv7WKF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mqOU3WMjByde/APvqcMjd2BkFUSaB3AzsLnjfgmxPuc=;
	b=O5t2KYWKObajz3WQkMmKWBjifoW+cXf/Z3lQFDhKcw4Xpau9qlio814rsr7lmUUKVHdv
	 nErY1NAFZZ5CK90/WumHTKBBJIlURUgHByg8PLDccD3xcGMh9OO13+um69Cp4hcEvjBww
	 vI7NMpIAaVwfsKA24NAs0x25Cj8hkrIFPBZ/VBrnC0y7EDwXcY0Y1wTk2xVs8cv51VO1V
	 7wMMFkXtJRuGuqk3ePh0Q9G6/yP2g90kR97fnd7BJ0H4BjTn3RIaPXsej2zNoBCb2+adS
	 /+F8ca4sRdNXZJ8N58Cn9NsFDNh4MYo7eVidOQAEAQO+BkMxv3FdTc1qFukT+xPUn7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTLxkSim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2066660A260E;
	Mon, 21 Dec 2026 17:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTLxkSim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335B51F000DA;
	Mon, 21 Dec 2026 17:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873326;
	bh=mqOU3WMjByde/APvqcMjd2BkFUSaB3AzsLnjfgmxPuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MTLxkSimzakTzjGP4lny3Pqgd0Bsn04p2E2pFAUuR+wwE/ypsUbAAL6ydvJ8v1F/j
	 HvvY/xyDNfh1iBGTLSrEBB8tMeYZwVheLxtFDaVS21Sce077t8r9QeltqkLaHhoztR
	 BylOgRdoDPN5K0Te6EdRgAX6IY0Ev/scSrC2mBpk8te5kzMGuJem9+sSDkimwcaEz1
	 jzhzRtnQqAEQ1llD7kP7K/VLsgAB6z0Ewb81uqhGnnTmC11BcYc5q0k5QdTHc3kULC
	 Hb1khOd0X/Kgh+lMLKA69p1cOejNtXyf47/rZqfoQMfUMjKJT8o0KsXcqv4mE6Rgvf
	 hSl+jwWR+3fLw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haoran Wang <haoranwangsec@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>,
	mhiramat@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] tracing: Guard trace_event_get_offsets() against an empty fields list
Date: Mon, 21 Dec 2026 11:49:45 -0500
Message-ID: <20261221171316.1184659-70-sashal@kernel.org>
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

From: Haoran Wang <haoranwangsec@gmail.com>

[ Upstream commit c0c7c3f9d2e7d9ecc44e536d6f39f44b1faf6044 ]

trace_event_get_offsets() dereferences the first entry of the fields list
returned by trace_get_fields() via list_first_entry().  list_first_entry()
then returns the list head itself, and tail->offset + tail->size reads past
it.  The corrupted result is used as the BPF context-size bound in
__perf_event_set_bpf_prog():

    int off = trace_event_get_offsets(event->tp_event);
    if (prog->aux->max_ctx_offset > off)
            return -EACCES;

so a context-reading BPF program that ought to be rejected can instead be
attached to a zero-field tracepoint (which still carries
TRACE_EVENT_FL_TRACEPOINT) and read adjacent kernel memory when the
tracepoint fires, bypassing the verifier's context-size confinement.

This is reachable through user_events: a user can register an event with no
fields (e.g. `echo u:my_event > dynamic_events`), which leaves user->fields
empty while the event remains a BPF-attachable tracepoint,
trace_get_fields() then routes through user_event_get_fields() to that
empty list. The corrupted
result after list_first_entry is then used as the BPF context-size bound in
__perf_event_set_bpf_prog(), which lets context-reading BPF programs attach
to a zero-field tracepoint when they should be rejected with -EACCES.

Add list empty check to fix this bug.

Link: https://patch.msgid.link/6ad1f2ca.6048f038.32d739.a530@mx.google.com
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a 4-line, standalone fix for
a real bug, and it applies cleanly to v7.3.6. The security impact is
smaller than the commit message claims (details in Phase 8).

## Phase 1: Commit message

- **1.1 Subject:** `tracing:`, verb "Guard". It adds an `list_empty()`
  check before `list_first_entry()` in `trace_event_get_offsets()`.
- **1.2 Tags:** one `Link:` to the original posting, the author's SoB
  (Haoran Wang) and the maintainer's SoB (Steven Rostedt). There is no
  `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Fixes:` or `Cc:
  stable`.
- **1.3 Body:**
  - When the fields list is empty, `list_first_entry()` returns the list
    head itself, so the code reads `tail->offset` and `tail->size` from
    unrelated memory.
  - That result is the BPF context-size bound in
    `__perf_event_set_bpf_prog()`. A BPF program that should get
    `-EACCES` can attach instead.
  - The empty list is reachable with `echo u:my_event > dynamic_events`.
- **1.4 Hidden fix?** No. It is openly a missing-check fix.

## Phase 2: Diff

- **2.1 Scope:** one file, `kernel/trace/trace_events.c`, 4 lines added,
  one function (`trace_event_get_offsets()`).
- **2.2 Before/after:**
  - Before: with an empty list, the function returns `offset + size`
    read from bytes 36 and 40 past `&user->fields`.
  - After: it returns `sizeof(struct trace_entry)` (8). That bound
    allows no field reads at all.
- **2.3 Bug class:** memory safety and logic. An entry is read from an
  empty list, and the garbage becomes a security bound.
- **2.4 Quality:** obviously correct. The change only affects the empty-
  list case, which was undefined behaviour before. Regression risk is
  close to zero.

## Phase 3: Git history

- **3.1 Blame:** the whole function comes from 32bbe0078afe86 (Alexei
  Starovoitov, 2016, v4.7). The empty-list path became reachable once
  user_events existed (7f5a08c79df35). Both are in this tree.
- **3.2 Fixes: tag:** none, so there was nothing to follow.
- **3.3 Related commits:** in mainline the fix is c0c7c3f9d2e7d, merged
  for v7.4-rc1 as patch 2/3 of a "Last minute updates for 7.4" for-next
  batch. It does not depend on the other two patches in that batch.
  - A sibling patch from the same period, "tracing: reject trace events
    with an empty TP_STRUCT__entry", is not in mainline. It is not a
    prerequisite.
- **3.4 Author:** Haoran Wang has several recent tracing and user_events
  fixes in mainline (dacbba76c2d0d, 761a77e09577b, 0fbdc293697a5,
  097fd0050089d). The patch was applied by the subsystem maintainer.
- **3.5 Dependencies:** none. It uses only `list_empty()` and `struct
  trace_entry`.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found a single revision (v1) at
  https://patch.msgid.link/6ad1f2ca.6048f038.32d739.a530@mx.google.com,
  and it is the applied version. In the thread:
  - Steven Rostedt asked Beau Belgrave whether user events with empty
    fields are a real thing.
  - Beau, the user_events author, said yes: field-less "signal" events
    are a valid use case.
  - There were no NAKs and no explicit stable nomination.
- **4.2 Recipients:** rostedt, mhiramat, mathieu.desnoyers, linux-trace-
  kernel and LKML; Steve added Beau. All the right maintainers saw it.
- **4.3 Bug report:** none. There is no reporter or syzbot link.
- **4.4 Series:** standalone v1.
- **4.5 Stable list:** a lore search on the function name found only the
  original thread, the for-next posting and the v7.4 pull. There was no
  stable discussion.

## Phase 5: Code semantics

- **5.1 Functions changed:** `trace_event_get_offsets()`.
- **5.2 Callers:** one, `kernel/events/core.c:11742` in
  `__perf_event_set_bpf_prog()`, for tracepoint and syscall-tracepoint
  perf events. This is the attach path for `PERF_EVENT_IOC_SET_BPF` and
  links.
- **5.3 Callees:** `trace_get_fields()` → `class->get_fields`. For
  user_events that is `user_event_get_fields()`, which returns
  `&user->fields`.
- **5.4 Reachability:**
  - `user_event_parse()` → `user_event_parse_fields(user, NULL)` returns
    0 and leaves `user->fields` empty, while `call.flags =
    TRACE_EVENT_FL_TRACEPOINT`.
  - Registering a non-persistent event needs no capability, but by
    default the tracefs files are root-only.
  - Attaching a tracepoint BPF program needs CAP_BPF and CAP_PERFMON.
- **5.5 Similar patterns:** no static `TRACE_EVENT` has an empty
  `TP_STRUCT__entry` (grep turned up none). Syscall events always have
  `__syscall_nr`, so user_events is the only empty-list source.

## Phase 6: This tree (v7.3.6)

- **6.1** The buggy function is in this tree unchanged, at
  `kernel/trace/trace_events.c:238-250`. user_events is present
  (`CONFIG_USER_EVENTS`, no `BROKEN` dependency).
- **6.2** `git apply --check` of the upstream patch applies cleanly.
- **6.3** No other fix for this bug is in the tree.

## Phase 7: Subsystem

- **7.1** `kernel/trace`: tracing core, with BPF attach-time bound
  checking. IMPORTANT tier.
- **7.2** Actively maintained, with frequent fixes.

## Phase 8: Impact and risk

- **8.1 Who is affected:** systems with `CONFIG_USER_EVENTS=y` that
  attach BPF programs to user events.
- **8.2 Trigger:** register a field-less user event, then attach a
  tracepoint BPF program to it. That needs privileged BPF and perf
  capabilities.
- **8.3 What the bogus read hits.** I compiled a small struct-layout
  check on x86-64:
  - `tail->offset` and `tail->size` land on `user->put_work`: the upper
    half of `work.data` and the low 32 bits of `work.entry.next`.
  - On a freshly allocated event (`kzalloc`) both are 0. The bound is
    then 0, which wrongly rejects programs; this direction is safe.
  - `user_event_put()` calls `INIT_WORK(&user->put_work, ...)` when
    auto-delete starts. If the event is registered again before the work
    runs, it survives with `entry.next` pointing at itself. The "size"
    then becomes the low 32 bits of a kernel heap pointer, often a large
    positive number, and the bound check effectively stops working.
  - The damage is limited. `tp_prog_is_valid_access()` caps context
    reads below `PERF_MAX_TRACE_SIZE` (8192), and the context is the 8
    KB per-CPU `perf_trace_buf`. So the realistic result is leaking
    stale data from earlier trace records in that buffer, not arbitrary
    memory. And the attacker already holds BPF and perf capabilities.
  - Severity: MEDIUM. It bypasses a verifier bound and leaks data, but
    needs privilege.
- **8.4 Risk vs benefit:** the benefit is moderate (correct,
  deterministic bound; no garbage memory read). The risk is very low (4
  lines, only the empty-list case changes).

## Phase 9: Decision

- **9.1 Evidence:**
  - For: a real bug that reads unrelated struct memory as a list entry
    and uses the garbage as a security bound. The code path is present
    in this tree. The fix is trivial and standalone, applies cleanly,
    was applied by the maintainer, and the user_events author confirmed
    the trigger is a valid use case.
  - Against: no reported crash or user report; exploiting it needs
    privilege; the leak stays inside the perf buffer.
  - Unresolved: which distributions enable `CONFIG_USER_EVENTS`.
- **9.2 Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS. A garbage bound comes from list misuse, and I
     checked the layout.
  3. Important: PASS, borderline. It bypasses a BPF verifier context
     bound.
  4. Small: PASS, 4 lines.
  5. No new features: PASS.
  6. Applies here: PASS, clean.
- **9.3 Exception category:** none applies.
- **9.4 Verdict:** YES. The commit fixes undefined behaviour feeding a
  BPF security bound, at essentially no regression risk.

## Verification

- [Phase 1] Read the upstream commit c0c7c3f9d2e7d message and tags:
  only `Link:` and the two SoBs.
- [Phase 2] Read the diff: 4 lines added to `trace_event_get_offsets()`.
- [Phase 3] `git blame`: the function comes from 32bbe0078afe86 (2016).
- [Phase 3] `git describe --contains`: the fix was merged for v7.4-rc1
  via the trace-v7.4 pull.
- [Phase 3] `git log --author`: author's other tracing and user_events
  fixes are in mainline.
- [Phase 3] Sibling patch "reject trace events with an empty
  TP_STRUCT__entry": not in origin/master.
- [Phase 4] `b4 dig -a`: single v1.
- [Phase 4] `b4 dig -m`: read the 4-message thread. Beau confirmed
  empty-field events are valid; no NAK, no stable request.
- [Phase 4] `lei` search on the function name: no stable-list
  discussion.
- [Phase 5] Callers: only `kernel/events/core.c:11742`.
- [Phase 5] `user_event_parse()` and `user_event_parse_fields()`: empty
  fields plus `TRACE_EVENT_FL_TRACEPOINT` confirmed.
- [Phase 5] `tp_prog_is_valid_access()`: context reads are capped at
  `PERF_MAX_TRACE_SIZE`.
- [Phase 5] Grep for an empty `TP_STRUCT__entry` in static events: none.
- [Phase 6] `git describe`: v7.3.6. The code is present unchanged and
  the patch applies cleanly (`git apply --check`).
- [Phase 8] Compiled layout check: `field.offset` at 36 and `field.size`
  at 40 map onto `put_work` (at 32) and `put_work.entry` (at 40).
- [Phase 8] `INIT_WORK` happens only in `user_event_put()`, so on a
  fresh event the values are 0.
- UNVERIFIED: 32-bit layout effects (reasoned, not compiled).
- UNVERIFIED: whether common distributions enable `CONFIG_USER_EVENTS`.
- UNVERIFIED: no runtime reproduction was done.

**YES**

 kernel/trace/trace_events.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index ba8b96c2a5107..4fe0543957b9b 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -241,6 +241,10 @@ int trace_event_get_offsets(struct trace_event_call *call)
 	struct list_head *head;
 
 	head = trace_get_fields(call);
+
+	if (list_empty(head))
+		return sizeof(struct trace_entry);
+
 	/*
 	 * head->next points to the last field with the largest offset,
 	 * since it was added last by trace_define_field()
-- 
2.53.0

