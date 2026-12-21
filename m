Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874465;
	b=VnQKqDs1VLyR7iKt1td6lFZ1YptPT/knqBlDhigg8zFDcKvbe5obXVVpEvFI09wVlwdh
	 YVBG63J9scPYtR+TQLiNVESyaPvzuymgl0tzDK9YaqFMEoK9yuE4yR03iCzD76I1wQocG
	 oGPfxXBZL2ln7YombloyE81a3axDwiMQXGFDqZMPelp4fXpbRMbCSJ7QOjpU9wTkucaNd
	 lbNf+FUV9xASzGxWhBudltPjxD5h/htZBsLYb+zzTWPE/ogsLJczHg/aPN77QsypzromP
	 e284sf6jwzOOe5ZsGR3wB5ONkzL7zyB63xBIsLaSwWKDKPu3vdUU+8oCbEW8xifXj3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZJm5jwLSpl8m7qAxW893gtWBPJo9XhS4RdbOXAWMnHA=;
	b=P6cocCHz/N79jMZYw6n2wGLRMYNkgf/tGZlR/JUpHgHRit7Hqouo7IRD+w18SKNYTHnO
	 unWF8xUbVu728H3STczqGC0LoAps2n4dPU8pGb4oFe4PFnA6yxfozh6PdP52mlHmGpfRl
	 sa1QfW45bMkAQMVxrWnARiRxB3/RJ90InskIdPqbkm5gcQA+6PfpM9EzMSLZCuiIIdwwv
	 D0psv+F2T37HI0xnhcyE3eS31Oc+KaTJl3YpNqrikgjB8Zq6pVYgcY6vlPASEFOaGGbNY
	 KUnEyLkR2dMo7Y/Uaxj7ENfDHlG/L8JCFutp8qigYpB/KzOAXDzoeXQC1xcmH+mVCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mM/rzJuO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFB160A881F;
	Mon, 21 Dec 2026 17:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mM/rzJuO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E83A1F000E4;
	Mon, 21 Dec 2026 17:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874465;
	bh=ZJm5jwLSpl8m7qAxW893gtWBPJo9XhS4RdbOXAWMnHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mM/rzJuOMgv6pLK9kZNRS2ECZd3HJPjpWfSDrJ69vCZ4FEW7fAEqwaH1v9S5NLyDv
	 2OEIeccJfG7t2PdbDzgEk95Tk4IFA5vqnHPb3mSVbBSTW07Jfz3wQOy71n8fsEgHV9
	 aKNN4Rf0g5Rxv3WXtvWuiWbJJRDFf6KNGKr+vfhPLRKagXBsd+qiGstKSfYLdd2ZHg
	 9O7uJJ8nD/Y+T5uTJSCQ1vSJZNJyT5T54rus3SibfIZytSXn89mwvAQF/7o/t8yCyf
	 KDQ+hDRNiwbt7OCYANoUH1YSxNc2An8kfnXlWzUugReBL2GdRnaiPzbSzWptzBz7se
	 M2si1t8IpRsrg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qian Xiao <heyheyco@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>,
	jdelvare@suse.com,
	corbet@lwn.net,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] hwmon: (asus_wmi_sensors) Reword BIOS upgrade advice
Date: Mon, 21 Dec 2026 11:59:55 -0500
Message-ID: <20261221171316.1184659-680-sashal@kernel.org>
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

From: Qian Xiao <heyheyco@gmail.com>

[ Upstream commit 58d7d43e48044642d22c4c7afc4c5b99103dd684 ]

The Known Issues section suggests that upgrading to a BIOS with WMI
method version two or greater should rectify the problem. However, the
driver refuses to bind when the BIOS reports a version below two, so
every system using the driver already meets that condition and the
advice does not help.

Instead, suggest that upgrading to a more recent BIOS version might
help. While at it, fix a typo in the preceding sentence.

Link: https://lore.kernel.org/linux-hwmon/CAFGXJCm6ZWK0NsFhZ1_ycgYtTTT3nhqj9mose60t+Rrry1aPvw@mail.gmail.com/
Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
Link: https://patch.msgid.link/20261016163509.249020-1-heyheyco@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished the checks on the local tree (v7.3.6) and the lore thread.
Here is the full analysis.

## Phase 1: Commit message forensics

**Step 1.1 (subject).** The subsystem is `hwmon: (asus_wmi_sensors)` and
the verb is "Reword".
- Record: [hwmon/asus_wmi_sensors docs] [reword] [replace BIOS-upgrade
  advice that cannot help, and fix a typo]

