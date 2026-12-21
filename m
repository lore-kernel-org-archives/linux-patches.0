Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873971;
	b=qC85rmaYFcd+UJG0dEVE/84xOlH+VsbpJUN05lwDcDcifZtZnYlF0tsCK3JLyvcfteVu
	 GOqv1h8c6YT0s5lrGaa4xMu7z25fl/V8OpcB4mQnluRZQqXhOYeFsrVkCGPdVMY4PTnkm
	 D8HtUBxuEgUsKdEbpP1qQgLQY/4aM0E44dUjEehBPqf/Rkj4Xu/EBN8hkUw0nouHJFaTO
	 vZLnWs3YVn4ylrqPs7UrmRzdht3xGbqZq30F/nPLP1uoeAk+hthEzwlqe8SDQ2CHnCJ47
	 D5LAi5jXgdmY5cvh1+je9siZJbwBc9zABiXyF2EjVMEf6BCNDuy/4cT4gmBbfCjmOJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LuPnOyoWpluL3JAj8r5HQn1OYGKMm+CwXIj/CJJV3mY=;
	b=swRCqgv2/+ae2mZOIpZIjsD6csvRbLc2qsfvb9x1j2LEUEykrh+2LZ8LEvKp7B2PhFJT
	 5b0D1+ETbis33Wjt7ERJ8I1Gyc9OFCZTQ0Sh/LxQeZNcyfEqvyU12uSKeTIl4/8FbhNLg
	 myC+OmpyT0VwBo+PcIIHVkrGTw36j4BixYdFDJ1g4Ddh6PTyLbf0+nGbAH/sMLMpRGTvr
	 hADscsEgI1DHiZKkvBzN0oX95pLRuDAtc/36xYWG5JJGf6MRu2IMquMi+XKPMsyYT+nGN
	 om84H1rwMV36EU6XIoZvidxeXfU4to0HitXZnKIgv30RasuY+5pK5LV3aJpS2Ww8GNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwHOuJaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672996074D9D;
	Mon, 21 Dec 2026 17:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwHOuJaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CBEC1F000DA;
	Mon, 21 Dec 2026 17:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873971;
	bh=LuPnOyoWpluL3JAj8r5HQn1OYGKMm+CwXIj/CJJV3mY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bwHOuJaFOn2R/hEPL0acOD7JgeZ7LcvTX/+bPou9mZD3Ui6Z0Lf1NBSHvIdmQfdZO
	 d0pnCrodR97nO9hmfJgCr+PGVHNcUTQhby7dx6DO/LAgqCQkpjKPwL/Hxg4GukPdsc
	 1s1EIoZHfxsOGTUTJUHX0WZ/VDq4I339vcVLo6MTA0YyBK1bv9w9RMKMjAw9ntoNqB
	 YoWtkv4zfVgzbR4dtTtyFlVVarx/ehj7Y1lm+5chuIicDrW320joqHi0sBKRAdY3I2
	 ZYc9+rsZYCgN12jNWnSYP0SFAmx+r/qLglU+IeG2zRkwF1cpin4K8ei5DS/twUvmt9
	 HsUjI9EcFIVcw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: codecs: hda: Stop unsol events and jack polling before codec removal
Date: Mon, 21 Dec 2026 11:55:28 -0500
Message-ID: <20261221171316.1184659-413-sashal@kernel.org>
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

[ Upstream commit f2c6e4f4575ff5318865c77da0153eb64809e8b8 ]

The ASoC HD-audio codec driver has the same race as the legacy HDA
codec driver unbind: hda_codec_remove() calls the codec's remove
callback that releases the driver resources, followed by
snd_hda_codec_cleanup_for_unbind(), while the unsolicited event work
and the jack polling work may still run concurrently and access the
released resources, leading to a UAF.

Apply the same fix as done for the legacy driver: call
snd_hdac_device_disable_unsol() and cancel jackpoll_work at the
beginning of hda_codec_remove(), and clear the unsol_disabled flag
again at hda_codec_probe() so that the events get delivered after the
codec is re-registered.

