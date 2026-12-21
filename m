Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873987;
	b=vJdjpxj7PBYDF0iEunKXVBkXyn/o/6N9160jpYQoW0KxWByH1bijxqu4uSZnTd0aanSX
	 E1QKVflqtjERc5GiJda8qsbTS0YDeIZOgzJrPSPTls1cXMcaUX0zjffPOh7GaEZmRE2AN
	 KUIZBQ2f/DwNxfSALwWj1l2xj4Q9Eec7WbWbkECiMdKr9LYUZhUomF0YRusTHSAdJ2N1B
	 wPimoVhwchumJ9HltmY3MA5gP8quF8/eMyr3PeU9E4om/jMXiFu/EA5n0Fu1rOGffOWMm
	 z2YIsVJDO4EopWtfOvbU6B2EK7Tl9HSJMwrzeoycVgh4bRW2IYrUkNTuOfm76JjY6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zo+m8C8GkeNqttt9wsX/J9ocrcx0CIFQyy89b4IjcFc=;
	b=OxbDJ0jlkPQ6TIfzjhzrIJ2xUopv1CH1spGs/DfGaF608HTpHJqxrklqSeje9nkzogQt
	 SFGYNmJfNWWW5dLmIpBcOIvVRhKDFzHneMC2/UzSXgWH3upzaiy8BSVd0IBqmVKj7VqgM
	 nkVQ8J5ZsKF7U0DXLXGq4o+LKusCfAeQT4sPnE/mmRJMez+RPPmzcHU8gIHVgqznXFoNv
	 Nulu+eDpmuU192sygFzEX7jq5Xm5ddnAeSAt+Y4F5a+9oUPzFdVCpSUvqDupT8iHQi/Ia
	 JcF5bTBr49/gPkpI2wo3dor2Ms56Z+YYcwkVjhZCOVy5D/15tsEMmOCvsWuu1TLo51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Saorm4Ub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C91606AF27;
	Mon, 21 Dec 2026 17:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Saorm4Ub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11D21F000DA;
	Mon, 21 Dec 2026 17:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873986;
	bh=zo+m8C8GkeNqttt9wsX/J9ocrcx0CIFQyy89b4IjcFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Saorm4UbIskr8+tClgRLzat6KCxSqtjg0Xr4QLLSyKksPO9WhpY952yU27y/e65nS
	 AN23vLIz+rOGxrvaOnXqujnT2orzo17vg1cCI1HlMUVTMpaJa4t1LKR67D0TlNAkIo
	 SgkjFJUE8RhEsTwMFeDLf1ZdP+GTJSg55oNnbaCrFSDvW3b8J+G/7Ldckz3tIDUNUN
	 m+QBcdLM44dc+ii440X9nHirWx4Cpw9rfmu0P+MXWxaH9sZNPrrfVoXqflogDKr/DD
	 x9gEjt4TA4yEYu0G+3m6YhRMFNAvo1c6b3NSb8XrocAtaOkeqDe4h+GuN9w5iUHupK
	 jJw1RHrckemXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: seq: Don't lose partial read failure
Date: Mon, 21 Dec 2026 11:55:35 -0500
Message-ID: <20261221171316.1184659-420-sashal@kernel.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit 7e1f297fcef8fc3376774ed40e5f2b5ad9098e43 ]