**Step 1.2 (tags).**
- Two Link: tags. One points to Guenter's earlier mail that prompted the
  change; the other is patch.msgid.link
  20261016163509.249020-1-heyheyco@gmail.com.
- Suggested-by: Guenter Roeck, the hwmon maintainer.
- Signed-off-by: Qian Xiao (author) and Guenter Roeck (maintainer).
- No Fixes:, Reported-by:, Tested-by: or Cc: stable.
- Record: the maintainer suggested and applied it. No bug reports and no
  syzbot.

**Step 1.3 (body).** The Known Issues section tells users to upgrade to
a BIOS whose WMI method version is ≥ 2. The driver already refuses to
bind when the version is below 2, so every system running the driver
already meets that condition and the advice is useless. The commit
replaces it with "a more recent BIOS might help" and fixes "you
computer" to "your computer".
- Record: an inaccurate statement in the documentation. No code
  behaviour is involved, and no kernel versions are named.

**Step 1.4 (hidden fix?).** No. The patch only touches an .rst file.
- Record: this is not a hidden code fix. It is a pure documentation
  correction.

## Phase 2: Diff analysis

- **Step 2.1:** One file, `Documentation/hwmon/asus_wmi_sensors.rst`,
  with 2 lines added and 3 removed in the Known Issues paragraph.
  - Record: a single-file documentation change.
- **Step 2.2:**
  - Record: before, the text gave advice that cannot apply. After, it
    gives generic advice and the typo is fixed.
- **Step 2.3:**
  - Record: this is a documentation inaccuracy. The code has no bug
    mechanism to classify.
- **Step 2.4:**
  - Record: obviously correct, and there is zero runtime risk.

## Phase 3: Git history

- **Step 3.1:** `git blame` shows that the doc lines 75-77 and the
  driver gate at `drivers/hwmon/asus_wmi_sensors.c:630` (`if
  (sensor_data->wmi.sensor_count <= 0 || version < 2)`) both come from
  548820e21ce10 ("hwmon: (asus_wmi_sensors) Support X370 Asus WMI.",
  2021-11-16). That commit landed in the v5.17 merge window.
  - Record: the contradictory text has been present since the driver was
    added, and it is in this tree.
- **Step 3.2:**
  - Record: there is no Fixes: tag. The text effectively originates in
    548820e21ce10, which is in this tree.
- **Step 3.3:** The only commit touching this doc file in this tree is
  548820e21ce10.
  - Record: no prerequisites, standalone v2 patch.
- **Step 3.4:**
  - Record: the author is a contributor, not the maintainer. The
    maintainer suggested and applied the change.
- **Step 3.5:** The context lines in this tree match the diff exactly.
  - Record: no dependencies.

## Phase 4: Mailing list

- **Step 4.1:** I fetched the thread with `lei q -t
  m:20261016163509.249020-1-heyheyco@gmail.com`. It holds three
  messages: the [PATCH v2], a Sashiko bot review ("found no issues") and
  Guenter's "Applied."
  - Record: v2 was applied. There were no objections and no stable
    nomination.
- **Step 4.2:** Cc'd were Ed Brindley and Denis Pauk (the driver
  authors), Corbet, Shuah, Randy Dunlap, linux-hwmon, linux-doc and
  LKML.
  - Record: the right people were Cc'd.
- **Step 4.3:**
  - Record: there is no bug report. The change came out of a maintainer
    discussion.
- **Step 4.4:**
  - Record: standalone, not part of a series.
- **Step 4.5:**
  - Record: I did not search the stable list. The patch-id lookup only
    covered the submission thread.

## Phase 5: Code semantic analysis

- **Steps 5.1-5.4:**
  - Record: not applicable, since no code changes. I read
    `asus_wmi_probe()` only to confirm the commit message's claim: it
    returns -ENODEV when `version < 2`. The claim is correct.
- **Step 5.5:**
  - Record: not applicable.

## Phase 6: Local tree cross-reference

- **Step 6.1:** `git describe HEAD` gives v7.3.6. The paragraph exists
  verbatim at lines 68-78, including "leave you computer".
  - Record: the outdated text is present.
- **Step 6.2:**
  - Record: the context matches exactly, so the patch should apply
    cleanly.
- **Step 6.3:** A `git log --grep` on master for the subject found
  nothing.
  - Record: no earlier fix for this text is in the tree.

## Phase 7: Subsystem context

