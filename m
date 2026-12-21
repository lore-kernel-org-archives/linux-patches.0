Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874976;
	b=KBvgnq37yqT0RmD+Ho+wZEp9Fsn6MfF8HqHn2HaNVpkPsZEPXtuoNIMxSD12eSgGmOoP
	 IwHcLkyEPAEcB/S3Nor7BAwKIjiVoHHY3u9jAwPaOnj3/17xK5oNuuF+kbQSAVNsGgtdo
	 eMYPX934aumoXK+9J/wDkn/CaR3ba05sR4xzPZWoAkhOl5IU0IThyS0u/UVIe9IibEKed
	 girF+ZlDpi/NDImMz3N9yW6D4Q3N9uOKcnyPzC6tkFlKBpmc78LtT+EmdvcgpZSjJFNLy
	 7yf4evGs5hsLFeiHNsKoI2OpmCEGG5kID8MhaEzmvI7TP/8N5S1Az4PF93zUQZtnetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=43CtioXCpEQIpKCXDcvhxsv/V43KedYVRv7P0yro/70=;
	b=VTTLFkzift/WxnY1SsDq8z5mthLF6Dv0PSoAuZYvsvvCwx3wwoBXaeCsRY7OhgFEDykG
	 oMXypbQnP+APG7edyyM5ZAq7viwglX8EcrmfFxCCykFx8vGIN5b1f3xA8d8KBDMuI5HJ1
	 tVwnyfaOXUNvBPEg08KdKfPQy3lLsjXxn2M2akOqElT4lEk1Pj5r334Dbr7eJyn2B0YNg
	 ukp1iQEkK6opXJm5d0JNIjbEEc79Kti4KEhfLtk/6HxrmReZW9zjRtrNtrgbf0tJ8Ai/J
	 rBMzCwnTtmF0h5xrqESpMT9GnhiJ9rGNtiYzQ0mNwvEQ9+RFT0YGWkPeLkr1Du2+cAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUV5bAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395DD60730F7;
	Mon, 21 Dec 2026 17:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUV5bAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BAA1F000DA;
	Mon, 21 Dec 2026 17:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874975;
	bh=43CtioXCpEQIpKCXDcvhxsv/V43KedYVRv7P0yro/70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVUV5bAlUFa8aDuhv2eLhTVC7e2SWIfNRM7cNVCSsoBJyHtRHgIF2gkdPCZY/oJur
	 4WYZRcWyh+6VfyBps/mhsga4qpaTj8bfcmbz4CX6yB2cyEIvthHyOMHrl+q0RAlMUb
	 /PO45MChapkUfw0pgG2PHPX2pzJQI1MgfhgRk8JyGh7hZ2tipT0sMoPGCgbT2kj3kC
	 WkSw7CPuK5gnHKqBuNzH1q+EaYv6HHKnyIY0ob6lKGlJyaS+SjXzldy+vcDce/Bt6w
	 QcDtjQ40EWMnnkieZ0adSa7uibO6FJndEiMjz+NJqTHVsLeTo3QzETTg6/RkHrVLNh
	 K/Z0O28kxlkBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: SOF: sof-audio: Fix the pipeline_list population
Date: Mon, 21 Dec 2026 12:04:45 -0500
Message-ID: <20261221171316.1184659-970-sashal@kernel.org>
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

[ Upstream commit be887709bd9980ec2e3a5361a59e60f2e5038028 ]

Two issues with the way sof_set_up_widgets_in_path() adds a pipeline to
the list of pipelines to be triggered:

The count is incremented before the array entry is written, so the last
entry of the list is NULL for a short window. A concurrent user of the
list, like sof_ipc4_trigger_pipelines(), can see the incremented count
with the entry still unset.

A widget which is not part of a pipeline has no spipe, but it is still
added to the list, resulting in a NULL entry within the count.

Store the entry before incrementing the count and skip the widgets
without a pipeline.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261007084955.1256-11-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `be887709bd998` to the checked-out **Linux v7.3.6** tree. Its
SOF audio driver can count a NULL pointer as a pipeline, retain that
entry after setup fails, and later hand the list to IPC4 code that
dereferences each counted entry. The NULL guard fixes a concrete
bookkeeping error independently of the concurrency claim. The patch
applies cleanly, and the patched list-building function passed focused
behavioral tests. [List construction](/home/sasha/linux-
cve/sound/soc/sof/sof-audio.c:627) · [Setup error
handling](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:832) · [IPC4
consumer](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:439)

