Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873611;
	b=bTOEZcgxtS6xM9Jaog+qendKP0/yBNB+IruQv86w3xWiRsapbUPhS+8Qen6vH09ahpzT
	 a64sipiXSapFbK2JHw2oyq5kRfQnxR6iR3lifIybg4Wlh1/eGb0pntO5z7joNYsNg95hh
	 yGClrsfk8QcdI+X4rYAIaA/D1bMblVXkAT0MQ62Lt0Du8PM5k++Wi9Vfy4ylSXvQdRugg
	 LsVIGKwPhDVA8VioPMeGP9TiJZC+GLYugZlZ3ltxwhGDHL9biTRh/0UqClJ1QiQTMqyYU
	 A0hQz7sr2nbieSd2Jf6cxC3wxZv+mkSeMd2dK6nbWh3aBkmuQW1gtXsJNgh5bdNGCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FZZBV3KyrcUVBoLHZxhD3ZJpLxz/X5dW9WMGybL3pkc=;
	b=WGNlzUGcA27Hy147jnr+Ex1An8a9yh1Hn0Cql5WiVXYFuEuNUAHULcPtPmTOceV+CiUL
	 roOnQKd3UG+quo3hL8b1ssueZ5TY7QsRx+gvMyabCK15bzY6NM1aTBz5nhU4nEx9Cx9GA
	 sYKIi1PVIYSIN7IFwJw5tdwQnVW0+qy5XoGKEor6j7Rx5GNxrPGptChIZBBs0MgnZbeuK
	 2SVmKL29SBm6NLtjCBQCb5BgusVOqgfitQNbKuskPRH8ruIQF7R+NmLRqIqI+ozMm52d1
	 BihR4PFIYGTOz13gu90TjkkQgFVFQZgm+IlmnZoo99A6Pux4QsHIDRwCsTnmsCRITlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns6X8Slm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D418607962F;
	Mon, 21 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns6X8Slm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CC21F000D9;
	Mon, 21 Dec 2026 17:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873611;
	bh=FZZBV3KyrcUVBoLHZxhD3ZJpLxz/X5dW9WMGybL3pkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ns6X8SlmuXwNP4ZuQnZFQU1ET0Et5+26pU6DynU2kCA4aPE4J1Gr/xbdn6/7HvqVh
	 pKx1VWnULFwSPDBAa4NNwv2r0cn9CZUZwdAdZqKY14/JiL/ulx5AVaQ3Sujgywu9Ut
	 TXGMQUeIkEQyiIXTr81N2dQqTLW4XO241k9SE6I03sAFfmgwiZTLqRFHwKdVdiY+wD
	 rPnoSg6UKhFx2JJ6gA0QlPBjNf92bdZEtiaZZ/cFixzStDuXKFvKM/lptedZD8AWfM
	 7IzxFFT1WvLovgKEulDecFfhS16ThWqH9/H+0nY7ODqIO6cE2AiBAhYYsOtaCYkPcV
	 szC0JQtsDmdZw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Liam Girdwood <liam.r.girdwood@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	vkoul@kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: soc-compress: Stop running dpcm on free
Date: Mon, 21 Dec 2026 11:52:19 -0500
Message-ID: <20261221171316.1184659-224-sashal@kernel.org>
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

[ Upstream commit fc6b7cfdbcf01f5355ae0f870af78bbc72a73c82 ]

