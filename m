Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873379;
	b=t0Dc/LwBkUiFC6Ic+CGpKmCGSI7Z3CffgiPFzzCfq4BQjxHImJGNRq0+WEO5x7OJCdrZ
	 3TJYI5BM+m2FUsAmY310e+WzOXCbTan61wmWFLlZLpBjw6XRpLQS70RiKtYm3+miAQOsW
	 z9ctkHrepmjTUlBRgRn+pBUHJXciwYY9bKZqmULS7DHF48698KM/K++hi6UhoqjVIkV7j
	 onuT/fivs5aDbs4AyleSWMic7Oc3MRAp6+ckby90U8Qghq4xlTHTUis3qtafCa0B7RMD4
	 o9r3YbkSfLU6H0aeMUWAnl+qJu9fVJzg9pnnIaTE7y13CNlDq0FQZ2Q7ztlwqXtJq9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SyN2kRUQvY1BxRJCvhzX+D8AOV80vf+dbc+7OMtDWLc=;
	b=Ikm7wXp5CLiXCZ90+ohPgUp0dl3a0czI1H6UaX69LaO3wa+VsEMy/qAcWm3YXXW9zwJ2
	 g7ALXzxf309cf0Cd9m55PkONOBNEHqPukUy/C9zJpmt17lI05Lhggei+kh9gWJ49HcjIl
	 ACqpous6neo5NbNmt0MuhN0ZWDB31sp6K+6LZ+WPTU28PzvoOwA/ADriBLlUtqYUEO+7k
	 osrgMP0PSCbkKONUaxoxw6oypyvpwiOx6hplbGP/eTho9OUEXV+UqW8EVKVkNpnsTxCc4
	 dv0lvYOqwe9HFnRu152t13U5sXHt4Z3zKyd2yDpH7dgJycN8X7PwQUVJIzcBdbd3JGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDt6lle8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2955260777A5;
	Mon, 21 Dec 2026 17:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDt6lle8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D2E1F000E4;
	Mon, 21 Dec 2026 17:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873378;
	bh=SyN2kRUQvY1BxRJCvhzX+D8AOV80vf+dbc+7OMtDWLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDt6lle8toPqu3yT8sVJBdz3PES7a5TyEdJYixbciCd4XnhhEsGR4bRa3253FZ5sZ
	 HLn7d8Sc1vNyqErdjsYodDciZXp4lc7iPd+WmpEOCxwfI77184RRbOp4IcBEPd2xlf
	 RtzaNFU113K9F2/ORfrpeFx5oLQSi8qdV1bpr6CdKFYsuP5V6hFhJu+Oj3LE2p4gpd
	 uGRzN8v0oIJ/T0kHm2kBpRtZFkjrOQ559h2u9hEZFBhIb6np5tw2iJcZ76L4NOO5Jh
	 wszcdSfuPAeuazpg78W4EIN0Zx+cf+oYKsgiT/cwWsj9uY0xQ0OwpK1XtsdggTidM/
	 N5Ecx1CTT754Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	vkoul@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: compress: Set the draining state before the drain trigger
Date: Mon, 21 Dec 2026 11:50:14 -0500
Message-ID: <20261221171316.1184659-99-sashal@kernel.org>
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

From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

[ Upstream commit 84aede82dd4e628d863d5eb597f3b164f1c1f2d9 ]

The state of the stream is set to SNDRV_PCM_STATE_DRAINING only after the
drain trigger has been sent to the driver.

Drivers can not block in the trigger callback and the drain is completed
asynchronously: snd_compr_drain_notify() can be called either from the
trigger callback itself or from a different context as soon as the
trigger returns. If that happens before the core updates the state then
the notification is lost: the state is overwritten with DRAINING right
after it and the wait for the drain to complete will not be woken up.

