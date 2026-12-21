Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873863;
	b=iQ4ET1cwuREmm8tCGDTHgWhuKDmlrsmhppDSMZdzHE1A28NfiGnZri6ZDxOH4Q5+3D+v
	 JhWml1U632diXrEQngVdn3p8ZVXbgnhTBpYroBEa1CAvOXvyx9U9jlDS4T5D37JgAkS7s
	 IUtEXqiplijX9zO2cUMXyag4o8rsBbptQBRRZjPCUkRnT+NnmIHtZnSvMhPyBmqA5FRWp
	 0IZg+t/0tsB8V/frx2T72L1mHBcHq4DOY8FUFu+IM1Bb5SfxiUNHrVY+GNejvE7NaUYNT
	 5egkWr5AXx+QeROiPZ0aDqKYHpwVkzwBYlEiPRy1k6dz39m0CW/god1Gx/TnwK1r5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YYaImqa9sLk7V5zeUsPdoBzTU9SLMwOKzyMBQHgrhKk=;
	b=dNBGe1/2yG7JdlRCJ5QsshmYXwGkPG1UuZLGUy47VaPjI77U7FJO8s6K85+B2wEPKULC
	 RYEYpwcFP3/3FXyJ2GcML3GUo9kgn8uKdTGe8T2c9V9ZdVvuPMq/jK7U2wjng3NvfLAdd
	 2uwuLWwNmI329JZRidcKQujvtnuH90CtKrqHJPUjanWiOdiHFtb5WhOYXkPqjxd+AXDc5
	 w7BhnfoFIbkPeSrBn5efMAArNSTP80Yla6Jx3NnjfXFIpz2PosUqvd7gOlT+EtB17VgIi
	 Od7otoo9sHUBk1yKLysOrR3W14bX035wgV7S1D0eeHTRBGaSwVzyKOj4/T0XAKdojYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR5z3IZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66E760730E6;
	Mon, 21 Dec 2026 17:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR5z3IZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6491F000DC;
	Mon, 21 Dec 2026 17:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873863;
	bh=YYaImqa9sLk7V5zeUsPdoBzTU9SLMwOKzyMBQHgrhKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RR5z3IZ4Ao14128XZaskvbSxOIyGn1XFaFIHuvMZ8VZPAaXU1HvAOXAFxBxY286hm
	 mQIbOgLUcI7QaTvx4PCa52VFVIKG205CqV75VOE/fuV/Z3aVEiMcU3MQ4V4PhBxMae
	 XeFIrMJl9O2daNV/3sb0WHOTXx0wj3lI7rAmaubR/dAI51XmoPwwRFIpQ8BFDiz9jD
	 oeVNrVCV4lVhTUKbaRjtEFxRK3uyV32Rsix6z0E2kjlmS+S+zNIkdgQIvRqvcZH/mz
	 CNXDM4CA35TfLr/RtT4QJ7xnOCirj6E1Vo/kVUlxtH2kiE2bGLRi+EL+l0pUA4Weem
	 ZfVGfcIOlaoSw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>,
	Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	ccaulfie@redhat.com,
	cluster-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] dlm: wait for outstanding SRCU callbacks to complete in exit paths
Date: Mon, 21 Dec 2026 11:54:38 -0500
Message-ID: <20261221171316.1184659-363-sashal@kernel.org>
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

From: Zqiang <qiang.zhang@linux.dev>

[ Upstream commit ed9b6a1296f10e4881d93dfe6d76013fbbaeee87 ]

The dlm_lowcomms_exit() and dlm_midcomms_exit() iterate over the
srcu protected connection and node hash tables and hand each
element to call_srcu() for deferred freeing (connection_release()
and midcomms_node_release()). call_srcu() is asynchronous: the
callbacks are invoked only after an SRCU grace period, which may
happen after the exit function has already returned.

These exit functions are reached from exit_dlm() on module unload.
Once they return, module teardown continues and the module text
may be unloaded while call_srcu() callbacks are still pending. When
such a callback finally runs, it executes freed module code and
touches the static SRCU domains that are being torn down, resulting
in a use-after-free.

