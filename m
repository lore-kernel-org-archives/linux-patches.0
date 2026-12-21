Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873658;
	b=UucQSPm1gsVd1yNg2c7xQZnd8MBes0QYBWya/I+TufDvVRMln/yIvz8CMSzkoOqVeLtS
	 4oAAaQdBTEfvyGxG31SAJe471KDhAi1gfwHjeZdeeZrRA8w/ATQTHcnXcIBNwum7vwdyx
	 IyoVQyR/DKxhkNGJuWcwTRVl/WLrXjL75FGrG04ijoY7TTpoyPxQa7EhlZhtRBjRHRacF
	 qW9miNWMrSgbp3zONrxVeTiKQr/qbTHHNMHnt4EI6qTsbUiiULK+c3Duk+Lyp9pgIyEdW
	 XhrqvXcnNA19dNQd9nl2sBmyNGIt6snx3d2cQEpjIoJHqqLOfjl49jP+UMGDLsExkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1LJQNyM8uzHtrDNF4ZieKqJZX5+0pHhfiDsapVn0fOY=;
	b=NbzrMhptVbgEYEqiNESEWSdhd8lKWvXKEOBybUaR+cKZ4KPO3EyZGbUJARLbC/QiEXsW
	 YMZq3uCF+NMrHe1GozCZHdB47CGjsdPb5A4YqpdMcYkzlbqGlaxAeD556qPSxNDo/K3Yz
	 yxdIiq0As4GP4q2X1CZvYbvSDxdp5TZ4TmPPWRDGG8thDjFN1f8ZCl5lNqed2GXMuraZx
	 Y4/2BOFs9GBsMYjSbeeeqhc9rz+dXhd2vuhQW36lQbb+Cro81IA8ld9EeOECGPLjuP0gK
	 X3+w1065LG6JLaFwKEKAIN2Lct54xNlvwUfzcHd1BUNjKMHFzqkQDJlGe73BO4RQPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMVe9RZq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF3E60A2604;
	Mon, 21 Dec 2026 17:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMVe9RZq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B891F000E4;
	Mon, 21 Dec 2026 17:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873658;
	bh=1LJQNyM8uzHtrDNF4ZieKqJZX5+0pHhfiDsapVn0fOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMVe9RZqnCQIaQpHUWaojTzxKcqMspgo07+lWe6xW/McBuexAWmEdUjPF6hUbv0dO
	 OTXuvCPMoGNGk504v1tMbmS7KaRME2VuPaf2+aOvyY4eeal+4mSkjym1k9dkN2sc57
	 MRVFuwkm9C6Q27toD6BsM9vXxwqJ0At+P8mfIDZW6OU9FkDhiEfIzTeMEktLaGe7iI
	 eCwX7xSXkP0+jLuXNqb8rtofCT/0RASe8N1m6B54WoKcscs4Z7y8HboyGozhg9djmR
	 rKRz6OnGuzFOovd5nFo6dEmq1T1mgNUZAmvBBtNMbj7VxVAUpGhAefZt1e2EhM//aJ
	 R0JB2WxBZYeyg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: pcm: Propagate snd_pcm_stop() errors in snd_pcm_drop()
Date: Mon, 21 Dec 2026 11:52:46 -0500
Message-ID: <20261221171316.1184659-251-sashal@kernel.org>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit c1d6580f70951de5952cf9142829c0d2d291aa43 ]

snd_pcm_drop() currently ignores the return value of
snd_pcm_stop() and returns a pre-initialized zero instead.

Store the return value of snd_pcm_stop() in 'result' so that any
error is propagated to the caller.