Set the state before the trigger is issued and restore it if the trigger
fails. The partial_drain flag is cleared on the error path as well as it
would otherwise be left set for the next drain.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261007084955.1256-5-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `84aede82dd4e` to the checked-out **Linux v7.3.6** tree. A
driver can complete a drain before the ALSA core starts waiting. The
core then overwrites the completed state with `DRAINING`, leaving the
application waiting for a notification the driver already delivered. I
verified an asynchronous completion path in this tree, applied the patch
to a temporary copy, compiled the patched source, and tested both drain
operations. [Local wait helper](/home/sasha/linux-
cve/sound/core/compress_offload.c:931) · [Completion
callback](/home/sasha/linux-cve/include/sound/compress_driver.h:241)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: compress`, action `Set`. The stated
  intent is to enter `DRAINING` before asking the driver to drain.
- **1.2 Record:** The complete trailers are `Signed-off-by: Peter
  Ujfalusi <peter.ujfalusi@linux.intel.com>`, `Link: https://patch.msgid
  .link/20261007084955.1256-5-peter.ujfalusi@linux.intel.com`, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original submission](https://patch.msgid.link/20261007
  084955.1256-5-peter.ujfalusi@linux.intel.com)
- **1.3 Record:** The author describes two failures. Early completion
  can leave a drain ioctl blocked. A rejected partial drain can leave
  `partial_drain` set for the next operation. The message gives the
  ordering that causes the hang, with no affected-version claim, crash
  trace, or field report.
- **1.4 Record:** The fix is explicit. Although the subject uses “Set,”
  the body identifies the lost completion and the missing error
  rollback.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `sound/core/compress_offload.c`, changes by
  **+23/−1** across five ordinary diff hunks. The three affected
  functions are `snd_compress_wait_for_drain()`, `snd_compr_drain()`,
  and `snd_compr_partial_drain()`.
- **2.2 Record:** Hunk 1 removes the state write from the wait helper
  and documents the caller’s responsibility. Hunks 2–3 save the prior
  state in the full-drain handler, set `DRAINING` before the trigger,
  and restore the saved state on error. Hunks 4–5 do the same for
  partial drain and clear `partial_drain` on error. A rejected partial
  drain preserves `next_track`, so it can be retried. [Full
  drain](/home/sasha/linux-cve/sound/core/compress_offload.c:966) ·
  [Partial drain](/home/sasha/linux-
  cve/sound/core/compress_offload.c:1018)
- **2.3 Record:** This is a completion-ordering bug. The notifier sets
  `SETUP` for full drain or `RUNNING` for partial drain, then wakes the
  queue. The old code can overwrite either result. The patched code
  preserves it, so the wait predicate succeeds even if the wake happened
  before the caller reached the wait. A stale `partial_drain` flag would
  also make a later full-drain notification choose `RUNNING`.
  [Notifier](/home/sasha/linux-cve/include/sound/compress_driver.h:241)
  · [Wait predicate](/home/sasha/linux-
  cve/sound/core/compress_offload.c:952)
- **2.4 Record:** Regression risk is low. The driver sees the intended
  in-progress state earlier. Both error paths restore the saved state,
  and the patch adds no lock, allocation, interface, or change to the
  wait predicate.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the helper’s late state write to
  `917f4b5cba78`. That version initially waited on a separate completion
  flag. **`f44f2a5417b2` introduced the specific lost-completion hang**
  by making both notification and waiting depend on `runtime->state`.
  Both commits first appeared in v3.13. The separate stale-flag issue
  dates to `f79a732a8325`, first present in v5.8. All three are
  ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. I inspected the
  originating diffs and checked release-tag ancestry directly.
- **3.3 Record:** Recent changes in the local file address task restart,
  metadata, gapless buffer geometry, and failed parameter setup. The
  three upstream commits immediately preceding the candidate address
  module lifetime, open-file registration, and disconnect handling.
  Their diffs do not supply any part of the drain fix.
- **3.4 Record:** Peter Ujfalusi is a listed Intel ASoC and SOF
  maintainer and a recurring contributor to the local compressed-audio
  core. His local commits include `eadf0118ab29` on gapless buffer
  geometry and `612109762a80` on failed parameter setup. Vinod Koul is
  the listed compressed-audio maintainer. [Compressed
  audio](/home/sasha/linux-cve/MAINTAINERS:25631) · [Intel
  ASoC](/home/sasha/linux-cve/MAINTAINERS:12988) ·
  [SOF](/home/sasha/linux-cve/MAINTAINERS:25691)
- **3.5 Record:** The fix stands alone. Local handlers, state type,
  flags, notifier, and wait queue provide everything it uses. Applying
  and compiling patch 04 by itself confirmed that conclusion.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v5
  04/28**. It found series revisions v1 through v5. This individual fix
  was new in v5. During v4 review, Mark Brown identified the interval in
  which the DSP could finish first. Ujfalusi agreed and proposed saving
  and restoring the state on trigger failure. Brown subsequently
  acknowledged applying the v5 series upstream. The retrieved v5 thread
  contains no objection or stable nomination for patch 04. [Brown’s
  review](https://lore.kernel.org/r/asTBaMNMC2UlWaKC@sirena.co.uk) ·
  [Ujfalusi’s reply](https://lore.kernel.org/r/9724b0b1-80dc-4e73-a02c-
  363354de0035@linux.intel.com) · [Maintainer response](https://lore.ker
  nel.org/r/179137184235.2423942.7003058373537926327.b4-ty@b4)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Vinod Koul,
  Jaroslav Kysela, Takashi Iwai, Liam Girdwood, Mark Brown, and `linux-
  sound`. Brown’s review comment is directly documented. The recipient
  list alone establishes no review endorsement from the others.
- **4.3 Record:** The `Link` points to the patch. The evidence for
  discovery is Brown’s review. I found no separate user or sanitizer
  report and could not establish an affected-user count.
- **4.4 Record:** The larger series adds SOF IPC4 compressed audio. Its
  cover letter reports Arrow Lake IPC4 playback testing with MP3, AAC,
  and Vorbis, plus NXP IPC3 testing with no drain coverage. The cover
  letter does not claim that hardware testing exercised early
  completion. Patch 04 independently fixes the existing core. [Series
  cover letter](https://lore.kernel.org/r/20261007084955.1256-1-
  peter.ujfalusi@linux.intel.com)
- **4.5 Record:** The local stable-mail search returned no matching
  discussion. Remote stable archive queries encountered HTTP errors or
  timed out. A separate stable nomination or objection remains
  **unverified** and carries no weight in the decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The two drain handlers and their shared wait helper
  are the complete set of changed functions.
- **5.2 Record:** `snd_compr_ioctl()` calls each handler from its
  corresponding ioctl case while holding `stream->device->lock`. Both
  handlers call the wait helper after a successful trigger. The compat
  ioctl forwards to the same dispatcher. [Ioctl
  dispatch](/home/sasha/linux-cve/sound/core/compress_offload.c:1397) ·
  [File operations](/home/sasha/linux-
  cve/sound/core/compress_offload.c:1408)
- **5.3 Record:** The handlers call `stream->ops->trigger()`. The helper
  drops the device mutex and waits interruptibly for `state !=
  DRAINING`. The notifier changes that state and wakes the queue without
  acquiring the device mutex. The wait checks its condition before
  sleeping. [Wait helper](/home/sasha/linux-
  cve/sound/core/compress_offload.c:943) · [Wait
  implementation](/home/sasha/linux-cve/include/linux/wait.h:501)
- **5.4 Record:** Intel SST provides a concrete local path. Its
  compressed trigger submits a DSP drain request without waiting for
  completion. The threaded IRQ path processes the firmware’s drain
  message and invokes the registered callback, which reaches
  `snd_compr_drain_notify()`. That path can run before the ioctl thread
  executes its next state write. This establishes reachability
  independently of the new SOF driver. [SST trigger](/home/sasha/linux-
  cve/sound/soc/intel/atom/sst-mfld-platform-compress.c:184) · [Drain
  request](/home/sasha/linux-
  cve/sound/soc/intel/atom/sst/sst_stream.c:409) · [Firmware
  notification](/home/sasha/linux-
  cve/sound/soc/intel/atom/sst/sst_ipc.c:281)
- **5.5 Record:** Qualcomm Q6ASM and Q6APM also notify from end-of-
  stream event handlers. The core STOP path supplies a related state-
  handling precedent: it clears `partial_drain` before notifying.
  [Q6ASM](/home/sasha/linux-cve/sound/soc/qcom/qdsp6/q6asm-dai.c:542) ·
  [Q6APM](/home/sasha/linux-cve/sound/soc/qcom/qdsp6/q6apm-dai.c:169) ·
  [Core STOP](/home/sasha/linux-cve/sound/core/compress_offload.c:879)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. Local lines 982 and 1043 issue the triggers before
  line 943 assigns `DRAINING`. The reviewed source and notifier match
  `HEAD`. [Late assignment](/home/sasha/linux-
  cve/sound/core/compress_offload.c:943)
- **6.2 Record:** `git apply --check --verbose` accepted all five hunks
  with an eight-line offset and no conflicts. I applied the unmodified
  patch to a temporary copy of the local source and compiled
  `compress_offload.o` against the checkout’s configured kernel headers.
- **6.3 Record:** Local history contains partial-drain completion-state
  and pause-during-drain fixes. Inspection of their changes and the
  current source confirms that the late write and missing partial-error
  cleanup both persist.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — ALSA compressed-audio core. The
  affected population is users of compressed-offload devices.
  `CONFIG_SND_COMPRESS_OFFLOAD` controls the object build. [Core
  Makefile](/home/sasha/linux-cve/sound/core/Makefile:57)
- **7.2 Record:** The local `sound/core/` history is active, including
  November fixes to compressed audio, PCM, and device lifetime. Blame
  independently establishes the age of this particular bug.

### Phase 8 — Impact and risk

- **8.1 Record:** Applications using a driver that supports compressed
  drain are affected. Partial drain additionally requires playback and a
  previously signalled next track. [Partial-drain
  checks](/home/sasha/linux-cve/sound/core/compress_offload.c:1034)
- **8.2 Record:** The trigger is completion before the old helper writes
  `DRAINING`. It is timing-dependent on the verified SST path. An
  application with access to the device can issue the ioctl without a
  capability check in the drain path. Field frequency is unknown.
- **8.3 Record:** **HIGH** for the affected application. Its drain can
  wait indefinitely after the device has finished. The wait is
  interruptible, and a successful STOP can release it. The demonstrated
  impact is a stalled audio operation. [Interruptible
  wait](/home/sasha/linux-cve/sound/core/compress_offload.c:952) · [STOP
  recovery](/home/sasha/linux-cve/sound/core/compress_offload.c:879)
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The change preserves completed drains and corrects error
  recovery. Its scope is three internal functions, and both success and
  rollback paths passed focused tests.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the local driver
  completion path, the user-visible hang, independent identification
  during review, clean application, successful compilation, and passing
  state-transition tests. The residual risk is the earlier state
  becoming visible to driver callbacks. Hardware timing on this
  checkout, field incidence, and separate stable-list discussion remain
  unverified.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The wait observes early
  completion. Mock-driver tests covered immediate completion, deferred
  completion, and trigger rejection for both handlers. |
  | Fixes a real user-visible bug | PASS | The local firmware callback
  can finish while the ioctl thread still has a pending write of
  `DRAINING`. |
  | Important issue | PASS | A completed audio operation can leave its
  caller blocked indefinitely. |
  | Small and contained | PASS | One file, +23/−1, five hunks. |
  | No new feature or API | PASS | The diff changes internal state
  ordering and error rollback. |
  | Applies to this tree | PASS | All hunks applied as supplied, and the
  patched translation unit compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary user-visible hang fix.
- **9.4 Record:** Backport the individual commit to v7.3.6 as written.
  It needs no companion patch or local adjustment.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, and `git describe
