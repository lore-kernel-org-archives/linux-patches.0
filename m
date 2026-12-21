Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874548;
	b=nJgX2xQbHVUkln0jvnXesq0vUrhW2rAG1Xy66Uh06MfTPf0pfJme4JJoHWXF946gugpc
	 QPGvaVjFLwKTIA6lkHk3W/Zf1CQ/nvaG5DNHJRar7IBmF0hlg/quWmvFjM2+yphOg/nmX
	 sbCVspzhYws0RuDzuED53mrDlYqh1MemL+pATRHRTbWFkaA+O0vhtBVTPP23xndv3sMob
	 7+q86IePZpMvrryIOHueu114lobt2Gt0JDzOVN5Zv5oH/oO55J/hacW54BQ2sD4YIuCTX
	 pmwI5mSpishdyrA8XGpsv70o5kaomuK/uQalyzWqMtEOXXgUoX3Nh0K7iRCB1sQMkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=3yEwqyQdzI8/IPO6kQcpn3xd/5dPuqvhQwntAzdjK/Y=;
	b=XY271XiFoNG+fs+wLIlc6NDksuHlwZeCwO7Ev3Iwog1dqPyc6/leRMY8xC9bXCtprWEU
	 /R51vU+gDjU8pYThVQfYFwVc1fx9rtpdG0298Hh6WZAoAo3I90eTdJJx2T9oLLP0hKTHc
	 zRG784XzWZI2Aor+uVUte5L5aXYM9nc8CirCpzrPcSsZvhiir5/knlZkMOlfjuXjDsE9Q
	 Zs3RJTg2z6VkF6JI2MjwPTC30GheB4bSbqlwFffwYX/LahaiKDQstDZF+zxCjfRl1hoXw
	 RkFanYkuYdQPTEyFXuBbIiU8vUJsgL++dhrV7Npp/z8CplBRV56D3v4Mt9hNuwpsmPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAmIgbr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5A3606A6A3;
	Mon, 21 Dec 2026 17:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAmIgbr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA22C1F000DA;
	Mon, 21 Dec 2026 17:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874548;
	bh=3yEwqyQdzI8/IPO6kQcpn3xd/5dPuqvhQwntAzdjK/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OAmIgbr7c8lY6BsmrCh4ZXHZu5s71pHE181WHUvy4e1zH3piSws5j/LQ1KXrTfPzz
	 6/vqu9JXhQ//Pj+3rRHzXgiyyz9VAOZk+nZ6Oq1NJG1cFJQs+eg/53vI0xADeggUIH
	 S08h9Kn4M6pexYg1YbY3ewEa7e3E/GCJzAlB0DaruXXiFuiGk3YImsuRsrZ6Ka+MZ2
	 mp3rxQSv6HfGVoUAd8UoTJnP3Uk6kSEn3utEjTsBmhU5PDXEW2gJeubPzAbfiTUMNx
	 oGex0Ldvi/TAQ7+s0tnIc6j521OCXZXV16+MuN5bldgMwdH4WDPFwNInC5zfXPWrLW
	 W9pPfL/TauIoA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	amitk@kernel.org,
	thara.gopinath@gmail.com,
	agross@kernel.org,
	andersson@kernel.org,
	rafael@kernel.org,
	daniel.lezcano@linaro.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] thermal/drivers/qcom/tsens: Widen temperature limits to match hardware range
Date: Mon, 21 Dec 2026 12:00:44 -0500
Message-ID: <20261221171316.1184659-729-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Priyansh Jain <priyansh.jain@oss.qualcomm.com>

[ Upstream commit eca1247443d41f695c389e4109c2d7986f8fd95e ]

The TSENS v2 software driver currently clamps trip_min_temp and
trip_max_temp to -40°C and 120°C respectively. However, the
TSENS v2 hardware temperature threshold registers support a wider
programmable range from -204°C to +204°C.