### Phase 1 — Commit message

- **1.1 Record:** `ASoC: SOF: sof-audio` is the subsystem prefix. The
  verb is *Fix*. The stated intent is to ensure the PCM trigger list
  counts only populated pipeline entries.
- **1.2 Record:** The complete trailers are `Signed-off-by: Peter
  Ujfalusi <peter.ujfalusi@linux.intel.com>`, the `Link:` below, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original submission](https://patch.msgid.link/20261007
  084955.1256-11-peter.ujfalusi@linux.intel.com)
- **1.3 Record:** The author describes two ways a reader can encounter
  NULL. The writer increments `count` before filling the slot, and it
  can explicitly store a widget’s NULL `spipe`. The message identifies
  the IPC4 trigger as a consumer. It gives no affected version, crash
  trace, or reproducer.
- **1.4 Record:** This is an explicit correctness fix. The second defect
  requires no timing coincidence to create the invalid entry.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `sound/soc/sof/sof-audio.c`, changes by
  **+5/−1**. Both hunks are in `sof_set_up_widgets_in_path()`.
- **2.2 Record:** The first hunk checks `swidget->spipe` after
  successful widget setup. A widget without a pipeline now goes directly
  to `sink_setup`, so its downstream widgets are still visited. The
  second hunk stores a newly discovered pipeline in `pipelines[i]`
  before incrementing `count`. Duplicate detection and source-to-sink
  ordering are preserved. [Widget traversal](/home/sasha/linux-
  cve/sound/soc/sof/sof-audio.c:599)
- **2.3 Record:** The verified defect is a NULL entry inside the counted
  portion of the array. IPC4 checks the array pointer and count, then
  dereferences `pipelines[0]`. It also dereferences later entries while
  building the trigger list. [First entry](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:442) · [Later entries](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:503) · [Dereference in
  helper](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:176)