HEAD`. A bounded subject search on local `master` found no match. The
same path-limited search on `origin/master` located `84aede82dd4e`. Read
its full message and trailers. |
| 2 | Compared `git show` and `--numstat` with the supplied diff. Read
the local handlers, notifier, and wait predicate. Confirmed the five
hunks, +23/−1 scope, completion states, and error behavior. |
| 3 | Ran line-range blame, inspected the historical diffs, and used
`merge-base --is-ancestor` against `HEAD` and adjacent release tags.
Checked bounded file, function, and author histories, the three
preceding upstream diffs, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Matched patch ID
`4e6cf2af0590`, read the 30-message v5 mailbox and both v4 review
replies. Direct web fetches and some archive lookups failed. Retried
through `b4` and `lei` after correcting local invocation errors. The
patch discussion was recovered. A comprehensive stable-list result was
unavailable. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace native and compat dispatch, ASoC trigger forwarding, SST request
and IRQ completion, Qualcomm notifications, and STOP recovery. |
| 6 | Confirmed the affected sources match `HEAD`. Checked recent file
history and drain-related changes. Ran the clean-apply check, applied
the patch in a temporary directory, built the x86-64 object, and
verified it contained the wait helper and ioctl handler. |
| 7 | Checked the Kconfig and Makefile entries, subsystem ownership, and
the latest 20 `sound/core/` commits. |
| 8 | Inspected device access, partial-drain gates, wait interruption,
and STOP. Tested the patched functions and real notifier with a mock
driver and wait primitive. Immediate and deferred completion, both error
rollbacks, and full drain after rejected partial drain passed. An
initial test-source extraction failed before compilation and was
corrected. There was no local `/dev/snd` for a hardware test. |
| 9 | Checked the local stable rules and candidate ancestry in mainline.
Weighed the verified local failure and test results independently of
stable-selection metadata. |

**YES**

 sound/core/compress_offload.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/sound/core/compress_offload.c b/sound/core/compress_offload.c
index 54f143f9496ea..b35cdb1ca90c3 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -947,8 +947,10 @@ static int snd_compress_wait_for_drain(struct snd_compr_stream *stream)
 	 * It is expected that driver will notify the drain completion and then
 	 * stream will be moved to SETUP state, even if draining resulted in an
 	 * error. We can trigger next track after this.
+	 *
+	 * The state has been set to SNDRV_PCM_STATE_DRAINING by the caller,
+	 * before the drain trigger was issued.
 	 */
-	stream->runtime->state = SNDRV_PCM_STATE_DRAINING;
 	mutex_unlock(&stream->device->lock);
 
 	/* we wait for drain to complete here, drain can return when
@@ -973,6 +975,7 @@ static int snd_compress_wait_for_drain(struct snd_compr_stream *stream)
 
 static int snd_compr_drain(struct snd_compr_stream *stream)
 {
+	snd_pcm_state_t state;
 	int retval;
 
 	switch (stream->runtime->state) {
@@ -987,9 +990,20 @@ static int snd_compr_drain(struct snd_compr_stream *stream)
 		break;
 	}
 
+	/*
+	 * The state must be set to draining before the trigger is issued as the
+	 * drain can be completed by the driver either from the trigger callback
+	 * itself or from a different context as soon as the trigger is called.
+	 * A snd_compr_drain_notify() arriving before the state is updated would
+	 * be lost and the wait for the drain to finish would never be woken up.
+	 */
+	state = stream->runtime->state;
+	stream->runtime->state = SNDRV_PCM_STATE_DRAINING;
+
 	retval = stream->ops->trigger(stream, SND_COMPR_TRIGGER_DRAIN);
 	if (retval) {
 		pr_debug("SND_COMPR_TRIGGER_DRAIN failed %d\n", retval);
+		stream->runtime->state = state;
 		wake_up(&stream->runtime->sleep);
 		return retval;
 	}
@@ -1025,6 +1039,7 @@ static int snd_compr_next_track(struct snd_compr_stream *stream)
 
 static int snd_compr_partial_drain(struct snd_compr_stream *stream)
 {
+	snd_pcm_state_t state;
 	int retval;
 
 	switch (stream->runtime->state) {
@@ -1048,9 +1063,16 @@ static int snd_compr_partial_drain(struct snd_compr_stream *stream)
 		return -EPERM;
 
 	stream->partial_drain = true;
+
+	/* See the comment in snd_compr_drain() on the state handling */
+	state = stream->runtime->state;
+	stream->runtime->state = SNDRV_PCM_STATE_DRAINING;
+
 	retval = stream->ops->trigger(stream, SND_COMPR_TRIGGER_PARTIAL_DRAIN);
 	if (retval) {
 		pr_debug("Partial drain returned failure\n");
+		stream->partial_drain = false;
+		stream->runtime->state = state;
 		wake_up(&stream->runtime->sleep);
 		return retval;
 	}
-- 
2.53.0

