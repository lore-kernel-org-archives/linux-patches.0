Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875264;
	b=EBm86XmOOHCztI5MK7iL6of4zxE9Plkpu/fuJXjzBZLS+YqH9JIS2bGtEnEKv0pv6Clv
	 RoUAluZNOdwmyeaFgJaugzle+4aHBpBQgiY4hs9SR0NDHmPGs+47V75UVAHcf1bd8QMVw
	 TDj7/jFKBGjYtg6gWgBHIeVQFNv3wdOQODWcNhdiFm+tDdWXQYZOM2sbr7y3cfCxETikB
	 Njb5H/df6RZGiRghiVuO9q3pHWobhRNjMIVhH4gNsKLy0TONjDT9SeIdwlMEDJapdF7Wh
	 iLFU+kj25K5A9cRRTdCyqsaokThjE0K/dCYDSNRZ5uTRidFW2kg3iKoiINO8ElDk5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=kgcPPGvti0echbwkxpiA62vFneEUI3N7/JXHHWzeBdU=;
	b=pQALsGC+5FZQ85G2VqkjscE7Zv2qzrJE61hgk3JkhFJp0o/YlUj1v2Jt6AlgmZBfkmtD
	 zaGlqRs6uA4h0T8laGJ8F5TncMJT+SsHdzVnl82vqKZf72KS5ph71ecD0oHWirJ/77u0X
	 9SK25f0ruABQJETbUHhonX+RWHfWGcsxW+vDJG1cNhFLu/wwc5xzNKlUa74UJNgv6kT3K
	 1IrEeeJnFMThLCiOKb4tisTFicviBgnNTYR/x2TMJc4VVMX3T/Na38BJ/61QLpWTg+7C4
	 DbrMHbWB6zgoYkTYLe5WArh/Qo0i7RmoPqXrO42Gj1RVkVyxgj4FCwgDs2mGD3f8iFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1W62Y1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8F06195CFA;
	Mon, 21 Dec 2026 17:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1W62Y1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8ED31F000DD;
	Mon, 21 Dec 2026 17:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875263;
	bh=kgcPPGvti0echbwkxpiA62vFneEUI3N7/JXHHWzeBdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J1W62Y1diNQ1jhYJqkhoRfCGFCLjIzo7ZTyjaC9Dr2fuSR/VmBCnLoUcja0S32APH
	 PQBl7Xk74HxUJ9SK/IamM8ScS2WDVbl143DRFKZj0lMC7bJnpXxd8hXOhANIk/gUvM
	 ctQQ8S6U8kB8M3YxSbwuH7aBve3+iYIiLmlsxjqU4YbwcAVRBeb4+Fhyf+7WRWdlJA
	 qyEerzEVaWC95IFcpvpfBTxdIsxU3Byti+soTN22xzsuU6altLSQVMl7SurNgTRPSM
	 txLtVvlJUO7n68Na31cSfeL7mnYM4zQ4kq9XJ6RGDvkqg6JAsgXL4H2IYVXAZTOhl9
	 C5gZzLlbzmP5g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] =?UTF-8?q?ACPI:=20thermal:=20Fix=20acpi?= =?UTF-8?q?=5Fthermal=5Fguess=5Foffset()=20for=20device=20with=20a=20273.0?= =?UTF-8?q?=C2=B0K=20offset?=
Date: Mon, 21 Dec 2026 12:07:21 -0500
Message-ID: <20261221171316.1184659-1126-sashal@kernel.org>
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

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

[ Upstream commit ca38d128b66275286da4230cb07b401c8f973fbd ]

Some devices round the 273.15° offset between Kelvin and Celsius to
273.0 instead of 273.1 or 273.2.

