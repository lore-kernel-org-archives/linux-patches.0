Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874194;
	b=vIyRhkmz/TwQ+/FK9npcUb+OR1E2/xh8cQY/8Lm+gg3D5dI5Ha9HR44a2bh6ItVqXJea
	 2yKGETylhbSh+luNMOyjr+F6AqJSx0s0HBUJEmpmW4U8M2wpyNg5DDcx0mI9odf+Zy2xz
	 Q0+q0fNxoLzty2y33bv2k7b6n0f2t1FrGhO4/9E+KMOxXQDaT8tyL9IbP7J7Ujfv0uLsy
	 Z8UfqAWKdh9/vLFSeHYTLF+2hA1VYpiPLja1dZ661ggSoVUHGSWN4GTWCwVk2cGv5+D9V
	 aQvKErhfEESKQeyirfKg5BsBM/RMN6wclljosURDI6Tc5qVxXIZVr1W7cckmdNp7IgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WVFlA9sUEgn4r1JMYGhV742cTFY/DUfOxvztchrZXRM=;
	b=X/AQmvzlOONaAoZO+30WbilPko1KG41LpozpKLg2UGyB/Dw+kon6eajU5wDQdlHYMmYb
	 KgUoPnmtjqrvjwcxwM18n6F1i2InvanA7WTG9UKR7/HEYa8nbZwZr76BuhasckglpCX+u
	 I3rNn9mEdGap8E4M4FRMI/kDzIZDwyAdCiEfWH/4f7N1RK3VH8nLCa5pz+lugawajZlBf
	 rRQkiX1wVtrXh0q2G/F8c5N7nT6RWp87dKEKXp7LaNYdY1H4oiHx9XEmXUaNUVsdWPoMH
	 yk3t64nlEMwEn4iHwwMPjx0ynr9Wy8XoQgrTJzQSPPombMaQTqyXYngMj7Ie1z2Kh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nes8dT0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C69B60791BF;
	Mon, 21 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nes8dT0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D726F1F000DD;
	Mon, 21 Dec 2026 17:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874194;
	bh=WVFlA9sUEgn4r1JMYGhV742cTFY/DUfOxvztchrZXRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nes8dT0biDEbm8uY82nsmwVsJIBh42su9RQQmo+YOcow7gkrxv74McmqScJDE1GZO
	 AMNdmZjGunD8Y+IqWU+64qVgFa1+4OtYK506fbVbiUuOEj4/UYTprttueeF9d5t+TX
	 styUMSsz/fiy1g57Qs3uh3d16R0M9cePTTawXX2lbbtdxE1H+woaSch8e5zDig6o+F
	 JB2Jgxb8L5DQ6Ue1YaVYn4XCqP6hQP9X0EFD9XlOXgYQ1UHWtBHJMnF6oLF9V1a11C
	 tVOcFTCOMwiO34Bjp2BPNYZohR5zc3hiXXE872FqX5QwSC2Q5FgKT6b/x80mybvyzE
	 5frbly5ix906w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Liam Girdwood <liam.r.girdwood@intel.com>,
	Takashi Iwai <tiwai@suse.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	vkoul@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: compress: pin card module while stream is open
Date: Mon, 21 Dec 2026 11:57:25 -0500
Message-ID: <20261221171316.1184659-530-sashal@kernel.org>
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

[ Upstream commit 59b7978580c70aa0934e9b1968f77e9f876cd658 ]

Take a module reference in snd_compr_open() and release it in
snd_compr_free(). This pins the card driver module for the
lifetime of an open compress stream and prevents card removal
while the stream file is still in use.