snd_seq_read() returns an error even if one or more events have been
successfully read before the error (except for -EAGAIN case), but this
rather doesn't follow the POSIX standard that wants the processed
bytes.  Change the behavior to return the processed bytes when it's
positive, instead.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007172533.14667-8-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7e1f297fcef8` to the checked-out `v7.3.6` tree.**
`snd_seq_read()` can return `-EFAULT` after it has copied a complete
event to userspace and removed that event from the FIFO. The caller
loses the byte count, and retrying cannot recover the consumed event. In
a focused test, the original function returned `-EFAULT` after one
28-byte event. The patched function returned `28` and left the failed
event available for retry. The patch applies cleanly, and the patched
kernel object builds.

### Phase 1. Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: seq:` is the subsystem. “Don’t lose” means
preserve the count of bytes successfully read before a later error. |
| 1.2 Tags | `Reported-by: Sashiko <sashiko-bot@kernel.org>` · `Signed-
off-by: Takashi Iwai <tiwai@suse.de>` · `Link:
https://patch.msgid.link/20261007172533.14667-8-tiwai@suse.de`. These
are the complete trailers. |
| 1.3 Body | The author identifies the existing `-EAGAIN` exception and
explains that other errors can hide completed reads. The message gives
no affected version, crash trace, or runtime test. POSIX explicitly
requires a byte count when a signal interrupts a read after progress.
The concrete ALSA copy-fault case is verified independently below.
[Original submission](https://patch.msgid.link/20261007172533.14667-8-
tiwai@suse.de) · [POSIX `read()`](https://pubs.opengroup.org/onlinepubs/
9799919799/functions/read.html) |
| 1.4 Hidden fix | This is an explicit user-visible correctness fix. The
evidence is the mismatch between the return value and events already
consumed. |

### Phase 2. Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk, **3 additions and 3
deletions** in `snd_seq_read()`. [Local source](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:480) |
| 2.2 Before and after | Before, only `-EAGAIN` yielded to a positive
`result`. After, any positive `result` is returned. With zero completed
bytes, a negative error is returned, or zero if there was no error. The
existing call to put back the current cell still runs before the return
decision. |
| 2.3 Mechanism | A successful iteration frees its cell and counts its
bytes. A later header or payload copy can fail with `-EFAULT`. The old
return discarded the only count of those completed events. A partly
copied event is excluded from that count. [Read loop](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:447) · [Payload
copy](/home/sasha/linux-cve/sound/core/seq/seq_memory.c:147) |
| 2.4 Quality | The change is confined to the return decision. The
regression risk is the intentional difference a caller sees after
partial progress. Event layout, locking, and FIFO ownership follow the
same code on both sides of the patch. |

### Phase 3. Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the `-EAGAIN` exception and the error-first return
trace to `1da177e4c3f41`, the `v2.6.12-rc2` Git import. I verified both
lines in that snapshot. This establishes a lower bound on the bug’s age.
Its pre-Git origin is unverified. |
| 3.2 Introducing commit | There is no `Fixes:` target to follow. The
import containing the behavior is an ancestor of local `HEAD`. |
| 3.3 File history | Nearby changes include `705dd6dcbc0ea`, which
cleared a variable-event pointer on read, and `c2c2489fb5dc4`, which
changed `clientptr()` RCU handling. The local file still has the
original return logic. |
| 3.4 Author | Takashi Iwai is a listed SOUND maintainer. His local
sequencer history includes the compat-ioctl fix `1c1967f098cf7` and the
`clientptr()` change. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The entire local `seq_clientmgr.c` and the
candidate’s parent version have the same Git blob, `ba5619d0b0b0b`. The
patch uses only existing variables and helpers. It stands alone. |

### Phase 4. Mailing-list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v3 patch 7/7. The read
fix was v1 patch 5/5 and v2 patch 7/7. All three submissions have the
same patch ID. Cezary Rojewski questioned whether the final `err < 0`
test was redundant and explicitly called that concern nonblocking. Iwai
preferred the explicit check at the userspace return boundary. No later
revision appeared in the searches. [Submission](https://patch.msgid.link
/20261007172533.14667-8-tiwai@suse.de) · [Review
exchange](https://lore.kernel.org/linux-sound/87cxtk5rnq.wl-
tiwai@suse.de/) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify Iwai,
`linux-sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`.
Rojewski participated in review. The commit carries no formal review or
test trailer. |
| 4.3 Report | Sashiko is the credited reporter. The linked message is
the patch submission. The archive search did not establish a separate
runtime report, a reporter severity rating, or an affected-user count. |
| 4.4 Series | The six siblings address a compat ioctl, PCM test driver
issues, proc/card cleanup, and loopback control flow. The cover letter
attributes revision changes to those patches, and the read fix’s
identical patch IDs confirm its diff stayed constant. [Series cover
letter](https://lore.kernel.org/linux-
sound/20261007172533.14667-1-tiwai@suse.de/) |
| 4.5 Stable discussion | The original thread contained no stable
nomination or objection. Exact-subject and broader stable-list searches
found no substantive discussion of this fix. The broader hits were
release material matching unrelated text. |