Make acpi_thermal_guess_offset() check for this value too, fixing e.g.
all zones reporting x.8°C to them reporting y.0°C instead.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/20260919123131.11443-1-johannes.goede@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ca38d128b662` to the checked-out v7.3.6 tree.** On firmware
using a 273.0 K offset, the local ACPI thermal driver reports
temperatures 0.2 °C too low. With the patch, a raw reading of 3130
decikelvin correctly reports 40.0 °C instead of 39.8 °C. The patch
applies cleanly, the patched driver compiles, and a test of the
conversion covered every critical-trip value the driver accepts from
firmware. The benefit is accurate thermal reporting. The evidence does
not establish a cooling or shutdown failure.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ACPI: thermal`. Action `Fix`. Recognize
firmware that uses 273.0 K when converting between Celsius and Kelvin. |
| 1.2 Tags | `Signed-off-by: Hans de Goede
<johannes.goede@oss.qualcomm.com>`, `Link:` to the original submission,
and `Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>`.
These are all the trailers. [Original submission](https://patch.msgid.li
nk/20260919123131.11443-1-johannes.goede@oss.qualcomm.com) |
| 1.3 Body | The author reports that whole-degree readings appear with a
`.8` fraction because the driver subtracts 273.2 from values encoded
using 273.0. The message gives no hardware model, affected kernel
version, crash trace, or separate bug report. |
| 1.4 Hidden fix | The subject explicitly identifies a conversion bug.
The diff implements that correction directly. |