Adjust the open() cleanup paths to drop the added module
reference only when it was acquired, and keep release ordering
safe by dropping the module reference before freeing stream
data.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Liam Girdwood <liam.r.girdwood@intel.com>
Reviewed-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007084955.1256-2-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `59b7978580c7` to the checked-out v7.3.6 tree.** An open ALSA
compress file can outlive the card driver module whose callbacks it
still uses. The patch closes that lifetime gap, applies cleanly, and
compiles against this checkout. Its protection covers ordinary module
unload. Device disconnect while the module stays loaded is a separate
issue addressed by later patches in the series.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: compress`. Action `pin`. Keep the card
driver module loaded for the lifetime of an open compressed stream. |
| 1.2 Tags | `Signed-off-by` Peter Ujfalusi
`<peter.ujfalusi@linux.intel.com>` and Mark Brown
`<broonie@kernel.org>`. `Reviewed-by` Liam Girdwood
`<liam.r.girdwood@intel.com>` and Takashi Iwai `<tiwai@suse.de>`. The
message has one `Link` and no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or `Cc` trailer. [Linked submission](https://patch.msgid.lin
k/20261007084955.1256-2-peter.ujfalusi@linux.intel.com) |
| 1.3 Body | The author identifies a missing module reference, describes
its acquisition and release, and explains the error-path changes. The
message gives no affected version, observed crash, stack trace, or
reproduction report. |
| 1.4 Hidden fix | This is an explicit lifetime fix. The cleanup changes
ensure each failed open drops exactly the references it acquired. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/core/compress_offload.c`, with **18
insertions and 10 deletions** across `snd_compr_open()` and
`snd_compr_free()`. |
| 2.2 Before and after | **Open initialization** sets `data` and
`runtime` to `NULL` and `ret` to zero so partial allocation can use one
cleanup path. **After minor lookup**, open takes `compr->card->module`.
If that fails, it drops the lookup reference and returns `-EFAULT`.
Wrong direction, either allocation failure, and driver-open failure all
release the acquired module reference. Successful open retains it.
**Final release** drops it after work cancellation, any STOP callback,
task cleanup, the driver’s `free` callback, and buffer cleanup, while
the stream data is still available. |
| 2.3 Mechanism | `snd_lookup_minor_data()` takes a device reference on
`card_dev`. The local open path drops it before returning. Separately,
the compress file operations name the compress core as their owner.
Neither supplies the missing open-to-close reference on the card driver.
[Minor lookup](/home/sasha/linux-cve/sound/core/sound.c:99) · [Compress
file operations](/home/sasha/linux-
cve/sound/core/compress_offload.c:1417) |
| 2.4 Quality | The get/put balance is correct on every changed exit.
Existing direction and allocation errors retain their return values. The
new `-EFAULT` applies when the module reference cannot be obtained. The
patch adds no lock, changes no structure layout, and leaves stream I/O
untouched. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `b21c60a4edd22` introduced compress open, saved the driver
operations, and invoked the driver’s `free` callback without a module
pin. It first appeared in **v3.3**, verified against the v3.2 and v3.3
tags. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow.
Inspection of `b21c60a4edd22` confirms the omission in the original
code. Later commit `a0830dbd4e42b` added the temporary card-instance
reference and its open-time release. |
| 3.3 Related history | Recent local changes cover `SET_PARAMS` buffer
cleanup, gapless buffer geometry, metadata state, and accelerator task
state. Upstream `fd7f98db9c285` subsequently registers open files with
the card, and `b04c9229ee31b` stops active streams on disconnect. Both
follow this candidate. |
| 3.4 Author | Peter Ujfalusi is a listed SOF maintainer and a repeat
contributor to the compress core. His local history includes the
`SET_PARAMS` buffer-leak fix and compress state checks. Vinod Koul is
the listed compressed-audio maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25631) |
| 3.5 Dependencies | The candidate uses existing module APIs and fields
already present in v7.3.6. It implements module pinning independently of
the later disconnect changes. The clean application and object builds
confirm this at source and compile time. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched **v5 01/28** by patch
ID. Archived messages establish v1 through v5. V2–v5 have the committed
patch ID. V1 has the same added and removed code, with older allocator
calls in the surrounding context. V5 was the latest matching submission
found. [Original review thread](https://lore.kernel.org/linux-
sound/20261007084955.1256-2-peter.ujfalusi@linux.intel.com/) |
| 4.2 Review | `b4 dig -w` confirms the submission included Vinod Koul,
Jaroslav Kysela, Takashi Iwai, Liam Girdwood, Mark Brown, and `linux-
sound`. Iwai reviewed the pin and separately suggested card-file
registration to guard operations after disconnect. The author agreed. No
NAK of the pin appeared in the retrieved replies. [Iwai’s
review](https://lore.kernel.org/linux-sound/87a4px78vb.wl-
tiwai@suse.de/) |
| 4.3 Report and testing | The linked message is a patch submission. No
individual crash report or affected-user count was identified. The v5
cover reports compressed playback testing on Arrow Lake with IPC4 and
IPC3 testing by NXP. It does not document a dedicated module-unload
test. [Series test report](https://lore.kernel.org/linux-
sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/) |
| 4.4 Series | The broader series adds SOF IPC4 compressed audio. Patch
1 corrects an existing ALSA core path. Patch 2 registers files with the
card for disconnect handling. Patch 3 stops active streams and wakes
waiters on disconnect. The new SOF feature is unnecessary for patch 1.
[Series and patch order](https://lore.kernel.org/linux-
sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/) |
| 4.5 Stable discussion | No stable nomination or objection appeared in
the retrieved patch discussion. Direct stable-inbox searches returned
access or server errors. An archive-wide subject search found the
submissions and replies on `linux-sound`. An exhaustive stable-list
result remains unverified and carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The candidate modifies `snd_compr_open()` and
`snd_compr_free()`. |
| 5.2 Callers | `snd_compress_dev_register()` registers
`snd_compr_file_ops`. ALSA’s `snd_open()` dispatches the file’s `.open`
to `snd_compr_open()`. VFS final file release dispatches `.release` to
`snd_compr_free()`. These are file-lifetime paths. [ALSA
dispatch](/home/sasha/linux-cve/sound/core/sound.c:143) · [VFS
release](/home/sasha/linux-cve/fs/file_table.c:512) |
| 5.3 Callees | Open looks up the minor, allocates stream state, and
calls `compr->ops->open()` under `compr->lock`. Release synchronizes
delayed work and calls the saved driver operations, including
`ops->free()` on every final release. [Local open and
release](/home/sasha/linux-cve/sound/core/compress_offload.c:75) |
| 5.4 Reachability | The local Freescale ASRC M2M driver provides a
concrete example. It creates its card with `THIS_MODULE`, installs its
own compress operations, and registers the device. Its registered
`.free` callback resides in that driver. An open file therefore has a
real driver-code dependency through final release. [ASRC
registration](/home/sasha/linux-cve/sound/soc/fsl/fsl_asrc_m2m.c:684) ·
[Driver operations](/home/sasha/linux-
cve/sound/soc/fsl/fsl_asrc_m2m.c:627) |
| 5.5 Sibling implementations | PCM, control, rawmidi, and hwdep already
acquire card-module references. PCM also illustrates the separate
lifetimes explicitly by both registering the file with the card and
acquiring the module. [PCM open](/home/sasha/linux-
cve/sound/core/pcm_native.c:2903) · [Control open](/home/sasha/linux-
cve/sound/core/control.c:68) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. Local open saves `compr->ops` and
drops the lookup reference. Local release still calls
`data->stream.ops->free()` without a card-module pin.
[Open](/home/sasha/linux-cve/sound/core/compress_offload.c:118) ·
[Release](/home/sasha/linux-cve/sound/core/compress_offload.c:164) |
| 6.2 Backport difficulty | **Clean apply.** Both worktree and index
`git apply --check` passed. A patched copy of the local source compiled
as an x86-64 kernel object with the accelerator code disabled and
enabled. No source adjustment was needed. |
| 6.3 Equivalent fix | The local function bodies and path-limited
history show no equivalent module pin. The recent compress fixes change
other paths. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, ALSA compressed-offload core. The
changed functions are shared by registered compress devices. Kbuild
gates the implementation on `CONFIG_SND_COMPRESS_OFFLOAD`.
[Kbuild](/home/sasha/linux-cve/sound/core/Makefile:57) |
| 7.2 Activity | The last 20 local `sound/core` commits include PCM,
rawmidi, timer, and jack lifetime fixes. The compress file also has
recent fixes, while blame dates this specific omission to its
introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of compress devices backed by unloadable card
drivers. The local Freescale ASRC driver is a tristate example that
selects compress support. [ASRC configuration](/home/sasha/linux-
cve/sound/soc/fsl/Kconfig:6) |
| 8.2 Trigger | A compress file remains open when ordinary card-module
unload would otherwise succeed. A user with device access can hold the
file open. Module removal requires `CAP_SYS_MODULE`. The exposure lasts
for the file’s lifetime and does not require two instructions to race.
Trigger frequency is unverified. [Module removal
checks](/home/sasha/linux-cve/kernel/module/main.c:804) |
| 8.3 Severity | **HIGH.** The file retains callable driver operations
after successful open. If their owning module unloads, later use can
reach unavailable driver code and cause a kernel fault. This consequence
follows from the local callback and unload paths. No particular crash or
security exploit was verified. |
| 8.4 Trade-off | High benefit for affected configurations, low
regression risk. One reference per successful open makes ordinary unload
refuse a busy module. The principal limitation is independent device
unbind or disconnect, which can occur while a module remains loaded.
[Module stop logic](/home/sasha/linux-cve/kernel/module/main.c:772) ·
[Disconnect review](https://lore.kernel.org/linux-sound/87a4px78vb.wl-
tiwai@suse.de/) |

