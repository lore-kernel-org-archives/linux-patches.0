Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874958;
	b=c9zju4rGjpIscY6OqMRhnCbldACAPzdxFDGLYcSJ3M3xcMC+cDSeqX07wEAQQGac/O5d
	 PAbOshBG+HzF/1ZBkqvzTYO9BKEdVDVONRwWPVxVcIITg2gXZsaBSD+KhaAWgPdwg1Gjh
	 RhgZCkZCAgRI7C3kbxPUiZJ3SjLrjuFNmaMca8Q8wwnfPmkjFBqz1EDbIepOuXUQTJozr
	 SafxZ5IDkZiy502HKhrUEMMxvFkvpfXqWTqhsdyrJ4tnmnkeHAdfD/ulpRjiBECPRbNap
	 xnPx46wTIK4i77SVwwfBhIyybM+NveSZR/s6NCisnL8REPRYBgoqG4SzrooWF1MmDYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wFoQfSTGwNmDIueX36ItvZhCz06PzThYlprkmqP3Yws=;
	b=GGWGyZO4Q+3fb+XiiiPEwMZwCkFOTW/9WxCEtQrM+RMoPPGAq3/8q/lx8GvZr71h/rrz
	 /k/deNvulOvSju2j2Ut9ugt9ZOGOj3sOjh4rSLCnHVQZaaXEwjWyugzcuroaO8VPyK9cL
	 0tlDcSXeg+Ty7eCSbjCjcbLzuS4/jmDRrfQdInanW0Di5zclaBWr6OpPl0xvUzVG5YPnq
	 kDWtZrtsXCXSI+EzKFkyvQk9f4KR/5RksVBUzIUrrsd1KsvC7Vp91sC9ThEF/dgnhW1Ay
	 QyLp1n3S2gTjpkwZC69fagxNDEoI5yWJuU6d1XBnaY1zP0POpr/EIafPV/HBER5SSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7mr4q4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A9260730DB;
	Mon, 21 Dec 2026 17:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7mr4q4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E121F000DD;
	Mon, 21 Dec 2026 17:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874958;
	bh=wFoQfSTGwNmDIueX36ItvZhCz06PzThYlprkmqP3Yws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h7mr4q4E7GJNuWvPoVqBtMGeuOypg/1ZGt/OhPZBHk76KCShp1c9RRD3oGnXqVLvX
	 zBRiROo2RM0438snO+oUSUH0xyoo8AE7yVb8cvO3i+Fnut8YL4AQ6eqXr1uQuprAYa
	 GIU+9Z8kpRcawR+obU3mCaG7s3KBoV3XUwHL3Y+PPbffuLvrcJBVFHZIMs4K10lLB5
	 0KbqDld08rUwQigM5tH2do4DZPlciw96rky0LDgLblCcxJeVYE4VimZjZ9avp7yZrf
	 1RxHV/KhhDCJTV56VDBBQkRFohgpzvEvNID84eXwm552inrgIhnJog9L0g2yfgQEtr
	 7ewasZ3qn0YdA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kate Hsuan <hpa@redhat.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: i2c: imx471: Set max analog gain to 960
Date: Mon, 21 Dec 2026 12:04:35 -0500
Message-ID: <20261221171316.1184659-960-sashal@kernel.org>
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

From: Kate Hsuan <hpa@redhat.com>

[ Upstream commit 3942272da7f6896a76ba071d5b7d490067b53c06 ]

The maximum analog gain was previously restricted to resolve image
flickering and overexposure issues. With recent developments in
libcamera, this limit can now be restored to its original value of
960 to ensure image brightness is properly evaluated and adjusted.