Add an srcu_barrier() after the call_srcu() loop in each exit function
to wait for all outstanding callbacks of the respective SRCU domain to
complete before returning. In dlm_midcomms_exit() the barrier is issued
before dlm_lowcomms_exit() so that node callbacks are drained prior to
tearing down the lower layer.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Acked-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: Alexander Aring <aahringo@redhat.com>
Signed-off-by: David Teigland <teigland@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The DLM module-unload path in this tree queues `call_srcu()` callbacks
and returns without waiting. That is a use-after-free of module text and
of the SRCU per-CPU callback lists, and it can also free DLM slab caches
before callbacks posted from those SRCU handlers have run. The two-line
`srcu_barrier()` fix belongs in v7.3.6.

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem `dlm`, action "wait". The patch waits for
outstanding SRCU callbacks in `dlm_lowcomms_exit()` and
`dlm_midcomms_exit()` before those functions return.

**Step 1.2.** Tags present:
- `Signed-off-by: Zqiang <qiang.zhang@linux.dev>` (author)
- `Acked-by: Alexander Aring <aahringo@redhat.com>` (DLM maintainer)
- `Signed-off-by: Alexander Aring <aahringo@redhat.com>`
- `Signed-off-by: David Teigland <teigland@redhat.com>` (DLM maintainer)
- No `Fixes:`, no `Reported-by:`, no `Cc: stable`, no `Link:`. Absence
  of those tags is expected for this review.

**Step 1.3.** `dlm_lowcomms_exit()` and `dlm_midcomms_exit()` walk the
SRCU-protected connection and node hashes and pass each object to
`call_srcu()` (`connection_release()`, `midcomms_node_release()`).
`call_srcu()` is asynchronous. Both exits are reached from `exit_dlm()`
on `rmmod`. After they return, module teardown continues and the module
text can be unmapped while the callbacks are still pending. A late
callback then executes freed module code and touches SRCU state that is
being torn down. The fix adds `srcu_barrier()` after each `call_srcu()`
loop. The node barrier runs before `dlm_lowcomms_exit()` so node
callbacks finish before the lower layer is torn down.

**Step 1.4.** This is an explicit bug fix, not a disguised cleanup. The
failure mode is use-after-free on module unload.

## Phase 2: Diff analysis

**Step 2.1.** Two files, two insertions, no deletions.
- `fs/dlm/lowcomms.c`: `srcu_barrier(&connections_srcu)` at the end of
  `dlm_lowcomms_exit()`
- `fs/dlm/midcomms.c`: `srcu_barrier(&nodes_srcu)` in
  `dlm_midcomms_exit()`, after the read-side unlock and before
  `dlm_lowcomms_exit()`

Single-subsystem, surgical change.

**Step 2.2.** Before: each exit drops its `srcu_read_lock` and returns
while `call_srcu()` callbacks are still queued. After: each exit waits
until every callback already queued on that `srcu_struct` has finished.
The node domain is drained first, then the connection domain. Normal I/O
paths are unchanged. The affected paths are module exit and the
`init_dlm()` error path, both process context.

**Step 2.3.** Memory safety / module-unload UAF, plus a slab-lifetime
bug. `midcomms_node_release()` calls `dlm_send_queue_flush()`, which
posts `call_rcu()` for `dlm_mhandle` objects. `exit_dlm()` then calls
`dlm_memory_exit()`, whose `rcu_barrier()` runs only after
`dlm_midcomms_exit()` returns. Without the SRCU barrier, those
`call_rcu()` callbacks may not exist yet when `rcu_barrier()` runs, so
`kmem_cache_destroy()` of `mhandle_cache` and `msg_cache` can race with
`dlm_free_mhandle()` / `dlm_free_msg()`.

**Step 2.4.** The fix matches `Documentation/RCU/rcubarrier.rst`: after
the last `call_srcu()`, call `srcu_barrier()` on that same `srcu_struct`
before the module exits. The read-side lock is dropped first, so the
barrier cannot wait on a grace period this thread is holding.
`connection_release()` only `kfree`s. `midcomms_node_release()` flushes
the send queue and `kfree`s; it does not wait for the exit path.
`srcu_barrier()` sleeps (`mutex` + `wait_for_completion`), which is
legal in `module_exit` and in the init error path. No new API, no data-
structure change. Regression risk is low.