### Phase 9 — Synthesis

**9.1 Record:** The local tree contains the missing reference and a
driver that depends on it. The fix balances acquisition and release,
follows established ALSA practice, received subsystem review, applies
directly, and builds. The narrower trigger and separate disconnect issue
limit its coverage. A dedicated unload test, an observed crash, incident
frequency, and exhaustive stable-list history remain unverified.

**9.2 Record:** Assessment against the requested stable criteria. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Balanced paths, two reviewer
endorsements, reported series testing, and two local object builds.
Dedicated unload testing remains unverified. |
| Fixes a real user-affecting bug | PASS | A registered compress file
can retain driver callbacks without holding the owning card module. |
| Important issue | PASS | A stale driver callback can fault in kernel
context. |
| Small and contained | PASS | One file, two functions, +18/−10. The
default-context diff is 78 lines including headers. |
| No new feature or API | PASS | Uses existing module-reference APIs
within open and release. |
| Applies to the local tree | PASS | Patch checks and compilation
succeeded against v7.3.6. |

**9.3 Record:** No exception category is needed. This is a driver-module
lifetime correction.

**9.4 Record:** The ordinary-unload defect is independently sufficient
to warrant the backport to this checkout.

### Verification

- **Phase 1.** Matched the subject and both supplied blob IDs to
  `59b7978580c7`. Read the full commit body and trailers with `git
  show`.