- **2.4 Record:** The guard is surgical and correct for the trigger
  list. The store reorder also produced the intended instruction order
  in the local x86-64 build. Two ordinary C stores alone provide no
  portable cross-CPU publication guarantee. I give the patch credit for
  excluding NULL entries without treating it as a complete
  synchronization fix. [Kernel memory-ordering
  documentation](/home/sasha/linux-cve/Documentation/memory-
  barriers.txt:268)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `19137532dbe32` as introducing the
  count-before-store append and `9c04363d222bc` as converting its
  payload to `swidget->spipe`. Both entered mainline in the v6.3 cycle
  and are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` target. I inspected both blame
  origins. A related fix, `251a2b1185153`, added the IPC4 zero-count
  check after an earlier setup-failure issue. A positive count
  containing NULL still passes that check.
- **3.3 Record:** Local file history includes `f462697680aa1`, which
  split widget preparation and setup, and `74b11b22b5942`, which changed
  traversal of aggregated DAIs. The candidate fits the resulting local
  function. It was posted in a series and has standalone value here.
- **3.4 Record:** Peter Ujfalusi is a listed SOF maintainer. His local
  history also includes IPC4 topology fixes `94648dc65e66d` and
  `c599f0f52139f`. Mark Brown is a listed ASoC maintainer. [SOF
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25691) · [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The candidate uses existing fields and the existing
  `sink_setup` label. The adjacent commits `9d16a6633f460` and
  `973851a710c12` address trigger/free serialization and widget teardown
  respectively. Neither is a prerequisite for fixing list population.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v5
  10/28**. The series went through v1–v5. This fix first appeared
  separately in v3, and its v3, v4, v5, and committed diffs have
  identical patch IDs. In v2, Pierre-Louis Bossart asked whether the
  related teardown change could move earlier or be submitted separately.
  I found no patch-specific NAK or stable nomination in the retrieved
  threads. [v2 review](https://lore.kernel.org/r/3fa25bea-1525-41d6-
  b4e3-2b16ddd59e92@linux.dev) · [v5 cover
  letter](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.2 Record:** `b4 dig -w` and the original headers confirm that Mark
  Brown, Liam Girdwood, and `linux-sound` received the patch, alongside
  SOF maintainers and reviewers including Bard Liao, Daniel Baluta, Kai
  Vehmanen, and Pierre-Louis Bossart. Brown acknowledged applying the
  series. The individual patch carries no formal review trailer.
  [Maintainer reply](https://lore.kernel.org/r/179137184235.2423942.7003
  058373537926327.b4-ty@b4)
- **4.3 Record:** The commit link leads to the patch submission. I found
  no independent crash report or affected-user count. The cover letter
  reports series testing on Arrow Lake IPC4 speaker and headphone
  playback, plus IPC3 testing by NXP. It does not identify a test of
  this specific fault. [Series test
  report](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.4 Record:** The series adds IPC4 compressed audio. Its revision
  notes explicitly explain the split between correcting list population
  and serializing teardown. The ordinary PCM caller and IPC4 consumer
  already exist in v7.3.6. [Series revision
  notes](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.5 Record:** Stable-list searches by subject and function were
  inconclusive. Direct archive queries returned HTTP 403 or server
  errors, and indexed web searches returned no results. Independent
  stable discussion remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `sof_set_up_widgets_in_path()` is the only modified
  function.
- **5.2 Record:** Its direct callers are `sof_walk_widgets_in_order()`
  in the `SOF_WIDGET_SETUP` case and the function’s own recursive sink
  traversal. `sof_pcm_prepare()` reaches it through
  `sof_widget_list_setup()`. [Prepare callback](/home/sasha/linux-
  cve/sound/soc/sof/pcm.c:361) · [Setup dispatch](/home/sasha/linux-
  cve/sound/soc/sof/sof-audio.c:694)
- **5.3 Record:** `sof_widget_setup_unlocked()` can return success
  immediately for a widget without private data. Topology loading
  initializes widgets with zeroed storage and assigns non-scheduler
  widgets to pipelines by matching pipeline ID. Consequently, successful
  widget setup alone does not establish that `spipe` is valid. [Widget
  setup](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:152) ·
  [Topology association](/home/sasha/linux-
  cve/sound/soc/sof/topology.c:2247)
- **5.4 Record:** ALSA PCM prepare and trigger operations reach the SOF
  callbacks through ASoC. There is an important constraint on the crash
  claim. Ordinary DSP-backed setup subsequently rejects a missing
  pipeline with `-EINVAL`. Its rollback frees and unprepares widgets
  without resetting `pipeline_list->count`, and the normal count reset
  is gated by `setup_done`. Thus a failed prepare can leave the counted
  NULL behind. Separately, ALSA gates normal START on prepared state,
  and DPCM defers triggers during a front-end update. I could verify the
  invalid retained state and the unsafe consumer, but not a same-stream
  setup/trigger overlap on hardware. [Completion and
  rollback](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:797) ·
  [Count reset](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:846) ·
  [ALSA START checks](/home/sasha/linux-
  cve/sound/core/pcm_native.c:1474) · [DPCM trigger
  deferral](/home/sasha/linux-cve/sound/soc/soc-pcm.c:2577)
- **5.5 Record:** The IPC4 chained-DMA trigger also dereferences every
  counted pipeline. A nearby trigger-list builder already stores its
  pipeline instance ID before incrementing its count. [Chained-DMA
  consumer](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:368) ·
  [Sibling append](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:165)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The checked-out producer contains both original
  statements in their original order and has no `spipe` check before
  append. [Local producer](/home/sasha/linux-cve/sound/soc/sof/sof-
  audio.c:636)
- **6.2 Record:** `git apply --check --verbose` passed both hunks with a
  one-line offset. No edits were required. A patched temporary copy
  compiled as an x86-64 kernel object against this checkout’s prepared
  headers.
- **6.3 Record:** The older empty-list guard is present. Inspection of
  the current producer and consumer confirms that it cannot protect a
  nonempty list containing NULL. [Local IPC4 guard](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:438)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, driver-specific.** The changed code
  belongs to ASoC Sound Open Firmware. The verified consumer is the IPC4
  PCM implementation, built with `CONFIG_SND_SOC_SOF_IPC4`. [SOF build
  rules](/home/sasha/linux-cve/sound/soc/sof/Makefile:13)
- **7.2 Record:** The subsystem is active. The latest 20 local SOF
  commits include DMA teardown, IPC4 topology, and event-handler locking
  fixes. Blame nevertheless dates this particular append logic to 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of SOF audio with the
  IPC4 pipeline list and a relevant widget topology. The defect is in
  per-stream playback or capture setup.
- **8.2 Record:** The persistent defect requires an allocated list and a
  visited widget whose setup succeeds with `spipe == NULL`. A process
  with PCM device access can reach the ordinary callbacks. The frequency
  of affected topologies and an independently demonstrated unprivileged
  crash are unknown.
- **8.3 Record:** **HIGH potential impact.** Reading such an entry in
  the IPC4 trigger path dereferences NULL and can cause a kernel oops.
  The faulty append and error-path retention are visible in source. A
  field oops or system-wide panic was not verified.
- **8.4 Record:** **Favorable benefit at low regression risk.** The
  patch excludes an entry that cannot represent a triggerable pipeline
  while preserving widget setup, downstream traversal, and valid
  pipeline order. It changes no allocation, lock, ABI, or firmware
  message.

### Phase 9 — Stable decision

- **9.1 Record:** The case for backporting rests on the local
  producer/consumer mismatch, retention across setup failure, clean
  application, and focused tests. The limitations are the lack of a
  field crash report, unknown incidence, and incomplete evidence for the
  concurrency claim. The verified NULL-entry defect is sufficient on its
  own.
- **9.2 Record:** The six criteria below are assessed against the
  checkout’s stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The NULL guard preserves sink
traversal. The patched function passed focused tests, and upstream
reported series-level hardware testing. |
| Fixes a real bug affecting users | PASS | PCM setup can retain a
counted NULL in a list whose IPC4 consumers require valid pointers. |
| Important issue | PASS | A counted NULL can cause a kernel oops when
consumed. |
| Small and contained | PASS | One function, one file, +5/−1. |
| No new feature or API | PASS | Only existing list-population logic
changes. |
| Applies to this tree | PASS | Both hunks passed the apply check, and
the patched object compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** Recommend the standalone backport to **v7.3.6** on the
  verified NULL-entry defect.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `be887709bd998` with a date- and path-limited lookup. `git