## Phase 3: Git history

**Step 3.1.** `git blame` on this tree:
- `call_srcu()` in `dlm_lowcomms_exit()` comes from `6f0b0b5d7ae704`
  ("fs: dlm: remove dlm_node_addrs lookup list", Alexander Aring,
  2022-11-21).
- `call_srcu()` in `dlm_midcomms_exit()` and `midcomms_node_release()`
  come from `63e711b0816097` ("fs: dlm: create midcomms nodes when
  configure", 2023-08-10).
- The surrounding `hlist_for_each_entry_srcu()` calls are from
  `a1ed04430f8053` (2026-05-08), which is already in this tree. The
  patch context matches that code.

**Step 3.2.** No `Fixes:` tag. The introducing commits above are in this
checkout (they show up in `git blame` of `HEAD`).

**Step 3.3.** Recent history of these files is ordinary DLM maintenance
(send-queue ordering, debugfs init, SRCU iterator lockdep). Nothing in
this tree adds `srcu_barrier()` on these domains. The patch is
standalone, not "patch X/Y".

**Step 3.4.** Zqiang is an RCU developer. Both DLM maintainers in
`MAINTAINERS` (Alexander Aring and David Teigland) signed off.

**Step 3.5.** `srcu_barrier()` is already declared in
`include/linux/srcutree.h` and `EXPORT_SYMBOL_GPL` from
`kernel/rcu/srcutree.c`. `DEFINE_STATIC_SRCU(connections_srcu)` and
`DEFINE_STATIC_SRCU(nodes_srcu)` already exist. No prerequisite commit
is required. Paul McKenney's later comment on `DEFINE_SRCU()`
(`2a20fcf8bd8f`, mentioned on the list) is documentation only and is not
in this tree; the DLM fix does not depend on it.

## Phase 4: Mailing list

The original posting is [lore/patchew `20260901091836.16906-1-
qiang.zhang@linux.dev`](https://patchew.org/linux/20260901091836.16906-
1-qiang.zhang@linux.dev/) (1 Sep 2026). One revision; the committed diff
is that patch.

Review:
- Alexander Aring first argued that `DEFINE_STATIC_SRCU()` plus
  `srcu_module_going()` already waits, and asked for a revert.
- Zqiang pointed at `cleanup_srcu_struct()` in this tree, which warns
  and leaks if callbacks are still queued ("Forgot srcu_barrier()"), and
  at `dlm_memory_exit()`'s `rcu_barrier()` needing the SRCU callback to
  have already posted its `call_rcu()`s.
- Paul McKenney confirmed that `cleanup_srcu_struct()` does not itself
  drain `call_srcu()` callbacks, and that a module `DEFINE_SRCU()`
  passed to `call_srcu()` must call `srcu_barrier()` before exit.
- Alexander then agreed on both the slab ordering for `nodes_srcu` and
  the API requirement for `connections_srcu`, and sent `Acked-by`.

No NAK remains. No stable nomination appears in the thread. Recipients
included the DLM maintainers, `gfs2@lists.linux.dev`, and
`rcu@vger.kernel.org`.

## Phase 5: Call graph

Modified functions: `dlm_lowcomms_exit()`, `dlm_midcomms_exit()`.

Callers, from this tree:
- `dlm_lowcomms_exit()` is called only from `dlm_midcomms_exit()`.
- `dlm_midcomms_exit()` is called from `exit_dlm()` (`module_exit`) and
  from the `init_dlm()` failure path (`fs/dlm/main.c`).

`exit_dlm()` order is `dlm_midcomms_exit()` then `dlm_memory_exit()`.
`dlm_memory_exit()` does `rcu_barrier()` and then `kmem_cache_destroy()`
of `mhandle_cache` and `msg_cache`. `dlm_free_mhandle()` /
`dlm_free_msg()` are `kmem_cache_free()` into those caches.
`dlm_mhandle_release()` (the `call_rcu` callback) calls
`dlm_lowcomms_put_msg()` and `dlm_free_mhandle()`. `dlm_msg_release()`
only drops a page kref and calls `dlm_free_msg()`; it does not touch the
connection object.

Module core (`kernel/module/main.c`) runs `mod->exit()` and only then
`MODULE_STATE_GOING`. `srcu_module_going()` then calls
`cleanup_srcu_struct()` and `free_percpu()` on the module's SRCU per-CPU
data. That notifier runs after `exit_dlm()` returns, so a barrier inside
the exit is what makes the callbacks finish before that teardown.

The path is reached by `rmmod dlm` (`CAP_SYS_MODULE`) and by a failed
module init. It is not a syscall hot path.

The same `call_srcu()` pattern also exists in `dlm_lowcomms_close()` and
`dlm_midcomms_close()`. `srcu_barrier()` waits for every callback
already queued on that domain, including those, not only the ones queued
in the exit loop.

## Phase 6: This tree

`git describe HEAD` is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`,
`SUBLEVEL = 6`).

The buggy code is present. `dlm_lowcomms_exit()` ends at
`srcu_read_unlock(&connections_srcu, idx)` with no barrier.
`dlm_midcomms_exit()` does the same for `nodes_srcu` and then calls
`dlm_lowcomms_exit()`. `git log --grep` on `fs/dlm` found no commit with
this subject. There is no `srcu_barrier` anywhere under `fs/dlm`.

The hunks match the current functions, including
`hlist_for_each_entry_srcu()`. They should apply with a line-offset
only. No earlier fix for this bug is in the tree. The bug dates from the
2022/2023 commits above, long before 7.3.

## Phase 7: Subsystem

`fs/dlm/` is the Distributed Lock Manager used by clustered storage
(GFS2 and userspace DLM). Criticality is important for cluster nodes,
not universal. The subsystem is actively maintained; this particular bug
has been present since 2022/2023.

## Phase 8: Impact and risk

Affected users are systems that load `CONFIG_DLM` (depends on `INET`,
`SYSFS`, `CONFIGFS_FS`) and unload the module, which is normal when
stopping a cluster. An unprivileged user cannot `rmmod`.

Trigger: unload while a connection or midcomms node is still hashed, or
while a `call_srcu()` from `dlm_*_close()` has not finished. Cluster
shutdown does both. It is not a one-instruction race window;
`call_srcu()` is defined to return before the callback runs.

Failure mode when it hits:
- `cleanup_srcu_struct()` hits the "Forgot srcu_barrier()" `WARN_ON` and
  returns early, then `srcu_module_going()` still `free_percpu()`s the
  per-CPU `srcu_data` that holds those callbacks.
- The callback later runs in unmapped module text (`connection_release`
  / `midcomms_node_release`).
- `dlm_memory_exit()` can destroy `mhandle_cache` and `msg_cache` before
  the `call_rcu()` work posted from `midcomms_node_release()` has run,
  so the RCU callback `kmem_cache_free()`s into a destroyed cache.

Severity is high: kernel warning plus use-after-free and slab use-after-
destroy on module unload. Privileged trigger, but a deterministic crash
on a real cluster shutdown path.

Benefit is high for DLM users. Risk is very low: two lines, existing
exported helper, process context, lock dropped first, maintainer ack
after RCU review.

## Phase 9: Synthesis

For backporting: real unload UAF and slab lifetime bug; two lines;
matches the documented `srcu_barrier()` contract; both DLM maintainers
accepted it; Paul McKenney confirmed the API requirement; the buggy code
and `srcu_barrier()` both exist in v7.3.6; the patch context matches
this tree.

Against: trigger requires `CAP_SYS_MODULE`; the first review mail
doubted it. That doubt was withdrawn, and the ack is on the patch that
was applied. No dependency is missing here.

Stable-rules checklist:
1. Obviously correct and tested: PASS. Standard barrier placement;
   maintainer ack after review by the RCU maintainer.
2. Fixes a real bug: PASS. Pending `call_srcu()` across `module_exit`,
   confirmed in this tree's exit and module-notifier order.
3. Important: PASS. Use-after-free and slab use-after-destroy, severity
   high.
4. Small and contained: PASS. Two insertions, two functions, one
   subsystem.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Same functions, same call sequence,
   `srcu_barrier()` already exported.

Not a device-ID, quirk, DT, build, or documentation exception. It
qualifies as a normal bug fix.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message. No
  `Fixes:`, `Reported-by`, `Cc: stable`, or `Link:`.
- [Phase 2] Compared the diff with `fs/dlm/lowcomms.c`
  `dlm_lowcomms_exit()` and `fs/dlm/midcomms.c` `dlm_midcomms_exit()`.
  Current code matches the pre-change side. Read `connection_release()`,
  `midcomms_node_release()`, `dlm_send_queue_flush()`,
  `dlm_mhandle_release()`, `dlm_msg_release()`.
- [Phase 2] `srcu_barrier()` sleeps via `mutex_lock` and
  `wait_for_completion` (`kernel/rcu/srcutree.c`). Callers are
  `module_exit` and init error path.
- [Phase 3] `git blame -L 1965,1985 -- fs/dlm/lowcomms.c` and `-L
  1153,1183 -- fs/dlm/midcomms.c`: `call_srcu()` from `6f0b0b5d7ae704`
  and `63e711b0816097`. `git show -s` of those commits.
- [Phase 3] `srcu_barrier` is `EXPORT_SYMBOL_GPL` and declared in
  `include/linux/srcutree.h`. The McKenney comment text is not in this
  header.
- [Phase 4] Web search and the patchew thread
  `20260901091836.16906-1-qiang.zhang@linux.dev`. Read the full thread:
  initial objection, Paul McKenney's reply, Zqiang's `rcu_barrier`
  argument, Alexander Aring's ack. `b4 dig` was not used because this
  checkout has no SHA for the commit.
- [Phase 5] `git grep` of `dlm_midcomms_exit` / `dlm_lowcomms_exit`:
  only `fs/dlm/main.c` and `dlm_midcomms_exit()` itself. Read
  `exit_dlm()`, `dlm_memory_exit()`, `delete_module` path at
  `kernel/module/main.c` lines 862–865, `srcu_module_going()`, and
  `cleanup_srcu_struct()` (the "Forgot srcu_barrier()" return).
- [Phase 6] `git describe HEAD` is `v7.3.6`. Source has the
  `call_srcu()` loops and no `srcu_barrier` under `fs/dlm`. `git log
  --grep="wait for outstanding SRCU" -- fs/dlm` returned nothing.
- [Phase 7] `MAINTAINERS` lists Alexander Aring and David Teigland for
  `fs/dlm/`. `fs/dlm/Kconfig` is `tristate` "Distributed Lock Manager
  (DLM)".
- [Phase 8] `Documentation/RCU/rcubarrier.rst` requires `srcu_barrier()`
  before unload when the module uses `call_srcu()`.
- UNVERIFIED: no local SHA, so `git merge-base --is-ancestor` was not
  run. Absence was checked by source and path-limited log instead. No
  syzbot report or crash log was attached to the thread; severity is
  from the code path, not from a captured oops.

**YES**

 fs/dlm/lowcomms.c | 1 +
 fs/dlm/midcomms.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
index abe9ae4c643fa..277aefd3c3d85 100644
--- a/fs/dlm/lowcomms.c
+++ b/fs/dlm/lowcomms.c
@@ -1982,4 +1982,5 @@ void dlm_lowcomms_exit(void)
 		}
 	}
 	srcu_read_unlock(&connections_srcu, idx);
+	srcu_barrier(&connections_srcu);
 }
diff --git a/fs/dlm/midcomms.c b/fs/dlm/midcomms.c
index 8964164600d2d..0454315244945 100644
--- a/fs/dlm/midcomms.c
+++ b/fs/dlm/midcomms.c
@@ -1178,6 +1178,7 @@ void dlm_midcomms_exit(void)
 		}
 	}
 	srcu_read_unlock(&nodes_srcu, idx);
+	srcu_barrier(&nodes_srcu);
 
 	dlm_lowcomms_exit();
 }
-- 
2.53.0

