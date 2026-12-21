Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874876;
	b=JtPViKmAUmNTFIkFALSETek3UCad33Kzj0q0H/GTfO+V4WM4GWbRYyQETR+JptvQ+rNT
	 PvoI8f8FrytT70tqKMzg2licqPgML2Sqmqi06YPDRbzfTtAiUf8dNMHbUd73tHQukh45s
	 y59ArBOopMVOjMI924JqbzKz6ah6VUrVvbRwc3I77KByxTKtlZx0iMWBs9J6dbb6l5L9X
	 MB5k0fA1UHAYRdySXp+nbtpF3ltjRK7NktZskzA45OoDbZETa/ooJVx5xV/5j+T3XjpVm
	 edPhFhmpdsgn9kLF4Zcf0+CoZA7/yhyfGPNbL4yeAMFAuha3TWRg+9agQuNnlcJzKaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DukRxl/MLMpWyC/9CvqMSh/orS0DHw9wOW3WBJ86des=;
	b=Ejlt3U5ty03STEfgOrMkeaAbYjF8GI5ps2NbX7cc1PMNzm5oNQairRQDe9JqWM5d46t0
	 g0br/HnRzdv1Tpwzd1vpeeuUY/1rEb8lJeghKHI23G+DsxOs71F20/OZVmH/L3O3S0+am
	 jxv+Im8OMYqZSW36/kO4GL3gmfgXvAq1n7kQ8aJUZYd3tuJ7hvdBFxjqCYDgb3//FI1Kd
	 Jl0jc8g0LsEcJXpubPM4Zf0LvdPC8tM4pFSvuDfEdIVvNsnNhElivFREybzuRW0Gk0yyk
	 hj5Dz/4iCT0oFgXy3dL3d2AIFFVrr6CGCYftDjrE83nkq6kCXjh6lLZOFQYxvcy2LSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKChzHeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D9B606B98D;
	Mon, 21 Dec 2026 17:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKChzHeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E486F1F000E7;
	Mon, 21 Dec 2026 17:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874875;
	bh=DukRxl/MLMpWyC/9CvqMSh/orS0DHw9wOW3WBJ86des=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKChzHePp30izErPtvP5ZSBvuTJyVNn4HPv8Bn5Au3j1hSxvt74kLqq76zICfXo3T
	 j9Z9KBXKheAYjrTmPq1CCW7WRKXtNnr+TmoGPfsV0VEV+EOmnA9rBFrE71U4yjTCQT
	 PxgOaGuTEwnTIDmOuiBW7N4jqJg00wOv8e6UGL/FmVWU/BAQRtimFAeo4RFAEgL9wk
	 qVDJjPGBCtXlZh6LK59K5z/0+eBxybNM2OBXcnMNZrkG/pFpBBMrWeOHgbaABksf6v
	 HbJrgOkLUjbt+rFhvryqyWD3Y1e53X0/pfX08QmzxOYvLoNUiECfcMmQa8m3+ftftG
	 g5V3haptRgRsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ye Weihua <yeweihua4@huawei.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: pcm: oss: Clear params flag only after successful setup
Date: Mon, 21 Dec 2026 12:03:47 -0500
Message-ID: <20261221171316.1184659-912-sashal@kernel.org>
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

From: Ye Weihua <yeweihua4@huawei.com>

[ Upstream commit 9cda4ab0a5a7f19cd4611214905e08d5ed35421d ]

runtime->oss.params is cleared before the initial silence setup has
completed, so the flag claims a complete configuration while the
buffer setup is still in progress.  The error path now restores the
flag, so this is not fatal, but clear it only after the whole
reconfiguration has succeeded.

