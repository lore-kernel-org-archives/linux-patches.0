Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874995;
	b=mD0c9y1IDr2f5cpSikBgZ4TAYeLLGL6TFd7KFlNtxoqp6nxvjwM6xSNv6IpvK7R5WVjt
	 yU4mXYnnRWjBGhB7bIjBF9Xw7SsXH0wWMzYnOxauUwbsOTRrczhh11jofDB/pfSy+olDh
	 hmkpL9Yq7CduqU9PbNeofMhXqjSEcSdsLkAhjoIuRFQpqwSGVlM+JI1W37mmUB0azBRcG
	 pjoGe8wM/Z/Uoy5vEyXJqigCTNPJXc9nYGg9lPo9zKn0yig13NE/aIiAyXeVEMWHAAzKV
	 0f8ZKqgr6i/0anXCAGnaZ1xzmal0ciYhZvxwsjARXPza25vhAWeI6dsSQ/cbiQ6T4Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CVgOgwUoRl9HkTOtCMnagPjj02LLWuf1ZIhV4v9+AWE=;
	b=xRKhC85hIrv1N5WPIU76qqlbZ3LqtNokATpZv9+bhhfXurlEE1jamnpkTicoS+Vk6XFw
	 qAPi4Q7UETKxczK4bKrOaFMAYw/fPuj2cDKWGxJav48sG6vdnrNR7DNBUOmetqS4+8vOI
	 Etu9jSYNNOvhdC2JrvYcDZM9HTkL+2jHcHBGUpxSQhk4N+P6tRGgzRDli24zpUnnQ+1PJ
	 MML7BW4YU8B5BXI85IsojNtuUUJAnkTT++ASwwiwluqeDmK284gv2DkwTb6mJY7+CivO0
	 lHwTwXwwZiEjhj+cQaHagC2oZY1AdWaUj5WVVx2nFWVUON6QjEihDUiyL3HM5OtCnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H1+H+/bg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BC560C655D;
	Mon, 21 Dec 2026 17:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1+H+/bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E5D1F000DA;
	Mon, 21 Dec 2026 17:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874994;
	bh=CVgOgwUoRl9HkTOtCMnagPjj02LLWuf1ZIhV4v9+AWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H1+H+/bgrBkywU4Vu1303tbAU095tKtzCsPIVzDfyz0MJJ6rX13eRnQc7VQ30FbcH
	 /mH5E6C+wtZwgiwGLBL9rQNbjc+AgIpiaZEikfO1GWGSOEgWvzgp8jxCV8qryNyTnw
	 UylD4vFL+NkQFa26F9CXPKsiRSR5ZhC/qzeEjP8m+VhVpDq9kQ4OigD2ZwoRr//fej
	 Qdw1FDx5JtddBkGpKqYTVTpgQHPUHGqqLWriGIadWJ5EuZa1mZx/v2GS6gaU5p54tQ
	 K/bDa1HkIGgw2syXYPL4WP0v5y+58jyKgfWRdhNr5K9WCKS1lryYfValUYGGpZCmxP
	 smHns0Al9I+zA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda: Make hdac_device.registered a plain bool
Date: Mon, 21 Dec 2026 12:04:57 -0500
Message-ID: <20261221171316.1184659-982-sashal@kernel.org>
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

[ Upstream commit af027278d8d9915b7cb32736404719f1aebd66a3 ]

The registered field of hdac_device is a bitfield sharing the same
word with other bitfields like lazy_cache, and those are updated in a
non-atomic read-modify-write manner without any lock.  Meanwhile, the
registered flag is read from the unsolicited event worker
concurrently, so the concurrent updates of the neighboring bitfields
may race with it.

Convert it to a plain bool for avoiding such a subtle race.  Also
replace the assignments of 0/1 with false/true accordingly.

