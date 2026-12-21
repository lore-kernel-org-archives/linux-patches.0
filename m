Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873984;
	b=nZZmOIC5gZ11XgQ79zmj3LqVSIMaQ49ZMdyxfM4qP/p4+Jwb1qEQay1rHdMO6Gjak98/
	 oHXBQxykHlCVHqv1sXcT+1sEMXMEQ6rZ09MR3SXcUdgOkn74Pv7Y/tzrOb+de67AhaC6C
	 Rb7iduo7BJa9rZzklBEZ/q+5NY8Avem5OZeRFksrTM9lxJonr9bp4cXFQQepIvVXNIW7W
	 rqVzqCZVv7CbKiFfhYYXEV4JQXPLneYXTWuYWCby5xF/Edq4z/yKyjfwiZXrpAkyxTfRh
	 E56GoLec5uGp7wt+5FqqwythwRZY3x1aHjNnn6KTbGfb/J6vJs5AXOd5l93x33dKIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EYlwnotWesQytmZXJrezT+DGrSSFxkajRRnnWG8P/Nk=;
	b=gLnQsjmArJUQseIopBL3fKGh8esoeTi63V9PdosuumJfBFPzrpT5ddYgR3bQTy/bFaUy
	 QLpBHI0M9bS/V07v6kOjvB9LFSGXI36+rMkJ6Fjw0xZ0J96rNJoEfX3lLsK6kWEoxKvEL
	 QsvqZfPbe4EHG6mF5jbJXO2g02/TyBBqlrBmujCKwsJMbDWv5cylWb40xZmsVldABsc6j
	 CaHJS4MmK01Fx0jrK0Bk1+XicC80D007Dld4JIJ9My2FF3KK5OrLTNozK1z5DX2yW5jqN
	 3ES6oX+h47eUnxuQS+0e0W2RdPajXBdoSKO7RjkQItv236pc/JAlWkZOxnXs9N8PSGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggASq9xE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D168A606AF0C;
	Mon, 21 Dec 2026 17:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggASq9xE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEC11F000D9;
	Mon, 21 Dec 2026 17:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873984;
	bh=EYlwnotWesQytmZXJrezT+DGrSSFxkajRRnnWG8P/Nk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ggASq9xEw6lrrrRTG6azi7YK1B08bhO879b+jN7M3l+4Ab0A1NQvT2Zfop08+LxE9
	 FGxSidqHFb1VbKjFTEBGUUK3Ba8/s3PxHtFTWgfpNTRDR3wH30A10iHt5zH+x2LLkx
	 31Y9QvD4xHvxpeQP2i6T74B2VgS5KGlPPjOkldSVntjOy0I9xDlc8KfidpJxlXZZZA
	 SU61Xr37grw6Ttp7M9OB9RQymBwZv9qoj+CQDEE3WWZBRApHwQ798aFFI2UWxHNEMz
	 aTsQ38UhluR/qUhgDv4vLe3TH9DxEGQuhAttDmjBn6wBnhU/9s1u2ikEvuyd7auQSg
	 waRvhP9URK+9A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] power: supply: Fix power limit documentation
Date: Mon, 21 Dec 2026 11:55:34 -0500
Message-ID: <20261221171316.1184659-419-sashal@kernel.org>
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

From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>

[ Upstream commit 23a00d8fb0452a4b182f4fea01e244f47758f4ee ]

The documentation for the input current and voltage limits recommends
using those properties for problems that can be solved using a power
limit. This contradicts the recommendation to prefer input_power_limit
for such cases.

Similarly, the input_power_limit documentation recommends using the
current or voltage limits for problems that can be solved with a power
limit, which conveys the opposite of the intended meaning.

