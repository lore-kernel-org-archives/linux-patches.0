Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873425;
	b=LT2nIglIgYeH4mKQ5nb8Dqzo1umBRtuRKgJoPDua0p9ilepW+V1tYruu3TdXzCNM2HnY
	 3G8H2RZeCxl446WJuEdnD2dAMJRkRETSWY89s/6I81LhAUnONJ0XPuY8GQ2ext81oPHcJ
	 VY6XR9++a9vovzaqhxLuy/TWFoE44htr4A9oUWMql5nBdTlbxSJ6UTSOOwqw1Xo9UKz0A
	 jO6CEj+cjXjpWcxzBv8SNXVBp6wUoeygy9yEijjJZQHRTmC9BjUKC+lpqkIflXPziPXOd
	 WUMx3df8VwFZzQQpF1GAwcB6c14Lnb1MpdW9NYx/VwvHtPSNQIwwtHbu528soIEfJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2dt8jdvvc4IudE7rudz6THaHx2bbRpcDNQcnmnBW9DU=;
	b=PL/Yl10V9/kJpvt6yBwb6mdIzDvSVG71cHnHbyOkvSY42dUnmH+omFlTz7h1O9S4HsFR
	 h1BHXi7rmggrYDh0J/ELUuF1OJzovjhonWnWnA7zeBqf6RzwnOjhKbja8APWifE7of+k6
	 DbZc85iC/qsBpldBBAkr7ykn+I42sxCeX7VJQDpaBcD8HXw3thMFk4N0cdrP+4GJGM3kE
	 cTnu43yBBAd40rQ8RLQEicA3eslwh0hWIjSAvO1xrnLFJEYO8sBxegkFtCrH/7YrrDXQv
	 jsnnWbJuzNnTf+2WxKpFS/hsTt88IumSxvBqYg82qaSWwuZ0HDBkor5mkibGrebqtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1VHRdGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E00606EB27;
	Mon, 21 Dec 2026 17:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1VHRdGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9942D1F00AC4;
	Mon, 21 Dec 2026 17:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873424;
	bh=2dt8jdvvc4IudE7rudz6THaHx2bbRpcDNQcnmnBW9DU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1VHRdGiQ6k/IL1vAhv6JbdNT6PVu8TNJCxOPVHt56opGboVaY3WYinKrMa9/j9T6
	 xKntLZNxP276k8+jmaVvjWKPIw8Rt0LxJ5O7l975V2gMhHO85vHz5zvTRJnJyrQGxb
	 reRJWKOWx88K/Whir6B6NYEwmJ91A8Y2D9dzl6hz2Qv4bJjz9Iu8rbDvMSGc99LeaF
	 nXUgC9pcRGRfGOZxK098xHgISmAKjSEqX/NtPJVE55fH2UcyKY9tgGENL0FPiu5NF6
	 9XpVKLMfJ3pb98Mm/vyw9Lanp5p97rgbDXMRQvavy9dvE5yGk4n3zEXGdoibGOI99M
	 ZF4/80KGYrYKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Laurence Oberman <loberman@redhat.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] scsi: Revert "scsi: target: iscsi: Fix hang for aborted WRITE_PENDING commands"
Date: Mon, 21 Dec 2026 11:50:36 -0500
Message-ID: <20261221171316.1184659-121-sashal@kernel.org>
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

From: Dmitry Bogdanov <d.bogdanov@yadro.com>

[ Upstream commit 94196cd3413fba6cf6d1f71d6de401e56caaf29b ]

This reverts commit d5869dae5080e976d4b03cc33eb7ceb527f242bf as it
introduces double completion of the command and other issues.