Assisted-by: LLM
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007215650.159871-4-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `af027278d8d9` to the checked-out v7.3.6 tree.** On this
tree, the HDA event worker reads the same byte that codec probe modifies
when it sets `lazy_cache`. I compiled both versions and verified that
the patch moves `registered` to a separate byte. It removes that race
with three changed lines. A later upstream fix, `569c6b271473`,
addresses the separate race between the worker and writes to
`registered` itself. [Local flag declaration](/home/sasha/linux-
cve/include/sound/hdaudio.h:96) · [Local event
worker](/home/sasha/linux-cve/sound/hda/core/bus.c:183) · [Upstream
locking follow-
up](https://patch.msgid.link/20261009133341.440917-4-tiwai@suse.de)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda`. Action verb `Make`. The intent is
to give the codec registration flag storage independent of the regmap
flags. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Takashi Iwai
<tiwai@suse.de>` · `Link:
https://patch.msgid.link/20261007215650.159871-4-tiwai@suse.de`. These
are the complete trailers. |
| 1.3 Body | The author identifies an asynchronous reader and unlocked
read-modify-write operations on neighboring bitfields. The message gives
no observed symptom, crash trace, affected version, or reproducer. |
| 1.4 Hidden fix | The subject resembles a type cleanup. The declaration
change fixes a concurrency defect. Only the two assignment changes are
stylistic. [Original submission](https://patch.msgid.link/20261007215650
.159871-4-tiwai@suse.de) |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | `include/sound/hdaudio.h` +1/−1 and
`sound/hda/common/codec.c` +2/−2. The patch changes one member of
`struct hdac_device` and assignments in two functions. |
| 2.2 Three hunks | The header changes `unsigned int registered:1` to
`bool registered`. `snd_hda_codec_cleanup_for_unbind()` clears it with
`false` after disabling runtime PM. `snd_hda_codec_register()` sets it
with `true` after the existing power-management calls. Both assignments
stay at their original points in the lifecycle. |
| 2.3 Mechanism | In the local x86-64 build, the worker tests bit 3 of
byte 968. Probe sets `lazy_cache` by modifying bit 0 of that same byte.
After the patch the worker reads byte 969, while the cache write still
targets byte 968. This verifies the overlapping accesses and their
removal. |
| 2.4 Quality and risk | The fix introduces no lock, branch, or
userspace interface. The internal layout changes: `unsol_disabled` moves
from byte 969 to 970. `sizeof(struct hdac_device)` stays 976 in the
build tested. The kernel documents that an ordinary scalar and its
adjacent bitfield occupy separate memory locations. [Kernel memory-
barrier documentation](/home/sasha/linux-cve/Documentation/memory-
barriers.txt:311) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `e7255c00b10e` moved `registered` into the core
device beside the cache flags and introduced the worker’s check. It is
an ancestor of local `HEAD`. Its first mainline release was v6.0,
verified against v5.19 and v6.0-rc1. |
| 3.2 Fixes tag | No `Fixes:` trailer. Inspection of `e7255c00b10e`
independently establishes the origin. Its stated purpose was to skip
dispatch to unregistered codecs. [Original registration-guard patch](htt
ps://lore.kernel.org/r/20220706120230.427296-6-
cezary.rojewski@intel.com) |
| 3.3 Related history | Local `e651c7dea72b` blocks and flushes event
work before unbind. `f0c4e3f2a25b` extends protection to error and
shutdown paths. `a74e097b78b8` checks the driver pointer. The worker
still reads the packed registration bit after these changes. |
| 3.4 Author | `MAINTAINERS` lists Takashi Iwai as a sound maintainer.
The path-limited author history also shows his work on the local unbind,
shutdown, and event-worker fixes. [SOUND maintainers](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Dependencies | The candidate needs no missing helper or
prerequisite on v7.3.6. Upstream `569c6b271473` subsequently put the two
registration stores under the worker’s `reg_lock`. The local stores lack
that locking. I also verified that the follow-up applies cleanly after
this candidate. [Locking patch and rationale](https://patch.msgid.link/2
0261009133341.440917-4-tiwai@suse.de) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
patch 3/3, posted October 7, 2026. `b4 dig -a` found one revision. The
nine-message thread contained no objection to patch 3 or explicit stable
nomination. [Original series](https://lore.kernel.org/linux-
sound/20261007215650.159871-1-tiwai@suse.de/) |
| 4.2 Review | `b4 dig -w` identified Iwai, `linux-sound`, and `linux-
kernel`. Cezary Rojewski posted a `Reviewed-by` on the cover letter and
explicitly described his detailed review as covering the first two
patches. I do not count that as independent testing of patch 3.
[Reviewer’s reply](https://lore.kernel.org/linux-
sound/eba0472e-5bf0-471d-beb2-bcc0bdc13a7d@intel.com/) |
| 4.3 Bug report | The candidate links to its submission. The Sashiko
report and the discussion of a possible teardown use-after-free concern
patch 1. I found no user report, sanitizer finding, or reproducer for
the packed-field race. [Patch 1
discussion](https://lore.kernel.org/linux-
sound/20261007215650.159871-2-tiwai@suse.de/) |
| 4.4 Series context | Patches 1 and 2 stop pending event and jack work
during legacy HDA and ASoC removal. Patch 3 changes field storage and
can deliver that benefit independently. The subsequent locking patch
addresses direct access to the registration flag. |
| 4.5 Stable discussion | Targeted stable-list searches found related
HDA event-handling patches. They returned no candidate-specific
nomination, objection, or reason to exclude it. |

### Phase 5 — Local call paths

| Step | Record: |
|---|---|
| 5.1 Changed functions | `snd_hda_codec_register()` and
`snd_hda_codec_cleanup_for_unbind()`. The reader that makes the
declaration change significant is `snd_hdac_bus_process_unsol_events()`.
|
| 5.2 Callers | Registration is called by
`snd_hda_codec_dev_register()`, legacy `hda_codec_driver_probe()`, and
ASoC `hda_codec_probe_complete()`. Cleanup is called on legacy probe
failure and removal, ASoC `hda_codec_probe()` failure and
`hda_codec_remove()`, and `hdac_hda_codec_remove()`. [Legacy
binding](/home/sasha/linux-cve/sound/hda/common/bind.c:134) · [ASoC
HDA](/home/sasha/linux-cve/sound/soc/codecs/hda.c:146) · [ASoC HDAC
removal](/home/sasha/linux-cve/sound/soc/codecs/hdac_hda.c:545) |
| 5.3 Callees | Registration checks `device_is_registered()`, enables
runtime PM, and calls `snd_hda_power_down()`. Cleanup uses the flag to
guard `pm_runtime_get_noresume()` and `pm_runtime_disable()` before PCM
and jack cleanup. The event worker checks registration under
`bus->reg_lock` before calling the driver. [Registration and
cleanup](/home/sasha/linux-cve/sound/hda/common/codec.c:758) |
| 5.4 Reachability | `azx_interrupt()` → `snd_hdac_bus_update_rirb()` →
`snd_hdac_bus_queue_event()` → scheduled worker. Legacy probe writes
`lazy_cache` without taking the worker’s lock, including on the path
immediately after registration. The dispatch path reaches codec jack
reporting. Manual driver bind and unbind are owner-write-only sysfs
operations. [Interrupt handler](/home/sasha/linux-
cve/sound/hda/common/controller.c:1061) · [Event
queue](/home/sasha/linux-cve/sound/hda/core/bus.c:145) · [Jack
handling](/home/sasha/linux-cve/sound/hda/common/jack.c:731) · [Sysfs
permissions](/home/sasha/linux-cve/drivers/base/bus.c:251) |
| 5.5 Similar accesses | `snd_hdac_override_parm()` sets and clears
another neighboring bit, `caps_overwriting`. Both operations also target
byte 968 in the compiled code. ASoC probe writes `lazy_cache` as well.
[Parameter override](/home/sasha/linux-cve/sound/hda/core/device.c:332)
· [ASoC cache write](/home/sasha/linux-cve/sound/soc/codecs/hda.c:245) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The checked-out header contains the
bitfield, and both writers and the worker are present. [Local
Makefile](/home/sasha/linux-cve/Makefile:2) · [Local
declaration](/home/sasha/linux-cve/include/sound/hdaudio.h:99) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
files from the exact upstream diff. No context adjustment was needed. |
| 6.3 Equivalent fix | The local event-disable and driver-pointer checks
cover different conditions. Source inspection and compiled layout
confirm that the shared-byte access persists at `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is shared ALSA HD-audio codec
and bus code used by legacy HDA and ASoC HDA drivers. The impact is
confined to systems using those paths. |
| 7.2 Activity | The last 20 local `sound/hda/` changes include active
work on event dispatch, probe, shutdown, and codec-specific fixes. The
registration bit itself dates to 2022. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of HDA hardware whose codecs use
unsolicited events. The checkout’s configuration enables `SND_HDA`,
`SND_HDA_CORE`, and `SND_HDA_INTEL`. |
| 8.2 Trigger | An asynchronous event check overlaps a neighboring flag
update for the same codec. The source establishes that these operations
can run independently. Trigger frequency and a reliable unprivileged
trigger are unverified. |
| 8.3 Severity | **MEDIUM on the evidence available.** The verified
defect is a data race on storage used to decide whether a codec receives
an event. Reading the byte while another bit is updated does not by
itself establish that the registration value changed. No dropped event,
crash, or use-after-free was demonstrated for this candidate. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The patch
removes a verified conflict on the event-dispatch path. The compiled
result isolates the flag with no extra locking or control flow. |

### Phase 9 — Synthesis

**9.1 Record:** The case for inclusion is the reachable pair of
conflicting accesses, the before-and-after machine code, and clean
applicability. The limits are the lack of a demonstrated hardware
symptom and the separate direct-access race addressed by `569c6b271473`.
The latter limits the scope of the fix; the neighboring-field conflict
is resolved by this patch alone.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** Four affected or interacting
translation units compiled before and after. Five machine-code checks
verified the change in accesses. Hardware runtime testing remains
unverified. |
| Fixes a real bug | **PASS.** Independent probe and worker paths access
overlapping storage, with a write on the probe side. |
| Important issue | **PASS.** The race affects the registration check
governing asynchronous driver callbacks. The demonstrated severity is
medium. |
| Small and contained | **PASS.** Three lines replaced across two HDA
files. |
| No new feature or API | **PASS.** Internal field representation and
assignment literals only. |
| Applies to the local tree | **PASS.** Exact upstream diff applies
cleanly to v7.3.6. |

**9.3 Record:** No device-ID, hardware-quirk, DT, build, or
documentation exception applies.

**9.4 Record:** The verified removal of the shared-byte race justifies
backporting the candidate to this checkout on its own technical merit.

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read the full commit object for
  `af027278d8d9915b7cb32736404719f1aebd66a3`. Its body, trailers, and
  diff match the supplied candidate.
- **Phase 2.** Read all three hunks and `--numstat`. Applied the diff to
  temporary copies and compiled `codec.c`, `bind.c`, `bus.c`, and
  `device.c` with the checkout’s x86-64 configuration and GCC 16.2. All
  eight object builds succeeded. `pahole` established the offsets and
  size. `objdump` checks passed for the worker, probe, parameter
  override, register, and cleanup functions.
- **Phase 3.** Ran range-limited blame on the member, writers, and
  worker. Read `e7255c00b10e` and checked ancestry against v5.19,
  v6.0-rc1, v6.0, and `HEAD`. Checked the last 20 file changes, the
  author’s last 10 HDA changes, function-specific history, and
  `MAINTAINERS`. Inspected the later locking diff and checked its
  applicability on the temporary patched copy.
- **Phase 4.** Ran `b4 dig` with the default, `-a`, `-w`, and `-m` modes
  and read the saved nine-message thread. Direct web fetches failed and
  one compound archive query returned HTTP 500. Successful `lei`
  searches retrieved both threads and checked the stable archive. A
  separate probe-serialization search result concerned the sound-card
  device list. It supplied no report for this candidate.
- **Phase 5.** Used `git grep` and local source because semcode was
  unavailable. Traced registration, cleanup, neighboring writers, IRQ
  delivery, work scheduling, driver callback dispatch, jack reporting,
  and sysfs permissions.
- **Phase 6.** Checked `git describe HEAD`, the Makefile, ancestry,
  local file history, source contents, and `git apply --check`. Verified
  that the inspected source files match `HEAD`.
- **Phase 7.** Checked HDA Kconfig, Makefiles, `MAINTAINERS`, and the
  last 20 subsystem commits for scope, ownership, and activity.
- **Phase 8.** Cross-checked the trigger against the local probe and
  worker, the worker’s lock, and the generated instructions. A sandbox
  startup space error interrupted several read-only checks. The layout,
  call-site, archive, and follow-up applicability checks all succeeded
  on retry.
- **Phase 9.** Compared the results with the checkout’s stable rules.
  **Unverified** items are hardware behavior under the race, incident
  frequency, a reliable unprivileged trigger, and any crash or security
  impact attributable to this patch. The decision rests on the verified
  field-access conflict. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

**YES**

 include/sound/hdaudio.h  | 2 +-
 sound/hda/common/codec.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/sound/hdaudio.h b/include/sound/hdaudio.h
index 6da4cf4076542..77f2db81c05ed 100644
--- a/include/sound/hdaudio.h
+++ b/include/sound/hdaudio.h
@@ -96,7 +96,7 @@ struct hdac_device {
 	bool lazy_cache:1;	/* don't wake up for writes */
 	bool caps_overwriting:1; /* caps overwrite being in process */
 	bool cache_coef:1;	/* cache COEF read/write too */
-	unsigned int registered:1; /* codec was registered */
+	bool registered;	/* codec was registered */
 	bool unsol_disabled;	/* unsol events blocked; protected by bus->reg_lock */
 };
 
diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index 27cb6419e64b2..e4832b237a88c 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -761,7 +761,7 @@ void snd_hda_codec_cleanup_for_unbind(struct hda_codec *codec)
 		/* pm_runtime_put() is called in snd_hdac_device_exit() */
 		pm_runtime_get_noresume(hda_codec_dev(codec));
 		pm_runtime_disable(hda_codec_dev(codec));
-		codec->core.registered = 0;
+		codec->core.registered = false;
 	}
 
 	snd_hda_codec_disconnect_pcms(codec);
@@ -815,7 +815,7 @@ void snd_hda_codec_register(struct hda_codec *codec)
 		pm_runtime_enable(hda_codec_dev(codec));
 		/* it was powered up in snd_hda_codec_new(), now all done */
 		snd_hda_power_down(codec);
-		codec->core.registered = 1;
+		codec->core.registered = true;
 	}
 }
 EXPORT_SYMBOL_GPL(snd_hda_codec_register);
-- 
2.53.0

