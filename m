Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874355;
	b=TPqL0D+S1yJRnSFgA5V1lVW+9Hm15bpxRDmjLBht97QfA971aRGYUGgU1B9uMxr1wlzK
	 EEhlrh47VoY2KeD3iN1f41fsdmucbuO58cSOWilaKZajY0xX30gcWziOA3T/BRIwR/1w7
	 PcLl1Uu52TSrfKnRMCh7p9XeZhOO3LoLedI80zAjbPLPws4tj/qNX0vLxOksFFc4iFeKM
	 GofrZlxiZsObnEFMRhiUBZ+bliJpVoAG9u3WwSDm0jJc6hpCMRBiTZ1/4Y8YDT7NGu8c6
	 612PK2wrCk5wQP/b+xEWn2trWGiN1qYJcIeuhgYGWwpLRoEvKIksPERJ2do9P1zK1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tNdi9cgbmp1B+CgQRiAJ6fxMMA9bZy8+1aIbU/UM3/s=;
	b=TES9FWGaIxz8hOCy3gI4P7tdLit9zgop2rHsO+dbfxmTiV4Rglvz7LiYPVXjT5Anvknb
	 VM4LhcgxzorynW0YLAnNKi43BEmA/LkcOKh+mK/MaLOqB/1vE5FJWYR3ZAbT9JsUiEKjN
	 W9d/01/skm/dKylg+Wl2jfTN3BwPbqKfYG92t4d8oZsnLkRIhCouzN/szhTGQjKfsVKdv
	 ojwcQLjKnp/cYJnzgyHh6o7Ed0zdkOa9OchyEvnudQF9lUgj0A4ST211Y1l5UjMQd+nWB
	 BVNyZEZ38qbu7hhdjG+KlmjrmlKMmIwVz+dV9eamB3R7guM3LvCls1S86ikUP+ud3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gACtI2ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07959610BD6F;
	Mon, 21 Dec 2026 17:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gACtI2ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9271F000D9;
	Mon, 21 Dec 2026 17:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874354;
	bh=tNdi9cgbmp1B+CgQRiAJ6fxMMA9bZy8+1aIbU/UM3/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gACtI2ipZIwY4/MHS40cDlfY0z4RPRgsQ6imUTjT86aQ1nTzJC+tgNGuTK1enBb7z
	 1bm0aLDx8Af1ZGIA1/N/7ZS3/bjR79pDIZ/El8HOdmjlvmcYh6jcsBerqcEbAY9W6v
	 7fS2qkZhyd0QlSTcnkjF67ssWjWu09KodmJvbcGgP2R0k/hUwlqPKft8TiVrWjABLz
	 sxXrQzH25KCFcnFWuBAXo5M686EgFUFCYPk4YsLiDTVHeoeF/rZriolOxoBeoU5lsg
	 9YliGLOgZycrIOQV7vkoXTQ7ZH5xRJdGuec5No0LYaR2YdHvCF4AzmF3wNEueOnbGx
	 bDZJ5Ce4IyD7g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Muhammad Haris Awan <m.harisawan@icloud.com>,
	syzbot+9123948aef13fe92d706@syzkaller.appspotmail.com,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: cx25840: return -EOPNOTSUPP instead of WARN_ON in cx25840_init
Date: Mon, 21 Dec 2026 11:58:51 -0500
Message-ID: <20261221171316.1184659-616-sashal@kernel.org>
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

From: Muhammad Haris Awan <m.harisawan@icloud.com>

[ Upstream commit 75352cab0e264560da82420aaefdb818140f9cfe ]

cx25840_init() implements generic mode video output configuration only
for cx2584x chips. For other chips, it triggers a WARN_ON(1) and returns
0, falsely indicating successful initialization while leaving the chip
unconfigured and marking generic_mode as true.

Using WARN_ON() for unsupported hardware variants is discouraged as it
triggers kernel warnings and syzbot alerts on faulty or unsupported
devices.