- **Phase 2.** Inspected the complete diff, `--numstat`, both local
  function bodies, and each return path. `git diff --check` passed.
- **Phase 3.** Blamed lines 75–169, inspected `b21c60a4edd22` and
  `a0830dbd4e42b`, and checked release ancestry with `git merge-base
  --is-ancestor`. Reviewed path-limited file, author, and function
  history plus both follow-up diffs.
- **Phase 4.** `b4 dig -c` succeeded on retry after an initial timeout.
  `b4 dig -w` returned the recipients. `b4 dig -a` timed out, so I
  compared the five archived submissions and their patch IDs directly.
  Read the v1 and v5 thread mailboxes, Iwai’s reply, the author’s
  response, and the cover’s testing notes. Browser and stable-inbox
  requests encountered access errors. Archive-wide search recovered the
  sound-list discussion.
- **Phase 5.** Semcode was unavailable. Traced registration, file-
  operation dispatch, final release, ASRC callbacks, card-device
  references, and sibling ALSA module pins in local source.
- **Phase 6.** Verified the tag, Makefile version, affected source, and
  absence of an equivalent fix. Ran worktree and index patch checks.
  Compiled the patched object twice in a temporary directory. The
  checkout’s source file remained unchanged.
- **Phase 7.** Read `MAINTAINERS`, Kconfig, Kbuild, and the 20 most
  recent local `sound/core` commits.