On newer chipsets using TSENS v2, devices may legitimately operate
beyond the existing software limits (for example, up to 130°C). When a
trip temperature is programmed outside the software clamped range, it is
constrained to 120°C on the upper end or -40°C on the lower end.
If the actual temperature continues to exceed this clamped limit, the
threshold is immediately violated again, which can result in a
continuous interrupt storm.

Expand the TSENS v2 software trip temperature limits to match the full
hardware supported range (-204°C to +204°C). This avoids repeated
threshold reprogramming and ensures correct trip handling on TSENS v2
based platforms.

Signed-off-by: Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20260508100700.772985-3-priyansh.jain@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `eca1247443d41` to the checked-out v7.3.6 tree.** This tree
has a concrete mismatch. Kaanapali configures a 120°C hot trip followed
by a 125°C critical trip on a level-triggered TSENS v2 sensor. After the
hot trip is crossed, the driver can program 120°C again when the thermal
core asks for 125°C. The interrupt can then remain asserted while the
temperature is still below the next trip. The patch lets the driver
program the requested 125°C threshold. It applies cleanly. [Kaanapali
trips](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/kaanapali.dtsi:6259) · [Interrupt
configuration](/home/sasha/linux-
cve/arch/arm64/boot/dts/qcom/kaanapali.dtsi:3723) · [Driver
clamp](/home/sasha/linux-cve/drivers/thermal/qcom/tsens.c:770)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `thermal/drivers/qcom/tsens`. Action
  `Widen`. The author intends to align the generic TSENS v2 trip limits
  with its programmable threshold range.
- **1.2 Record:** The complete trailers are `Signed-off-by: Priyansh
  Jain <priyansh.jain@oss.qualcomm.com>`, `Signed-off-by: Daniel Lezcano
  <daniel.lezcano@kernel.org>`, `Reviewed-by: Konrad Dybcio
  <konrad.dybcio@oss.qualcomm.com>`, and the linked submission. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailers. [Commit’s Link trailer](https://patch.msgid.link/20260508100
  700.772985-3-priyansh.jain@oss.qualcomm.com)
