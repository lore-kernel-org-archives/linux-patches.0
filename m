Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874564;
	b=ZA7v784jRS7jM0OHTmf/+11Nb1E3/T+wsfm5liDPdZbf2++un8BBuOxLthatn33t/Z+A
	 WLDnJY4byrqRprToHe75+SVIQPE++f0pvYKSnKM+VttTIP7zRJTWtmegFhYKTktPjjzy6
	 ZIJ6HnDBLsK7pW7nW1swu2JwliB6Wx+Xxt5qbKIoL4u6MILUl33/kZ/jjVE94J9FiF7HV
	 iudwKJDL4mbOS/+HA/p8JzENu3m55FSplnZqnjLDsyJedF8xncJYviKI9By6DlQbVWzEo
	 9lzIGG+C9WTBNCsfP3GRElk0zxGYLvehmFGRSFHI5RAueXdmbkrhSOW6JYRr3bHMGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=eIEd4gEMwV9Abvgx86ThnzkZqAtKqcIGXagIkwKYZIU=;
	b=czz055pMBOYcQF6spUAtKk5szxG8fobKdj0Zi9q+EBxmSHxEcpoJOZ8AzDhgtCBaEoHd
	 +kCHXyqIajiqi3THrVLJu4mk5XrlTQEW6ujf0oDAy6s0mkNDSd+sRZrClDu9k1+3Gyo1h
	 oQcm9qm3oMvTnMf/5oLdqsnmUdgvBQOrB8OEXvQzDVhbbXSNSIYokLCWrRYnGSZKmyxUK
	 Ru5hGjmpbj+uoSpPkRX+ataQOJPbi2/Y97lIfR9xCFIsgK6u/wuYxGZnbQwRnajqSvFml
	 uTPjN0XUc2ZxH1j1y/3U5+J8rs8iRWm3hWN/OdeImvVnm8ZjzOllnintkD9+yNOKHgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot29I7ZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CFF612BB88;
	Mon, 21 Dec 2026 17:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot29I7ZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468A71F000DB;
	Mon, 21 Dec 2026 17:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874564;
	bh=eIEd4gEMwV9Abvgx86ThnzkZqAtKqcIGXagIkwKYZIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ot29I7ZR/MOU4ECUoq4BlVsN6/7T6cYfsNPdWNkJkPy4izeSKCy99j6SVBmDNofCL
	 ppTqZdXRy+3B8Bo5owXqW5CSzeWx16cX1CMr3e/iVj/BmPj+r3eB3shtKTzRcYjftF
	 LSNSSPfLaCoyAIMV22aDJXzQN+84XuTm5FOHPAgcUhU/lPjdObwzoo+AybpXc+dhzD
	 L7XcjeAuAuyRIy3rQBslzkViCbGVYBny0TX52l0m5B7ldOKy0P57RqLiaZ7C/ELHmN
	 6+2uzph/bc8VDkQpR6cIBx+temDtJnDvfRBEkf8UDooI6hrJKCQN/eGp0BeBxU/5rc
	 Wd7O+bY6bj15A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	len.brown@intel.com,
	pavel@ucw.cz,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: power: supply: fix power_supply_class.rst status, health and time_to
Date: Mon, 21 Dec 2026 12:00:53 -0500
Message-ID: <20261221171316.1184659-738-sashal@kernel.org>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit 420a1e2763b5df3ed90f92d97cf30fe43822bba8 ]

Correct STATUS/HEALTH references to POWER_SUPPLY_* enums in
include/linux/power_supply.h instead of the nonexistent battery.h
macros. Document TIME_TO_{EMPTY,FULL}_{NOW,AVG}, fix the "operatable"
typo, and note that MODEL_NAME and MANUFACTURER already exist.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Link: https://patch.msgid.link/20260831155339.181487-4-ivanrwcm25@gmail.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the documentation fix to v7.3.6 with one sentence adjusted.**
The checked-out guide points readers to the wrong header and gives
incomplete names for four existing battery properties. The upstream
patch corrects those errors, but introduces two warnings that fail a
strict Sphinx build. I verified a backport that fixes the markup and
describes the averaged estimate without promising a fixed averaging
period. It applies cleanly and builds without warnings. [Tested v7.3.6
patch](/tmp/power-supply-doc-review.hkSH8yon/power-supply-
class-v7.3.6.patch)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** A path-limited subject search found upstream commit
  `420a1e2763b5d`. The subsystem is `docs: power: supply:`, the verb is
  `fix`, and the stated intent is to correct the power-supply class
  guide.