Return -EOPNOTSUPP early if the chip is not a cx2584x variant so callers
(such as cxusb_medion_register_analog_subdevs()) can handle the error
cleanly.

Reported-by: syzbot+9123948aef13fe92d706@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9123948aef13fe92d706
Tested-by: syzbot+9123948aef13fe92d706@syzkaller.appspotmail.com
Signed-off-by: Muhammad Haris Awan <m.harisawan@icloud.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[hverkuil: fixed the mangled patch]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `75352cab0e26` to the checked-out **Linux v7.3.6** tree. During
Medion USB probe, the decoder can warn, mark generic mode active, and
report success even though it did not configure the requested video
output. The bridge already handles an error from this call. The patch
makes that error path work, applies cleanly, and compiled against
v7.3.6.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `media: cx25840`. Action `return`. The patch
  makes `cx25840_init()` return `-EOPNOTSUPP` when the detected chip
  cannot provide generic-mode video output.
- **1.2 Record:** `Reported-by` and `Tested-by` both name
  `syzbot+9123948aef13fe92d706@syzkaller.appspotmail.com`. `Closes`
  identifies the syzbot report. The two `Signed-off-by` entries are
  Muhammad Haris Awan `<m.harisawan@icloud.com>` and Hans Verkuil
  `<hverkuil+cisco@kernel.org>`. Verkuil also recorded that he repaired
  the mangled submission. The commit has no `Fixes`, `Reviewed-by`,
  `Acked-by`, `Link`, or `Cc` trailer. [Syzbot
  report](https://syzkaller.appspot.com/bug?extid=9123948aef13fe92d706)
- **1.3 Record:** The author describes an unconditional state change
  followed by a chip-specific configuration branch. On an unsupported
  chip, the function warns and falls through to `return 0`. The message
  gives neither an affected release nor a stack trace. The linked report
  supplies the trace.
- **1.4 Record:** The subject explicitly identifies the warning. The
  additional correctness fix is preventing the caller from continuing
  initialization on a false success.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/media/i2c/cx25840/cx25840-core.c`,
  one hunk, one function, **19 additions and 21 deletions**. Most
  changed lines unindent the supported-chip configuration.
- **2.2 Record:** Previously, every call set `generic_mode`. Only
  CX2584x chips received the defaults and caller overrides. Other chips
  took `WARN_ON(1)` and returned zero. The new guard rejects those chips
  before either state write. CX2584x chips still receive the same
  defaults, the same overrides, and a zero return. [Local initialization
  function](./drivers/media/i2c/cx25840/cx25840-core.c#L2288)
- **2.3 Record:** This is an initialization-state and error-propagation
  bug. The flag has consequences beyond this function. Video-standard
  setup consults `generic_mode` when choosing timing values. [Local
  timing code](/home/sasha/linux-
  cve/drivers/media/i2c/cx25840/cx25840-core.c:1132)
- **2.4 Record:** The guard uses the same chip predicate that already
  controlled configuration. The diff adds no allocation, locking,
  register I/O, or API. The material behavior change is that unsupported
  hardware can now fail probe through the caller’s existing error path.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the flag assignment, `WARN_ON(1)`,
  and `return 0` to `e81a9076b4d6`, which introduced generic-mode output
  configuration. Its first mainline release was **v5.3**, verified
  against the v5.2 and v5.3 tags. It is an ancestor of the local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspection of
  the blame-identified introducing commit independently confirms the
  origin.
- **3.3 Record:** `10a34367ce09` restyled the branch and preserved its
  behavior. Later file changes include video-standard corrections
  (`36200241f5a3`) and entity cleanup (`634be628b5cc`). Neither repairs
  this initialization path.
- **3.4 Record:** The author-filtered `drivers/media` history through
  the candidate returned this commit alone. The local maintainer lookup
  names Mauro Carvalho Chehab for this file. Hans Verkuil is credited in
  the driver and signed off the fix.
- **3.5 Record:** The chip predicate, configuration helper, and bridge
  error handling are all present locally. The patch has no missing
  prerequisite. The older search hit `35378ce14307` concerns firmware
  workqueue allocation in other functions.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` recovered the September 4, 2026 standalone
  submission. Its revision search found **v1**. The recovered patch
  thread contained the submission alone. The committed note records
  Verkuil’s formatting repair. I found no technical objection or
  reviewer stable nomination in the material retrieved. [Original
  submission on lore](https://lore.kernel.org/linux-media/CACaF87XKQbdLE
  HTCLFZh=TAt__dZzWf_d1vneKU9Lnx8kAHEiA@mail.gmail.com/) · [Archived
  copy](https://lists.openwall.net/linux-kernel/2026/09/04/1256)
- **4.2 Record:** `b4 dig -w` confirmed that Awan addressed Mauro
  Carvalho Chehab and copied `linux-media`, `linux-kernel`, and syzbot.
  The maintainer was included. The available record establishes no
  formal `Reviewed-by`.
- **4.3 Record:** Syzbot recorded the warning at `cx25840-core.c:2313`
  on upstream commit `940de590b839`, in the USB hub worker during Medion
  probe. The dashboard lists reproductions and an **OK** patch test. I
  compared the tested hunk with the local and committed function bodies.
  Both sides match after ignoring whitespace. The number of affected
  physical-device users is unknown. [Syzbot report and patch-test
  result](https://syzkaller.appspot.com/bug?extid=9123948aef13fe92d706)
- **4.4 Record:** Both `b4` and the author/subject archive lookup found
  one unnumbered patch. No companion patch was identified.
- **4.5 Record:** Stable-list searches by function name and syzbot
  identifier returned no matching discussion. Archive access was
  intermittent, so this is a bounded search result.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `cx25840_init()` is the only modified function. The
  driver installs it as the V4L2 subdevice `core.init` operation.
  [Operations table](/home/sasha/linux-
  cve/drivers/media/i2c/cx25840/cx25840-core.c:3682)
- **5.2 Record:** The verified caller is
  `cxusb_medion_register_analog_subdevs()`. It calls `core.init` on the
  `cx25840` subdevice, checks every nonzero return, logs the error, and
  returns it before attaching the tuner. [Bridge call and error
  check](/home/sasha/linux-cve/drivers/media/usb/dvb-usb/cxusb-
  analog.c:1730)
- **5.3 Record:** `to_state()` retrieves the driver state.
  `is_cx2584x()` accepts CX25840, CX25841, CX25842, and CX25843.
  `cx25840_vconfig_add()` merges caller-supplied fields into the stored
  defaults. The new rejection occurs before that work. [Chip
  predicate](/home/sasha/linux-
  cve/drivers/media/i2c/cx25840/cx25840-core.h:118) · [Configuration
  helper](/home/sasha/linux-
  cve/drivers/media/i2c/cx25840/cx25840-core.c:2252)
- **5.4 Record:** USB interface probe → `cxusb_probe()` →
  `cxusb_medion_register_analog()` →
  `cxusb_medion_register_analog_subdevs()` → `cx25840_init()`. On error,
  analog registration releases the V4L2 device before video or radio
  registration, and `cxusb_probe()` calls `dvb_usb_device_exit()` and
  returns the error. The syzbot stack independently confirms the
  incoming path. [Analog registration](/home/sasha/linux-
  cve/drivers/media/usb/dvb-usb/cxusb-analog.c:1793) · [USB
  probe](/home/sasha/linux-cve/drivers/media/usb/dvb-usb/cxusb.c:1615)
- **5.5 Record:** The sibling `cx25840_s_video_routing()` also gates
  output configuration on `is_cx2584x(state)` and `generic_mode`. A
  driver-directory search found only the initialization site assigning
  `generic_mode` and only this literal `WARN_ON(1)`. [Routing
  code](/home/sasha/linux-
  cve/drivers/media/i2c/cx25840/cx25840-core.c:2533)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The checkout contains the original flag assignment,
  warning, and success return. Its saved `.config` disables media
  support, so that particular configuration does not exercise the
  driver.
- **6.2 Record:** The local driver file and the candidate’s parent have
  the identical blob `8b7dd43ed208`. `git apply --check --verbose`
  passed. Applying the patch to a temporary copy produced the upstream
  result `159231b80daf`. No backport adjustment is needed.
- **6.3 Record:** The local source and path-limited history show no
  equivalent fix. With Medion analog support enabled in a temporary
  v7.3.6 configuration, the baseline decoder and bridge objects
  compiled, and the patched decoder object compiled.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL.** The change is in a Conexant I²C
  audio/video decoder. The verified affected deployment uses the Medion
  MD95700 USB bridge’s analog support. [Local
  Kconfig](/home/sasha/linux-cve/drivers/media/usb/dvb-usb/Kconfig:96)
- **7.2 Record:** The driver sees occasional maintenance. Its last 20
  local directory changes span 2019–2026. Blame shows that the faulty
  control flow survived those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is driver- and configuration-specific.
  `CONFIG_DVB_USB_CXUSB_ANALOG` selects `CONFIG_VIDEO_CX25840` on the
  verified path.
- **8.2 Record:** The failure occurs when Medion analog probe requests
  generic output and the decoder identifies as a variant outside the
  supported set. Syzbot demonstrated it during enumeration. Physical-
  device frequency and direct unprivileged userspace reachability are
  unverified.
- **8.3 Record:** **MEDIUM** for the observed warning, incorrect driver
  state, and false success. On systems configured with
  `panic_on_warn=1`, the same warning can cause a **CRITICAL** system
  panic. The report establishes the warning. The conditional panic
  follows directly from the local warning handler. [Kernel warning
  policy](/home/sasha/linux-cve/Documentation/admin-
  guide/sysctl/kernel.rst:893) · [Panic check](/home/sasha/linux-
  cve/kernel/panic.c:528)
- **8.4 Record:** Benefit is concrete for affected configurations and
  regression risk is low. The main compatibility consideration is that
  the entire Medion probe can now fail when its decoder cannot supply
  the requested mode. The bridge already implements that unwind, and the
  supported-chip path retains its previous behavior.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the reproduced
  warning, incorrect success return, existing caller cleanup, successful
  syzbot test, exact preimage match, and local compilation. The trade-
  off is probe rejection on unsupported hardware. No physical-device
  runtime test or field incidence count was verified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing chip predicate,
matching syzbot-tested function, successful object build |
| Fixes a real bug | PASS | Recorded warning and a verified caller that
accepts the old false success |
| Important issue | PASS | Hardware probe proceeds with an unconfigured
decoder, with a conditional panic on warning |
| Small and contained | PASS | One hunk in one function, +19/−21
including indentation |
| No new feature or API | PASS | Existing callback, signature,
capability test, and caller error path |
| Applies to this tree | PASS | Exact preimage, clean apply, matching
result blob, successful compilation |

- **9.3 Record:** No exception is needed. This qualifies as a driver
  correctness fix.
- **9.4 Record:** The tested change addresses a reachable v7.3.6 defect
  with a clean, standalone backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited mainline history. `git show`
verified the message, author, trailers, and maintainer note for
`75352cab0e26`. |
| 2 | Inspected the full diff, whitespace-insensitive diff, `--numstat`,
and local uses of `generic_mode`. Confirmed scope, both return paths,
and the identical supported-chip settings. |
| 3 | Ran line-limited blame, inspected the introducing and style
commits, checked release-tag contents and ancestry, and searched file
and author history. Confirmed the v5.3 origin and the absence of a
missing dependency. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Initial HTTP 503s and direct
web-fetch failures were recovered through retries, the archived
submission, and `lei`. Corrected an unsupported `lei` text-output
invocation and repeated the stable searches in JSON. Read the syzbot
dashboard and test patch. Its advertised preimage hash did not resolve
locally, so I compared both hunk bodies directly and verified both
matches. |
| 5 | Searched callback registrations and `core.init` calls, then
inspected the chip predicate, V4L2 dispatch, configuration helper,
sibling routing operation, and bridge cleanup. Compared the call chain
with syzbot’s stack. |
| 6 | Checked `git describe`, Makefile version fields, ancestry, file
hashes, application, and path history. An initial forced object build
against the media-disabled configuration failed in existing media-entity
code. A temporary media-enabled configuration built the baseline
decoder, both bridge objects, and the patched decoder. A scratch
`.gitattributes` warning did not affect the verified output hash. |
| 7 | Checked `MAINTAINERS`, `get_maintainer.pl`, bridge Kconfig, and
the last 20 driver-directory commits for ownership, hardware scope, and
maintenance activity. |
| 8 | Checked the probe conditions, error returns, syzbot trace, and
`__warn()` panic handling. Physical-hardware behavior after patching and
unprivileged reachability remain unverified. |
| 9 | Compared the verified results with the checkout’s stable rules.
The recommendation rests on the driver behavior, test evidence, and
local applicability. |

**YES**

 drivers/media/i2c/cx25840/cx25840-core.c | 40 +++++++++++-------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 8b7dd43ed208f..159231b80dafb 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -2289,29 +2289,27 @@ static int cx25840_init(struct v4l2_subdev *sd, u32 val)
 {
 	struct cx25840_state *state = to_state(sd);
 
+	if (!is_cx2584x(state))
+		return -EOPNOTSUPP;
+
 	state->generic_mode = true;
 
-	if (is_cx2584x(state)) {
-		/* set datasheet video output defaults */
-		state->vid_config = CX25840_VCONFIG_FMT_BT656 |
-				    CX25840_VCONFIG_RES_8BIT |
-				    CX25840_VCONFIG_VBIRAW_DISABLED |
-				    CX25840_VCONFIG_ANCDATA_ENABLED |
-				    CX25840_VCONFIG_TASKBIT_ONE |
-				    CX25840_VCONFIG_ACTIVE_HORIZONTAL |
-				    CX25840_VCONFIG_VALID_NORMAL |
-				    CX25840_VCONFIG_HRESETW_NORMAL |
-				    CX25840_VCONFIG_CLKGATE_NONE |
-				    CX25840_VCONFIG_DCMODE_DWORDS |
-				    CX25840_VCONFIG_IDID0S_NORMAL |
-				    CX25840_VCONFIG_VIPCLAMP_DISABLED;
-
-		/* add additional settings */
-		cx25840_vconfig_add(state, val);
-	} else {
-		/* TODO: generic mode needs to be developed for other chips */
-		WARN_ON(1);
-	}
+	/* set datasheet video output defaults */
+	state->vid_config = CX25840_VCONFIG_FMT_BT656 |
+		CX25840_VCONFIG_RES_8BIT |
+		CX25840_VCONFIG_VBIRAW_DISABLED |
+		CX25840_VCONFIG_ANCDATA_ENABLED |
+		CX25840_VCONFIG_TASKBIT_ONE |
+		CX25840_VCONFIG_ACTIVE_HORIZONTAL |
+		CX25840_VCONFIG_VALID_NORMAL |
+		CX25840_VCONFIG_HRESETW_NORMAL |
+		CX25840_VCONFIG_CLKGATE_NONE |
+		CX25840_VCONFIG_DCMODE_DWORDS |
+		CX25840_VCONFIG_IDID0S_NORMAL |
+		CX25840_VCONFIG_VIPCLAMP_DISABLED;
+
+	/* add additional settings */
+	cx25840_vconfig_add(state, val);
 
 	return 0;
 }
-- 
2.53.0