- **Phase 8.** Inspected module acquisition, release, ordinary unload
  refusal, capability checks, and the driver’s callback registration.
  Severity is a code-based assessment. Hardware unload behavior was not
  exercised locally.
- **Phase 9.** Compared those findings with the checkout’s stable rules.
  The recommendation rests on the verified lifetime defect and local
  applicability.

**YES**

 sound/core/compress_offload.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/sound/core/compress_offload.c b/sound/core/compress_offload.c
index 20eb4e95c2006..54f143f9496ea 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -75,11 +75,11 @@ static inline void snd_compr_task_free_all(struct snd_compr_stream *stream) { }
 static int snd_compr_open(struct inode *inode, struct file *f)
 {
 	struct snd_compr *compr;
-	struct snd_compr_file *data;
-	struct snd_compr_runtime *runtime;
+	struct snd_compr_file *data = NULL;
+	struct snd_compr_runtime *runtime = NULL;
 	enum snd_compr_direction dirn;
 	int maj = imajor(inode);
-	int ret;
+	int ret = 0;
 
 	if ((f->f_flags & O_ACCMODE) == O_WRONLY)
 		dirn = SND_COMPRESS_PLAYBACK;
@@ -101,16 +101,21 @@ static int snd_compr_open(struct inode *inode, struct file *f)
 		return -ENODEV;
 	}
 
+	if (!try_module_get(compr->card->module)) {
+		snd_card_unref(compr->card);
+		return -EFAULT;
+	}
+
 	if (dirn != compr->direction) {
 		pr_err("this device doesn't support this direction\n");
-		snd_card_unref(compr->card);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto __error;
 	}
 
 	data = kzalloc_obj(*data);
 	if (!data) {
-		snd_card_unref(compr->card);
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto __error;
 	}
 
 	INIT_DELAYED_WORK(&data->stream.error_work, error_delayed_work);
@@ -121,9 +126,8 @@ static int snd_compr_open(struct inode *inode, struct file *f)
 	data->stream.device = compr;
 	runtime = kzalloc_obj(*runtime);
 	if (!runtime) {
-		kfree(data);
-		snd_card_unref(compr->card);
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto __error;
 	}
 	runtime->state = SNDRV_PCM_STATE_OPEN;
 	init_waitqueue_head(&runtime->sleep);
@@ -134,9 +138,12 @@ static int snd_compr_open(struct inode *inode, struct file *f)
 	f->private_data = (void *)data;
 	scoped_guard(mutex, &compr->lock)
 		ret = compr->ops->open(&data->stream);
+
+__error:
 	if (ret) {
 		kfree(runtime);
 		kfree(data);
+		module_put(compr->card->module);
 	}
 	snd_card_unref(compr->card);
 	return ret;
@@ -164,6 +171,7 @@ static int snd_compr_free(struct inode *inode, struct file *f)
 	data->stream.ops->free(&data->stream);
 	if (!data->stream.runtime->dma_buffer_p)
 		kfree(data->stream.runtime->buffer);
+	module_put(data->stream.device->card->module);
 	kfree(data->stream.runtime);
 	kfree(data);
 	return 0;
-- 
2.53.0

