Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873286;
	b=upfGYjeeyuiV5MRt/vfSCRI1OnXc2922eFV82TSVZYfFyjqfZ89E/fg/mCZS9yBWZdZI
	 sDn5aTsqToIPjjq5J9UhucovfYsAbdLROiawLfFl3SxT2UHX+HdF85yfkiFuS/1D7iLTP
	 F9+kQ4WFOVLBGERaBDP+p6QPI37UdSqmF3lr0RN7eB+/04wyK4rtXgvXE4Ra0m+B6Va/J
	 8do3EZSaVXlJ6pueX2rih7mHKfk8MNmcMjurf2LVEiE63KithpcHupXhpP2BXNvJTdUKr
	 3jFtru/NHyusxMJLWtnPqs9KJKLVegNPAhZySFXFlCPTXGSMOPy35Q5uqaNLLMr9GzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sO1xOUt2d45S5g2WfM2FbgX9PBW38T54x32HMLucYdo=;
	b=FPN1klLndcsT9I16YX41BZ5NHrLWpCeoLTEEQmuCI4+ApkLzeWEodU5NnAwEYgDV/Rem
	 x1bC+aI+9MgTkm6Eq5i108lRAc5LQPnHllVeTzL1/HBT1myXzQ0/Uyt+Y24JFWbTERFRn
	 YufcI2EqZZ/Lx89NoYbhXjEWIjjG0g69X483m28SJy+bOI0hFsi5WGkCc5IyUWKMr+1kE
	 nfFeSivbCIMcCgaNRcVKa7KJqapMUazFjVz3wU8YU0CrwPdAAh+BXxAAKSa1b8fXCAZKZ
	 UHtA3+agC479v2jsQqy0HEtXgay+U3IeUOzgq5iz+PPVNlyq6rhX3U5GiQ0LhM15YzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2wB3sAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983B8606F65F;
	Mon, 21 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2wB3sAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E921F000E7;
	Mon, 21 Dec 2026 17:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873286;
	bh=sO1xOUt2d45S5g2WfM2FbgX9PBW38T54x32HMLucYdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T2wB3sAzFWbTYCh/dsOeZaxBETBxXjTN9uXAad/8NgM04nb70OeOh/z+ofARgIim0
	 UwL6G0ZctrTMMlw2iYN5a7vRYWavizlpGkBL0lwmjLEpXH/zhBVKp2vSH9GkQa7v2U
	 nJfLVZd25m0o1gTlnQf1j5D6zdPG2al0YA8PUyWjyt7GA4tyrmg+3RILqvkXamf0sr
	 qTr6AkfDHJmRqDOFeTkAyV7tkI2jJ0S0jwMcQDZRQoTZxd44virAuln6uc0/+snREB
	 S2Sa7LWVN7kTjkSTSNjHnsxBelPKI1gVTSnyaakB1D34rWea5VQtf9oBYbK45yW/0D
	 RIXCiDIarLUyw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Xiubo.Lee@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	shawnguo@kernel.org,
	alsa-devel@alsa-project.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: imx-pcm-rpmsg: Flush pending work in hw_free
Date: Mon, 21 Dec 2026 11:49:23 -0500
Message-ID: <20261221171316.1184659-48-sashal@kernel.org>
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

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit bbe41586cdfa9aeb95d24b5682ce3a0f528e9648 ]

imx_rpmsg_terminate_all() queues the TERMINATE message to the workqueue
and returns, while the DAI hw_free() synchronously gates the audio
clock. The two can then run concurrently, and this concurrent access to
the shared audio clock path can cause a stop failure or even hang the
system.