Found by manual code inspection.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://patch.msgid.link/20260916094014.33609-1-phucduc.bui@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c1d6580f7095` to the checked-out **v7.3.6** tree. A PCM
application can receive success from `SNDRV_PCM_IOCTL_DROP` while its
playback stream remains `DRAINING` and the kernel has issued no STOP.
The patch returns `-EBADFD` for that failed operation. I verified the
difference in a focused before-and-after test of the local PCM code.
[DROP implementation](/home/sasha/linux-
cve/sound/core/pcm_native.c:2264)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: pcm`. Action `Propagate`. The stated
intent is to return the result of `snd_pcm_stop()` to the DROP caller. |
| 1.2 Tags | `Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>` ·
`Link:
https://patch.msgid.link/20260916094014.33609-1-phucduc.bui@gmail.com` ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are the complete
trailers. |
| 1.3 Body | The author found the discarded return value by manual
inspection. The message identifies false success but gives no failing
workload, crash trace, affected version, or test result. |
| 1.4 Hidden fix | The subject describes the fix directly. Its
significance comes from what DROP promises an application: a successful
transition of the linked streams to `SETUP`. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/core/pcm_native.c`, **+2/−2**. Both
edits are inside `snd_pcm_drop()`. |
| 2.2 Before and after | The first hunk removes the zero initializer
from `result`. The second assigns `snd_pcm_stop(...)` to `result`. Every
path reaching `return result` executes that assignment. The earlier
`-ENXIO` and `-EBADFD` returns remain direct. |
| 2.3 Mechanism | `snd_pcm_pre_stop()` returns `-EBADFD` for an `OPEN`
stream. Group validation checks every member before executing any stop
action. DROP discards that validation failure. The low-level
`snd_pcm_do_stop()` itself returns zero even if the driver’s STOP
callback returns an error, so the candidate does not expose driver
errors. |
| 2.4 Quality | The assignment fixes the false success at the point
where the error is lost. It changes no lock, callback, or state
transition. The observable compatibility change is confined to callers
that previously received success after a rejected stop. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The ignored call and zero initializer trace to
`1da177e4c3f4`, the initial Git import tagged `v2.6.12-rc2`. That is the
earliest verifiable version. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspection of
the initial import independently confirms the discarded stop result. |
| 3.3 File history | Recent local changes include `ac38ef8274d0`, which
unlinks streams before release, and `bac6a5a3c962`, which addresses
drain/unlink lifetime. The ioctl still discards the stop result after
those changes. |
| 3.4 Author | bui duc phuc has other ALSA core error-handling commits,
including `ae1f30f4bdaa` and `a0a47b0ae2d8`. The local `MAINTAINERS`
lists Jaroslav Kysela and Takashi Iwai for SOUND. |
| 3.5 Prerequisites | The patch uses the existing `int` return from
`snd_pcm_stop()`. It references no prerequisite, and both hunks apply
directly to local source. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID and found
one revision, v1. The two-message thread contains the submission and
Iwai’s reply confirming application to `for-next`. The reply raises no
objection and makes no stable recommendation. [Original
discussion](https://lore.kernel.org/linux-
sound/20260916094014.33609-1-phucduc.bui@gmail.com/T/) |
| 4.2 Review | Both SOUND maintainers, `linux-sound`, and `linux-kernel`
were recipients. Iwai replied and signed off. The thread contains no
independent test report. [Maintainer
reply](https://lore.kernel.org/linux-sound/87se39jt7f.wl-tiwai@suse.de/)
|
| 4.3 Bug report | The linked message is the patch submission. It
attributes discovery to inspection. I found no separate user report or
affected-user count. [Submission](https://lists.openwall.net/linux-
kernel/2026/09/16/1065) |
| 4.4 Series | A standalone `[PATCH]`. The separately posted change to
move the DROP state check under the stream lock addresses a different
failure and is unnecessary for this return-value fix. [Separate locking
patch](https://lists.openwall.net/linux-kernel/2026/10/06/1077) |
| 4.5 Stable discussion | No stable-specific technical argument surfaced
in the searches. Direct stable-archive queries returned errors, so
archive-wide absence is **unverified** and carries no weight in the
verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `snd_pcm_drop()`. |
| 5.2 Callers | `snd_pcm_common_ioctl()` returns the result to native
and compat callers. `snd_pcm_kernel_ioctl()` also returns it.
`snd_pcm_release_substream()` calls DROP after unlinking and ignores its
result. |
| 5.3 Callees | DROP checks the addressed stream, acquires the stream
lock, resumes a paused stream if necessary, and calls `snd_pcm_stop()`.
The stop action selects single-stream or group handling. An `OPEN`
member aborts group validation before `snd_pcm_do_stop()` or
`snd_pcm_post_stop()` runs. |
| 5.4 Reachability | Userspace can link two equally prepared streams and
issue `HW_FREE` on one unmapped member. That member moves to `OPEN`
while its peer stays `PREPARED`. DROP on the peer passes its own initial
check, fails the group check, and returns zero on v7.3.6. This path
needs no race. [Link checks](/home/sasha/linux-
cve/sound/core/pcm_native.c:2310) · [Per-stream
HW_FREE](/home/sasha/linux-cve/sound/core/pcm_native.c:956) · [Group
validation](/home/sasha/linux-cve/sound/core/pcm_native.c:1282) |
| 5.5 Analogues | The neighboring PAUSE ioctl already returns its action
result. `snd_pcm_drain_done()` also returns its single-stream stop
result. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `HEAD` is `1a0388846138`, exactly tagged `v7.3.6`. The
Makefile reports `7.3.6`. The reviewed file matches `HEAD` and contains
the ignored call. |
| 6.2 Application | `git apply --check --verbose` succeeded. Both hunks
matched at a three-line offset. No edits or prerequisite backports are
needed. |
| 6.3 Equivalent fix | Local path-limited history and direct inspection
show no equivalent correction. The local function still returns its
initialized zero after calling stop. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**. This is the ALSA PCM core shared by
playback and capture devices built with `CONFIG_SND_PCM`. |
| 7.2 Activity | The latest 20 local `sound/core/` changes include PCM
lifetime, DMA synchronization, and timestamp fixes. The subsystem is
active, while blame dates this particular defect to the initial import.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Applications with access to the affected PCM devices,
particularly applications managing linked streams. |
| 8.2 Trigger | A linked peer reaches `OPEN` while the addressed stream
remains eligible for DROP. The relevant ioctls require PCM device access
and have no additional capability check. Field frequency is unknown. |
| 8.3 Severity | **MEDIUM**. A playback member can finish draining
individually, then undergo `HW_FREE` while its peer is still draining.
In the focused test, DROP on that peer returned `0`, issued zero STOP
callbacks, and left it `DRAINING`. With the patch it returned `-EBADFD`,
accurately reporting that playback had not been stopped. [Per-stream
drain completion](/home/sasha/linux-cve/sound/core/pcm_lib.c:217) |
| 8.4 Trade-off | **Moderate benefit, very low regression risk.** A
caller can detect that its immediate-stop request failed and decide how
to recover. Successful DROP operations keep their existing result. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is a reachable,
tested false-success case on a state-changing ioctl, coupled with a two-
line correction that applies cleanly. The limits are that the patch only
reports the failed stop, and neither field frequency nor hardware-level
testing was established.

**9.2 Record:** Applying the requested checklist and the [local stable
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10):

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The local before-and-after test
observed `0` versus `-EBADFD` on the failed group stop, and success on a
valid group stop. Hardware and locking were mocked. |
| Real user-visible bug | PASS | The userspace ioctl returns the
discarded result directly. |
| Important issue | PASS | An immediate-stop request can report
completion while playback remains in the draining state and receives no
STOP. |
| Small and contained | PASS | Two lines replaced in one function. |
| No new feature or API | PASS | The existing ioctl returns an existing
PCM state error. |
| Applies to this tree | PASS | Both hunks passed the dry run on v7.3.6.
|

**9.3 Record:** No exception category applies. This qualifies as an
ordinary correctness fix.

**9.4 Record:** The verified playback-control failure warrants
backporting to this checkout.

### Verification

- **Phase 1.** Located the exact subject on `origin/master` and read
  `git show` for `c1d6580f70951de5952cf9142829c0d2d291aa43`. The body
  and three trailers match the submission.
- **Phase 2.** Inspected the patch, numstat, and full local DROP and
  stop-action bodies. Confirmed the two replacements, all return paths,
  and the unconditional zero in the driver-facing stop action.
- **Phase 3.** Ran line-limited blame, inspected the initial import and
  its exact tag, checked ancestry, and searched path-limited file and
  author history. The initial import is an ancestor of local `HEAD`. The
  candidate is present on `origin/master`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both messages
  from the retrieved mailbox. Direct web and raw-lore fetches failed,
  but the mailbox supplied the complete original thread. Web searches
  and three targeted b4 stable-list queries did not establish any
  separate stable discussion.
- **Phase 5.** Traced native, compat, kernel-ioctl, and release callers.
  Read the link, hardware-free, group-validation, stop, pause, and per-
  stream drain-completion code. Confirmed that group validation precedes
  every STOP callback.
- **Phase 6.** Checked `git describe`, Makefile version fields, local
  history, ancestry, source status, and `git apply --check --verbose`.
  The reviewed source matches `HEAD`. Initial sandbox commands failed
  because `/tmp` had exhausted its inodes. The checkout checks succeeded
  on retry.
- **Phase 7.** Checked `MAINTAINERS`, PCM Kconfig and Makefile entries,
  playback and capture file operations, and the latest 20 path-limited
  `sound/core/` commits.
- **Phase 8.** Compiled the relevant local functions before and after
  applying the patch to a temporary copy. Tested `PREPARED/OPEN` and
  `DRAINING/OPEN` linked pairs, a valid group DROP, an addressed `OPEN`
  stream, and a driver STOP returning `-EIO`. Both failed-group cases
  changed from `0` to `-EBADFD`. The controls passed on both versions.
  The first test setup hit the full `/tmp` inode table and succeeded
  with workspace-local temporary storage. **Unverified:** physical-
  device behavior and field incidence.
- **Phase 9.** Compared the verified behavior, test scope, diff size,
  and apply result against the checkout’s stable rules. The decision
  rests on the observable ioctl failure.

**YES**

 sound/core/pcm_native.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 15b7d5cf2f4c5..aa3596d847ce6 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2295,7 +2295,7 @@ static int snd_pcm_drain(struct snd_pcm_substream *substream,
 static int snd_pcm_drop(struct snd_pcm_substream *substream)
 {
 	struct snd_pcm_runtime *runtime;
-	int result = 0;
+	int result;
 	
 	if (PCM_RUNTIME_CHECK(substream))
 		return -ENXIO;
@@ -2310,7 +2310,7 @@ static int snd_pcm_drop(struct snd_pcm_substream *substream)
 	if (runtime->state == SNDRV_PCM_STATE_PAUSED)
 		snd_pcm_pause(substream, false);
 
-	snd_pcm_stop(substream, SNDRV_PCM_STATE_SETUP);
+	result = snd_pcm_stop(substream, SNDRV_PCM_STATE_SETUP);
 	/* runtime->control->appl_ptr = runtime->status->hw_ptr; */
 
 	return result;
-- 
2.53.0