### Phase 5. Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | `snd_seq_read()` is the sole changed function.
|
| 5.2 Callers | `snd_seq_f_ops.read` points to `snd_seq_read()`. The
sequencer registers these operations on its character device. VFS
invokes the callback for `read()` and through its `readv()` fallback.
[Registration](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:2681) · [VFS read
dispatch](/home/sasha/linux-cve/fs/read_write.c:572) · [Vectored
dispatch](/home/sasha/linux-cve/fs/read_write.c:848) |
| 5.3 Callees | `snd_seq_fifo_cell_out()` dequeues a cell.
`copy_to_user()` and `snd_seq_expand_var_event()` transfer its contents.
`snd_seq_cell_free()` releases a completed cell. On error,
`snd_seq_fifo_cell_putback()` restores the current cell to the head when
it still belongs to the active pool. [FIFO
implementation](/home/sasha/linux-cve/sound/core/seq/seq_fifo.c:150) ·
[Cell release](/home/sasha/linux-cve/sound/core/seq/seq_memory.c:233) |
| 5.4 Reachability | `read()` → `ksys_read()` → `vfs_read()` →
`snd_seq_read()`. Opening `/dev/snd/seq` for input creates a client
FIFO. The path is reachable by an unprivileged process with device read
access. [Syscall](/home/sasha/linux-cve/fs/read_write.c:705) ·
[Sequencer open](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:305) |
| 5.5 Similar code | The native sequencer write path and the OSS
sequencer read path already give a positive transfer count precedence
over a later error. [Native write](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:1116) · [OSS read](/home/sasha/linux-
cve/sound/core/seq/oss/seq_oss_rw.c:75) |