Assisted-by: LLM
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007215650.159871-3-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f2c6e4f4575f` to the checked-out **v7.3.6** tree. ASoC can
remove a sound card while its HDA codec device remains bound. That path
bypasses the tree’s existing device-detach protection and can free codec
state while a jack callback is still using it. The seven-line patch
closes that gap, applies exactly, and compiled with the affected driver
enabled. Hardware runtime validation remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: codecs: hda`. Action **Stop**. The
stated intent is to stop unsolicited events and jack polling before
codec removal. |
| 1.2 Tags | The complete commit trailers are `Assisted-by: LLM`,
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`, and `Link:
https://patch.msgid.link/20261007215650.159871-3-tiwai@suse.de`. There
are no reporter, tester, reviewer, acknowledgement, `Fixes`, or stable
trailers in the commit. A review was posted separately. |
| 1.3 Body | The author identifies a possible use-after-free. The codec
driver releases resources before common cleanup, while two asynchronous
workers can still access them. The message gives no affected version,
crash trace, or observed user symptom. |
| 1.4 Hidden fix | This is an explicit lifetime fix. The probe change
also restores event delivery when a removed component is registered
again. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/hda.c`, **+7/−0**. Two
existing functions change, with three executable statements in total. |
| 2.2 Before and after | **Probe:** immediately before the codec
driver’s probe callback, clear `unsol_disabled`. The event worker still
requires `registered`. **Remove:** after `pm_runtime_forbid()` and
before DAI teardown or the codec driver’s remove callback, disable and
drain unsolicited events, then synchronously cancel `jackpoll_work`. |
| 2.3 Mechanism | The bus worker releases `reg_lock` before invoking the
event callback. The helper sets the per-codec flag under that lock,
drops the lock, then flushes the bus work. This covers a callback that
already passed the flag check. Jack polling uses a separate delayed work
item and needs its own synchronous cancellation. [HDA bus worker and
helper](/home/sasha/linux-cve/sound/hda/core/bus.c:166) |
| 2.4 Quality and risk | The ordering addresses both workers before the
first resource teardown. Reprobe restores delivery through the existing
registration check. The principal cost is that removal can wait for bus
work already in progress. The patch adds no interface and changes no PCM
operation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `b5df2a7dca1c` introduced this ASoC
driver with `patch_ops.free()` before
`snd_hda_codec_cleanup_for_unbind()`. Ancestry places it after v5.19 and
in v6.0-rc1, making **v6.0** the first final release with this ordering.
`6bf917e9aacc` and `691351de3168` account for the current remove-
callback spelling and guard. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. The introducing
commit was identified from blame, its original diff, and release
ancestry. |
| 3.3 Related changes | `e7255c00b10e` added the unregistered-codec
event check. Local `e651c7dea72b` supplied the unsolicited-event helper.
Local `4709c30bf793` moved the protection ahead of extended-bus device
detach. The ASoC component remove callback still has its original
ordering. |
| 3.4 Author | `MAINTAINERS` lists Takashi Iwai as a SOUND maintainer.
His path-limited history includes the companion HDA unbind, shutdown,
and extended-bus detach fixes. |
| 3.5 Prerequisites | Upstream patch 1, `f3607b6952ca`, introduced the
helper and flag. Their implementation is present locally through
`e651c7dea72b`. The candidate can be applied alone to this checkout. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v1,
patch 2/3**, posted October 7, 2026. The revision lookup found only v1.
Cezary Rojewski suggested consolidating synchronization in common
cleanup and accepted fixing the ordering first. The retrieved thread
contains no NAK or stable nomination. [Original submission](https://lore
.kernel.org/r/20261007215650.159871-3-tiwai@suse.de) · [Review discussio
n](https://lore.kernel.org/r/8a57e670-2b8f-480f-b313-
850561bc9090@intel.com) |
| 4.2 Reviewers | The original message went to `linux-sound`, with
`linux-kernel` copied. Rojewski, the original driver author and a listed
Intel ASoC maintainer, explicitly said he reviewed the first two patches
and supplied `Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>`.
[Reviewer’s reply](https://lore.kernel.org/r/eba0472e-5bf0-471d-beb2-
bcc0bdc13a7d@intel.com) |
| 4.3 Bug report | The cover letter attributes the original legacy-
driver finding to Sashiko and says the ASoC case was identified while
developing that fix. When asked about reproduction, Iwai described the
issue as hypothetical. I found no independent ASoC crash report,
sanitizer trace, or affected-user count. [Cover
letter](https://lore.kernel.org/r/20261007215650.159871-1-tiwai@suse.de)
· [Author’s reply](https://lore.kernel.org/r/87bj945rkv.wl-
tiwai@suse.de) |
| 4.4 Series | Patch 1 supplies the required HDA support. Patch 3,
`af027278d8d9`, separately converts `registered` from a bitfield to a
plain `bool`. The candidate precedes patch 3 and builds with the local
bitfield. [Series cover
letter](https://lore.kernel.org/r/20261007215650.159871-1-tiwai@suse.de)
|
| 4.5 Stable discussion | Targeted stable-archive searches found the
related extended-device-detach patch. I found no candidate-specific
nomination or objection. [Related stable discussion](https://lore.kernel
.org/r/20261118150345.115291142@linuxfoundation.org) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `hda_codec_probe()` and `hda_codec_remove()`. |
| 5.2 Callers | `hda_hdev_attach()` installs both as ASoC component
callbacks. The ASoC core invokes them through
`snd_soc_component_probe()` and `snd_soc_component_remove()` during card
or component lifecycle operations. [Callback
registration](/home/sasha/linux-cve/sound/soc/codecs/hda.c:344) · [ASoC
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328) |
| 5.3 Callees and shared state | A concrete example is the ALC262
driver. Its event handler dispatches jack callbacks, including generic
headphone auto-mute on applicable pins. Auto-mute reads `codec->spec`,
and the driver’s remove callback frees that same allocation. Polling can
dispatch the same jack callbacks. [ALC262 operations](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc262.c:182) · [Auto-mute
callback](/home/sasha/linux-cve/sound/hda/codecs/generic.c:4564) ·
[Resource release](/home/sasha/linux-
cve/sound/hda/codecs/generic.c:6047) · [Jack polling](/home/sasha/linux-
cve/sound/hda/common/jack.c:768) |
| 5.4 Reachability | `snd_soc_unregister_card()` →
`snd_soc_unbind_card()` → `soc_cleanup_card_resources()` →
`soc_remove_link_components()` → component removal →
`hda_codec_remove()`. This path does not pass through
`hda_codec_driver_remove()`. Card disconnection sets `card->shutdown`,
which an incoming event handler checks, but it does not wait for a
callback already past that check. The ASoC delayed-work flush covers PCM
runtime work; it does not drain either HDA worker. [Card
teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) · [ASoC work
flush](/home/sasha/linux-cve/sound/soc/soc-core.c:612) · [HDA shutdown
check](/home/sasha/linux-cve/sound/hda/common/bind.c:42) |
| 5.5 Similar patterns | The local HDA device remove and probe-error
paths already use the same disable-and-cancel pair. Common codec cleanup
clears `registered` and cancels polling, but ASoC reaches it **after**
the driver has released its resources. [HDA device
removal](/home/sasha/linux-cve/sound/hda/common/bind.c:159) · [Common
cleanup](/home/sasha/linux-cve/sound/hda/common/codec.c:758) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Its component removal calls `driver->ops->remove(codec)`
before common cleanup, with neither worker drained at that boundary.
[Local removal sequence](/home/sasha/linux-
cve/sound/soc/codecs/hda.c:267) |
| 6.2 Backport difficulty | **Clean apply.** The local file and the
upstream patch’s input have the identical Git blob `237b0b060457`. `git
apply --check` passed. Applying the patch in an isolated checkout
produced the exact upstream result, `5188c9d74c8b`. |
| 6.3 Existing coverage | Local `4709c30bf793` protects physical codec-
driver detach, `f0c4e3f2a25b` covers HDA error and shutdown paths, and
`a74e097b78b8` checks for a missing driver pointer. None drains
callbacks at independent ASoC card removal. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver- and configuration-specific.
`CONFIG_SND_SOC_HDA` enables this driver. The Intel AVS HDA machine
driver selects it and registers an ASoC card using it. [Codec
Kconfig](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1367) · [AVS
machine Kconfig](/home/sasha/linux-
cve/sound/soc/intel/avs/boards/Kconfig:43) |
| 7.2 Activity | The last 20 local `sound/soc/codecs` commits include
runtime-PM, teardown, and driver fixes. The target file’s own history
retains the remove-before-cleanup ordering from its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users running the ASoC HDA codec driver on matching
hardware, including Intel AVS HDA configurations. |
| 8.2 Trigger | Component teardown must overlap an active unsolicited-
event callback or jack polling. Polling requires a nonzero
`jackpoll_interval`. Administrative driver unbind is a userspace entry
point. An unprivileged trigger and the frequency of the overlap are
unverified. |
| 8.3 Severity | **HIGH.** The code permits a kernel use-after-free
involving codec-private state. No observed crash or privilege escalation
was established. |
| 8.4 Trade-off | **High benefit for affected systems, low backport
risk.** The fix protects a demonstrated resource lifetime boundary, uses
synchronization already present in this tree, and restores events on
reprobe. The remaining uncertainty is hardware behavior and teardown
latency under load. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
independent card-removal path, the verified shared allocation, the
satisfied prerequisite, the driver author’s review, and the successful
build. The evidence limiting confidence is the timing-dependent trigger
and lack of a hardware runtime test. Incidence and observed user impact
remain unquantified.

**9.2 Record:** Applying the requested checklist and the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8):

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **FAIL** on demonstrated runtime
testing. The synchronization order was verified and the affected objects
compiled. Neither the thread nor this review establishes a hardware
unbind/rebind test. |
| 2. Fixes a real bug affecting users | **PASS.** The enabled driver has
a reachable teardown path that can free state still accessible to a
worker. |
| 3. Important issue | **PASS.** Kernel memory safety, with a possible
use-after-free. |
| 4. Small and contained | **PASS.** Seven additions in two callbacks in
one file. |
| 5. No new feature or API | **PASS.** The patch uses existing fields,
work items, and interfaces. |
| 6. Applies to this tree | **PASS.** Exact input and output blobs,
successful apply check, and successful targeted compilation. |

**9.3 Record:** No exception category applies. This is an ordinary
memory-safety fix.

**9.4 Record:** The verified callback lifetime and the narrow, build-
checked change support backporting to v7.3.6 despite the outstanding
runtime validation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit in `origin/master` with a file-limited subject
search. Read its full message and trailers with `git show` and compared
them with the supplied text. |
| 2 | Inspected the upstream diff, stat, both local callback bodies, the
bus helper and worker, and the workqueue cancellation implementation.
Confirmed both hunks and the synchronization order. |
| 3 | Used bounded `git blame`, the original driver diff, path-limited
file and author histories, `MAINTAINERS`, and `git merge-base --is-
ancestor`. Verified introduction, release boundary, author role,
mainline ancestry, and local prerequisite. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all nine messages in
the matched thread. Direct web access failed and some `b4` lookups
returned HTTP 503. The saved thread contained the submission and quoted
review exchanges. Read-only `lei` searches checked the sound and stable
archives for revisions, reports, and related discussion. |
| 5 | Semantic MCP tools were unavailable. Source searches traced
component registration and dispatch, AVS card release, both HDA workers,
the shutdown guard, jack callbacks, and codec resource release. Searches
using obsolete source paths were repeated against the paths in this
checkout. |
| 6 | Verified `HEAD` and the Makefile version, compared Git blobs, ran
`git apply --check`, and applied the candidate in an isolated checkout.
The first temporary checkout exhausted `/tmp` inodes, and the initial
sparse build omitted a host-tool header. Retrying on disk with that
header present succeeded. With `CONFIG_SND_SOC_HDA=y`, `hda.o`, `bus.o`,
`codec.o`, and `bind.o` compiled. `nm` confirmed the helper reference
and definition. |
| 7 | Checked codec and AVS Kconfig entries, the machine driver,
maintainer entries, and the last 20 local subsystem commits. |
| 8 | Checked card shutdown and disconnect semantics, the polling
interval condition, driver-unbind permissions, and the worker’s access
to released state. Trigger frequency, unprivileged reachability,
hardware runtime behavior, and an observed crash remain **unverified**.
|
| 9 | Checked the six criteria against the local rules, removed the
temporary build and mail directories, and verified the reviewed files
still match local `HEAD`. |

**YES**

 sound/soc/codecs/hda.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/codecs/hda.c b/sound/soc/codecs/hda.c
index 237b0b060457e..5188c9d74c8be 100644
--- a/sound/soc/codecs/hda.c
+++ b/sound/soc/codecs/hda.c
@@ -218,6 +218,9 @@ static int hda_codec_probe(struct snd_soc_component *component)
 		goto err;
 	}
 
+	/* unsol events are still blocked until registered */
+	codec->core.unsol_disabled = false;
+
 	ret = driver->ops->probe(codec, codec->preset);
 	if (ret < 0) {
 		dev_err(&hdev->dev, "codec init failed: %d\n", ret);
@@ -276,6 +279,10 @@ static void hda_codec_remove(struct snd_soc_component *component)
 	/* Don't allow any more runtime suspends */
 	pm_runtime_forbid(&hdev->dev);
 
+	/* stop asynchronous jack handling before freeing driver resources */
+	snd_hdac_device_disable_unsol(hdev);
+	cancel_delayed_work_sync(&codec->jackpoll_work);
+
 	hda_codec_unregister_dais(codec, component);
 
 	if (driver->ops->remove)
-- 
2.53.0