### Phase 2 — Diff and arithmetic

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/acpi/thermal.c`, **+3/−1**,
confined to `acpi_thermal_guess_offset()`. |
| 2.2 Before and after | At zone initialization, a valid critical
temperature divisible by five previously selected `273200` and now
selects `273000` millidegrees. Remainder one still selects `273100`.
Other remainders and `THERMAL_TEMP_INVALID` still select `273200`. |
| 2.3 Mechanism | The driver assumes the intended critical trip is a
multiple of 0.5 °C, or five decikelvin. Under that assumption, offsets
of 273.0, 273.1, and 273.2 produce remainders zero, one, and two
respectively. The old code missed the first case. |
| 2.4 Quality and risk | The arithmetic is correct under the documented
assumption. The offset remains a guess. For example, raw `_CRT = 3730`
can encode either 100.0 °C with a 273.0 offset or 99.8 °C with a 273.2
offset. The patch chooses the former. The adjacent comment still
describes only two offsets. [Local heuristic](/home/sasha/linux-
cve/drivers/acpi/thermal.c:729) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `5e012760dfd5` introduced the fixed `273200`
subtraction for millidegree sysfs reporting in v2.6.25. `13614e37e94d`
introduced the two-offset heuristic in v2.6.30. The latter is an
ancestor of this checkout. The present limitation predates the local
branch. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. The origin above was
verified independently through blame, commit diffs, and release-tagged
source. |
| 3.3 File history | `7f49a5cb94e6` converted the driver to unit
helpers. `c8f46f43a1db` introduced the current invalid-temperature
check. The intervening upstream change `cdb9bf0faa50` concerns cooling-
device binding in another function. |
| 3.4 Author | Hans de Goede is a recurring ACPI contributor, including
firmware quirks in `2fa87c71d2ad` and `7ed4e4a659d9`. The listed ACPI
thermal maintainer is Rafael J. Wysocki, who signed and committed this
patch. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:380) |
| 3.5 Prerequisites | The patch uses an existing argument, field, and
sentinel. Comparing its parent with local `HEAD` found no difference in
the affected function. It stands alone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the original by patch ID. Its
revision search found one unnumbered v1. The retrieved thread contains
the patch and Rafael’s reply accepting it for mainline. The reply
contains no requested changes, objection, or stable nomination.
[Maintainer reply](https://lore.kernel.org/linux-acpi/CAJZ5v0i2Mk4nPQ5Gv
yzUpa0MQRXtxPbHggce7hFOPTwRDKeqAQ@mail.gmail.com/) |
| 4.2 Recipients | `b4 dig -w` identified Hans de Goede, Rafael J.
Wysocki, Zhang Rui, Len Brown, and `linux-acpi`. Rafael is the listed
maintainer and Zhang the listed reviewer. Only Rafael replied in the
retrieved thread. |
| 4.3 Bug report | The author describes the `.8` readings in the
submission. An archive search for the symptom returned that message and
its reply. The affected model, number of users, and independent hardware
testing remain unverified. |
| 4.4 Series | The offset fix was submitted separately. A two-patch ACPI
`_DEP` series from the same author that day addressed thermal-device
probe ordering. It supplies no prerequisite for this arithmetic change.
[Separate series](https://lore.kernel.org/linux-
acpi/20260919124605.12429-1-johannes.goede@oss.qualcomm.com/) |
| 4.5 Stable discussion | Two targeted stable-list searches returned no
matches. No stable-specific nomination or technical objection was found
in those searches. |

### Phase 5 — Code paths

| Step | Record: |
|---|---|
| 5.1 Modified function | `acpi_thermal_guess_offset()` is the only
modified function. |
| 5.2 Callers | Its sole local caller is `acpi_thermal_probe()`. Probe
obtains the critical trip, chooses the offset, converts the trip table,
and registers the zone. [Probe call site](/home/sasha/linux-
cve/drivers/acpi/thermal.c:824) |
| 5.3 Callees | The changed function calls nothing. It tests the
critical temperature and assigns one integer field. The shared
conversion helper computes `raw × 100 − offset` in millidegrees Celsius.
[Unit helper](/home/sasha/linux-cve/include/linux/units.h:115) |
| 5.4 Reachability | An ordinary sysfs `temp` read reaches
`thermal_zone_get_temp()`, the ACPI `thermal_get_temp()` callback, and
firmware `_TMP`. The callback converts the reading with the selected
offset. The trip-point sysfs attribute exposes the stored converted
threshold. [Sysfs read](/home/sasha/linux-
cve/drivers/thermal/thermal_sysfs.c:37) · [ACPI
callback](/home/sasha/linux-cve/drivers/acpi/thermal.c:478) · [Trip
read](/home/sasha/linux-cve/drivers/thermal/thermal_sysfs.c:139) |
| 5.5 Similar patterns | A scoped search of ACPI and thermal code found
this remainder-based offset choice only in the ACPI thermal driver. The
separate ACPI thermal library also has conversion routines, but they do
not implement this heuristic. [Thermal library](/home/sasha/linux-
cve/drivers/acpi/thermal_lib.c:76) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and bug | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The local function still assigns `273200` for remainder
zero. [Local source](/home/sasha/linux-cve/drivers/acpi/thermal.c:739) |
| 6.2 Apply and build | `git apply --check --verbose` succeeded with a
three-line positional offset. No edit was needed. Kbuild compiled a
patched temporary copy into an x86-64 `thermal.o` against this
checkout’s configured headers. |
| 6.3 Equivalent fix | The local source, path-limited history search,
and ancestry check found no equivalent correction in `HEAD`. The working
copy of the driver matched `HEAD` before and after verification. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, driver-specific.
`CONFIG_ACPI_THERMAL` controls the supported ACPI thermal-zone driver
and is enabled in the local build configuration. Exposure depends on the
zone’s firmware encoding. [Kconfig](/home/sasha/linux-
cve/drivers/acpi/Kconfig:339) |
| 7.2 Activity | The latest 20 local `drivers/acpi/` commits show active
maintenance through November 2026. The latest change to this particular
file in `HEAD` was the May 2026 resource-management conversion. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users monitoring ACPI thermal zones whose firmware
uses 273.0 K and whose critical trip identifies that convention. The
retrieved evidence does not quantify that population. |
| 8.2 Trigger | Probe selects the offset from the critical trip.
Subsequent reads expose the error consistently, without a timing
dependency. An unprivileged user with ordinary sysfs access can observe
it through the mode-`0444` temperature attribute. |
| 8.3 Severity | **LOW.** The demonstrated failure is a 200 m°C
reporting error. In the tested example, the reading moves from 39.8 to
40.0 °C and the critical trip from 99.8 to 100.0 °C. Their separation is
preserved. No crash, missed shutdown, or cooling failure was
established. |
| 8.4 Risk and benefit | **Modest benefit, low regression risk.** The
patch corrects every reading from an affected zone. Besides the
ambiguity in step 2.4, one boundary matters: on a matching zone,
noncritical raw trips of 2731 or 2732 change from invalid to positive
thresholds of 0.1 or 0.2 °C. The local test confirmed that behavior.
Hardware use of those thresholds is unverified. [Trip validity
check](/home/sasha/linux-cve/drivers/acpi/thermal.c:169) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is a reported, measurable error
on existing hardware, an isolated fix, maintainer acceptance, a clean
apply and build, and direct arithmetic tests. The counterweights are the
small magnitude of the error and the heuristic’s inability to
distinguish every possible firmware encoding. Device prevalence and
physical-hardware validation remain open.

**9.2 Record:** The six requested checks give the following results.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** for the documented half-
degree-trip assumption. The patched object compiled and the extracted
old and new routines passed comparison tests. |
| 2. Real user-visible bug | **PASS**. The author reported incorrect
readings, and the local conversion reproduces the precise discrepancy. |
| 3. Important failure by severity | **FAIL** on severity alone. The
verified impact is a 0.2 °C telemetry error. |
| 4. Small and contained | **PASS**. One function, one file, +3/−1. |
| 5. No new feature or API | **PASS**. It corrects values returned
through existing interfaces. |
| 6. Applies to this tree | **PASS**. Clean apply and successful driver-
object compilation on v7.3.6. |

**9.3 Record:** The applicable stable category is a **hardware/firmware
workaround**. The local rules expressly include hardware quirks that fix
real user-visible problems.

**9.4 Record:** The correction is worthwhile for this checkout. Its
limited severity is outweighed by the verified reporting benefit and the
narrow, tested change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by a path-limited subject search. `git show -s
--format=fuller` verified the author, committer, message, and complete
trailers. |
| 2 | `git diff-tree --numstat`, `git show`, and inspection of the unit
helper and invalid sentinel verified the hunk, counts, units, and branch
behavior. |
| 3 | Targeted `git blame`, `git show`, release-tag source comparisons,
`git merge-base --is-ancestor`, and path-limited file, author, and
function history established the origin and intervening changes. |
| 4 | Ran `b4 dig -c` plain and with `-a`, `-w`, and `-m`. Direct web
retrieval failed, so I read the two-message mbox and queried the
archive’s mbox endpoint for the symptom, author’s series, and stable
discussions. Both stable queries returned “No results found.” |
| 5 | No semcode tool was available. `git grep`, `rg`, and direct source
reads traced probe, `_CRT`, `_TMP`, sysfs, trip conversion, and thermal-
core threshold comparisons. |
| 6 | Checked `git describe`, the Makefile version, `HEAD`, source
equality, ancestry, and patch applicability. Built the patched object in
`/tmp` and verified its architecture and driver symbols with `file` and
`nm`. |
| 7 | Checked `MAINTAINERS`, Kconfig, the local `.config`, and the
latest 20 path-limited subsystem and file commits. |
| 8 | Compiled the actual old and patched helper bodies into a test. Of
**1,748** accepted firmware critical values, **350** changed offset,
exactly the multiples of five. The invalid sentinel retained its
fallback. Ordinary critical-trip comparisons, the 40 °C example, and the
two near-zero trip cases passed their assertions. No hardware run was
performed. |
| 9 | Compared those findings with the checkout’s `stable-kernel-
rules.rst`, including its explicit hardware-quirk provision. |

**YES**

 drivers/acpi/thermal.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/thermal.c b/drivers/acpi/thermal.c
index dd7666c176a05..3fdc832c11a3f 100644
--- a/drivers/acpi/thermal.c
+++ b/drivers/acpi/thermal.c
@@ -738,7 +738,9 @@ static void acpi_thermal_aml_dependency_fix(struct acpi_thermal *tz)
  */
 static void acpi_thermal_guess_offset(struct acpi_thermal *tz, long crit_temp)
 {
-	if (crit_temp != THERMAL_TEMP_INVALID && crit_temp % 5 == 1)
+	if (crit_temp != THERMAL_TEMP_INVALID && crit_temp % 5 == 0)
+		tz->kelvin_offset = 273000;
+	else if (crit_temp != THERMAL_TEMP_INVALID && crit_temp % 5 == 1)
 		tz->kelvin_offset = 273100;
 	else
 		tz->kelvin_offset = 273200;
-- 
2.53.0