### Phase 6. Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `HEAD` is exactly `v7.3.6`, commit `1a0388846138`.
The old `-EAGAIN` exception and error-first return are present at lines
483–487. [Local return path](/home/sasha/linux-
cve/sound/core/seq/seq_clientmgr.c:483) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check --index`
succeeded with the upstream diff. The complete patched `seq_clientmgr.c`
also compiled to a kernel object using this checkout’s configuration and
headers. |
| 6.3 Equivalent fix | The path-limited history search found no
equivalent partial-read fix. The old code and the observed `-EFAULT`
result independently confirm the bug remains in this checkout. |

### Phase 7. Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for ALSA sequencer clients. This is
the native sequencer’s userspace read interface. Its build is controlled
by `CONFIG_SND_SEQUENCER`, enabled in the local configuration.
[Sequencer Makefile](/home/sasha/linux-cve/sound/core/seq/Makefile:19) |
| 7.2 Activity | The 20 most recent local sequencer commits include
compat, locking, timer, and teardown fixes. Blame establishes that this
particular return rule predates that recent work. |

### Phase 8. Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Applications reading multiple events from the
native ALSA sequencer in one call. |
| 8.2 Trigger | At least one event completes, then a later event
encounters a non-`EAGAIN` error such as a user-copy fault. This requires
no timing race. An undersized variable-event payload buffer returns
`-EAGAIN`, a case the old code already handled after progress. Field
frequency is unverified. [Payload size check](/home/sasha/linux-
cve/sound/core/seq/seq_memory.c:183) |
| 8.3 Severity | **MEDIUM.** The application receives an error with no
count for events it already consumed. Those events cannot be read again.
The verified consequence is loss of sequencer input from the
application’s perspective. |
| 8.4 Trade-off | **Moderate benefit, very low regression risk.** The
test distinguished the two behaviors on later copy faults and confirmed
the existing results for first-event faults, `-EAGAIN`, zero-length
reads, and successful reads. |

### Phase 9. Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** demonstrable loss of the completed-event
count, a long-standing reachable path, matching ALSA precedent,
maintainer review discussion, a clean apply, a successful object build,
and focused tests. **Limitations:** the trigger is narrow, field
incidence is unknown, and testing used a harness with simulated FIFO and
user-copy operations. |
| 9.2 Stable rules | Results below. The local rules include user-visible
correctness defects among qualifying issues. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exceptions | None applies. The ordinary bug-fix criteria cover
this change. |
| 9.4 Decision | The demonstrated loss of completed input justifies
applying the upstream patch unchanged to this checkout. |

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The return follows the
completed-event counter. Ten focused cases ran on each version, and the
patched object built. |
| Fixes a real user-visible bug | **PASS** | A copy fault after one
complete event produced `-EFAULT` on the local code and `28` on the
patched code. |
| Important issue | **PASS** | The consumed event cannot be recovered by
retrying. Severity is medium. |
| Small and contained | **PASS** | Three lines added, three removed, one
function. |
| No new feature or API | **PASS** | Corrects the result of the existing
read operation. |
| Applies to this tree | **PASS** | Identical preimage and successful
indexed apply check. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `HEAD`, the exact tag, and Makefile version. Located the
candidate with a path-limited subject search and read its full commit
message and trailers. |
| 2 | Inspected `git show`, `--numstat`, the entire read loop, and the
payload-copy helper. Confirmed the single hunk and the ordering of copy,
cell release, accounting, and error return. |
| 3 | Ran line-limited blame, inspected the Git import, checked
ancestry, and searched file and author history with path limits.
Compared the local and upstream-parent blob IDs and checked Iwai’s
maintainer entry. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the saved
review thread and cover letter, and computed the patch ID from each
archived revision. Direct lore web requests returned HTTP 403, so I used
`b4` and the public-inbox mirror to check the discussion and stable
searches. Retrieved the POSIX text directly. [Archived
thread](https://lore.kernel.org/linux-
sound/20261007172533.14667-8-tiwai@suse.de/) |
| 5 | Used `git grep` and source inspection for the callback,
registration, syscall dispatch, FIFO operations, payload handling, and
sibling return conventions. Semcode was unavailable. |
| 6 | Ran `git apply --check --index`, checked local and subsequent file
history, and built the patched translation unit with Kbuild in a
temporary directory. The final tracked worktree check was clean. |
| 7 | Inspected Kconfig, Makefiles, the local configuration,
`MAINTAINERS`, and 20 path-limited subsystem commits. |
| 8 | Compiled both versions of the actual read function in a userspace
harness. Fixed-event and variable-payload copy faults after one event
changed from `-EFAULT` to `28`. The other eight cases gave identical
results, and retry assertions passed. The initial harness compile needed
the kernel header’s `__packed` definition. There was no `/dev/snd/seq`
for a live-device test. |
| 9 | Checked the results against the local stable rules. A sandbox
space error interrupted the final read-only checks. The retries
completed and confirmed the `readv()` path, exact tag, clean tracked
worktree, and built object. |

**YES**

 sound/core/seq/seq_clientmgr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/core/seq/seq_clientmgr.c b/sound/core/seq/seq_clientmgr.c
index ff33f6d727288..38b823338cc56 100644
--- a/sound/core/seq/seq_clientmgr.c
+++ b/sound/core/seq/seq_clientmgr.c
@@ -480,11 +480,11 @@ static ssize_t snd_seq_read(struct file *file, char __user *buf, size_t count,
 	if (err < 0) {
 		if (cell)
 			snd_seq_fifo_cell_putback(fifo, cell);
-		if (err == -EAGAIN && result > 0)
-			err = 0;
 	}
 
-	return (err < 0) ? err : result;
+	if (result > 0)
+		return result;
+	return err < 0 ? err : 0;
 }
 
 
-- 
2.53.0