Fix the wording to clarify that input_power_limit should be preferred
whenever a power limit can address the problem, while current or
voltage limits should be used when it cannot.

Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Link: https://patch.msgid.link/20260821153949.2914201-1-daniel.lezcano@oss.qualcomm.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `23a00d8fb045` to the checked-out v7.3.6 tree.** Its ABI
documentation tells readers to prefer `input_power_limit`, then directs
them to current or voltage limits in the very cases where a power limit
works. The patch corrects all three descriptions. It applies cleanly,
and I verified that the resulting entries match upstream byte for byte.
[Local ABI documentation](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-class-power:595)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `power: supply`. Action `Fix`. The stated
intent is to correct the guidance for choosing an input limit. |
| 1.2 Tags | `Signed-off-by: Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com>`, `Link:` to the original submission,
and `Signed-off-by: Sebastian Reichel
<sebastian.reichel@collabora.com>`. These are the complete commit
trailers. [Original submission](https://patch.msgid.link/20260821153949.
2914201-1-daniel.lezcano@oss.qualcomm.com) |
| 1.3 Body | The author identifies a missing negation in all three
descriptions. The symptom is contradictory advice to readers. The
message identifies neither an affected release nor a runtime incident. |
| 1.4 Hidden fix | The subject describes the fix directly. The missing
word reverses the criterion for choosing a control. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/ABI/testing/sysfs-class-
power`, with 5 lines added and 5 removed across three hunks. The word
diff consists of three insertions of `not`. |
| 2.2 Before and after | **Current:** the fallback changes from problems
a power limit *can* solve to those it *cannot* solve. **Voltage:** the
same correction applies to the voltage fallback. **Power:** its own
entry now reserves current or voltage limits for problems a power limit
cannot solve. |
| 2.3 Mechanism | This is a logic error in user-facing prose. The old
condition contradicts the preference stated in the same entries. |
| 2.4 Quality | Each hunk corrects one occurrence of the same error. The
patch touches only description text, so its scope and regression risk
are both small. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All five affected local lines trace to `a4496d52b343`,
*power: supply: add input power and voltage limit properties*. It first
appeared in the v5.3 release cycle and is an ancestor of local `HEAD`. |
| 3.2 Origin | The candidate has no `Fixes:` trailer. Blame identified
the introducing commit independently. Its message explains the
distinction: power is the usual thermal-management constraint, while
voltage itself matters on some regulators. Its diff introduced all three
contradictory passages. |
| 3.3 File history | Nearby upstream edits documented `load_switch` and
revised the `Long Life` description. Local history includes changes to
battery chemistry and USB types. These edits concern other entries. |
| 3.4 Author | The path-limited author history shows an earlier driver
change by Daniel Lezcano, `3d4e1bad7804b`, involving thermal-zone
access. The listed power-supply maintainer is Sebastian Reichel, who
reviewed this correction. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:21775) |
| 3.5 Prerequisites | The patch needs only the three existing
descriptions. The local applicability test confirmed it stands alone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the submission by exact patch ID and
found one revision, v1. Reichel wrote “Patch LGTM.” His only question
concerned Lezcano signing twice with different addresses. Lezcano
confirmed the duplicate was accidental. The thread contained no
technical objection or stable nomination. [Maintainer
review](https://lore.kernel.org/all/aqHQPhfxUkJlQJmv@venus/) · [Author’s
reply](https://lore.kernel.org/all/b84c1dac-3774-4d17-a1cd-
90323c7faced@oss.qualcomm.com/) |
| 4.2 Recipients | `b4 dig -w` identified Reichel, Lezcano at both
addresses, `linux-pm`, and `linux-kernel`. Reichel’s reply verifies that
the maintainer reviewed the wording. |
| 4.3 Bug report | The commit link leads to the submission. The four-
message thread documents the contradiction and gives no field incident
or affected-user count. [Original thread](https://lore.kernel.org/all/20
260821153949.2914201-1-daniel.lezcano@oss.qualcomm.com/) |
| 4.4 Series | The maintainer’s closing message identifies the patch as
`1/1` and gives the exact candidate SHA. [Maintainer follow-up](https://
lore.kernel.org/all/179113599813.190565.1879048790781384569.b4-ty@b4/) |
| 4.5 Stable discussion | Searches of the stable archive by subject and
by the distinctive erroneous wording both returned “No results found.” |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies three ABI descriptions and zero
functions. |
| 5.2 Callers | Inapplicable to description text. |
| 5.3 Callees | Inapplicable for the same reason. |
| 5.4 Reachability | A reader encounters the defect when consulting the
ABI. All three named properties exist in the local power-supply sysfs
attribute table. [Attribute definitions](/home/sasha/linux-
cve/drivers/power/supply/power_supply_sysfs.c:197) |
| 5.5 Similar patterns | A search of the ABI file and
`Documentation/power` found the reversed recommendation in precisely the
three entries covered by the patch. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | Local `HEAD` is `1a0388846138`, tagged `v7.3.6`. The
incorrect advice is present at lines 603–604, 621–622, and 636.
[Current](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-
power:603) · [Voltage](/home/sasha/linux-
cve/Documentation/ABI/testing/sysfs-class-power:621) ·
[Power](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-
power:636) |
| 6.2 Application | `git apply --check --verbose` accepted all three
hunks at a 29-line offset. I also applied the patch to a temporary copy
of the local file and compared each complete corrected entry with
upstream. All three matched exactly. |
| 6.3 Equivalent fix | The local entries still contain the original
error. The path-limited history search found the introducing commit and
no equivalent correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — the file documents the power-supply
class ABI. This particular defect affects guidance for three charging
controls. |
| 7.2 Activity | The last 20 local commits under `drivers/power/supply/`
include recent charger, battery-reporting, and error-handling fixes.
Blame establishes that the wording itself dates to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers choosing among input power, current, and
voltage limits for a power supply. |
| 8.2 Trigger | Consulting the affected descriptions exposes the
contradiction. Reading it requires no privileged operation or particular
timing. How often anyone acted on the advice is unverified. |
| 8.3 Severity | **LOW.** The demonstrated failure is incorrect
configuration guidance. The submission and discussion document no crash,
corruption, or hardware failure attributable to it. |
| 8.4 Trade-off | **Modest benefit, negligible regression risk.** Stable
users gain a consistent rule for choosing an existing control. The
entire semantic change is three words in the ABI reference. |

### Phase 9 — Synthesis

**9.1 Record:** The local defect, the original design rationale,
maintainer review, and clean application favor backporting. The limiting
factor is severity. Downstream misconfiguration and its frequency are
unverified and carry no weight in the verdict.

**9.2 Record:** The six requested criteria evaluate as follows. The
local stable rules distinguish changes with concrete user benefit from
trivial edits. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The new condition matches the
introducing commit’s rationale. All three corrected local entries passed
comparison with upstream. |
| Fixes a real user-facing bug | PASS | The published instructions give
conflicting directions for the same choice. |
| Fixes a serious runtime issue | FAIL | The verified impact is low-
severity documentation error. |
| Small and contained | PASS | One documentation file, `+5/−5`, three
inserted words. |
| Introduces no feature or API | PASS | Only the descriptions of
existing properties change. |
| Applies to this tree | PASS | All three hunks applied without
adjustment. |

**9.3 Record:** The requested documentation-fix exception applies.
Correcting the condition changes which control the reference advises
readers to use.

**9.4 Record:** Backport the standalone correction to v7.3.6. Its user
benefit is directly visible in this checkout, and the verified patch
requires no adaptation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, `HEAD` SHA, and
Makefile version. The matching project had no memory index. A path-
limited search on local `master` returned no match. The same search on
`v7.4-rc1` located the candidate. `git show` and trailer parsing
verified the subject, body, authorship, and all three trailers. |
| 2 | Inspected the parent and resulting ABI entries, three-hunk diff,
`--numstat`, and word diff. `git show --check` passed. |
| 3 | Blamed all five local lines and read the introducing commit and
diff. Ancestry checks placed it outside v5.2 and in v5.3-rc1, v5.3, and
local `HEAD`. Reviewed path-limited file, author, and property history
and checked `MAINTAINERS`. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes and
read all four messages. The web reader failed to open lore directly.
Direct HTTP retrieval succeeded, including the linked submission and the
archive searches. Both stable searches explicitly reported zero matches.
A control search verified the archive was responding. |
| 5 | Semcode was unavailable. Used the diff and `git grep` to check
modified functions, property enums, sysfs attributes, and occurrences of
the erroneous wording. |
| 6 | Inspected numbered local entries, file history, differences from
the upstream parent, and candidate ancestry. Ran the clean-apply check
and isolated application. An initial word-comparison script mishandled
punctuation. A corrected token diff verified exactly three insertions of
`not`, and all three byte comparisons passed. The checkout file has no
diff from `HEAD`. |
| 7 | Checked the maintainer entry and the latest 20 local power-supply
driver commits to establish ownership and activity. |
| 8 | Assessed audience, trigger, severity, and risk against the local
descriptions, full patch, and retrieved discussion. **Unverified:**
downstream incidents and affected-user count. |
| 9 | Read the checkout’s stable rules, verified candidate ancestry in
`origin/master`, and applied the requested documentation exception to
the verified local change. |

**YES**

 Documentation/ABI/testing/sysfs-class-power | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-power b/Documentation/ABI/testing/sysfs-class-power
index 5641f1fd5fd6f..f73c50a019318 100644
--- a/Documentation/ABI/testing/sysfs-class-power
+++ b/Documentation/ABI/testing/sysfs-class-power
@@ -600,8 +600,8 @@ Description:
 		supply. Normally this is configured based on the type of
 		connection made (e.g. A configured SDP should output a maximum
 		of 500mA so the input current limit is set to the same value).
-		Use preferably input_power_limit, and for problems that can be
-		solved using power limit use input_current_limit.
+		Use preferably input_power_limit, and for problems that can not
+		be solved using power limit use input_current_limit.
 
 		Access: Read, Write
 
@@ -618,8 +618,8 @@ Description:
 		input power to 5V when the screen is on to meet Google's skin
 		temperature targets). Note that this feature should not be
 		used for safety critical things.
-		Use preferably input_power_limit, and for problems that can be
-		solved using power limit use input_voltage_limit.
+		Use preferably input_power_limit, and for problems that can not
+		be solved using power limit use input_voltage_limit.
 
 		Access: Read, Write
 
@@ -633,7 +633,7 @@ Description:
 		in the supply. Normally this is configured based on
 		system-level knowledge or user input. Use preferably this
 		feature to limit the incoming power and use current/voltage
-		limit only for problems that can be solved using power limit.
+		limit only for problems that can not be solved using power limit.
 
 		Access: Read, Write
 
-- 
2.53.0