show` confirmed the author, subject, body, and all three trailers. |
| 2 | Compared the before/after blobs, inspected both hunks, and checked
`--numstat`. Applied the diff to a temporary copy, compiled it, and
inspected the append instructions. The x86-64 object stores the pointer
before incrementing the count. |
| 3 | Ran line-limited blame, inspected both origin commits and the
older empty-list fix, and used `merge-base --is-ancestor` against
release tags and HEAD. Examined path-limited file, author, and adjacent
series history and checked `MAINTAINERS`. |
| 4 | The first bounded `b4 dig` timed out. Its retry, `-a`, and `-w`
completed. Direct web/raw access failed, but the v5 thread mbox and
earlier threads retrieved through `b4` provided the cover letter,
recipients, review, and test report. Compared patch IDs across v3–v5 and
the commit. Stable-specific archive searches remained inconclusive. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace topology assignment, recursive setup, error rollback, PCM state
checks, trigger dispatch, and both IPC4 consumers. |
| 6 | Verified the tag, Makefile version, clean target file, local
source, and related file history. `git apply --check` passed. The
temporary object build succeeded. The checkout’s `.config` disables
ASoC, so this was an isolated object build. |
| 7 | Checked SOF build rules, maintainer entries, and the latest 20
path-limited subsystem commits. |
| 8 | Ran the actual patched traversal function with stubbed hardware
and graph helpers. It passed checks for a pipeline-less intermediate
widget, downstream traversal, valid pipeline order, duplicate
suppression, an absent array, and setup-error propagation. No hardware
crash or concurrent interleaving was tested. |
| 9 | Compared the verified defect, test scope, patch size,
dependencies, and applicability with the local stable rules. Field
incidence, same-stream concurrency, and independent stable-list
discussion were excluded from the decision. |

**YES**

 sound/soc/sof/sof-audio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/sof/sof-audio.c b/sound/soc/sof/sof-audio.c
index af64e2f1170bb..00c7970d9384b 100644
--- a/sound/soc/sof/sof-audio.c
+++ b/sound/soc/sof/sof-audio.c
@@ -628,6 +628,10 @@ static int sof_set_up_widgets_in_path(struct snd_sof_dev *sdev, struct snd_soc_d
 		if (!pipeline_list->pipelines)
 			goto sink_setup;
 
+		/* a widget which is not part of a pipeline has nothing to trigger */
+		if (!swidget->spipe)
+			goto sink_setup;
+
 		/*
 		 * Add the widget's pipe_widget to the list of pipelines to be triggered if not
 		 * already in the list. This will result in the pipelines getting added in the
@@ -640,8 +644,8 @@ static int sof_set_up_widgets_in_path(struct snd_sof_dev *sdev, struct snd_soc_d
 		}
 
 		if (i == pipeline_list->count) {
-			pipeline_list->count++;
 			pipeline_list->pipelines[i] = swidget->spipe;
+			pipeline_list->count++;
 		}
 	}
 
-- 
2.53.0