- **Step 7.1:**
  - Record: Documentation for one hwmon driver (ASUS WMI sensors).
    PERIPHERAL.
- **Step 7.2:**
  - Record: the file has had one commit since 2021, so it is a mature,
    low-churn file.

## Phase 8: Impact and risk

- **Step 8.1:**
  - Record: affects readers of this driver's documentation on ASUS
    boards it supports.
- **Step 8.2:**
  - Record: nothing can trigger anything, because this is documentation.
- **Step 8.3:** A user may hunt for a BIOS "method version ≥ 2" that
  they already have.
  - Record: the failure mode is misleading advice. Severity LOW.
- **Step 8.4:**
  - Record: small benefit (accurate docs), zero risk. The case rests on
    the documentation-fix exception, not on bug severity.

## Phase 9: Synthesis

**For backporting:**
- It corrects a factually wrong statement in the user-facing
  documentation.
- The wrong statement contradicts the driver's own probe check, which I
  verified at line 630.
- The maintainer suggested it.
- It has zero runtime risk and applies cleanly to v7.3.6.
- Documentation fixes are an explicit stable exception category.

**Against backporting:**
- No functional bug, crash or user report.
- The impact is cosmetic or advisory.

**Unresolved:**
- No stable-list discussion was checked.
- The upstream SHA is not in the local master yet, so I could not run
  `b4 dig` on the commit itself and used the message-id instead.

**Stable rules checklist:**
1. Obviously correct: PASS (a two-line text change, matching the code).
2. Real issue: PASS, marginally. The documentation contradicts the code.
3. Important: FAIL on severity, but the documentation exception covers
   it.
4. Small: PASS (+2/−3 lines).
5. No new features: PASS.
6. Applies to this tree: PASS (the context matches verbatim).

**Exception category:** documentation fix (incorrect documentation plus
a typo).

**Decision.** The commit fixes documentation that gives advice the
driver's own probe check makes pointless, plus a typo. It cannot cause a
regression and applies cleanly to this tree. It is not an important
functional fix, but the stable rules allow documentation corrections,
and here the text is actually wrong rather than just stylistically weak.
On balance it is acceptable for this tree.

## Verification

- [Phase 1] Parsed the tags. Suggested-by and SoB are from Guenter Roeck
  (the maintainer). There are two Link: tags and no Reported-by or
  Fixes.
- [Phase 2] The diff is one .rst file, +2/−3 lines, inside the Known
  Issues paragraph.
- [Phase 3] `git blame`: doc lines 75-77 and the driver line 630 version
  gate both come from 548820e21ce10 (2021-11-16). `git describe
  --contains` places it in the v5.17 merge window.
- [Phase 3] `git log -- Documentation/hwmon/asus_wmi_sensors.rst` lists
  only 548820e21ce10, so there are no prerequisites.
- [Phase 4] `lei q` on the patch message-id found three messages: [PATCH
  v2], a Sashiko "no issues" review, and Guenter's "Applied." There were
  no NAKs and no Cc: stable suggestion.
- [Phase 5] I read `asus_wmi_probe()` (lines 620-636). It returns
  -ENODEV with "version: %u ... is unsupported" when `version < 2`,
  which confirms the commit message.
- [Phase 6] `git describe HEAD` gives v7.3.6. Lines 68-78 of the doc
  match the diff's pre-image exactly, including the "you computer" typo.
- [Phase 6] The upstream commit is not found on the local master by
  subject grep, so I could not run `b4 dig -c`.
- UNVERIFIED: any stable-list discussion of this patch (not searched).

**YES**

 Documentation/hwmon/asus_wmi_sensors.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/asus_wmi_sensors.rst b/Documentation/hwmon/asus_wmi_sensors.rst
index 8f2096cf51837..741111c9d86c7 100644
--- a/Documentation/hwmon/asus_wmi_sensors.rst
+++ b/Documentation/hwmon/asus_wmi_sensors.rst
@@ -72,7 +72,6 @@ Known Issues:
    X470 Pro seems particularly bad for this. The more frequently the WMI
    interface is polled the greater the potential for this to happen. Until you
    have subjected your computer to an extended soak test while polling the
-   sensors frequently, don't leave you computer unattended. Upgrading to new
-   BIOS version with method version greater than or equal to two should
-   rectify the issue.
+   sensors frequently, don't leave your computer unattended. Upgrading to a
+   more recent BIOS version might help.
  * A few boards report 12v voltages to be ~10v.
-- 
2.53.0