- **1.2 Record:** `git show` found three trailers, in order: `Signed-
  off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>`, the `Link`
  below, and `Signed-off-by: Sebastian Reichel
  <sebastian.reichel@collabora.com>`. There are no `Fixes`, `Reported-
  by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers.
  [Commit’s Link trailer](https://patch.msgid.link/20260831155339.181487
  -4-ivanrwcm25@gmail.com)
- **1.3 Record:** The body identifies stale enum references, incomplete
  time-property names, a temperature spelling error, and outdated advice
  about model and manufacturer properties. It gives no affected version,
  runtime symptom, or user report.
- **1.4 Record:** The subject and diff agree that this is an explicit
  documentation fix. The diff contains no executable changes.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat --patch` found one file, 11
  insertions, 12 deletions, and no functions changed. [Power-supply
  class guide](/home/sasha/linux-
  cve/Documentation/power/power_supply_class.rst:82)
- **2.2 Record:** The status hunk changes `BATTERY_STATUS_*` to
  `POWER_SUPPLY_STATUS_*` and names the correct header. The health hunk
  corrects the header and grammar. The temperature/time hunk fixes both
  spellings and names the `_NOW` and `_AVG` forms of both estimates. The
  Q&A hunk deletes the obsolete future-properties list. Unlike the
  posted patch, the committed diff adds no affirmative sentence about
  `MODEL_NAME` or `MANUFACTURER`. [Posted
  patch](https://lkml.iu.edu/2608.3/14876.html)
- **2.3 Record:** This is a mismatch between the guide and the
  implemented interface. The local header defines the status and health
  enums, all four time properties, and both identity properties. The
  sysfs table contains the corresponding entries. [Enums and
  properties](/home/sasha/linux-cve/include/linux/power_supply.h:37) ·
  [Sysfs attributes](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:219)
- **2.4 Record:** Docutils parsed the original page without warnings.
  The candidate produced two unmatched-emphasis warnings at line 211
  because `*_NOW` and `*_AVG` begin with bare asterisks. A one-page HTML
  build with the checkout’s Sphinx configuration and `-W` confirmed the
  regression. Rendering the suffixes as inline literals cleared both
  warnings.

### Phase 3 — Git history and prerequisites

- **3.1 Record:** `git blame` traced the current lines through the ReST
  conversion `151f4e2bdc7a0`. Blaming the preceding `.txt` file traced
  the header references, time headings, and Q&A list to `4a11b59d82836`,
  first released in v2.6.23. The temperature typo came from
  `6bb1d272d7c9f`, first released in v3.17. Adjacent release-tag
  ancestry checks established both boundaries. Both commits are
  ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspecting the
  header in `4a11b59d82836` confirmed that the enum names, four suffixed
  time properties, model, and manufacturer already existed when the
  original guide appeared.
- **3.3 Record:** The path-limited file log shows that `06b54f2d741b6`
  cleaned up the guide in 2025 and left the errors in place. The
  candidate belongs to a series, but its file changes stand alone.
- **3.4 Record:** The author’s path-limited history includes
  `2648e3d4ca080` on OCV allocation errors and `c996fa11ce861` on hwmon
  rollback. `MAINTAINERS` identifies committer Sebastian Reichel as the
  power-supply maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:21775)
