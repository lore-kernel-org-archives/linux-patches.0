Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875173;
	b=jlzGgz+nojMWPmny24nsGal4HFjOHqBuWZjFG0ENYXs0rhkGpDvEf6n6hBfoAQK2BfRX
	 8347nN+uzgJ7sf57nrzWQnN7U3SBUjkj4ZGCQrr2JkaH99im2g/UI9wVSIh7aUTB06TO5
	 x0QLDp8VV1s9yVufj+rgfIr9YvuBW1lGqZ28coEZtZr8CQxAz5ODGeGOmAx0ivul1/NYH
	 oaFb3lxsW52ppIPkhUM3Z00EUUXU4fIFnr5sWMsN11+K7SVq0F/bKCW7hDqLH8vr6duH3
	 uvs/VZuPJ1b+/fibHL11W6PJVtY5Nv74VYUkyql9NGlVkNX2cb1tKIhqD3VZtTBBXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mgR22qeSiE3weN/fcDcwEyog4INoDR8Kdj2z5IgFFJ8=;
	b=fxI1qnK3UX1EMjMsDsCiO1EVIeKnj8qww9lYX31CAt/7L0PstaAvJgk1F0ZGuo5OGNgU
	 VjzFdFE0kr660HMOv5wJT6UHqwAAss8N76bhaNuUF912i4OU2P86YWPAgFsvrNQF88+b2
	 giVXe6H0eTRDUbZ3w0O39sB04q0p44K05KPbOcZ4MER//+cMucTSef+ANFfn/f32EKBYg
	 rSYi5108Nn1N9WE3AyqHi/DvgKSWffh0VYCZYHhWc4TFXEr8UhUMpEuAujScf81C7KcNB
	 L5T5MfNcnt9toO/8sJUtV63XW4MB5LYFoHOHIXjKjX7uqzE8zqepVjHXVd+AN6dDNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzJBBFW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C6260CF5F7;
	Mon, 21 Dec 2026 17:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzJBBFW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486171F000DD;
	Mon, 21 Dec 2026 17:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875172;
	bh=mgR22qeSiE3weN/fcDcwEyog4INoDR8Kdj2z5IgFFJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PzJBBFW0MASs8no53HFuTUs5aqsgLYgJv+o59fDbjjLigI8BmXrF5IQd38QFwgLvE
	 e6bD4BlPJCCb74KLChnOuN4jSXDq5zy6GtONcFdZmZj14YSqm7FmkALsSAo267XdbB
	 3JKyL4sGlBIruSRXqpw09z0XLSU3UTlf0cX3+UehTp9qIJJg+/kP2/dBfgu/Ck+hVa
	 HJXjxb5LZosPtmubhm9Mpx7KX9zfDpWqBZbP3FylV3oj2nGg8Re1WZse13eT8EsJH8
	 sC84guw0r//dkH4hux6yNp6xI6+kWTrtCM+sx9PActSgsJJB6gihh5nNaqrLilNrWa
	 6OgZvL+k29ptA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Liam Girdwood <liam.r.girdwood@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	lgirdwood@gmail.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	daniel.baluta@nxp.com,
	perex@perex.cz,
	tiwai@suse.com,
	sound-open-firmware@alsa-project.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: SOF: sof-audio: do not dereference swidget->spipe unconditionally on free
Date: Mon, 21 Dec 2026 12:06:36 -0500
Message-ID: <20261221171316.1184659-1081-sashal@kernel.org>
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

[ Upstream commit 973851a710c12b14890b914c4f27fc58cb6a1b86 ]

sof_widget_free_unlocked() dereferences swidget->spipe without checking
it for two things: swidget->spipe->complete for a scheduler widget, and
swidget->spipe->pipe_widget for the recursive free of the pipeline's
scheduler widget. Both can be reached with spipe or pipe_widget not
set, which oopses in the free path - where there is nothing left to
bail out to.

Check both before use and cache swidget->spipe in the local spipe
variable that is already there. A widget with no pipeline has nothing
to put or complete, and no scheduler widget to free, so skipping is the
correct behaviour.

No functional change for a widget that was successfully set up:
sof_widget_setup_unlocked() already rejects a dynamic pipeline widget
with no spipe or no spipe->pipe_widget with -EINVAL.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Liam Girdwood <liam.r.girdwood@intel.com>
Link: https://patch.msgid.link/20261007084955.1256-13-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `973851a710c12` to the checked-out **Linux
v7.3.6** tree. Its SOF widget teardown contains both unchecked accesses.
The patch applies without modification, the patched source compiles, and
six isolated tests confirm that the helper skips missing pipeline
objects while preserving normal teardown and error propagation.