Flush the workqueue in a new component hw_free(), which runs before the
DAI hw_free(), so TERMINATE is fully handled before the clock is gated.
CLOSE stays the last message.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://patch.msgid.link/20261019-b4-imx-pcm-rpmsg-concurrent-v1-1-c1fb8c33f4db@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bbe41586cdfa` to the checked-out Linux v7.3.6 tree with one
adjustment: add the component `.hw_free` flush and retain the existing
flush in `.close`.** The first flush orders an already-queued TERMINATE
before the DAI releases the audio master clock. The second covers work
queued between hardware free and close. Both the upstream patch and this
11-line adjustment compiled for arm64. Hardware behavior was not tested.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ASoC, imx-pcm-rpmsg.** The verb is “Flush.” The intent is to
finish pending RPMsg stop work before releasing the stream’s clock. |
| 1.2 | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` · `Reviewed-
by: Frank Li <Frank.Li@nxp.com>` · `Reviewed-by: Shengjiu Wang
<shengjiu.wang@gmail.com>` · `Signed-off-by: Mark Brown
<broonie@kernel.org>` · `Link:` [original
submission](https://patch.msgid.link/20261019-b4-imx-pcm-rpmsg-
concurrent-v1-1-c1fb8c33f4db@nxp.com). These are all five trailers.
There is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable
Cc. |
| 1.3 | The author describes an asynchronous TERMINATE overlapping
synchronous clock gating. The reported possible symptoms are a failed
stream stop and a system hang. The message gives no affected version,
board, trace, reproduction, or failure frequency. |
| 1.4 | This is an explicit synchronization fix. “Flush” changes which
operation must finish before another can start. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/soc/fsl/imx-pcm-rpmsg.c`, **+11/−3**. The patch
adds `imx_rpmsg_pcm_hw_free()`, changes `imx_rpmsg_pcm_close()`, and
updates the `imx_rpmsg_soc_component` callback table. |
| 2.2 | Hunk 1 adds a hardware-free callback that retrieves
`rpmsg_info`, flushes `rpmsg_wq`, and returns zero. Hunk 2 removes the
flush immediately before TX_CLOSE or RX_CLOSE. Hunk 3 registers the new
callback. The affected path is PCM teardown. |
| 2.3 | **Ordering race.** STOP queues TX_TERMINATE or RX_TERMINATE and
returns. The worker sends the command and waits for a reply or an error.
In the local tree, the DAI can call `clk_disable_unprepare()` before
that worker finishes. ASoC invokes component hardware free before DAI
hardware free, so the new flush closes this window for queued TERMINATE
work. [Driver stop path](/home/sasha/linux-cve/sound/soc/fsl/imx-pcm-
rpmsg.c:421) · [ASoC callback order](/home/sasha/linux-
cve/sound/soc/soc-pcm.c:1153) · [DAI clock release](/home/sasha/linux-
cve/sound/soc/fsl/fsl_rpmsg.c:86) |
| 2.4 | The new callback is small and uses a sleepable teardown path.
Removing the close-time flush weakens a separate ordering guarantee. A
flush covers work queued by the time it starts. The low-power audio
timer can enqueue a notification later. Retaining the close flush
preserves the existing wait for work already queued when close begins.
[Workqueue semantics](/home/sasha/linux-cve/kernel/workqueue.c:4135) ·
[Timer callback](/home/sasha/linux-cve/sound/soc/fsl/imx-pcm-
rpmsg.c:200) · [Existing close path](/home/sasha/linux-
cve/sound/soc/fsl/imx-pcm-rpmsg.c:275) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes both the queued TERMINATE and the close-time
flush to `3c00eceb2a539`, which introduced the PCM driver.
`b73d9e6225e86` introduced the DAI clock release. Both first appear in
the **v5.13** release cycle and are ancestors of local `HEAD`. |
| 3.2 | There is no `Fixes:` target to follow. Blame and release-tag
ancestry independently establish the origin of both sides of the race. |
| 3.3 | The recent local change `c14f7aa4b467a` fixes `.close` being
skipped during open rollback. It leaves TERMINATE ordering untouched.
Compared with the candidate’s parent, the local driver differs only by
six lines of explanatory comment in `.open`. |
| 3.4 | Chancel Liu is a recurring contributor to this subsystem. Local
history includes i.MX RPMsg card changes `af0d8aa7fcd5c` and
`68bb9a7f535f7`. Reviewer Shengjiu Wang is a listed Freescale SoC sound
maintainer and authored both original driver commits. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:10605) |
| 3.5 | The callback slot, ordered workqueue, flush API, and required
ASoC callback ordering all exist locally. No prerequisite change was
identified. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the commit by patch ID. It found one revision,
**v1**, submitted October 19, 2026. The five-message thread contains two
human reviews, an automated review, and Mark Brown’s application notice.
The automated review raised the timer issue and a separate concern about
stop transitions that bypass `.hw_free`. No human NAK or stable
nomination appeared in the thread. [Submission and
thread](https://lore.kernel.org/linux-sound/20261019-b4-imx-pcm-rpmsg-
concurrent-v1-1-c1fb8c33f4db@nxp.com/) · [Automated
review](https://lore.kernel.org/linux-sound/sashiko-
outbox-176736@kernel.org/) |
| 4.2 | `b4 dig -w` confirmed that Shengjiu Wang, Xiubo Li, Frank Li,
Liam Girdwood, and Mark Brown received the patch, along with the sound,
PowerPC, i.MX, ARM, and kernel mailing lists. Frank Li and Shengjiu Wang
each supplied a `Reviewed-by` reply. |
| 4.3 | The `Link:` leads to the patch submission. The thread and
archive searches yielded no separate incident report, hardware test
result, or affected-user count. |
| 4.4 | The submission is a standalone **1/1** patch. The nearby
rollback fix is separate. No companion patch was identified in the
series or the author search. |
| 4.5 | The stable archive returned “No results found” for both the
patch subject and the TERMINATE/clock query. This establishes the result
of those searches only. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The affected functions are the new `imx_rpmsg_pcm_hw_free()` and
the existing `imx_rpmsg_pcm_close()`. The third hunk changes their
component registration. |
| 5.2 | `snd_soc_pcm_component_hw_free()` dispatches the new callback
during hardware cleanup, including eligible rollback paths.
`snd_soc_component_close()` dispatches the close callback. Both are
reached through ASoC’s PCM operations. [Hardware-free
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:1155) · [Close
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:291) |
| 5.3 | The new callback drains the device’s ordered queue, which serves
playback and capture. The worker calls `imx_rpmsg_pcm_send_message()`.
Command sends wait for a response with a timeout. The flush therefore
guarantees completion of the host worker, including its error path. A
timeout leaves successful remote termination unconfirmed.
[Worker](/home/sasha/linux-cve/sound/soc/fsl/imx-pcm-rpmsg.c:628) ·
[Send and reply handling](/home/sasha/linux-cve/sound/soc/fsl/imx-pcm-
rpmsg.c:53) |
| 5.4 | An ordinary PCM release can reach the race.
`snd_pcm_release_substream()` drops the stream, runs hardware free for a
configured stream, then calls close. A running stream’s STOP reaches
`imx_rpmsg_terminate_all()`. A prepared stream can also enter hardware
free without receiving STOP. Low-power playback can arm its timer while
prepared, so a later timer enqueue is a concrete reason to preserve the
close barrier. [PCM release](/home/sasha/linux-
cve/sound/core/pcm_native.c:2776) · [STOP condition](/home/sasha/linux-
cve/sound/core/pcm_native.c:1568) · [Prepared-state hardware
free](/home/sasha/linux-cve/sound/core/pcm_native.c:967) · [Driver timer
scheduling](/home/sasha/linux-cve/sound/soc/fsl/imx-pcm-rpmsg.c:552) |
| 5.5 | The generic DMAengine PCM code provides a comparable
`.sync_stop` mechanism for asynchronous termination. The i.MX RPMsg
component has no such callback. Reconfiguration can invoke
`snd_pcm_sync_stop()` without intervening `.hw_free`, which confirms the
scope of the second review concern. That path is separate from the DAI
hardware-free race under decision. [PCM
reconfiguration](/home/sasha/linux-cve/sound/core/pcm_native.c:810) ·
[DMAengine synchronization](/home/sasha/linux-
cve/sound/core/pcm_dmaengine.c:333) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138e`.
This checkout has the queued TERMINATE, the close-only flush, and the
DAI MCLK release. |
| 6.2 | `git apply --check --verbose` accepted the exact upstream diff.
Two hunks needed six-line offsets due to the comment difference. The
exact patch and the version retaining the close flush both compiled for
arm64 with the RPMsg audio drivers enabled. |
| 6.3 | Local source and path-limited history show no equivalent
ordering fix. The rollback correction in this tree does not drain the
queue before clock release. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL**, by the requested classification. This is the
NXP/Freescale i.MX RPMsg audio driver. Its failure can affect the whole
machine despite the driver-specific exposure. |
| 7.2 | The subsystem is actively maintained. The latest 20 local
`sound/soc/fsl` commits include RPMsg rollback, DMA, runtime-PM, and
clock fixes. The specific teardown ordering dates to the original
drivers. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Exposure is platform- and configuration-specific. It concerns
playback or capture using the i.MX RPMsg PCM component and an MCLK
managed by the FSL RPMsg DAI. [Driver configuration](/home/sasha/linux-
cve/sound/soc/fsl/Kconfig:355) · [Per-stream clock
handling](/home/sasha/linux-cve/sound/soc/fsl/fsl_rpmsg.c:73) |
| 8.2 | The trigger is normal stream teardown while TERMINATE remains
outstanding. A process with permission to use the PCM device can reach
it through ordinary audio operations. Failure depends on timing. Its
frequency is unknown. |
| 8.3 | **CRITICAL potential severity.** The author reports that the
overlap can hang the system or cause stop failure. The host-side
ordering defect is verified in source. No board-level hang was
independently verified. |
| 8.4 | **High benefit on affected hardware, low implementation risk
with the close flush retained.** Hardware free can now wait for work
from either stream, including a command timeout. The adjustment
preserves the old close barrier at a cost of 11 added lines and no
deletions. It does not establish that the timer itself is quiescent. |

## Phase 9 — Stable decision

**9.1 Record:** The strongest evidence for backporting is the verified
ordering defect on ordinary stream teardown, the author’s stated hang
consequence, two human reviews, clean application, and successful arm64
compilation. The strongest evidence against a verbatim pick is the
removal of a close-time wait that still has a reachable producer of new
work. Hardware failure frequency, firmware behavior on timeout, and
hardware validation remain unresolved.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **FAIL for the full upstream claim**
| The TERMINATE ordering is verified and both forms compile. A timer can
enqueue after the early flush, so the claim that CLOSE always stays last
is too strong. No runtime test was documented or performed here. |
| 2. Fixes a real user-facing bug | **PASS** | Ordinary teardown allows
the host to release MCLK while the stop worker is outstanding. |
| 3. Important issue | **PASS** | Failed audio stop and a possible
system hang are the stated consequences of that ordering. |
| 4. Small and contained | **PASS** | One driver file, +11/−3 upstream
or +11/−0 with the existing close flush retained. |
| 5. No new feature or API | **PASS** | Uses an existing component
callback and workqueue API. |
| 6. Applies to this tree | **PASS** | Dry application and arm64 object
builds succeeded. |

**9.3 Record:** No exception category applies. This qualifies on the
technical merit of a runtime synchronization fix.

**9.4 Record:** Take the callback addition and its registration. Keep
the three lines in `.close` that the upstream diff deletes. This fixes
the verified TERMINATE/MCLK race while preserving the protection v7.3.6
already gives work queued before close.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and blob IDs to
`bbe41586cdfa9aeb95d24b5682ce3a0f528e9648`. Read its full message and
trailers with `git log` and `git show`. |
| 2 | Inspected all three hunks and `--numstat`. Read the local queue
producer, sender, worker, timer, close handler, ASoC cleanup order, DAI
clock operations, and `__flush_workqueue()` semantics. |
| 3 | Ran targeted blame on both driver files. Inspected both
originating commits and checked ancestry against the release boundary
and `HEAD`. Reviewed path-limited driver history, author history,
function-name searches, and the diff against the candidate parent. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read all five
messages. Initial direct web requests failed, and some uncached `b4`
requests returned HTTP 503. Successful cached-thread retries recovered
the revisions and recipients. Public-inbox mailbox searches verified the
broader subject, related-patch, and stable-list results. |
| 5 | Semcode was unavailable. Used source searches and direct reads to
trace PCM release, STOP, hardware free, close, `.ack`, prepared-state
writes, timer enqueue, worker execution, and RPMsg reply completion.
Checked `timer_delete()` semantics and the generic DMAengine comparison.
|
| 6 | Checked `git describe HEAD`, the Makefile version, ancestry, local
history, and clean patch application. Built the exact candidate’s PCM
and DAI objects for arm64, then rebuilt the PCM object with the close
flush retained. Disassembly confirmed the expected flush calls in each
version. The tracked driver file was unchanged. |
| 7 | Checked `MAINTAINERS`, FSL Kconfig and Makefile entries, and the
latest 20 path-limited subsystem commits. |
| 8 | Checked PCM device entry points, stream states, MCLK ownership,
shared queue use, and response timeout handling. **Unverified:**
hardware reproduction, frequency, affected-user count, and runtime
behavior of either build. No sound or RPMsg device was exposed in this
environment. |
| 9 | Compared the findings with the checkout’s [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). Independently counted both diff variants and confirmed
that retaining the close flush changes the backport to +11/−0. |

**YES**

 sound/soc/fsl/imx-pcm-rpmsg.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/imx-pcm-rpmsg.c b/sound/soc/fsl/imx-pcm-rpmsg.c
index 30e75fee51757..54bc9e29fd88e 100644
--- a/sound/soc/fsl/imx-pcm-rpmsg.c
+++ b/sound/soc/fsl/imx-pcm-rpmsg.c
@@ -178,6 +178,16 @@ static int imx_rpmsg_pcm_hw_params(struct snd_soc_component *component,
 	return 0;
 }
 
+static int imx_rpmsg_pcm_hw_free(struct snd_soc_component *component,
+				 struct snd_pcm_substream *substream)
+{
+	struct rpmsg_info *info = dev_get_drvdata(component->dev);
+
+	flush_workqueue(info->rpmsg_wq);
+
+	return 0;
+}
+
 static snd_pcm_uframes_t imx_rpmsg_pcm_pointer(struct snd_soc_component *component,
 					       struct snd_pcm_substream *substream)
 {
@@ -279,9 +289,6 @@ static int imx_rpmsg_pcm_close(struct snd_soc_component *component,
 	struct rpmsg_info *info = dev_get_drvdata(component->dev);
 	struct rpmsg_msg *msg;
 
-	/* Flush work in workqueue to make TX_CLOSE is the last message */
-	flush_workqueue(info->rpmsg_wq);
-
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		msg = &info->msg[TX_CLOSE];
 		msg->s_msg.header.cmd = TX_CLOSE;
@@ -618,6 +625,7 @@ static const struct snd_soc_component_driver imx_rpmsg_soc_component = {
 	.open		= imx_rpmsg_pcm_open,
 	.close		= imx_rpmsg_pcm_close,
 	.hw_params	= imx_rpmsg_pcm_hw_params,
+	.hw_free	= imx_rpmsg_pcm_hw_free,
 	.trigger	= imx_rpmsg_pcm_trigger,
 	.pointer	= imx_rpmsg_pcm_pointer,
 	.ack		= imx_rpmsg_pcm_ack,
-- 
2.53.0