Move the assignment after snd_pcm_runtime_buffer_set_silence().

Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
Link: https://patch.msgid.link/20261116064850.3540576-2-yeweihua4@huawei.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9cda4ab0a5a7f` to the checked-out v7.3.6 tree.** The
decisive detail is in the local error path. If silence setup returns
`-EBUSY`, v7.3.6 frees the OSS buffer and leaves `runtime->oss.params`
cleared. The next buffered I/O can therefore skip reconfiguration and
use a NULL buffer. The author reported a kernel oops on this path.
Moving the clear past the error check fixes it independently, and the
upstream commit applies cleanly. [Local error path](/home/sasha/linux-
cve/sound/core/oss/pcm_oss.c:1076) · [Author’s crash report](https://lor
e.kernel.org/stable/20261116064850.3540576-1-yeweihua4@huawei.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: pcm: oss`. Action `Clear`. The intent
  is to mark parameter setup complete only after the initial silence
  operation succeeds.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ye Weihua
  <yeweihua4@huawei.com>`, `Link: https://patch.msgid.link/2026111606485
  0.3540576-2-yeweihua4@huawei.com`, and `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>`. There are no reporting, testing, review,
  acknowledgment, `Fixes`, or stable trailers on this commit.
- **1.3 Record:** The author describes a premature state change and says
  the error handler restores the flag. That accurately describes the
  candidate’s upstream parent. The candidate message gives no crash
  trace or affected version. [Original submission](https://patch.msgid.l
  ink/20261116064850.3540576-2-yeweihua4@huawei.com)
- **1.4 Record:** The move has a stronger effect on v7.3.6 than the
  message suggests. This checkout lacks the restoration, so a failed
  setup leaves the wrong flag value **after the function returns**.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/core/oss/pcm_oss.c`, `+1/−1`. One
  hunk moves one assignment in `snd_pcm_oss_change_params_locked()`.
- **2.2 Record:** Previously, the function cleared `params` and then
  called `snd_pcm_runtime_buffer_set_silence()`. With the patch, an
  error branches to cleanup while `params` is still set. Success clears
  it and proceeds to calculate `period_frames`.
- **2.3 Record:** This fixes an error-path state bug. A set flag tells
  the next operation to rebuild the parameters and buffer. A cleared
  flag tells it to skip that work. Local cleanup frees the buffer and
  sets its pointer to NULL. [Cleanup](/home/sasha/linux-
  cve/sound/core/oss/pcm_oss.c:836) · [Readiness
  check](/home/sasha/linux-cve/sound/core/oss/pcm_oss.c:1189)
- **2.4 Record:** Regression risk is low. Successful setup reaches the
  same final state. The change adds no lock, allocation, interface, or
  new return value. A focused test of the patched setup code confirmed
  the flag and buffer state on success, `-EBUSY`, and allocation
  failure.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the flag clear to `cbbb05703da4b` and
  error-path buffer release to `8a580a26760cb`. The combination became
  faulty in `47c27c9c9c720`, which made silence setup return an error
  and branched to cleanup after the clear. That commit first appears in
  the mainline release candidates at `v6.19-rc6` and is an ancestor of
  this checkout.
- **3.2 Record:** The candidate has no `Fixes` tag. Its companion,
  `bc3d6817c5325`, identifies `47c27c9c9c720` as the regression.
  Inspection of that commit confirms the attribution.
- **3.3 Record:** Recent local file history includes `5980084343643` on
  module lifetime and `901ac0ff15edf` on `oss.trigger`. The directly
  related change is `bc3d6817c5325`, the candidate’s immediate upstream
  parent. It restores `params` on failure and is absent from local
  `HEAD`.
- **3.4 Record:** The path-limited author history shows Ye Weihua
  authored both patches in the series. `MAINTAINERS` lists Jaroslav
  Kysela and Takashi Iwai for sound. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** Patch 1 explains the candidate’s wording, but it is
  not a prerequisite for this checkout. Configuration work starts with
  `params` set, and the candidate moves its only clear past the last
  operation that can return an error.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` found the November 16 submission by author
  and subject. `-a` found one revision, v1, with this candidate as patch
  2/2. Takashi Iwai’s reply accepted both patches upstream. The
  retrieved thread contains no objection or requested revision. [Candida
  te](https://lore.kernel.org/stable/20261116064850.3540576-2-
  yeweihua4@huawei.com/) · [Maintainer
  reply](https://lore.kernel.org/stable/878q2syeqq.wl-tiwai@suse.de/)
- **4.2 Record:** The original recipients included both sound
  maintainers, `linux-sound`, and `stable`. Iwai signed the commit. The
  thread contains no independent test attestation.
- **4.3 Record:** Patch 1 reports a NULL-pointer oops in
  `__arch_copy_from_user`, with `snd_pcm_oss_write` in the trace. The
  report gives no affected-user count or occurrence rate. [Crash report]
  (https://lore.kernel.org/stable/20261116064850.3540576-1-
  yeweihua4@huawei.com/)
- **4.4 Record:** Patch 1 restores the flag during cleanup. Patch 2
  prevents the premature clear. Either addresses the reported post-error
  flag state on this checkout.
- **4.5 Record:** A stable-list search for both subjects returned the
  two submissions and Iwai’s reply. Patch 1 explicitly requested stable
  inclusion. No separate reviewer nomination or objection for patch 2
  appeared in those results.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified function is
  `snd_pcm_oss_change_params_locked()`.
- **5.2 Record:** Its two direct callers are
  `snd_pcm_oss_change_params()`, which acquires `params_lock`, and
  `snd_pcm_oss_make_ready_locked()`, called with that lock held. The
  former also serves ioctl and mmap paths. [Locking
  wrapper](/home/sasha/linux-cve/sound/core/oss/pcm_oss.c:1095)
- **5.3 Record:** The decisive callees are
  `snd_pcm_runtime_buffer_set_silence()`, which propagates `-EBUSY` from
  the buffer-access lock, and `snd_pcm_oss_release_buffers()`, which
  clears the buffer and, when enabled, the plugins. The frame
  calculation after the moved assignment has no error return path.
  [Silence helper](/home/sasha/linux-cve/sound/core/pcm_native.c:744) ·
  [Frame calculation](/home/sasha/linux-
  cve/sound/core/oss/pcm_oss.c:596)
- **5.4 Record:** OSS file operations expose this path to userspace.
  Read and write enter their respective readiness checks before buffered
  I/O. On the write path, the checked-out code uses
  `runtime->oss.buffer` after that check, consistent with the reported
  trace. The stale state survives lock release, so the conclusion does
  not depend on proving an unsynchronized reader observed a transient
  value. [File operations](/home/sasha/linux-
  cve/sound/core/oss/pcm_oss.c:3130) · [Buffered
  write](/home/sasha/linux-cve/sound/core/oss/pcm_oss.c:1410)
- **5.5 Record:** Searching the OSS flag accesses found one `params = 0`
  assignment. A nearby analogous transition, `snd_pcm_oss_prepare()`,
  already clears `prepare` only after its fallible PREPARE operation
  succeeds. [Prepare path](/home/sasha/linux-
  cve/sound/core/oss/pcm_oss.c:1141)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. The Makefile confirms `7.3.6`. The early clear,
  fallible silence call, and cleanup without flag restoration are all
  present. [Makefile](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** The actual upstream commit passed `git apply --check`
  and applied to a temporary copy of the local source without
  adjustment. The restoration visible in the question’s expanded context
  is the only difference between the local file and the candidate’s
  parent.
- **6.3 Record:** Ancestry, file history, and direct source inspection
  agree. The checkout contains the error-propagation change and lacks an
  equivalent fix for the stale flag.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in scope. This is ALSA’s optional OSS
  PCM compatibility interface for `/dev/dsp*`. The affected code is
  built under `CONFIG_SND_PCM_OSS`. [Kconfig](/home/sasha/linux-
  cve/sound/core/Kconfig:92)
- **7.2 Record:** The OSS subtree is maintained. Its last 20 local
  changes include fixes for module lifetime, stream locking, and an
  `oss.trigger` race.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are applications with access to an OSS
  PCM device on a kernel with the emulation enabled. The workspace’s
  current `.config` disables OSS emulation. The source tree supports it.
- **8.2 Record:** The documented failure requires contention during
  silence setup and subsequent buffered I/O. The file-operation path has
  no explicit capability check. An unprivileged caller with device
  access can reach it. Trigger frequency is unverified.
- **8.3 Record:** **CRITICAL under the requested rubric.** The companion
  submission documents a kernel oops. A system-wide panic, privilege
  escalation, and data corruption are unverified and carry no weight in
  this verdict.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch prevents a documented crash path by preserving the
  retry flag across an error. It changes one assignment and passed the
  local applicability and focused behavior checks.

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the reported oops, the
  matching local error path, the clean standalone application, and the
  focused tests. The limits are the optional interface, unknown
  frequency, and lack of a live OSS-device test. None undermines the
  verified error-path correction.
- **9.2 Record:** The requested stable criteria assess as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Source inspection, two object
  builds, and isolated success/error tests |
  | Fixes a real user-visible bug | PASS | Reported OSS write oops
  matches local buffer and flag handling |
  | Important issue | PASS | Kernel NULL-pointer oops |
  | Small and contained | PASS | One assignment moved, `+1/−1`, in one
  function |
  | No new feature or API | PASS | Internal flag timing only |
  | Applies to this checkout | PASS | Upstream diff applied cleanly to
  v7.3.6 |

- **9.3 Record:** No exception category is needed. This qualifies as a
  crash fix.
- **9.4 Record:** Recommend the candidate on its own technical merit for
  v7.3.6. Its companion is unnecessary to obtain the retry behavior in
  this tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject to `9cda4ab0a5a7f` in path-limited history.
`git show` confirmed the body, author, committer, and three trailers. |
| 2 | `git show --numstat --patch` confirmed one move. Read the complete
setup function, cleanup helper, and success tail. |
| 3 | Ran ranged blame on `HEAD` and the candidate parent, inspected the
attributed commits, and checked ancestry with `git merge-base --is-
ancestor`. Compared path-limited file, author, and function history. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Direct web fetches failed and
the patch-ID lookup did not establish the match. The retrieved mbox
verified the message ID, recipients, report, and reply. Comparing posted
and committed diffs confirmed identical changed lines despite different
context. A b4 stable-list subject search returned three messages. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
direct callers, file operations, flag accesses, transfer accounting,
cleanup, and the analogous `prepare` transition. |
| 6 | Checked `HEAD`, Makefile version, local file identity, parent-file
diff, related history, and `git apply --check`. Applied the candidate
only to a temporary copy. |
| 7 | Read `MAINTAINERS`, sound Kconfig, the OSS Makefile, and the last
20 OSS-subtree commits. |
| 8 | Built the patched `pcm_oss.o` with OSS enabled for the isolated
builds, with plugins on and off. Ran an extracted-code test with stubbed
helpers for success, `-EBUSY`, and `-ENOMEM`; all assertions passed. No
live OSS device was available for an end-to-end test. |
| 9 | Checked the results against the local stable rules. The verdict
relies on the documented oops and verified local state transitions. |

**YES**

 sound/core/oss/pcm_oss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index bf280985f7b7d..35a5fa67d6f9b 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1074,12 +1074,12 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 		goto failure;
 	}
 
-	runtime->oss.params = 0;
 	runtime->oss.prepare = 1;
 	runtime->oss.buffer_used = 0;
 	err = snd_pcm_runtime_buffer_set_silence(runtime);
 	if (err < 0)
 		goto failure;
+	runtime->oss.params = 0;
 
 	runtime->oss.period_frames = snd_pcm_alsa_frames(substream, oss_period_size);
 
-- 
2.53.0