The evidence is strongest for the common teardown helper. I verified
that PCM cleanup and setup rollback call it. I could not independently
establish how often either missing-pointer state occurs on hardware.
There is also an IPC4 callback that can dereference the missing
scheduler earlier, which limits the protection this patch provides.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | **ASoC / SOF / sof-audio**. The action is “do not
dereference.” The intent is to make widget teardown tolerate a missing
pipeline or scheduler widget. |
| 1.2 Tags | `Signed-off-by: Peter Ujfalusi
<peter.ujfalusi@linux.intel.com>` · `Reviewed-by: Liam Girdwood
<liam.r.girdwood@intel.com>` · `Link: https://patch.msgid.link/202610070
84955.1256-13-peter.ujfalusi@linux.intel.com` · `Signed-off-by: Mark
Brown <broonie@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author identifies a kernel oops during free. A
scheduler can lack `spipe`, or a dynamic widget’s pipeline can lack
`pipe_widget`. The message gives no affected release, stack trace,
reproducer, or separate incident report. [Original
submission](https://lore.kernel.org/linux-
sound/20261007084955.1256-13-peter.ujfalusi@linux.intel.com/) |
| 1.4 Hidden fix | The fix is explicit. Its purpose is to prevent a NULL
dereference during cleanup. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/sof/sof-audio.c`, with **4
additions and 4 deletions** in `sof_widget_free_unlocked()`. |
| 2.2 Code flow | The first hunk requires `spipe` before walking the
scheduler’s `core_mask`. The second clears `complete` through that
checked pointer and requires `spipe->pipe_widget` before recursively
freeing the scheduler. Previously, the recursive branch checked only the
outer pipeline pointer. |
| 2.3 Mechanism | NULL-pointer dereference on final widget release. The
scheduler’s first unsafe access is the `core_mask` walk, before the
`complete` write highlighted in the message. In the other branch,
passing a NULL scheduler to the recursive call makes the callee access
`swidget->spipe` through a NULL `swidget`. [Local free
helper](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:59) |
| 2.4 Quality | The checks surround the operations that need the missing
objects. Route cleanup, IPC callbacks, use-count handling, and error
propagation retain their existing order. Regression risk is low. One
evaluation-order detail is that a non-NULL pipeline’s `pipe_widget` is
now read before the dynamic-widget test, including for static widgets. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `40c2c63ac40d` introduced recursive scheduler
release in v5.18. `9c04363d222b` introduced `struct snd_sof_pipeline`
and the `spipe->complete` access in v6.3. `31ed8da1c8e5` added the
scheduler core-mask walk in v6.7. `743eb6c68d35` gave the recursive
branch its present outer-pointer check in v6.9. All four are ancestors
of local `HEAD`. |
| 3.2 `Fixes` target | The candidate has no `Fixes:` trailer. The
provenance above comes from line blame, inspection of the introducing
diffs, and release-tag ancestry checks. |
| 3.3 Related file history | Local commit `e780e4917d43` corrected a
double decrement during setup rollback. It leaves both pointer accesses
intact. Upstream series neighbor `be887709bd99` changes pipeline-list
population in another function. |
| 3.4 Author | Peter Ujfalusi and reviewer Liam Girdwood are listed SOF
maintainers. Mark Brown is an ASoC maintainer. Peter’s nearby commits
include the pipeline-list fix and `9d16a6633f46`, which serializes IPC4
PCM free against triggers. [SOF maintainers](/home/sasha/linux-
cve/MAINTAINERS:25691) · [ASoC maintainers](/home/sasha/linux-
cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | The local helper already has the `spipe` variable,
both structure members, and the recursive call. Neither neighboring
patch supplies a prerequisite. The candidate builds independently
against the local tree. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | The patch appeared as v1 08/23, v2
09/24, v3 11/26, v4 11/26, and v5 12/28. All five have the same Git
patch ID as the commit. On v2, Pierre-Louis Bossart questioned its
relationship to compressed offload and suggested moving or submitting it
separately. I found no patch-specific technical NAK or stable nomination
in the retrieved discussion. [Revision index](https://lore-
kernel.gnuweeb.org/linux-sound/?q=s%3A%22do+not+dereference+swidget%22)
· [v2 review](https://lore-kernel.gnuweeb.org/linux-
sound/f57fb6d1-31d8-46cc-be16-aaa85fce99a0@linux.dev/) |
| 4.2 Review | The original headers include Liam Girdwood, Mark Brown,
and `linux-sound@vger.kernel.org`. Liam’s `Reviewed-by` appears on the
submitted patch. [Original message](https://lore.kernel.org/linux-
sound/20261007084955.1256-13-peter.ujfalusi@linux.intel.com/) |
| 4.3 Bug report | The commit’s link leads to the patch. I found no
independent crash report, affected-user count, or hardware reproduction
for this particular fault. |
| 4.4 Series and tests | The series adds IPC4 compressed audio. Its
cover letter reports Arrow Lake IPC4 playback tests and NXP IPC3
testing. Those are series-level results. The cover letter does not
identify either missing-pointer branch as a hardware test case. [Series
cover letter](https://lore.kernel.org/linux-
sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/) |
| 4.5 Stable discussion | The exact-subject search found no entry in the
stable archive mirror. A broader function-and-member search found
earlier setup-error and core-accounting fixes. I found no stable-
specific objection to this change. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=%22sof_widget_free_unlocked%22+AND+%22pipe_
widget%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed function | `sof_widget_free_unlocked()` is the only
modified function. |
| 5.2 Callers | Direct callers are the mutex-taking `sof_widget_free()`
wrapper, `sof_widget_setup_unlocked()` at two error exits, and the
helper itself. Callers of the wrapper include PCM widget traversal,
graph setup rollback, and IPC3 pipeline teardown. [Direct calls and
setup rollback](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:137) ·
[IPC3 teardown](/home/sasha/linux-
cve/sound/soc/sof/ipc3-topology.c:2459) |
| 5.3 Callees | The helper resets routes, optionally frees DAI
configuration, invokes the IPC widget-free callback, puts DSP cores, and
may release the scheduler recursively. The IPC3 free callback uses the
widget’s component ID. The IPC4 non-scheduler callback reads
`swidget->spipe->pipe_widget` and then `pipe_widget->private` **before
the new common guard runs**. That IPC4 case can still fault earlier.
[IPC3 callback](/home/sasha/linux-
cve/sound/soc/sof/ipc3-topology.c:2151) · [IPC4
callback](/home/sasha/linux-cve/sound/soc/sof/ipc4-topology.c:3690) |
| 5.4 Reachability | ALSA PCM hardware-free reaches the SOF component’s
`sof_pcm_hw_free()`, then `sof_pcm_stream_free()`,
`sof_widget_list_free()`, the graph walker, and `sof_widget_free()`.
Separately, `sof_widget_list_setup()` explicitly directs missing-
pipeline and missing-scheduler errors into a widget-free walk. This
verifies real callers and rollback behavior. An unprivileged way to
create the bad pointer state remains unverified. [PCM hardware-
free](/home/sasha/linux-cve/sound/soc/sof/pcm.c:287) · [Setup checks and
rollback](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:800) |
| 5.5 Similar patterns | Dynamic non-scheduler setup already checks both
pointers and unwinds with `-EINVAL`. Normal scheduler construction
installs both links before publishing the widget. Those facts explain
why successful setup ordinarily has valid links and why a normal
playback test gives limited evidence about the exceptional case. [Setup
validation](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:169) ·
[Scheduler construction](/home/sasha/linux-
cve/sound/soc/sof/topology.c:1610) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. Both affected branches are present at local lines
105–126. [Checked-out source](/home/sasha/linux-cve/sound/soc/sof/sof-
audio.c:105) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
hunks with a one-line offset. No source adjustment is needed. The
patched local translation unit compiled successfully as `sof-audio.o`. |
| 6.3 Equivalent fix | Inspection of local `HEAD`, recent file history,
and the related setup-error fix confirmed that neither guard is already
present. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific. The file is part of
the SOF audio driver built under `CONFIG_SND_SOC_SOF`. [SOF
Makefile](/home/sasha/linux-cve/sound/soc/sof/Makefile:43) |
| 7.2 Activity | The latest 20 local SOF history entries include
topology, IPC4, Intel HDA, AMD, and i.MX fixes. The subsystem is active.
The affected helper logic predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Systems using the SOF driver and its widget
teardown path. The checkout’s current `.config` disables ASoC, so local
testing used an isolated object build and a helper harness. |
| 8.2 Trigger | The changed blocks run for a widget with private data
when its use count drops to zero. The scheduler case requires a missing
`spipe`. The recursive case requires a dynamic non-scheduler with a
pipeline but no `pipe_widget`. Field incidence and an unprivileged
trigger are unknown. |
| 8.3 Severity | **CRITICAL for an affected execution** under the
requested oops classification. The unchecked accesses can fault in
kernel context. A system-wide panic, data loss, or privilege escalation
was not established. |
| 8.4 Trade-off | The benefit is preventing a kernel fault where the
common helper can safely finish cleanup. The regression risk is low.
Patched-helper tests covered both missing-object cases, valid recursive
release, static release, a retained reference, and callback-error
propagation. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the maintainer-described
oops, the matching local instructions, the explicit rollback into
teardown, the independent applicability, and the passing guard tests.
The limits are the earlier IPC4 dereference and the absence of an
independently verified hardware trigger or incidence estimate. The
recommendation rests on the two faults addressed in the common helper.

**9.2 Record:** Applying the requested criteria to this checkout gives
the following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Maintainer review, isolated
object build, six patched-helper tests, and upstream series testing. |
| Fixes a real bug | PASS | The author identifies a teardown oops. Local
code confirms both unchecked uses and an error path that walks widgets
for cleanup. |
| Important issue | PASS | Kernel NULL dereference during widget
release. |
| Small and contained | PASS | Four lines replaced in one function. |
| No new feature or API | PASS | Only pointer guards and use of the
existing local pointer change. |
| Applies to this tree | PASS | Both hunks apply cleanly to v7.3.6 and
the patched object compiles. |

**9.3 Record:** No exception category is needed. The patch qualifies as
an oops fix.

**9.4 Record:** Backport this commit on its own to the checked-out tree.

### Verification

- **Phase 1.** Matched the supplied subject, body, author, and all
  trailers against `git show` of `973851a710c12` and the archived
  submission.
- **Phase 2.** Compared the supplied blob IDs, the commit diff, its
  `--numstat`, and the complete local helper. Confirmed both changed
  branches, the first unsafe access, and the order of callbacks.
- **Phase 3.** Ran line-range blame, followed the earlier `complete`
  assignment through the parent revision, inspected the introducing
  diffs, and checked ancestry against release tags and `HEAD`. Reviewed
  path-limited file, author, and function history and the local
  `MAINTAINERS` entries.
- **Phase 4.** `b4 dig` found an exact patch-ID match. Its base, `-a`,
  `-w`, and `-m` lookups timed out while resolving the larger series.
  Direct web opens also failed. I retrieved the 30-message v5 mailbox
  from the `linux-sound` archive and the earlier submissions and review
  from its mirror. I checked the original headers, cover-letter tests,
  review reply, and stable-list results. All five submitted diffs
  independently produced patch ID
  `4614b1772bbdfdb7e4f12bb5bd1f51226c300142`.
- **Phase 5.** Semcode was unavailable. Used `git grep`, source
  searches, and function-body inspection to trace callers through ALSA,
  ASoC, SOF PCM, rollback, and IPC3 suspend teardown. Checked both IPC
  free callbacks and the topology code that assigns the pipeline links.
- **Phase 6.** Verified the release with `git describe`, the Makefile,
  and the `HEAD` subject. Compared the candidate parent with the local
  file, dry-applied the patch, compiled a patched copy against the
  checkout’s generated headers, and confirmed the tracked source was
  unchanged.
- **Phase 7.** Checked Kconfig, Kbuild object membership, maintainer
  coverage, and the latest 20 path-limited SOF commits.
- **Phase 8.** Ran six assertions-based cases against the extracted
  **patched** helper with mocked callbacks and undefined-behavior
  sanitization. All passed. **Unverified:** an end-to-end hardware
  reproduction of the exceptional states, their frequency, and an
  unprivileged means of inducing them.
- **Phase 9.** Checked the local stable rules against the verified diff,
  history, review, build, and test results. All commands finished before
  the verdict.

**YES**

 sound/soc/sof/sof-audio.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/sof/sof-audio.c b/sound/soc/sof/sof-audio.c
index 72ff03b0b80d9..af64e2f1170bb 100644
--- a/sound/soc/sof/sof-audio.c
+++ b/sound/soc/sof/sof-audio.c
@@ -102,7 +102,7 @@ static int sof_widget_free_unlocked(struct snd_sof_dev *sdev,
 	 * decrement ref count for cores associated with all modules in the pipeline and clear
 	 * the complete flag
 	 */
-	if (swidget->id == snd_soc_dapm_scheduler) {
+	if (swidget->id == snd_soc_dapm_scheduler && spipe) {
 		int i;
 
 		for_each_set_bit(i, &spipe->core_mask, sdev->num_cores) {
@@ -114,16 +114,16 @@ static int sof_widget_free_unlocked(struct snd_sof_dev *sdev,
 					err = ret;
 			}
 		}
-		swidget->spipe->complete = 0;
+		spipe->complete = 0;
 	}
 
 	/*
 	 * free the scheduler widget (same as pipe_widget) associated with the current swidget.
 	 * skip for static pipelines
 	 */
-	if (swidget->spipe && swidget->dynamic_pipeline_widget &&
+	if (spipe && spipe->pipe_widget && swidget->dynamic_pipeline_widget &&
 	    swidget->id != snd_soc_dapm_scheduler) {
-		ret = sof_widget_free_unlocked(sdev, swidget->spipe->pipe_widget);
+		ret = sof_widget_free_unlocked(sdev, spipe->pipe_widget);
 		if (ret < 0 && !err)
 			err = ret;
 	}
-- 
2.53.0