If the last trigger that the compr device received is a DRAIN then the
DPCM is left in running state (no stop trigger is sent).
Before we execute the free we need to send a STOP trigger to make sure that
both BE and FE is in expected state and prepared for closing.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Liam Girdwood <liam.r.girdwood@intel.com>
Link: https://patch.msgid.link/20261007084955.1256-8-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `fc6b7cfdbcf0` to the checked-out **Linux 7.3.6** tree. After a
completed full drain, ALSA can close the compressed stream while Dynamic
PCM (DPCM) still counts its frontend as running. On a shared backend,
that stale count can cause DPCM to skip the hardware STOP even when the
last active frontend stops. I reproduced both state transitions using
the local kernel functions with mocked hardware callbacks. The patch
corrected both and applied without modification.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: soc-compress`; action verb `Stop`. The intent is
to stop a running DPCM stream before freeing its compressed frontend. |
| 1.2 Tags | `Signed-off-by: Peter Ujfalusi
<peter.ujfalusi@linux.intel.com>`; `Reviewed-by: Liam Girdwood
<liam.r.girdwood@intel.com>`; `Signed-off-by: Mark Brown
<broonie@kernel.org>`. The fourth trailer is the [patch submission link]
(https://patch.msgid.link/20261007084955.1256-8-
peter.ujfalusi@linux.intel.com). |
| 1.3 Body | The author identifies a missing STOP between DRAIN and
free. The local code narrows the trigger to a **completed full drain**.
Release already sends STOP while ALSA is still `DRAINING`. The message
gives no affected version, crash trace, or user report. |
| 1.4 Hidden fix | This is an explicit teardown fix. The less obvious
consequence, verified below, is that a missing STOP also leaves the
backend’s active-start count unbalanced. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `sound/soc/soc-compress.c`, **10
additions, 0 removals**, all in `soc_compr_free_fe()`. Two lines are
executable. |
| 2.2 Before and after | Previously, free took the card mutex and
proceeded to deactivate the frontend and free the backend. The patch
first invokes the stream’s existing STOP callback if the frontend DPCM
state is `START`. This changes the normal release path. |
| 2.3 Mechanism | Full-drain notification sets the ALSA runtime to
`SETUP`. The DPCM drain handler returns after triggering the component,
leaving the frontend in `START`. Core release skips STOP in `SETUP`. The
added call supplies the missing transition. [Drain
notification](/home/sasha/linux-cve/include/sound/compress_driver.h:241)
· [Core release](/home/sasha/linux-
cve/sound/core/compress_offload.c:145) · [DPCM
trigger](/home/sasha/linux-cve/sound/soc/soc-compress.c:276) |
| 2.4 Quality and risk | The callback takes the card mutex itself, so
its placement before the free path acquires that mutex matters. An
ordinary successful STOP changes the frontend state to `STOP`,
suppressing a duplicate. The new call ignores a trigger error and
continues teardown, as core release already does. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `2a99ef0fdb35` introduced compressed DPCM, including the
drain bypass and free path. Its original source already had the
mismatch. Ancestry places it first in **v3.14**, and it is an ancestor
of local `HEAD`. The current backend start-count decrement came later in
`848aedfdc6ba`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. I followed
blame to `2a99ef0fdb35` and checked the historical drain notification
and release behavior directly. |
| 3.3 Related history | In the submission series, `c6cf521a0db3`
supplies a PCM runtime to compressed frontends and `39f013967e15`
changes frontend/backend trigger ordering. The local file history also
contains DPCM locking work, including `9a8b202f8cb7`. |
| 3.4 Author and review | Peter Ujfalusi is listed as a Sound Open
Firmware maintainer and has other local ASoC fixes. Liam Girdwood, who
reviewed the patch and authored the original compressed-DPCM
implementation, and Mark Brown are listed as ASoC maintainers.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Prerequisites | The local tree lacks the two adjacent ASoC
commits, but its existing callback already triggers the frontend DAI,
components, and backend. The separate `84aede82dd4e` fixes drain-
notification timing. The candidate works on a successfully completed
drain with the local callback and ordering. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4` matched the patch by patch ID. I
recovered v1 through v5 and compared their diffs. All five have the
committed patch ID, `3054aa2314432715d3095de59bf7f6678398c282`. The
committed version was **v5 07/28**, the latest version located. None of
the five retrieved threads has a direct reply to this individual patch.
[Original submission](https://lore.kernel.org/linux-
sound/20261007084955.1256-8-peter.ujfalusi@linux.intel.com/) |
| 4.2 Review | `b4 dig -w` confirmed that recipients included Girdwood,
Brown, Vinod Koul, Takashi Iwai, Srinivas Kandagatla, Daniel Baluta, and
`linux-sound`. Girdwood supplied the recorded review. |
| 4.3 Reports and testing | The `Link:` points to the patch submission.
There is no separate bug report or affected-user count. The cover letter
reports Arrow Lake IPC4 playback testing on speakers and headphones with
MP3, AAC, and Vorbis. It explicitly says NXP’s IPC3 testing did **not**
exercise STOP after DRAIN. [Series cover
letter](https://lore.kernel.org/linux-
sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/) |
| 4.4 Series context | The series adds SOF IPC4 compressed playback. The
author specifically sought Qualcomm and NXP review because this patch
changes existing compressed-DPCM behavior. In v2 he also explained that
IPC4 motivated the combined submission. I found no patch-specific NAK or
Qualcomm hardware result in the retrieved threads. [Author’s series
discussion](https://lore.kernel.org/linux-
sound/3a0e5da9-0971-4136-af9c-45e1bca48861@linux.intel.com/) |
| 4.5 Stable discussion | I found no explicit stable nomination or
objection in the recovered discussion. Direct stable-archive searches
returned access or service errors, so a separate stable-list discussion
remains **unverified** and carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | Only `soc_compr_free_fe()` changes. [Local
implementation](/home/sasha/linux-cve/sound/soc/soc-compress.c:203) |
| 5.2 Callers | `snd_soc_new_compress()` assigns `soc_compr_dyn_ops` to
a dynamic link. Its `.free` callback is `soc_compr_free_fe()` and its
`.trigger` callback is `soc_compr_trigger_fe()`. ALSA file release
invokes `.free` in process context. [Operations
table](/home/sasha/linux-cve/sound/soc/soc-compress.c:522) · [File
operations](/home/sasha/linux-cve/sound/core/compress_offload.c:1418) |
| 5.3 Callees | On successful STOP, the local trigger path reaches
`dpcm_be_dai_trigger()`. It decrements `be_start` and checks the
remaining active and paused users before issuing a hardware trigger.
`dpcm_be_dai_hw_free()` skips a backend in `START`. Last-user shutdown
can nevertheless free and close it, so the demonstrated defect is the
missed STOP and count imbalance. [Backend STOP](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:2397) · [Hardware free](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:2135) · [Shutdown](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:1787) |
| 5.4 Reachability | A process with access to a compressed playback
device can start playback, issue `SNDRV_COMPRESS_DRAIN`, receive
completion, and close the file. Qualcomm Q6ASM provides a concrete local
implementation. Its end-of-stream callback calls
`snd_compr_drain_notify()`, and the DB845c device tree declares a
compressed frontend. [Q6ASM completion](/home/sasha/linux-
cve/sound/soc/qcom/qdsp6/q6asm-dai.c:544) · [DB845c
frontend](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/sdm845-db845c.dts:772) |
| 5.5 Similar paths | `dpcm_run_update_shutdown()` already orders
backend STOP before hardware free and shutdown. Core compressed release
also sends STOP for `RUNNING`, `DRAINING`, and `PAUSED`. [DPCM route
shutdown](/home/sasha/linux-cve/sound/soc/soc-pcm.c:2672) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. The checked-out source contains the
drain bypass and the unguarded frontend free path. The workspace’s build
configuration disables ASoC, but this kernel tree supports
configurations and boards that enable it. |
| 6.2 Backport difficulty | `git apply --check` succeeded against both
the working tree and index at a **−104-line offset**. I applied the hunk
to a temporary copy and compiled the patched `soc-compress.o` against
the local kernel headers with compressed ASoC enabled for that object.
No source adjustment was required. |
| 6.3 Equivalent fix | Local file history and direct inspection found no
equivalent STOP before free. The unpatched control-flow test confirmed
the omission. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, configuration-specific.** This is
shared ASoC compressed-DPCM infrastructure. The affected callback is
selected for dynamic compressed links. [ASoC build
rule](/home/sasha/linux-cve/sound/soc/Makefile:4) |
| 7.2 Activity | The last 20 local `sound/soc/` commits include SOF,
codec, power-management, and PCM fixes. The most recent local change to
`soc-compress.c`, `07c774dd64ba`, changed symmetric-parameter cleanup. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of ASoC compressed offload on a dynamic
frontend whose driver supports full drain. The DB845c/Q6ASM path
establishes applicability independently of the new IPC4 feature. |
| 8.2 Trigger | Ordinary playback followed by full-drain completion and
close while DPCM still records `START`. The ioctl path has no capability
check for DRAIN. Device-node access is required. This sequence needs no
timing race. |
| 8.3 Severity | **MEDIUM functional teardown defect.** With one
frontend, the unpatched test reached hardware free with zero STOP
callbacks and `be_start == 1`. With two active frontends sharing a
backend, the stale count also suppressed the backend STOP when the
remaining user stopped. A field-observed audio symptom, crash, or data
loss was not established. |
| 8.4 Risk–benefit | **Meaningful benefit, low regression risk.** The
patched single-user path issued one backend STOP and reached count zero.
In the shared case it kept the backend running for the other frontend,
then issued one STOP when that user stopped. The main uncertainty is
driver-specific handling of the extra frontend STOP after drain. For
example, local Q6ASM maps STOP to a firmware end-of-stream command.
[Q6ASM trigger](/home/sasha/linux-cve/sound/soc/qcom/qdsp6/q6asm-
dai.c:1018) |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a reachable local defect, an independently
demonstrated shared-backend consequence, maintainer review, clean
application, successful compilation, and before/after control-flow
tests. **Against:** the hardware evidence is series-level, the local
trigger ordering differs from the series, and STOP errors are ignored
during close. **Unresolved:** physical Qualcomm behavior after the
additional STOP and the number of affected users. |
| 9.2 Stable rules | See the six checks below. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | No device-ID, quirk, device-tree, build, or
documentation exception applies. This qualifies as a functional fix. |
| 9.4 Decision | Backport the individual commit to **7.3.6**. The local
test demonstrates why the change matters even without the IPC4 series. |

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The state transitions, lock
placement, object build, and focused callback tests agree. Hardware
testing coverage is limited as recorded above. |
| Fixes a real bug affecting users | **PASS.** A supported playback
operation reaches teardown with an unmatched backend start. |
| Important issue | **PASS.** A stale count can suppress the last active
user’s backend STOP. This is a functional hardware-control failure of
medium severity. |
| Small and contained | **PASS.** One function, one hunk, two executable
lines. |
| No new feature or API | **PASS.** The change reuses the existing STOP
operation. |
| Applies to this tree | **PASS.** Clean apply and successful object
compilation. |

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Matched the subject and supplied blob IDs to
`fc6b7cfdbcf01f5355ae0f870af78bbc72a73c82`. Read the full commit
message, author, committer, and all four trailers. |
| 2 | Inspected the complete diff, line counts, release switch, drain
notification, frontend state transitions, and card-mutex acquisition.
These establish the completed-drain distinction and the placement of
STOP. |
| 3 | Ran line-limited blame, inspected the introducing source and
adjacent commits, checked ancestry, and searched path-limited file and
author history. Confirmed the introducing commit is absent from v3.13,
present in v3.14, and present at `HEAD`. Read the relevant maintainer
entries. |
| 4 | The initial `b4 dig` matched the patch ID but timed out amid
archive errors. `b4 dig -w` recovered the submission and recipients.
After `-a` timed out, `b4 mbox` recovered all five revision threads.
Compared their patch IDs, checked direct replies, and read the cover
letter, review discussion, and maintainer response. Direct web and
stable-list lookups were incomplete. |
| 5 | Traced the ioctl, completion, file-release, operations-table,
frontend trigger, backend counter, hardware-free, and shutdown paths in
the checkout. Cross-checked Q6ASM registration and drain handling
against the DB845c device tree. |
| 6 | Verified `HEAD`, Makefile version, local configuration, file
history, and clean patch application. Built a temporary patched object
with compressed ASoC enabled. The reviewed source files have no working-
tree changes. |
| 7 | Checked `MAINTAINERS`, Kconfig, the ASoC Makefile, the last 20
subsystem commits, and the local history of the affected file. |
| 8 | Compiled and ran a temporary harness using the local drain-notify,
core-release, frontend-trigger, frontend-free, and backend-trigger
functions. Compared original and patched behavior for completed full
drain, drain in progress, completed partial drain, running close,
explicit STOP, never-started close, and shared-backend close. All
assertions passed, including the remaining shared user’s final STOP.
Hardware callbacks and surrounding kernel services were mocked. |
| 9 | Compared the results with the checkout’s stable rules.
**Unverified:** physical-device behavior on patched 7.3.6, field
incidence, and any separate stable-list discussion. The verdict rests on
the verified local state and callback behavior. |

**YES**

 sound/soc/soc-compress.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/soc-compress.c b/sound/soc/soc-compress.c
index b8402802ae784..e827c41b104e2 100644
--- a/sound/soc/soc-compress.c
+++ b/sound/soc/soc-compress.c
@@ -207,6 +207,16 @@ static int soc_compr_free_fe(struct snd_compr_stream *cstream)
 	struct snd_soc_dpcm *dpcm;
 	int stream = cstream->direction; /* SND_COMPRESS_xxx is same as SNDRV_PCM_STREAM_xxx */
 
+	/*
+	 * The core will not send a STOP trigger on free if the device is in
+	 * DRAIN state, but we need to stop BE and FE before we can proceed to
+	 * free the stream.
+	 * Run the STOP trigger if the DPCM state is START (DRAIN is not
+	 * changing the DPCM state).
+	 */
+	if (fe->dpcm[stream].state == SND_SOC_DPCM_STATE_START)
+		cstream->ops->trigger(cstream, SNDRV_PCM_TRIGGER_STOP);
+
 	snd_soc_card_mutex_lock(fe->card);
 
 	snd_soc_dpcm_mutex_lock(fe);
-- 
2.53.0

