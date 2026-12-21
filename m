Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875043;
	b=CQ7buEUHq7dtYBToxYCxh/pHUOgqcGfbCUyAIuZu+X7f/6knFhj5oco7yLGUlPbzTwt4
	 AxEtE5IBHhxDO6JKei/hiP94qHz1aCO/PjBGYwFH46ORQhRYO2gkCz3H+mdWN0Ivi4/KZ
	 450LJw8f1VvSi9+WfOABfrkwrTLND9Q8uQ3wUEM8X4yIRb35iPwWQleqeOudBpZIEQ+J0
	 IggcT/FawGAPUcfVVK9HhmEzpwXy06iWYCP7Ev2yW9nfZYRJyK010wMT9pOaw8ujDf481
	 3ehVc60W9rmBmM1bGbCI08Zm7tFulaA08kKaplKDPnLeh9M0a+ATSGCEWI7ZOYJLezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8Q4Mo8oLD1j3D/wdiFjh+HZ1gUyJ4PalopegyQWuPbQ=;
	b=ktWDdSh9Wn/v8rul1AExunDpbBquk1svAq3MdDw8BzQd2xysfpt0yHzTmc/Vjl21hwig
	 /5mqYOaqfz93sx8KKFDrZ13ns3hDxSR4Yg2mKzuRf+dx7gXNvPzKJTh1NqrhTbdhjEF+Y
	 dzg//v9SHMG4YpkR6XPqkvsqP1wnEBQ9AFSMJdTNS/vsbpF8sydjwCHujqyO1NAW6SRtJ
	 COwuba4GAJ86i+ixI9c06F1YaZb3YhUjK9Y0/dO9DURauy/PpX5Hbx7sXj1iUBAqB6L5d
	 kWhppPFt6xtGqzRIQG+5iHdMUoWnDGoz34t+O6stCCbR5PGsQnzQDFbuvEGpc7pHj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tfh614Ds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B63D60883EA;
	Mon, 21 Dec 2026 17:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tfh614Ds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09C51F000D9;
	Mon, 21 Dec 2026 17:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875043;
	bh=8Q4Mo8oLD1j3D/wdiFjh+HZ1gUyJ4PalopegyQWuPbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tfh614DsOUWTjBKT3kR3CVM/hQu6KZW7+NDejg9GtSyw1FrtUSZZFFDGt7M6PKVaX
	 n1rXQ7C5LscmtZdMaKoZIca6+cDuqrGDnUdTkeeWvCgX0g7kyTOSCihGH8qG9rq160
	 yDb40N49y4Q7zHLbnDyJYCP9WCxsqzSm2UXIcEY8RRuOuGWgRVku2SY5AJ7lkVFJB2
	 96CpXS8LQpGxs+Plhjsm+tVCCAKI3INgooB9O2HlZDgiz6BISy9qVLUnNCNcnsCWyt
	 A2KOHYJiybuLPiOx4wBRIy1BygxTdq9QBFimJtHQCGg+tRF3SzgpMet3QHuko5QwKF
	 XoicHMJEZs7mQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: rt1011: Free the bq/drc coefficient arrays on component remove
Date: Mon, 21 Dec 2026 12:05:23 -0500
Message-ID: <20261221171316.1184659-1008-sashal@kernel.org>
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