- **3.5 Record:** The candidate changes no function or data structure.
  File history, inspection of the sibling patches, and a successful
  standalone `git apply --check` on v7.3.6 establish that it needs no
  prerequisite.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c 420a1e2763b5d` located v1 patch 3/5 through
  its message ID. `b4 dig -a` and a separate `lei` subject search found
  only v1. Reichel’s upstream acknowledgment identifies the exact
  commit. The retrieved thread contains no objection or stable
  nomination for patch 3. [Submission](https://lore.kernel.org/all/20260
  831155339.181487-4-ivanrwcm25@gmail.com/) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/10/04/841)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that the
  patch went to Reichel, with Rafael J. Wysocki, `linux-pm`, and `linux-
  kernel` copied. The cover letter reports a power-supply object build
  and checkpatch run. It reports no documentation build. [Series cover
  letter](https://lists.openwall.net/linux-kernel/2026/08/31/2785)
- **4.3 Record:** The commit link leads to the submission. A separate
  archive search found an October 5 kernel test robot report naming this
  exact SHA and reporting the same two new warnings at line 211. The
  report concerns a defect **introduced by the candidate**. No affected-
  reader count was established for the original documentation errors.
  [Kernel test robot report](https://lore.kernel.org/oe-kbuild-
  all/202610050416.L69x2Wpo-lkp@intel.com/)
- **4.4 Record:** `b4 dig -m` and `lei` retrieved the series. The other
  patches cover OCV error handling, hwmon rollback, supply-type ABI
  text, and indentation. The maintainer’s request about deprecated USB
  types concerned patch 4/5. [Series thread](https://lore.kernel.org/all
  /20260831155339.181487-1-ivanrwcm25@gmail.com/)
- **4.5 Record:** Targeted `lei` queries of the stable archive returned
  no matching discussion. Direct web fetches of lore failed, and `b4`
  reported search-server errors before resolving the message ID. The
  retrieved mailboxes verified the submission and robot report.
  Discussions outside the search results remain unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No functions are modified or added. Semcode was
  unavailable, so I checked the diff, header, sysfs table, and drivers
  directly.
- **5.2 Record:** There are no callers of changed code. For the
  interface described, `power_supply_init_attrs()` assigns the sysfs
  show callback, and `power_supply_attr_is_visible()` checks which
  properties a supply supports. [Attribute
  registration](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:507) · [Visibility
  check](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:464)
- **5.3 Record:** The existing read path runs from
  `power_supply_show_property()` through
  `power_supply_format_property()` to `power_supply_get_property()`. The
  SBS driver maps time estimates to device registers and converts
  minutes to seconds. [Read path](/home/sasha/linux-
  cve/drivers/power/supply/power_supply_sysfs.c:356) · [SBS time
  conversion](/home/sasha/linux-cve/drivers/power/supply/sbs-
  battery.c:757)
- **5.4 Record:** Userspace can read the supported attributes. The
  documentation error is encountered when someone consults the guide.
  Reading a battery property does not execute any changed code.
- **5.5 Record:** A scoped search located the stale headings in this
  guide. The guide already defines the `_NOW` and `_AVG` suffixes. The
  PMU driver illustrates why the new fixed-period wording is too strong:
  it exports `time_remaining`, which its backend derives from charge and
  reported amperage without specifying an averaging interval. [Suffix
  definitions](/home/sasha/linux-
  cve/Documentation/power/power_supply_class.rst:74) · [PMU
  property](/home/sasha/linux-
  cve/drivers/power/supply/pmu_battery.c:116) · [Time
  calculation](/home/sasha/linux-cve/drivers/macintosh/via-pmu.c:822)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`; the Makefile independently gives 7.3.6. Inspection
  confirmed every affected passage in this checkout. [Local kernel
  version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** The local document and the upstream parent have the
  identical blob `6d11f8c594a0b`. Both the upstream diff and the
  adjusted patch pass `git apply --check`. I applied the adjusted patch
  to a temporary copy and verified that the result was byte-identical to
  the page that passed Sphinx `-W`. The checkout was left untouched.
- **6.3 Record:** The local file history and old text show that no
  equivalent correction is present. The inspected `origin/master` and
  `linux-next/master` histories for this file showed no later markup
  repair.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, power-supply class documentation. The
  guide describes the shared driver and sysfs interface and is included
  in the power documentation index. [Power documentation
  index](/home/sasha/linux-cve/Documentation/power/index.rst:19)
- **7.2 Record:** The latest 20 local commits under
  `drivers/power/supply/` include active driver fixes. The guide itself
  changes infrequently, with five entries in its local `.rst` path
  history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers implementing or
  inspecting power-supply properties. A verified example of the impact
  is that the guide directs a driver author looking for charging-state
  constants to the wrong header.
- **8.2 Record:** Consulting the guide requires no special hardware,
  privileges, or timing. A documentation build with warnings treated as
  errors triggers the candidate’s separate markup failure. The frequency
  of reader confusion is unverified.
- **8.3 Record:** **LOW severity** for the original defect. It gives
  readers incorrect interface guidance. For the regression, the strict
  one-page build exited `0` before the patch and `1` with the candidate.
- **8.4 Record:** The benefit is accurate names for an existing
  interface. Runtime regression risk is negligible because only prose
  changes. The adjusted backport has the same `+11/−12` scope and
  restored the strict build to exit `0`.

### Phase 9 — Stable rules and decision

- **9.1 Record:** The case for inclusion is the verified mismatch, exact
  local applicability, and small correction. The evidence against taking
  the exact upstream text is the reproduced build regression and the
  unsupported fixed-period wording. The adjusted sentence resolves both.
  Testing covered the affected page. A full documentation build and the
  number of affected readers remain unverified. The initial isolated
  Sphinx run failed during setup because its temporary path lacked a
  `Documentation` directory. The reported before-and-after results come
  from rerunning all variants with that layout corrected.
- **9.2 Record:** The six criteria below distinguish the upstream
  candidate from the verified adjustment where their results differ.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **FAIL** for the upstream text | Two
new strict-build warnings. The adjusted backport passed the same test. |
| Fixes a real user-facing bug | **PASS** | The guide names the wrong
header and incomplete properties. |
| Fixes a serious operational issue | **FAIL** | The original defect
affects documentation accuracy. |
| Small and contained | **PASS** | One `.rst` file, 11 insertions and 12
deletions. |
| No new feature or API | **PASS** | The header and sysfs implementation
already provide the properties. |
| Applies to this tree | **PASS** | Exact preimage and successful
application checks on v7.3.6. |

- **9.3 Record:** The documentation-correction exception applies.
  Correcting enum references and property names gives readers a concrete
  benefit beyond the spelling change.
- **9.4 Record:** Backport the fix to v7.3.6 using the tested sentence
  adjustment. It preserves the substantive corrections, introduces no
  dependency, and keeps the page warning-free.

**YES**

 Documentation/power/power_supply_class.rst | 23 +++++++++++-----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/Documentation/power/power_supply_class.rst b/Documentation/power/power_supply_class.rst
index 6d11f8c594a0b..0072b41d4d452 100644
--- a/Documentation/power/power_supply_class.rst
+++ b/Documentation/power/power_supply_class.rst
@@ -82,7 +82,8 @@ _NOW
 STATUS
   this attribute represents operating status (charging, full,
   discharging (i.e., powering a load), etc.). This corresponds to
-  `BATTERY_STATUS_*` values, as defined in battery.h.
+  `POWER_SUPPLY_STATUS_*` values, as defined in
+  include/linux/power_supply.h.
 
 CHARGE_TYPE
   batteries can typically charge at different rates.
@@ -95,8 +96,8 @@ AUTHENTIC
   to the platform is authentic(1) or non-authentic(0).
 
 HEALTH
-  represents health of the battery. Values corresponds to
-  POWER_SUPPLY_HEALTH_*, defined in battery.h.
+  represents health of the battery. Values correspond to
+  POWER_SUPPLY_HEALTH_*, defined in include/linux/power_supply.h.
 
 VOLTAGE_OCV
   open circuit voltage of the battery.
@@ -202,16 +203,17 @@ TEMP_AMBIENT_ALERT_MIN
 TEMP_AMBIENT_ALERT_MAX
   maximum ambient temperature alert.
 TEMP_MIN
-  minimum operatable temperature
+  minimum operable temperature
 TEMP_MAX
-  maximum operatable temperature
+  maximum operable temperature
 
-TIME_TO_EMPTY
+TIME_TO_EMPTY_NOW, TIME_TO_EMPTY_AVG
   seconds left for battery to be considered empty
-  (i.e., while battery powers a load)
-TIME_TO_FULL
+  (i.e., while battery powers a load). *_NOW is a
+  momentary reading; *_AVG is averaged over a fixed period.
+TIME_TO_FULL_NOW, TIME_TO_FULL_AVG
   seconds left for battery to be considered full
-  (i.e., while battery is charging)
+  (i.e., while battery is charging). Same now/avg distinction.
 
 
 Battery <-> external power supply interaction
@@ -253,9 +255,6 @@ A:
    The attributes available currently are the ones currently provided by the
    drivers written.
 
-   Good candidates to add in future: model/part#, cycle_time, manufacturer,
-   etc.
-
 
 Q:
    I have some very specific attribute (e.g., battery color). Should I add
-- 
2.53.0