Signed-off-by: Dmitry Bogdanov <d.bogdanov@yadro.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Tested-by: Laurence Oberman <loberman@redhat.com>
Link: https://patch.msgid.link/20261027180123.13163-2-d.bogdanov@yadro.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `94196cd3413f` to the checked-out v7.3.6 tree together with
its immediate follow-up, `cae8db99f395`, in that order.** This tree
contains both paths that can complete the same aborted iSCSI WRITE. The
revert removes the extra completion from Data-Out processing. The
follow-up fixes the original LUN reset hang that the revert alone would
restore. Both patches apply cleanly, and the reviewer reported 3,000
successful reset cycles with the pair. [Series test
report](https://lore.kernel.org/linux-
scsi/7e08a1f08defd24b42722ce0ad52326ff59236cd.camel@redhat.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `scsi:` is the prefix, `Revert` is the action, and the
affected subsystem is the iSCSI target. The stated intent is to remove a
command double completion introduced by `d5869dae5080`. |
| 1.2 Tags | `Signed-off-by: Dmitry Bogdanov <d.bogdanov@yadro.com>` ·
`Reviewed-by: Laurence Oberman <loberman@redhat.com>` · `Tested-by:
Laurence Oberman <loberman@redhat.com>` · `Signed-off-by: Martin K.
Petersen (Oracle) <mkp@kernel.org>`. The remaining trailer is `Link:` to
the [original submission](https://patch.msgid.link/20261027180123.13163-
2-d.bogdanov@yadro.com). |
| 1.3 Body | The author names `d5869dae5080e976d4b03cc33eb7ceb527f242bf`
and identifies double completion. The body gives no affected version,
trace, or details for the additional issues it mentions. |
| 1.4 Hidden fix | This is an explicit correctness fix. The history
explains why the code being removed also served a purpose: it unblocked
a reset waiting for an aborted WRITE. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk, one function, one file, **+1/−3**. The only
function changed is `__iscsit_check_dataout_hdr()` in
[iscsi_target.c](/home/sasha/linux-
cve/drivers/target/iscsi/iscsi_target.c:1534). |
| 2.2 Before → after | On solicited Data-Out for an aborted WRITE, a
final PDU decrements `outstanding_r2ts`. When the count falls below one,
the current tree stops the timer and calls `target_complete_cmd()`. The
revert leaves the timer stop and payload discard in place and removes
the completion call. |
| 2.3 Mechanism | This is a command-lifetime bug. For an aborted
command, target core queues abort work and returns before setting
`TRANSPORT_COMPLETE` or `CMD_T_COMPLETE`. Connection teardown can
consequently find that same command still `TRANSPORT_WRITE_PENDING` and
call completion again. [Target-core abort handling](/home/sasha/linux-
cve/drivers/target/target_core_transport.c:885) · [Connection
teardown](/home/sasha/linux-
cve/drivers/target/iscsi/iscsi_target.c:4198) |
| 2.4 Quality and risk | The diff is the exact inverse of the
introducing change. It removes one source of duplicate completion
without changing locking or interfaces. Its standalone risk is concrete:
discarding the final payload can again leave the reset waiting for
command release. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame assigns the completion call at line 1538 to Maurizio
Lombardi’s `d5869dae5080`. Ancestry checks place its first mainline
release candidate at **v7.3-rc2**. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. I followed the
explicit revert target. Its message and diff identify a worker blocked
in `target_put_cmd_and_wait()` after the target discarded the remaining
Data-Out. The path-limited history from that commit to `HEAD` contains
no intervening change to this file. |
| 3.3 Related history | `ea87981a0ee8` added the connection-close
completion and is present locally. Upstream, `cae8db99f395` immediately
follows the candidate and removes the early exits that strand aborted
WRITEs. |
| 3.4 Author | Dmitry Bogdanov is a repeat target contributor and
authored `ea87981a0ee8`, the change on the other side of this
interaction. The local maintainer entry names Martin K. Petersen, who
signed the candidate. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:24617) |
| 3.5 Dependencies | The revert has its required preimage in v7.3.6 and
applies independently. The companion is needed to preserve progress on
the original reset path. It is a direct child of the revert and also
applies here. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID to **v1,
patch 1/2**, dated October 27. Oberman initially questioned whether
target core should prevent repeated abort work. Bogdanov acknowledged a
pre-existing race and explained why the added fabric completion
increased exposure. After testing, Oberman endorsed the pair. Lombardi,
author of the reverted commit, also endorsed it. `b4` found no later
revision of Bogdanov’s series. [Review thread](https://lore-
kernel.gnuweeb.org/linux-scsi/DMPRS0MF3KC3.1H1C97P5ES18@arkamax.eu/T/) |
| 4.2 Recipients | `b4 dig -w` identified Petersen, Lombardi, Oberman,
Mike Christie, Bogdanov, `target-devel`, `linux-scsi`, and
`linux@yadro.com`. The target maintainer and both lists named in
`MAINTAINERS` were included. |
| 4.3 Field evidence | Oberman reported customer vmcore evidence and
described an Oracle RAC deployment using two iSCSI sessions. Reset
stalls on that deployment led to hung-task panics. He later reported
**3,000 reset loops passed** with Bogdanov’s series. The evidence
identifies one customer environment. [Field
report](https://lists.openwall.net/linux-kernel/2026/10/27/1484) · [Test
result](https://lore.kernel.org/linux-
scsi/7e08a1f08defd24b42722ce0ad52326ff59236cd.camel@redhat.com/) |
| 4.4 Series | Patch 2/2, `cae8db99f395`, allows the remaining data to
be processed and the aborted WRITE to reach target core. The reported
test covered these two patches together. [Companion patch](https://patch
.msgid.link/20261027180123.13163-3-d.bogdanov@yadro.com) |
| 4.5 Stable discussion | The stable-archive search found discussion of
the original hang fix. Searches by candidate hash and series subjects
found no explicit stable nomination or objection for this revert.
Oberman’s alternative proposal mentioned stable separately. [Alternative
proposal](https://lists.openwall.net/linux-kernel/2026/10/27/1484) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `__iscsit_check_dataout_hdr()` is the sole
modified function. |
| 5.2 Callers | Its direct callers are `iscsit_check_dataout_hdr()` and
`cxgbit_handle_iscsi_dataout()`. The wrapper has callers in the software
iSCSI, Chelsio offload, and iSER receive paths. A shared call site alone
does not establish a failure on every transport. |
| 5.3 Callees | In the affected branch, the relevant calls are
`iscsit_stop_dataout_timer()`, `target_complete_cmd()`, and
`iscsit_dump_data_payload()`. The middle call reaches
`target_cmd_interrupted()` through `target_complete_cmd_with_sense()`.
The aborted branch initializes and queues `target_abort_work`.
[Completion path](/home/sasha/linux-
cve/drivers/target/target_core_transport.c:953) |
| 5.4 Reachability | On software iSCSI, the RX thread dispatches a Data-
Out PDU to `iscsit_handle_data_out()`, then the wrapper and the modified
helper. LUN reset marks affected commands aborted and waits for their
release. This is reachable through an established initiator session. [RX
dispatch](/home/sasha/linux-
cve/drivers/target/iscsi/iscsi_target.c:3939) · [Reset
drain](/home/sasha/linux-cve/drivers/target/target_core_tmr.c:350) |
| 5.5 Similar paths | The other explicit iSCSI completion is in
`iscsit_release_commands_from_conn()`. The normal completed-payload path
instead hands the command to `target_execute_cmd()`, which checks for an
abort before backend execution. That is the path the companion allows
completed data to reach. [Payload handling](/home/sasha/linux-
cve/drivers/target/iscsi/iscsi_target.c:1674) · [Target
execution](/home/sasha/linux-
cve/drivers/target/target_core_transport.c:2327) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` reports **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. The local `iscsi_target.c` blob
exactly matches the candidate’s preimage, including the completion at
line 1538. |
| 6.2 Apply check | `git apply --check` passed for the candidate. I then
applied both commits in order to temporary copies of the two files from
`HEAD`. Both applied cleanly, and both resulting file hashes exactly
matched upstream after `cae8db99f395`. No backport adjustment is needed.
|
| 6.3 Equivalent fixes | Local ancestry, path history, and the actual
function bodies confirm the extra completion and the early returns are
present. I found no equivalent local fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — the SCSI target’s iSCSI fabric
serves storage to initiators. The relevant configuration is
`CONFIG_ISCSI_TARGET` under `CONFIG_TARGET_CORE`. [Target
Kconfig](/home/sasha/linux-cve/drivers/target/Kconfig:3) · [iSCSI
Kconfig](/home/sasha/linux-cve/drivers/target/iscsi/Kconfig:2) |
| 7.2 Activity | The last 20 local `drivers/target/` commits include
recent fixes to iSCSI login, authentication, and target-core locking.
The narrower file history identifies `d5869dae5080` as the latest local
change to `iscsi_target.c`. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Configured iSCSI storage targets processing initiator
WRITEs. The documented deployment used two sessions against the target.
|
| 8.2 Conditions | The relevant conditions are a pending WRITE, an abort
during reset, and overlapping command cleanup. Ordinary initiator
traffic reaches the receive path. Frequency across deployments and
access by an arbitrary unprivileged user are unverified. |
| 8.3 Severity | **HIGH** for duplicate command completion. The
associated recovery failure is **CRITICAL** where a stalled reset
triggers a hung-task panic, as reported in the customer deployment. The
field report attributes list corruption and refcount underflow to an
earlier attempted fix, so those outcomes cannot be assigned specifically
to this call from that report. [Field
diagnosis](https://lists.openwall.net/linux-kernel/2026/10/27/1484) |
| 8.4 Trade-off | **High benefit, low integration risk for the tested
pair.** The local files match upstream exactly after application. The
material risk of taking only the revert is restoring the original hang.
The residual core race raised during review limits any broader claim
about all abort paths. |

### Phase 9 — Synthesis

**9.1 Record:** In favor are the verified local regression, the second
completion site, customer evidence, independent testing, and clean
application. Against shipping the revert alone is the documented reset
hang. The open limits are runtime validation on this exact build, wider
incidence, and the extent of the residual core race.

**9.2 Record:** Assessment against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact reversal of the extra
completion. Independent testing covered the intended two-patch backport.
|
| Fixes a real user bug | PASS | Local code confirms the duplicate path.
The reviewer reported customer vmcore evidence. |
| Important issue | PASS | Command double completion and a documented
storage-reset hang with hung-task panics. |
| Small and contained | PASS | One hunk, one function, +1/−3. |
| No new feature or API | PASS | Removes a call and its braces. |
| Applies to this tree | PASS | Clean apply for the candidate and
companion, with matching upstream result hashes. |

**9.3 Record:** No exception category is needed. This is a runtime
regression fix.

**9.4 Record:** Include `94196cd3413f` followed by `cae8db99f395` in the
same v7.3.y update.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used `git describe HEAD`, read the Makefile, located the candidate
by path-limited subject search, and read its full Git message and
trailers. The subject search matched on `origin/master`. |
| 2 | Read `git show --numstat --patch` and the surrounding function at
`HEAD`. Confirmed +1/−3, the final-PDU condition, timer handling,
completion, and payload discard. |
| 3 | Ran line-limited blame, inspected the original and companion diffs
and parentage, checked ancestry against `HEAD` and release tags, and
searched path-limited file, function, and author history. These
established the introducing commit, first release candidate, teardown
history, and patch order. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read the
saved discussion, mirrored thread, and linked field report. Direct web
access to lore failed, but `b4` retrieved the thread. Scoped stable-
archive queries found the original fix and returned no matching
candidate discussion. |
| 5 | Used `git grep` and source reads in the iSCSI, Chelsio, iSER,
target transport, and task-management code. Traced receive, abort-work,
reset-wait, and connection-release paths. |
| 6 | Compared Git blobs, checked local history and ancestry, dry-ran
the revert, applied the pair to temporary `HEAD` files, and compared
both output hashes. The checked-out source files were unchanged. |
| 7 | Read `MAINTAINERS`, the target and iSCSI Kconfig files, the iSCSI
Makefile, and the last 20 target-subsystem commits. |
| 8 | Cross-checked trigger and severity against local control flow,
Oberman’s customer diagnosis, and his series test result.
**Unverified:** runtime behavior on this exact v7.3.6 build, population-
wide frequency, and arbitrary unprivileged reachability. |
| 9 | Read `Documentation/process/stable-kernel-rules.rst` and evaluated
the six requested criteria using the local apply results and the
published series test. |

**YES**

 drivers/target/iscsi/iscsi_target.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 181d8b12b6c9b..26e53d69b77ab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1533,10 +1533,8 @@ __iscsit_check_dataout_hdr(struct iscsit_conn *conn, void *buf,
 		 */
 		if (se_cmd->transport_state & CMD_T_ABORTED) {
 			if (hdr->flags & ISCSI_FLAG_CMD_FINAL &&
-			    --cmd->outstanding_r2ts < 1) {
+			    --cmd->outstanding_r2ts < 1)
 				iscsit_stop_dataout_timer(cmd);
-				target_complete_cmd(se_cmd, SAM_STAT_TASK_ABORTED);
-			}
 
 			return iscsit_dump_data_payload(conn, payload_length, 1);
 		}
-- 
2.53.0