Link: https://raw.githubusercontent.com/intel/ipu6-drivers/refs/heads/master/drivers/media/i2c/imx471.c
Signed-off-by: Kate Hsuan <hpa@redhat.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `3942272da7f6` to the checked-out **Linux
7.3.6** tree. It still caps the Sony IMX471 at about **4.57× analog
gain**. A ThinkPad user tested the exact one-line change to **16×** and
reported that it corrected dim camera output. The main risk is
compatibility with older camera software that previously overexposed the
image at high gain. The upstream commit merges cleanly into this
checkout. [Hardware
report](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c8) ·
[Maintainer’s
account](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c9)

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `media: i2c: imx471`, verb **Set**. Restore the sensor’s
maximum analog gain code to 960. |
| 1.2 Tags | `Link:` [Intel’s IMX471 driver](https://raw.githubuserconte
nt.com/intel/ipu6-drivers/refs/heads/master/drivers/media/i2c/imx471.c).
`Signed-off-by:` Kate Hsuan `<hpa@redhat.com>` and Sakari Ailus
`<sakari.ailus@linux.intel.com>`. These are the complete trailers. |
| 1.3 Body | The author says the 800 limit addressed flicker and
overexposure, and that libcamera improvements allow 960 to be restored
for correct brightness adjustment. The message names no kernel version,
libcamera version, or specific userspace commit. [Original
submission](https://lists.openwall.net/linux-kernel/2026/09/02/555) |
| 1.4 Hidden fix | The neutral subject understates a functional fix. A
user observed insufficient brightness with the lower cap and tested the
correction on hardware. [Before-and-after
report](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c8) |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/media/i2c/imx471.c`, one insertion
and one deletion. The single hunk changes a macro. It edits no function
body. |
| 2.2 Before and after | `imx471_init_controls()` advertises a maximum
of 800 before the change and 960 afterward. Minimum 0, step 1, and
default 0 are identical. Raising the ceiling does not program maximum
gain at startup. [Control registration](/home/sasha/linux-
cve/drivers/media/i2c/imx471.c:722) |
| 2.3 Mechanism | The V4L2 integer control limits the value delivered to
`imx471_set_ctrl()`. That callback writes the value directly to sensor
register `0x0204`. The lower ceiling therefore makes codes 801–960
unavailable through the control. [V4L2 range
handling](/home/sasha/linux-cve/drivers/media/v4l2-core/v4l2-ctrls-
core.c:478) · [Sensor write](/home/sasha/linux-
cve/drivers/media/i2c/imx471.c:327) |
| 2.4 Quality | The edit targets the limit responsible for the observed
symptom. Intel’s driver specifies 960, and a hardware tester
independently changed the same line. The regression concern is how
existing auto-exposure software uses the wider range. [Intel driver](htt
ps://raw.githubusercontent.com/intel/ipu6-
drivers/refs/heads/master/drivers/media/i2c/imx471.c) · [Tested
change](https://github.com/BenBJD/imx471-dkms/pull/14) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both local `HEAD` and the candidate’s parent attribute the
800 definition to `be1589e567ae`, which introduced the driver. Ancestry
checks place its first mainline release in v7.3. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the introduction identified by blame. The driver entered
mainline with 800. Its v4 submission explicitly records lowering the
limit to mitigate flicker. [Original driver cover
letter](https://lore.kernel.org/linux-
media/20260609124926.1038981-1-hpa@redhat.com/) |
| 3.3 File history | Local history contains two subsequent fixes.
`b272a1780e85` corrected error handling for exposure and vertical
blanking. `3df0e313f8c6` corrected the width of the **digital** gain
enable register. Neither corrects the analog limit. |
| 3.4 Author | Kate Hsuan introduced the driver, authored the digital-
gain fix, and is its listed maintainer. Sakari Ailus, the second
signatory, maintains V4L2 camera sensor drivers. [IMX471
maintainership](/home/sasha/linux-cve/MAINTAINERS:25568) · [V4L2 sensor
maintainership](/home/sasha/linux-cve/MAINTAINERS:28599) |
| 3.5 Dependencies | No additional kernel commit is required. The
candidate only changes an existing constant and merges into the local
driver. Userspace compatibility is a separate consideration assessed
below. |

### Phase 4 · Mailing lists and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID. It found one
revision, v1, posted September 2, 2026. The retrieved thread contained
only the submission, with no reviewer objections, requested changes, or
stable nomination. [Patch thread](https://lore.kernel.org/linux-
media/20260902070653.29186-1-hpa@redhat.com/) |
| 4.2 Recipients | Mauro Carvalho Chehab, Hans de Goede, and Sakari
Ailus were addressed. `linux-media` and `linux-kernel` were copied.
Sakari signed the committed patch. There is no independent `Reviewed-
by:` or `Tested-by:` trailer on this commit. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/02/555) |
| 4.3 Bug report | One reporter on a ThinkPad X9 15p explicitly tested
both caps. They reported dim output with libcamera at 800 and corrected
brightness at 960. Some low-light green tint persisted with icamera.
Kate separately reported that an earlier setup produced a white image at
gain 960 and maximum exposure 1280. [Reporter’s
comparison](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c8) ·
[Kate’s
observations](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c9) |
| 4.4 Related work | This was a standalone kernel patch. Libcamera’s
IMX471 helper implements `1024 / (1024 − code)`, measured on hardware
through code 800. That gives 4.57× at 800 and 16× at 960. The separate
hardware report supplies the evidence for improved brightness at 960.
[Libcamera helper and measurements](https://github.com/libcamera-
org/libcamera/commit/e64b507de18774352cbe0bdfd51b637b00a56873) |
| 4.5 Stable discussion | The stable archive mirror returned no match
for `imx471 "analog gain"`. A broader search found discussion of other
IMX471 changes. I found no stable-specific technical objection or
endorsement for this change. [Stable archive search](https://lore-
kernel.gnuweeb.org/stable/?q=imx471+%22analog+gain%22) |

### Phase 5 · Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | No function is modified. `imx471_init_controls()`
consumes the constant, and `imx471_set_ctrl()` programs the selected
gain. |
| 5.2 Callers | The I²C driver invokes `imx471_probe()`, which calls
`imx471_init_controls()`. V4L2 invokes `imx471_set_ctrl()` through
`.s_ctrl`. Stream startup also applies the configured controls.
[Probe](/home/sasha/linux-cve/drivers/media/i2c/imx471.c:860) ·
[Callback](/home/sasha/linux-cve/drivers/media/i2c/imx471.c:366) ·
[Stream startup](/home/sasha/linux-cve/drivers/media/i2c/imx471.c:601) |
| 5.3 Callees | `v4l2_ctrl_new_std()` registers the range. The callback
checks `pm_runtime_get_if_in_use()` before calling `cci_write()` with
`ctrl->val` and the 16-bit analog gain register. [Driver
callback](/home/sasha/linux-cve/drivers/media/i2c/imx471.c:300) |
| 5.4 Reachability | A camera process with device-node access can query
the maximum and set gain through ordinary V4L2 subdevice ioctls.
`VIDIOC_S_CTRL` reaches V4L2 validation, then the driver’s `.s_ctrl`
operation. The control path has no capability check of its own.
[Subdevice ioctls](/home/sasha/linux-
cve/drivers/media/v4l2-core/v4l2-subdev.c:677) · [Control
dispatch](/home/sasha/linux-cve/drivers/media/v4l2-core/v4l2-ctrls-
core.c:2711) |
| 5.5 Similar patterns | Sibling drivers also supply sensor-specific
limits to this control. IMX319 uses 960 and IMX258 uses 480. The
evidence for choosing 960 here comes from the IMX471 vendor driver and
hardware test. [IMX319](/home/sasha/linux-
cve/drivers/media/i2c/imx319.c:51) · [IMX258](/home/sasha/linux-
cve/drivers/media/i2c/imx258.c:48) |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `HEAD` is exactly `v7.3.6`, commit `1a0388846138`.
Line 44 still defines `IMX471_ANA_GAIN_MAX` as 800. [Local
definition](/home/sasha/linux-cve/drivers/media/i2c/imx471.c:44) |
| 6.2 Backport difficulty | The upstream commit’s normal three-line-
context diff passes `git apply --check`. The supplied 20-line-context
rendering fails because it includes the independently corrected digital-
gain register width. I verified a three-way merge against `HEAD`
produces **only** the intended 800-to-960 change and preserves that
local correction. |
| 6.3 Equivalent fix | The local file history, definition, and control-
registration path confirm that no equivalent fix has raised the
effective analog gain ceiling. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** under the requested classification.
The change affects the Sony IMX471 media I²C sensor driver, built with
`CONFIG_VIDEO_IMX471`. [Kconfig](/home/sasha/linux-
cve/drivers/media/i2c/Kconfig:292) |
| 7.2 Activity | The latest 20 local `drivers/media/i2c` history entries
include ongoing sensor fixes. The IMX471 file itself has three local
commits, its introduction and the two corrections identified in Phase 3.
|

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users capturing images through this sensor driver.
The direct brightness comparison came from a ThinkPad X9 15p with an
IMX471. [Hardware
report](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c8) |
| 8.2 Trigger | During capture, the scene requires more analog gain than
code 800 permits. Ordinary camera use reached this condition in the
report. It is independent of timing or a race. Frequency across
installations is unknown. |
| 8.3 Severity | **MEDIUM.** The verified failure is visibly
underexposed camera output under ordinary lighting conditions reported
by the tester. That materially impairs the camera’s function. [Observed
symptom](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c8) |
| 8.4 Trade-off | The benefit is substantial for affected users. Kernel
integration risk is low. The meaningful compatibility risk is earlier
auto-exposure software selecting excessive gain. The direct brightness
comparison, vendor limit, and retention of the existing default favor
backporting. [Hardware
comparison](https://github.com/BenBJD/imx471-dkms/pull/14) · [Earlier
overexposure](https://bugzilla.redhat.com/show_bug.cgi?id=2502786#c9) |

### Phase 9 · Stable criteria and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a local, reachable limit causes a reported
hardware problem, the exact edit was tested, Intel uses 960, and the
change merges cleanly. **Against:** 800 was a deliberate workaround, and
the maintainer observed overexposure on an earlier setup.
**Unresolved:** the minimum compatible libcamera version, behavior
across all older camera stacks, and the number of affected
installations. I did not run a local camera test. |
| 9.2 Stable rules | The six criteria are assessed below against the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7). |
| 9.3 Exception | Hardware-specific functional correction to an existing
driver. The demonstrated brightness defect supplies the normal real-bug
justification without relying on an automatic exception. |
| 9.4 Decision | Backport the upstream commit to this checkout. The
exact change has demonstrated user benefit, and the merge preserves the
local digital-gain fix. |

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Vendor value agrees, and a
hardware user tested the identical one-line change. |
| Fixes a real user bug | PASS | The user compared brightness with both
gain ceilings. |
| Important issue | PASS | Medium-severity impairment of the camera’s
primary function in reported lighting conditions. |
| Small and contained | PASS | One macro in one driver, `+1/−1`. |
| No new feature or API | PASS | Corrects the advertised range of an
existing V4L2 control. |
| Applies to this tree | PASS | Normal-context patch check and three-way
merge both succeeded. |

### Verification

- **Phase 1.** Located the exact subject in path-limited `origin/master`
  history. `git show` verified the author, commit body, trailers, and
  upstream SHA. The retrieved submission corroborated the stated intent.
- **Phase 2.** `git show --numstat`, the single diff hunk, and searches
  for the macro and gain register verified the scope, default, control
  range, and register write.
- **Phase 3.** `git blame` on `HEAD` and the candidate’s parent
  identified `be1589e567ae`. `git merge-base --is-ancestor` placed it in
  `HEAD` and v7.3-rc1, after v7.2. Path-limited file, author, and
  subject histories, individual commit bodies, and `MAINTAINERS`
  verified the related fixes and maintainership.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch-ID
  match, single revision, recipients, and one-message thread. Direct
  lore web access was blocked. The saved thread, mailing-list copy, and
  archive mirror supplied the records. The vendor source, Bugzilla
  comments 8–9, downstream PR diff, and libcamera helper verified the
  hardware limit, test results, historical concern, and gain
  calculation. The stable mirror’s HTML query supplied the search result
  after its exact-subject feed failed.
- **Phase 5.** Semcode was unavailable. Source searches and function
  reads traced probe, registration, query, integer validation, control
  dispatch, runtime power handling, stream startup, and the sensor
  write. The sibling-driver definitions verified the comparison.
- **Phase 6.** `git describe --exact-match HEAD`, the Makefile, the
  local macro, file history, and the diff from the candidate’s parent
  verified the target and its sole contextual difference. Both patch-
  context checks completed. A temporary three-way file merge verified
  the result byte-for-byte against local `HEAD` with only `800` replaced
  by `960`.
- **Phase 7.** The local Kconfig, driver Makefile, and last 20 path-
  limited media I²C commits verified the configuration scope and
  subsystem activity.
- **Phase 8.** The hardware report, maintainer’s reply, and traced
  device-node control path support the population, trigger, severity,
  and compatibility assessment. A minimum safe userspace version and
  deployment-wide incidence remain **unverified**.
- **Phase 9.** Compared those findings with the checkout’s stable-kernel
  rules. The testing evidence is the published hardware comparison. No
  local build or hardware run was performed.

**YES**

 drivers/media/i2c/imx471.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx471.c b/drivers/media/i2c/imx471.c
index b442b083286d5..180a2449851f9 100644
--- a/drivers/media/i2c/imx471.c
+++ b/drivers/media/i2c/imx471.c
@@ -41,7 +41,7 @@
 /* Analog gain control */
 #define IMX471_REG_ANALOG_GAIN			CCI_REG16(0x0204)
 #define IMX471_ANA_GAIN_MIN			0
-#define IMX471_ANA_GAIN_MAX			800
+#define IMX471_ANA_GAIN_MAX			960
 #define IMX471_ANA_GAIN_STEP			1
 #define IMX471_ANA_GAIN_DEFAULT			0
 
-- 
2.53.0