[ Upstream commit 48f1dfbfe4e5f314ddc3e7cbe13f0bb60a1b4f7f ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. The
bq_drc_params arrays allocated in the component probe with
devm_kcalloc(component->dev, ...) therefore leak on every card
bind/unbind cycle.

Allocate the arrays with kcalloc() and free them in the component
remove callback.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-20-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `48f1dfbfe4e5` to the checked-out v7.3.6 tree.** Each
completed RT1011 card bind/unbind cycle leaves six allocations attached
to the codec’s I²C device. On a 64-bit build, that retains 5,160 bytes
per codec per cycle, before allocator overhead. The patch applies
cleanly, the patched driver object compiles, and an isolated test of the
patched callbacks passed both normal teardown and every allocation-
failure case. RT1011 hardware testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ASoC: codecs: rt1011`. Action verb `Free`. The stated
intent is to release the BQ/DRC coefficient arrays when the component is
removed. |
| 1.2 | The complete trailers are `Signed-off-by: Chancel Liu
<chancel.liu@nxp.com>`, the `Link:` to the submission, and `Signed-off-
by: Mark Brown <broonie@kernel.org>`. There are no reporter, tester,
reviewer, acknowledgment, `Fixes:`, or stable Cc trailers. [Patch submis
sion](https://patch.msgid.link/20260923061305.4041197-20-
chancel.liu@oss.nxp.com) |
| 1.3 | The author describes a lifetime mismatch. The component
allocates a fresh set on every card bind, while the I²C device owns the
allocations and may remain bound across many card lifetimes. The
reported symptom is accumulating kernel memory. The message gives no
crash trace, affected version, or measured field impact. |
| 1.4 | This is an explicit resource-leak fix. The diff also fixes
partial-allocation cleanup when component probe fails. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/soc/codecs/rt1011.c`, with 23 insertions and 7
deletions. Only `rt1011_probe()` and `rt1011_remove()` change. |
| 2.2 | **Probe success:** Both allocation levels move from
`devm_kcalloc()` to `kcalloc()`, preserving dimensions, zero
initialization, and `GFP_KERNEL`. **Probe failure:** Failure of the
outer allocation still returns `-ENOMEM`. Failure at child `i` now frees
children `0` through `i-1`, frees the outer array, clears the pointer,
and returns `-ENOMEM`. **Remove:** After canceling calibration work and
resetting the codec, the callback frees all five children and the outer
array, then clears the pointer. |
| 2.3 | ASoC invokes the codec’s probe during card binding. The old
remove callback left the allocations in I²C devres, and the next probe
overwrote the driver’s pointer. Device-driver detach eventually releases
that devres. Physical unplug is therefore unnecessary to reclaim it, but
card unbind alone does not reclaim it. [Local codec
callbacks](/home/sasha/linux-cve/sound/soc/codecs/rt1011.c:2046) ·
[Driver-core cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) |
| 2.4 | The unwind bounds match the number of successful allocations.
ASoC requires the driver to unwind its own failed probe because it calls
the component remove callback only after successful probe. On normal
teardown, ASoC synchronously disconnects ALSA users before removing
components. Those two ordering checks support the new free sites.
[Component probe and unwind](/home/sasha/linux-cve/sound/soc/soc-
core.c:1425) · [Card teardown](/home/sasha/linux-cve/sound/soc/soc-
core.c:1944) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes both managed allocations and the original
remove callback to `d6e65bb7ff0d`, “ASoC: rt1011: Add RT1011 amplifier
driver.” Ancestry checks place it first in the v5.3 release cycle and
confirm it is an ancestor of local `HEAD`. |
| 3.2 | There is no `Fixes:` target. Independently inspecting
`d6e65bb7ff0d` confirmed that the original driver already had the
lifetime mismatch. |
| 3.3 | The last 20 local file changes include resume error handling,
I²C IDs, DAPM changes, and mixer-control changes. The allocations and
remove callback still blame to the original driver. The candidate
belonged to a codec-wide series. |
| 3.4 | Chancel Liu is an established ASoC contributor. The scoped
author history includes FSL card, SAI, and codec work, as well as
neighboring lifetime fixes. Local `MAINTAINERS` names Oder Chiou for
Realtek audio codecs and Mark Brown and Liam Girdwood for ASoC. [Realtek
entry](/home/sasha/linux-cve/MAINTAINERS:22991) · [ASoC
entry](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 | No prerequisite was identified. The patch uses existing
allocator APIs and driver fields. The neighboring series commits modify
other codec drivers, and the RT1011 patch builds here by itself. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2, patch 19/21. `b4 dig -a` found v1 and v2.
Both submissions and the commit have the same patch ID, `2d2def003c48`;
the RT1011 subject gained the `codecs:` prefix. Mark Brown acknowledged
applying the series upstream. I found no RT1011-specific objection,
later revision, or stable nomination in the retrieved discussion. [v1](h
ttps://patch.msgid.link/20260921104640.1941554-20-
chancel.liu@oss.nxp.com) · [v2](https://patch.msgid.link/20260923061305.
4041197-20-chancel.liu@oss.nxp.com) · [Maintainer
reply](https://lore.kernel.org/linux-
sound/179016644123.322763.10859857651424691180.b4-ty@b4/) |
| 4.2 | `b4 dig -w` confirmed that Brown, Girdwood, Chiou, the Linux
sound list, and LKML received the patch. Brown’s sign-off and reply
establish maintainer handling. The record contains no individual
`Reviewed-by:` for RT1011. |
| 4.3 | The author explicitly says this series came from code
inspection. Hardware confirmation concerned the related WM8962 rebind
problem. I found no RT1011 hardware test, affected-user count, or
independent RT1011 bug report. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) |
| 4.4 | The cover letter and diffs show per-codec fixes. For example,
patches 18 and 20 address RT5677 SPI and RT5645 respectively. Neither
supplies code used by patch 19. |
| 4.5 | The stable-list-specific archive query returned no matching
discussion. Direct web access was restricted, so a stable-specific
nomination or objection elsewhere remains unverified. This did not
affect the technical assessment. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The changed functions are the component callbacks
`rt1011_probe()` and `rt1011_remove()`. The I²C probe is a separate
function. [Callback registration](/home/sasha/linux-
cve/sound/soc/codecs/rt1011.c:2154) |
| 5.2 | `snd_soc_component_probe()` and `snd_soc_component_remove()`
dispatch the registered callbacks. ASoC reaches these through its link-
component or auxiliary-component lifecycle. For RT1011, the local Intel
SOF machine code provides a concrete DAI-link user. [Callback
dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328) · [RT1011
DAI link](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_realtek_common.c:258) |
| 5.3 | Probe gets the codec’s private data, schedules calibration, and
allocates the arrays. Remove synchronously cancels that work and calls
`rt1011_reset()`. The coefficient mixer get/put callbacks access the
arrays. Inspection found no coefficient-array access in the calibration
worker. [Mixer callbacks](/home/sasha/linux-
cve/sound/soc/codecs/rt1011.c:1109) · [Calibration
worker](/home/sasha/linux-cve/sound/soc/codecs/rt1011.c:2366) |
| 5.4 | The SOF machine driver registers the card against its platform
device. Releasing that registration unbinds the card and removes its
components. Separately, `rt1011_i2c_probe()` registers the codec against
`&i2c->dev`. This establishes how an administrative machine-driver
rebind can repeat component probe while the same codec device remains
bound. [Machine card registration](/home/sasha/linux-
cve/sound/soc/intel/boards/sof_rt5682.c:793) · [Card
release](/home/sasha/linux-cve/sound/soc/soc-core.c:2203) · [Codec
registration](/home/sasha/linux-cve/sound/soc/codecs/rt1011.c:2457) |
| 5.5 | The local RT5645 driver likewise allocates EQ data with
`devm_kcalloc(component->dev, ...)`. The independent sibling fix is
`6e7f4c5b30a3`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
Makefile agrees. Both managed allocations and the missing component
cleanup are present in this checkout. [Local probe and
remove](/home/sasha/linux-cve/sound/soc/codecs/rt1011.c:2056) |
| 6.2 | `git apply --check --index` passed for the upstream diff.
Comparing its parent with local `HEAD` found differences in resume and
DAI-format handling, outside the two callbacks. The patched local source
compiled to `rt1011.o` without an adjustment. |
| 6.3 | File history, a path-limited commit-message search, and
inspection of current probe/remove found no equivalent local fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL.** This is the Realtek RT1011 ASoC amplifier
driver. Its Kconfig entry depends on I²C. The impact is specific to
cards using this codec. [Kconfig](/home/sasha/linux-
cve/sound/soc/codecs/Kconfig:1775) |
| 7.2 | The codec subsystem is active. The last 20 local
`sound/soc/codecs` commits include power-management, control, and clock
fixes. Blame establishes the much longer history of these particular
RT1011 allocations. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected systems have an RT1011 component bound to an ASoC card.
The leak scales per codec instance. |
| 8.2 | Each completed card bind/unbind with the codec’s I²C driver
still bound retains one allocation set. A failed probe can also retain a
partial set. The verified manual driver bind/unbind interfaces are
owner-write-only (`0200`). No ordinary unprivileged trigger or field
frequency was established. [Driver-core attributes](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 | **MEDIUM.** The verified failure is cumulative kernel-memory
retention. Five arrays × 128 entries × 8 bytes, plus five 8-byte
pointers, gives **5,160 requested bytes per codec per completed cycle**
on 64-bit. No crash, OOM, or corruption was reported for RT1011.
[Coefficient layout and mode count](/home/sasha/linux-
cve/sound/soc/codecs/rt1011.h:664) |
| 8.4 | **Moderate benefit, low regression risk.** The fix eliminates
repeatable memory growth and handles failed probes. Allocation sizes,
control interfaces, and register-reset ordering are preserved. Both the
successful and partial-allocation cleanup paths passed isolated testing.
|

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** confirmed local leak, correct ownership boundary,
complete unwind, clean application, successful object build, and passing
callback tests. **Against:** modest loss per cycle and a hardware-
specific trigger. **Unresolved:** RT1011 hardware validation, rebind
frequency in deployed systems, and affected-user count. |
| 9.2 | The six requested criteria are assessed below. |
| 9.3 | No exception category is needed. This is a functional resource-
leak fix. |
| 9.4 | The deterministic leak and low-risk, independently applicable
fix justify backporting to this checkout. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Ownership and teardown order
checked. Patched object compiled. Isolated callback tests covered
success and all six allocation-failure positions. Hardware testing
remains unverified. |
| 2. Fixes a real bug | PASS | The old component remove leaves all six
allocations owned by the still-bound I²C device. |
| 3. Important issue | PASS | Repeated card lifecycles cumulatively
retain kernel memory for the remaining I²C binding lifetime. |
| 4. Small and contained | PASS | One file, two callbacks, +23/−7. |
| 5. No new feature or API | PASS | Only allocation ownership, failure
unwind, and teardown change. |
| 6. Applies to the local tree | PASS | Exact upstream patch passed the
indexed apply check and compiled against v7.3.6. |

### Verification

- **Phase 1.** Checked the repository root, local Makefile, and `git
  describe HEAD`. The matching project directory had no memory index. A
  file-scoped subject search located the upstream commit on
  `origin/master`; `git show` verified the author, committer, body, and
  complete trailers.
- **Phase 2.** Inspected the full diff, `--numstat`, the coefficient
  types and enum, and ASoC’s `probed` flag. Verified the allocation
  counts, unwind bounds, callback ordering, and when component controls
  become available.
- **Phase 3.** Ran line-limited blame, inspected the introducing commit,
  and checked ancestry against `HEAD`, v5.2, v5.3-rc1, and v5.3.
  Reviewed path-limited driver history, function/subject searches,
  author history, neighboring commits, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the 28-message v2 mailbox, fetched v1 and the earlier related cover
  letter, and compared v1, v2, and upstream patch IDs. Direct web
  fetches failed and some `b4` thread lookups returned HTTP 503. The
  matching patch, cover letter, recipient list, and maintainer reply
  were recovered. A stable-specific `b4` query, retried after
  initializing its configuration, returned HTTP 404. Archive
  completeness remains unverified.
- **Phase 5.** Traced the component registration, ASoC bind/unbind
  dispatch, machine-driver registration, coefficient accesses,
  calibration worker, and sibling allocation patterns. Confirmed that
  `snd_card_disconnect_sync()` waits for open ALSA files before
  component removal. [ALSA disconnect semantics](/home/sasha/linux-
  cve/sound/core/init.c:580)
- **Phase 6.** Compared the upstream parent with local `HEAD`, checked
  ancestry and local history, and ran `git apply --check --index`.
  Applied the diff to a temporary copy of the local source and built the
  64-bit object against this checkout. `nm` confirmed both patched
  callbacks were compiled. The tracked driver source remained unchanged.
- **Phase 7.** Checked RT1011 Kconfig and Makefile selection, the SOF
  board integration, and the 20 most recent local codec-subsystem
  commits.
- **Phase 8.** Checked driver-core bind/unbind permissions and devres
  release. Ran the extracted patched callbacks in a userspace harness
  with allocator, workqueue, and hardware operations stubbed. With
  address and undefined-behavior sanitizers enabled, **32 normal cycles
  and 192 injected allocation failures passed**. Each teardown or failed
  probe left zero outstanding allocations and a cleared pointer. This
  verifies allocation bookkeeping; physical codec behavior was outside
  the test.
- **Phase 9.** Compared the findings with the checkout’s stable rules
  and verified that the candidate is in the Torvalds `origin/master`
  history. The recommendation rests on the local code, applicability,
  and tests. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

**YES**

 sound/soc/codecs/rt1011.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt1011.c b/sound/soc/codecs/rt1011.c
index 6e783c3d14aec..fe284d4d9e8e8 100644
--- a/sound/soc/codecs/rt1011.c
+++ b/sound/soc/codecs/rt1011.c
@@ -2053,29 +2053,45 @@ static int rt1011_probe(struct snd_soc_component *component)
 	schedule_work(&rt1011->cali_work);
 
 	rt1011->i2s_ref = 0;
-	rt1011->bq_drc_params = devm_kcalloc(component->dev,
-		RT1011_ADVMODE_NUM, sizeof(struct rt1011_bq_drc_params *),
-		GFP_KERNEL);
+	rt1011->bq_drc_params = kcalloc(RT1011_ADVMODE_NUM,
+					sizeof(struct rt1011_bq_drc_params *),
+					GFP_KERNEL);
 	if (!rt1011->bq_drc_params)
 		return -ENOMEM;
 
 	for (i = 0; i < RT1011_ADVMODE_NUM; i++) {
-		rt1011->bq_drc_params[i] = devm_kcalloc(component->dev,
-			RT1011_BQ_DRC_NUM, sizeof(struct rt1011_bq_drc_params),
-			GFP_KERNEL);
+		rt1011->bq_drc_params[i] = kcalloc(RT1011_BQ_DRC_NUM,
+						   sizeof(struct rt1011_bq_drc_params),
+						   GFP_KERNEL);
 		if (!rt1011->bq_drc_params[i])
-			return -ENOMEM;
+			goto err;
 	}
 
 	return 0;
+
+err:
+	while (i--)
+		kfree(rt1011->bq_drc_params[i]);
+	kfree(rt1011->bq_drc_params);
+	rt1011->bq_drc_params = NULL;
+
+	return -ENOMEM;
 }
 
 static void rt1011_remove(struct snd_soc_component *component)
 {
 	struct rt1011_priv *rt1011 = snd_soc_component_get_drvdata(component);
+	int i;
 
 	cancel_work_sync(&rt1011->cali_work);
 	rt1011_reset(rt1011->regmap);
+
+	if (rt1011->bq_drc_params) {
+		for (i = 0; i < RT1011_ADVMODE_NUM; i++)
+			kfree(rt1011->bq_drc_params[i]);
+		kfree(rt1011->bq_drc_params);
+		rt1011->bq_drc_params = NULL;
+	}
 }
 
 #ifdef CONFIG_PM
-- 
2.53.0