- **1.3 Record:** The author describes valid temperatures beyond the old
  software bounds, gives 130°C as an example, and identifies a
  continuous interrupt storm as the possible symptom. The message gives
  no kernel release, IRQ measurements, or crash trace. [Author’s
  submission](https://lists.openwall.net/linux-kernel/2026/05/08/725)
- **1.4 Record:** The subject describes a range increase, but the body
  identifies a functional bug. The existing driver accepts a trip
  request and returns success after writing a different threshold.
  [Threshold writes and return value](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens.c:770)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/thermal/qcom/tsens-v2.c`, one hunk,
  two additions and two deletions. Only the `tsens_v2_feat` initializer
  changes. No function changes. [Feature table](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens-v2.c:50)
- **2.2 Record:** On the normal trip-programming path, the old bounds
  are −40,000 and 120,000 millidegrees Celsius. The new bounds are
  −204,000 and 204,000. Requests inside the old interval produce the
  same values. A 125,000 request changes from register value `1200` to
  `1250`.
- **2.3 Record:** This is a threshold-programming logic error. The v2
  driver uses deci-Celsius and 12-bit upper and lower fields. The
  proposed endpoints encode as −2040 and +2040, both representable in a
  signed 12-bit field. [Conversion](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens.c:412) · [Register
  definitions](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens-v2.c:102)
- **2.4 Record:** The correction is surgical. It changes neither the
  configured thermal policy nor the critical-threshold register. The
  meaningful regression question is how older devices sharing
  `tsens_v2_feat` handle the wider values, including when the core
  requests an open-ended window. The reviewer raised that question
  explicitly. [Core window defaults](/home/sasha/linux-
  cve/drivers/thermal/thermal_core.c:551) · [Reviewer’s
  question](https://lkml.rescloud.iu.edu/2604.3/12389.html)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current initializer lines to
  `f63baced3839f`, first present in v6.2. The restriction itself dates
  to `634e11d5b450a`, first present in v5.5, which introduced the
  literal clamp with interrupt support. `a7ff82976122e` subsequently
  moved that code into `tsens.c`. All three are ancestors of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. Inspecting the historical
  diffs independently established that `f63baced3839f` preserved the
  earlier generic limits when it made them configurable per platform.
- **3.3 Record:** Later file history includes IPQ8074 support, v2
  calibration, suspend, and wake-IRQ changes. The candidate was
  submitted as patch 2/2. Its two assignments have standalone effect.
- **3.4 Record:** Priyansh Jain is a recurring TSENS contributor. Local
  history includes his suspend, temperature-read, and wake-IRQ work.
  `MAINTAINERS` names Amit Kucheria and Thara Gopinath for TSENS, Daniel
  Lezcano for thermal, and Konrad Dybcio for ARM/Qualcomm. [TSENS
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22642) · [Thermal
  maintainers](/home/sasha/linux-cve/MAINTAINERS:27135) · [Qualcomm
  maintainers](/home/sasha/linux-cve/MAINTAINERS:3432)
- **3.5 Record:** No prerequisite needs backporting. The companion
  temperature-read change, `e28ef2f3ccea2`, is already an ancestor of
  `HEAD`. It changes sampling in `tsens.c` and `tsens.h`. The range
  correction uses existing fields and conversion code.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** The author posted v1 on April 30 and v2 on May 8,
  2026. Both propose the same two limits. On v1, Konrad asked whether
  they also hold for MSM8996 and MSM8953. He gave v2 his `Reviewed-by`.
  I found no NAK or later author revision of the range change. The later
  v5 submission concerns the companion read patch. [v1
  submission](https://lists.openwall.net/linux-kernel/2026/04/30/369) ·
  [v1 review](https://lkml.rescloud.iu.edu/2604.3/12389.html) · [v2 revi
  ew](https://lore.kernel.org/r/c97ffe81-7664-4647-b60d-
  fd2cd6f54708@oss.qualcomm.com)
- **4.2 Record:** `b4 dig -w` and the original headers identify Amit
  Kucheria, Thara Gopinath, Rafael Wysocki, Daniel Lezcano, Zhang Rui,
  and Lukasz Luba as recipients. The submission copied `linux-pm`,
  `linux-arm-msm`, `linux-kernel`, Manaf Pallikunhi, and the author.
  Konrad supplied the recorded review. [Original submission and
  headers](https://lists.openwall.net/linux-kernel/2026/05/08/725)
- **4.3 Record:** The `Link:` leads to the patch. I found no separate
  field report, affected-user count, or hardware test result. Two
  kernel-test-robot replies reported misleading indentation in
  `get_temp_tsens_valid()` from the companion patch. The range hunk
  contains no such code. [GCC report](https://lists.openwall.net/linux-
  kernel/2026/05/14/1506) · [Clang
  report](https://lists.openwall.net/linux-kernel/2026/05/14/1661)
- **4.4 Record:** The cover letter distinguishes atomic sensor sampling
  in patch 1 from threshold programming in patch 2. The later standalone
  sampling submission confirms that distinction. [Series cover letter](h
  ttps://lkml.rescloud.iu.edu/hypermail/linux/kernel/2605.1/00554.html)
  · [Standalone sampling patch](https://lore.kernel.org/r/20260514113643
  .1954111-1-priyansh.jain@oss.qualcomm.com)
- **4.5 Record:** No stable nomination or objection appeared in the
  retrieved review threads. Direct stable-archive searches failed, and
  fallback searches yielded no independently verifiable stable
  discussion. The broader stable-list history is **unverified**.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The runtime consumer
  of the changed fields is `tsens_set_trips()`. [Driver
  callback](/home/sasha/linux-cve/drivers/thermal/qcom/tsens.c:750)
- **5.2 Record:** `tsens_probe()` selects the platform feature table.
  `tsens_register()` registers `tsens_of_ops` with each thermal zone.
  The thermal core calls its `.set_trips` callback when the requested
  window changes. [Platform-data selection](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens.c:1425) · [Zone
  registration](/home/sasha/linux-cve/drivers/thermal/qcom/tsens.c:1326)
  · [Callback dispatch](/home/sasha/linux-
  cve/drivers/thermal/thermal_trip.c:54)
- **5.3 Record:** `tsens_set_trips()` clamps and converts both bounds,
  writes `LOW_THRESH` and `UP_THRESH` under the existing lock, then
  unmasks both interrupts. The v2 enable operation clears the
  corresponding mask bit. [Threshold programming](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens.c:770) · [v2 IRQ
  control](/home/sasha/linux-cve/drivers/thermal/qcom/tsens.c:448)
- **5.4 Record:** The threaded upper/lower IRQ handler checks violation
  status and calls `thermal_zone_device_update()`. The core computes the
  next window and caches the **requested** bounds. If that request stays
  at 125°C while hardware was programmed to 120°C, the core can skip the
  register write on subsequent updates. Repeated IRQs therefore do not
  require repeated writes. This path is hardware-driven and requires no
  userspace action. [IRQ handler](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens.c:685) · [Window
  calculation](/home/sasha/linux-cve/drivers/thermal/thermal_core.c:534)
  · [Window cache](/home/sasha/linux-
  cve/drivers/thermal/thermal_trip.c:63)
- **5.5 Record:** Generic v2, legacy MSM8996, and automotive v2 platform
  data share the changed table. The separate IPQ8074 and IPQ5332 feature
  tables specify 0–204°C. Older TSENS generations also have their own
  tables. [Platform-data mappings](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens-v2.c:268) · [IPQ
  bounds](/home/sasha/linux-cve/drivers/thermal/qcom/tsens-v2.c:61)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6` at
  `1a0388846138`. The old limits are present at lines 57–58. [Local
  feature values](/home/sasha/linux-
  cve/drivers/thermal/qcom/tsens-v2.c:57)
- **6.2 Record:** The complete local `tsens-v2.c` and the candidate’s
  parent version have the identical blob ID
  `2ee117aa91baeab7aa52c96d8f5512efef5d1f16`. `git apply --check
  --index` passed on the candidate diff. No backport adjustment is
  needed.
- **6.3 Record:** Path-limited history searches and inspection of the
  active callback found no equivalent correction. The local driver still
  clamps both bounds to the old table values and enables both IRQs.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** by reach. This affects Qualcomm SoC
  thermal monitoring on devices using the shared v2 feature table, built
  through `CONFIG_QCOM_TSENS`. [Kconfig](/home/sasha/linux-
  cve/drivers/thermal/qcom/Kconfig:2) · [Driver build
  rule](/home/sasha/linux-cve/drivers/thermal/qcom/Makefile:2)
- **7.2 Record:** The subsystem is actively maintained. The latest 20
  local Qualcomm thermal commits include TSENS sampling and wake-IRQ
  work alongside other Qualcomm thermal-driver changes. The threshold
  restriction predates that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is platform- and
  configuration-specific. Kaanapali is a verified in-tree example. Its
  `tsens0` uses the generic v2 compatible and a level-high `uplow`
  interrupt. [Sensor and interrupt binding](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/kaanapali.dtsi:3723)
- **8.2 Record:** With Kaanapali’s 125°C trip pending, a temperature
  between 120°C and 125°C can keep the old hardware threshold violated.
  This follows from the configured trips and driver path. Field
  frequency and deliberate unprivileged triggering are unverified.
  [Configured trip sequence](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/kaanapali.dtsi:6262)
- **8.3 Record:** **HIGH** on an affected device. The failure mode is a
  persistent thermal IRQ storm while the temperature remains outside the
  incorrectly programmed window. I found no measured IRQ rate,
  demonstrated system hang, or security impact. [Author’s failure
  description](https://lists.openwall.net/linux-kernel/2026/05/08/725)
- **8.4 Record:** **High benefit when triggered, low regression risk.**
  The fix restores an actual in-tree trip value, fits the existing
  register encoding, and changes only two constants. The remaining
  uncertainty is hardware validation across older users of the shared
  table.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the concrete 125°C
  configuration, the level-triggered IRQ path, representable endpoints,
  maintainer review, successful software tests, and exact local
  applicability. The evidence against is limited to the shared table’s
  reach and the absence of a verified per-chip hardware test. Hardware
  storm measurements and comprehensive stable-list history remain
  unresolved.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Register layout and conversion
agree. The patched object built with `W=1`. Seven trip-window cases
passed with mocked I/O. Hardware validation remains unverified. |
| Real bug affecting users | PASS | An actual platform configuration
requests 125°C through a driver that writes 120°C. |
| Important issue | PASS | A persistently violated level interrupt can
repeatedly invoke the thermal handler. |
| Small and contained | PASS | Two constants replaced in one driver
initializer. |
| No new feature or API | PASS | The existing thermal callback and
register interface implement the correction. |
| Applies to this checkout | PASS | Identical preimage and successful
indexed apply check. |

- **9.3 Record:** Ordinary hardware-driver correctness fix. No exception
  category is needed.
- **9.4 Record:** Backport the two-line change as submitted to this
  checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, exact tag, and `HEAD`.
Located the exact candidate by path-limited subject search and read its
complete Git message and trailers. The matching project directory had no
`memory/` index. |
| 2 | Inspected `git show`, `--numstat`, the feature structures, field
widths, signed readback, conversion, and regmap masking. Confirmed one
hunk and `+2/−2`. `git diff --check` passed. |
| 3 | Blamed the initializer and consumer, read the original hard-coded
clamp and its later move, and checked release boundaries with `git
merge-base --is-ancestor`. Checked file, author, and subsystem histories
and the companion commit. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Lore search
requests returned errors, but message-ID retrieval supplied the v2
thread. Retrieved v1 and the standalone v5 companion with `b4 mbox`.
Cross-checked dates, recipients, reviewer replies, CI warnings, and
series contents against the archived mail. Direct stable queries and
mirror fallbacks did not establish a complete stable history. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to follow platform matching, DT trip parsing, zone registration,
thermal-core dispatch and caching, field writes, IRQ unmasking, and
threaded IRQ handling. Checked sibling feature tables. |
| 6 | Compared Git blob IDs, checked the working files against `HEAD`,
ran the indexed dry-run apply, and searched path-limited history for an
equivalent fix. The preimage matched and the apply check passed. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile, and the latest
20 Qualcomm thermal commits to verify ownership, build scope, and
activity. |
| 8 | Traced Kaanapali’s trips to its v2 sensor and level-high IRQ.
Built the patched `tsens-v2.o` against the checkout’s configured x86-64
headers. Ran the local setter and conversion code with mocked I/O
against both feature tables. All seven cases passed for each table,
including open bounds, negative values, unchanged in-range trips, 125°C,
and 130°C. |
| 9 | Checked the conclusions against the local stable rules. Physical
testing, per-chip endpoint behavior, deployment incidence, and an
unprivileged trigger remain **unverified**. A supplemental full-source
fetch for an older downstream driver timed out. The verdict rests on the
local driver, DT, register encoding, and software checks. |

**YES**

 drivers/thermal/qcom/tsens-v2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v2.c b/drivers/thermal/qcom/tsens-v2.c
index 2ee117aa91bae..843dd29fad2e3 100644
--- a/drivers/thermal/qcom/tsens-v2.c
+++ b/drivers/thermal/qcom/tsens-v2.c
@@ -54,8 +54,8 @@ static struct tsens_features tsens_v2_feat = {
 	.adc		= 0,
 	.srot_split	= 1,
 	.max_sensors	= 16,
-	.trip_min_temp	= -40000,
-	.trip_max_temp	= 120000,
+	.trip_min_temp	= -204000,
+	.trip_max_temp	= 204000,
 };
 
 static struct tsens_features ipq8074_feat = {
-- 
2.53.0

