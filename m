Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873481;
	b=Ur7eY8baPoLx2Nl+uXh7nVMXCBYdQQPx6dGqX/QtHvHx/LKF7HUbR6V/Gext+Q0O8oSX
	 GypqKBkBhiyKb4rQbeDderBtctTn6hf+RcPitd2OgnM6pil90Y22njm0IcMenHSTR04lA
	 27oA4qOG2W6gyS+q3/sJ16fO89BS+blr6/UhgRFnM2qWz+7YvZoopLqVH12noU81+ukKX
	 b/2F4oXlP/YeTt0XtGRLqqakjcRt6/tj92UsGiYsuNV45eVb8y2Not/ndn0KpFzchQbJH
	 EpIcv04uMaz3kelbKlmQeP5ec4uGVQ5tM+canvaPtcFXHCg25E3Z7KDDTGBIUy+10oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Q+DydijRuO+NiEoP17RTZ7jEQSLdIykMqYWq7hQckHE=;
	b=AoR4vgqoVHQFTWsld2g3D7HSe0e3ojOt+P5BdUlvfxDEbVVCgpDFVftqe11TqCGsfv13
	 fwh4zmIndLZYkjBolP+Wr7yBhCC7wwSf3wsQo4/NnEyZe9S3hW42Qws+7ByvsfvbK6/KT
	 9egBjc2iwe/jCxOPFw9C2V91S367b7bruNj5Bz//azBfPf2Ir5juQMd3GujeoAuO5yEej
	 H89GcIPC3Ewbl3byPB/zFY8z0PqcIw13MgpNvAJCMHgUdJfm2fISHc4fZPZRUvDFBmij2
	 biZzzZ2NEHJlezs+9LUAHc6YtXUKVF/xyxt+6MLgRoTz0/in1dqPplFSHkzUTo+uYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh6cUiVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD266072A36;
	Mon, 21 Dec 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh6cUiVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92DD1F000E4;
	Mon, 21 Dec 2026 17:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873481;
	bh=Q+DydijRuO+NiEoP17RTZ7jEQSLdIykMqYWq7hQckHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xh6cUiVTwTjlIKXMcOXnUaqNC/J6VXm6ttph0owkqOQAW3PgEKRnq1C/NQrJRAhnm
	 Ptu3XY4TZW3zx1iKmQukpba4zoGc8gaRA2uAToMzgu/lT0eak11MI7ZvGuYitY/B7x
	 oUg2fG7nczAsfYzh78EzIsbZd1TruYwUjPWwzdwu0wcpaqgsOl4vu8iQrAFV02lfVM
	 EhNdCXabRWU/eXeZPV9oOV8a8C+KrSDMUP2AXWjMvxRizPRXleAYpkX+7MlrFuGEiv
	 /kKu8H4UcVOPWqOvkpnDLXg27nXUZoJnWSKkm75w293Dv2pj9EuaeTLPqxiIwdk5Ga
	 H/oCy62Iz4CVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chen-Yu Yeh <chenyou910331@gmail.com>,
	Weijie Yuan <wy@wyuan.org>,
	Alex Shi <alexs@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	src.res@email.cn,
	corbet@lwn.net,
	linux-doc-tw-discuss@lists.sourceforge.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in code-of-conduct-interpretation.rst
Date: Mon, 21 Dec 2026 11:51:07 -0500
Message-ID: <20261221171316.1184659-152-sashal@kernel.org>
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

From: Chen-Yu Yeh <chenyou910331@gmail.com>

[ Upstream commit 3e65003c04d2bff9e1eb804a1c6fcaf3ffa955ea ]

Localize mainland terms to Taiwanese Mandarin (內核→核心, 社區→社群,
軟件→軟體, ...) and sync with the English original: rewrite the
enforcement section to match the current committee/TAB wording and add
the "Enforcement for Unacceptable Behavior" section introduced by
commit c818d5c64c9a ("Documentation/CoC: spell out enforcement for
unacceptable behaviors").

update to commit 04c4bb90ae6e ("Documentation/CoC: Spell out the TAB
role in enforcement decisions")

Acked-by: Weijie Yuan <wy@wyuan.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3e65003c04d2` to the checked-out **v7.3.6** tree under the
documentation-fix exception. Its Traditional Chinese translation says a
two-thirds vote can **overturn** a Code of Conduct Committee decision.
The English policy in this same checkout requires two-thirds of voting
Technical Advisory Board (TAB) members to **approve** enforcement
measures and excludes members who also serve on the committee from that
vote. That difference changes what a reader understands about who can
authorize a ban. [Local translation](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/code-of-conduct-
interpretation.rst:104) · [Local English policy](/home/sasha/linux-
cve/Documentation/process/code-of-conduct-interpretation.rst:146)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `docs/zh_TW: process`. Action verb `localize`. The
stated intent is to use Taiwanese Mandarin terminology and bring the
enforcement guidance up to date. |
| 1.2 | `Acked-by: Weijie Yuan <wy@wyuan.org>` · `Assisted-by:
Claude:claude-opus-5` · `Signed-off-by: Chen-Yu Yeh
<chenyou910331@gmail.com>` · `Signed-off-by: Alex Shi
<alexs@kernel.org>`. These are all four trailers. |
| 1.3 | The author identifies two English source changes: `c818d5c64c9a`
added the enforcement section and `04c4bb90ae6e` clarified the TAB vote.
The message gives no affected release or individual incident. |
| 1.4 | The subject understates the fix. Readers get an incorrect voting
rule and have no translated account of the available remedies. Both
defects are visible in the local documents. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `Documentation/translations/zh_TW/process/code-of-
conduct-interpretation.rst`, **113 insertions and 49 deletions**. One
diff hunk, entirely reStructuredText. |
| 2.2 | The hunk adds translator credit, updates terminology, replaces
the initial-committee description, corrects voting and quarterly
reporting, and adds the missing guidance on confidentiality, public
apologies, and bans of up to one development cycle. |
| 2.3 | Documentation correctness. The translation had fallen behind
successive English policy changes and also rendered references to the
TAB as “table” and “label.” The candidate identifies the board
explicitly. |
| 2.4 | The revised enforcement wording agrees with the local English
source. A separate discrepancy survives the edit: the candidate still
names Mishi Choudhary as mediator, while the local English text names
Joanna Lee. This limits the claim of a complete sync. [English
contact](/home/sasha/linux-cve/Documentation/process/code-of-conduct-
interpretation.rst:54) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the translated voting sentence to `390f915a12a6`,
first released in v5.15. The English enforcement section first appeared
in v6.13 and the affirmative TAB voting rule in v6.15. The discrepancy
grew as the English policy changed. |
| 3.2 | No `Fixes:` trailer to follow. Both English commits identified
in the body are ancestors of local `HEAD`. |
| 3.3 | `26e544480929` had also updated the English committee
description. The latest local change to this translation,
`335bbdf01d25`, updated an email address. |
| 3.4 | Local `MAINTAINERS` lists both author Chen-Yu Yeh and
acknowledger Weijie Yuan for Traditional Chinese documentation. The
author also submitted adjacent translations of `1.Intro.rst` and
`7.AdvancedTopics.rst`. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:27795) |
| 3.5 | The English policy prerequisites are present. The candidate
applies independently of the other translation patches. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the commit by patch ID to **v3, patch 03/16**.
It found v1, v2, and v3. Weijie suggested changes to wording about
correcting conduct and handling reports. Both appeared in v3, and Weijie
confirmed the v2 concerns were resolved. [Original patch](https://lore.k
ernel.org/r/20260806181949.65648-4-chenyou910331@gmail.com) · [v2
review](https://lore.kernel.org/r/amouJSTjAMh-pK6S@wyuan.org) · [v3
follow-up](https://lore.kernel.org/r/anx4SPAL0Yx13xk5@wyuan.org) |
| 4.2 | `b4 dig -w` identified Jonathan Corbet, Alex Shi, Dongliang Mu,
Yanteng Si, Weijie Yuan, Hu Haowen, the author, `linux-doc`, and `linux-
kernel`. Weijie’s review is documented separately from the recipient
list. |
| 4.3 | No `Reported-by:` or bug-report link. The number of readers
affected is unverified. |
| 4.4 | The cover letter describes a per-document series and reports
that the author reviewed the translation line by line and built the
translated docs without new warnings. The other documents and glossary
are independent of this change. [Series cover letter](https://lore.kerne
l.org/r/20260806181949.65648-1-chenyou910331@gmail.com) |
| 4.5 | No stable nomination or objection appeared in the retrieved
review discussion. Direct stable-archive queries failed, so separate
stable-list discussion is **unverified**. |

### Phase 5 — Semantic analysis

| Step | Record: |
|---|---|
| 5.1 | The diff modifies prose and headings. There are no kernel
functions to trace. |
| 5.2 | The translated process index lists the page, and the translated
Code of Conduct links directly to it. [Index entry](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/index.rst:31) · [Direct
reference](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/code-of-conduct.rst:75) |
| 5.3 | The document includes the existing translation disclaimer and
references the English interpretation and translated Code of Conduct.
The focused Sphinx build resolved those references. |
| 5.4 | A reader reaches the incorrect rule through either documentation
link. There is no syscall, driver, or configuration dependency. |
| 5.5 | The local Simplified Chinese sibling also describes overturning
a decision. The Brazilian Portuguese sibling includes affirmative
approval and recusal. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`. The local translation is
byte-identical to the candidate’s starting file (`fbe66b001322`). The
local English document is byte-identical to the cited policy revision
(`4cdef8360698`). |
| 6.2 | `git apply --check` passed. Applying the patch to a temporary
copy produced the exact candidate file. A focused Sphinx HTML build
passed with unresolved references and warnings treated as errors. |
| 6.3 | The local file still contains the overturn rule and ends before
the added enforcement section. The path-limited history showed no
equivalent correction. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for kernel runtime. The affected material is
contributor-facing governance documentation. |
| 7.2 | The translation directory has recent terminology, link, and
formatting fixes. This particular page’s latest local edit dates to
2023. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is contributors, maintainers, and
reporters consulting the Traditional Chinese interpretation. |
| 8.2 | Reading the enforcement section exposes the incorrect rule. No
privilege or timing condition is involved. Evidence of a reader acting
on it is unverified. |
| 8.3 | **MEDIUM documentation impact.** The discrepancy concerns
authority to impose sanctions, voter eligibility, and available
remedies. The change has no kernel runtime failure mode. |
| 8.4 | The benefit is accurate enforcement guidance for those readers.
Regression risk is low because the change affects one translated page,
received maintainer review, and passed a focused rendering test. |

### Phase 9 — Synthesis

**9.1 Record:** The verified policy discrepancy, matching English
baseline, maintainer acknowledgment, clean application, and successful
rendering favor backporting. The strongest counterargument is size: the
patch exceeds the local stable rules’ 100-line limit even before context
is counted. The stale mediator contact is a separate editorial
limitation. Reader incident counts and separate stable-list discussion
remain unverified. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for the enforcement
correction. Source comparison, patch review, and a focused Sphinx build
support it. |
| Fixes a real user-facing bug | **PASS**. The two local documents give
materially different voting rules. |
| Fixes a serious runtime, data integrity, or security issue | **FAIL**.
The impact is documentation accuracy. |
| Small and contained | **FAIL** on the literal size limit. Scope is
confined to one translated page. |
| No new features or APIs | **PASS**. The English policy already exists
in this tree. |
| Applies to the local tree | **PASS**. Clean application and exact
resulting content verified. |

**9.3 Record:** The requested **documentation-fix exception** applies.
The obsolete voting rule gives this patch value beyond terminology
cleanup.

**9.4 Record:** For v7.3.6, correcting who authorizes enforcement
warrants the documentation exception despite the patch’s length.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, and `git describe
HEAD`. Located the exact subject in path-limited Git history and read
the complete commit body and trailers. |
| 2 | Inspected `git show --numstat`, the full diff, and both local
language versions. Confirmed the line counts, voting discrepancy,
missing section, and surviving mediator mismatch. |
| 3 | Ran line-limited `git blame`, path-limited file and author logs,
and `git show` on the English changes. Used `git merge-base --is-
ancestor` against `HEAD` and adjacent release tags to verify ancestry
and first releases. Checked `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read the
v2 and v3 mailboxes. The subject search returned the three revisions.
Web access and stable-specific queries returned HTTP errors, leaving
independent stable-list history unverified. |
| 5 | Searched the translated indexes, cross-references, disclaimer, and
sibling interpretations. Verified the reader paths and the contrasting
sibling wording. |
| 6 | Compared Git blob IDs, ran `git diff --check` and `git apply
--check`, applied the diff in a temporary directory, and compared the
result byte for byte. Built the four relevant English and translated
pages with `sphinx-build -n -W` and inspected the rendered headings. |
| 7–9 | Checked the last 20 translation-directory changes, the page’s
local history, and the checkout’s stable rules. The impact, risk, and
exception assessments above use those findings and the verified document
comparison. |

**YES**

 .../code-of-conduct-interpretation.rst        | 162 ++++++++++++------
 1 file changed, 113 insertions(+), 49 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/code-of-conduct-interpretation.rst b/Documentation/translations/zh_TW/process/code-of-conduct-interpretation.rst
index fbe66b0013222..897faa825d122 100644
--- a/Documentation/translations/zh_TW/process/code-of-conduct-interpretation.rst
+++ b/Documentation/translations/zh_TW/process/code-of-conduct-interpretation.rst
@@ -5,108 +5,172 @@
 :Original: :ref:`Documentation/process/code-of-conduct-interpretation.rst <code_of_conduct_interpretation>`
 :Translator: Alex Shi <alex.shi@linux.alibaba.com>
              Hu Haowen <2023002089@link.tyut.edu.cn>
+             Chen-Yu Yeh <chenyou910331@gmail.com>
 
 .. _tw_code_of_conduct_interpretation:
 
-Linux內核貢獻者契約行爲準則解釋
+Linux核心貢獻者契約行為準則解釋
 ===============================
 
-:ref:`tw_code_of_conduct` 準則是一個通用文檔，旨在爲幾乎所有開源社區提供一套規則。
-每個開源社區都是獨一無二的，Linux內核也不例外。因此，本文描述了Linux內核社區中
-如何解釋它。我們也不希望這種解釋隨着時間的推移是靜態的，並將根據需要進行調整。
+:ref:`tw_code_of_conduct` 準則是一個通用文件，旨在為幾乎所有開源社群提供一套規則。
+每個開源社群都是獨一無二的，Linux核心也不例外。因此，本文描述了Linux核心社群中
+如何解釋它。我們也不希望這種解釋隨著時間的推移是靜態的，並將根據需要進行調整。
 
-與開發軟件的“傳統”方法相比，Linux內核開發工作是一個非常個人化的過程。你的貢獻
+與開發軟體的“傳統”方法相比，Linux核心開發工作是一個非常個人化的過程。你的貢獻
 和背後的想法將被仔細審查，往往導致批判和批評。審查將幾乎總是需要改進，材料才
-能包括在內核中。要知道這是因爲所有相關人員都希望看到Linux整體成功的最佳解決方
-案。這個開發過程已經被證明可以創建有史以來最健壯的操作系統內核，我們不想做任何
-事情來導致提交質量和最終結果的下降。
+能包括在核心中。要知道這是因為所有相關人員都希望看到Linux整體成功的最佳解決方
+案。這個開發過程已經被證明可以建立有史以來最強健的作業系統核心，我們不想做任何
+事情來導致提交品質和最終結果的下降。
 
 維護者
 ------
 
-行爲準則多次使用“維護者”一詞。在內核社區中，“維護者”是負責子系統、驅動程序或
-文件的任何人，並在內核源代碼樹的維護者文件中列出。
+行為準則多次使用“維護者”一詞。在核心社群中，“維護者”是負責子系統、驅動程式或
+文件的任何人，並在核心原始程式碼樹的維護者文件中列出。
 
 責任
 ----
 
-《行爲準則》提到了維護人員的權利和責任，這需要進一步澄清。
+《行為準則》提到了維護人員的權利和責任，這需要進一步澄清。
 
-首先，最重要的是，有一個合理的期望是由維護人員通過實例來領導。
+首先，最重要的是，有一個合理的期望是由維護人員透過實例來領導。
 
-也就是說，我們的社區是廣闊的，對維護者沒有新的要求，他們單方面處理其他人在
-他們活躍的社區的行爲。這一責任由我們所有人承擔，最終《行爲準則》記錄了最終的
-上訴路徑，以防有關行爲問題的問題懸而未決。
+也就是說，我們的社群是廣闊的，對維護者沒有新的要求，他們單方面處理其他人在
+他們活躍的社群的行為。這一責任由我們所有人承擔，最終《行為準則》記錄了最終的
+上訴路徑，以防有關行為問題的問題懸而未決。
 
-維護人員應該願意在出現問題時提供幫助，並在需要時與社區中的其他人合作。如果您
+維護人員應該願意在出現問題時提供幫助，並在需要時與社群中的其他人合作。如果您
 不確定如何處理出現的情況，請不要害怕聯繫技術諮詢委員會（TAB）或其他維護人員。
-除非您願意，否則不會將其視爲違規報告。如果您不確定是否該聯繫TAB 或任何其他維
+除非您願意，否則不會將其視為違規報告。如果您不確定是否該聯繫TAB 或任何其他維
 護人員，請聯繫我們的衝突調解人 Mishi Choudhary <mishi@linux.com>。
 
-最後，“善待對方”纔是每個人的最終目標。我們知道每個人都是人，有時我們都會失敗，
-但我們所有人的首要目標應該是努力友好地解決問題。執行行爲準則將是最後的選擇。
+最後，“善待對方”才是每個人的最終目標。我們知道每個人都是人，有時我們都會失敗，
+但我們所有人的首要目標應該是努力友好地解決問題。執行行為準則將是最後的選擇。
 
-我們的目標是創建一個強大的、技術先進的操作系統，以及所涉及的技術複雜性，這自
+我們的目標是建立一個強大的、技術先進的作業系統，以及所涉及的技術複雜性，這自
 然需要專業知識和決策。
 
 所需的專業知識因貢獻領域而異。它主要由上下文和技術複雜性決定，其次由貢獻者和
 維護者的期望決定。
 
-專家的期望和決策都要經過討論，但在最後，爲了取得進展，必須能夠做出決策。這一
-特權掌握在維護人員和項目領導的手中，預計將善意使用。
+專家的期望和決策都要經過討論，但在最後，為了取得進展，必須能夠做出決策。這一
+特權掌握在維護人員和專案領導的手中，預計將善意使用。
 
-因此，設定專業知識期望、作出決定和拒絕不適當的貢獻不被視爲違反行爲準則。
+因此，設定專業知識期望、作出決定和拒絕不適當的貢獻不被視為違反行為準則。
 
 雖然維護人員一般都歡迎新來者，但他們幫助（新）貢獻者克服障礙的能力有限，因此
-他們必須確定優先事項。這也不應被視爲違反了行爲準則。內核社區意識到這一點，並
+他們必須確定優先事項。這也不應被視為違反了行為準則。核心社群意識到這一點，並
 以各種形式提供入門級節目，如 kernelnewbies.org 。
 
 範圍
 ----
 
-Linux內核社區主要在一組公共電子郵件列表上進行交互，這些列表分佈在由多個不同
-公司或個人控制的多個不同服務器上。所有這些列表都在內核源代碼樹中的
-MAINTAINERS 文件中定義。發送到這些郵件列表的任何電子郵件都被視爲包含在行爲
+Linux核心社群主要在一組公共電子郵件列表上進行交互，這些列表分佈在由多個不同
+公司或個人控制的多個不同伺服器上。所有這些列表都在核心原始程式碼樹中的
+MAINTAINERS 文件中定義。發送到這些郵件列表的任何電子郵件都被視為包含在行為
 準則中。
 
-使用 kernel.org bugzilla和其他子系統bugzilla 或bug跟蹤工具的開發人員應該遵循
-行爲準則的指導原則。Linux內核社區沒有“官方”項目電子郵件地址或“官方”社交媒體
-地址。使用kernel.org電子郵件帳戶執行的任何活動必須遵循爲kernel.org發佈的行爲
+使用 kernel.org bugzilla和其他子系統bugzilla 或bug追蹤工具的開發人員應該遵循
+行為準則的指導原則。Linux核心社群沒有“官方”專案電子郵件地址或“官方”社交媒體
+地址。使用kernel.org電子郵件帳戶執行的任何活動必須遵循為kernel.org發布的行為
 準則，就像任何使用公司電子郵件帳戶的個人必須遵循該公司的特定規則一樣。
 
-行爲準則並不禁止在郵件列表消息、內核更改日誌消息或代碼註釋中繼續包含名稱、
-電子郵件地址和相關注釋。
+行為準則並不禁止在郵件列表消息、核心更改日誌消息或程式碼註解中繼續包含名稱、
+電子郵件地址和相關註解。
 
-其他論壇中的互動包括在適用於上述論壇的任何規則中，通常不包括在行爲準則中。
+其他論壇中的互動包括在適用於上述論壇的任何規則中，通常不包括在行為準則中。
 除了在極端情況下可考慮的例外情況。
 
-提交給內核的貢獻應該使用適當的語言。在行爲準則之前已經存在的內容現在不會被
-視爲違反。然而，不適當的語言可以被視爲一個bug；如果任何相關方提交補丁，
-這樣的bug將被更快地修復。當前屬於用戶/內核API的一部分的表達式，或者反映已
-發佈標準或規範中使用的術語的表達式，不被視爲bug。
+提交給核心的貢獻應該使用適當的語言。在行為準則之前已經存在的內容現在不會被
+視為違反。然而，不適當的語言可以被視為一個bug；如果任何相關方提交補丁，
+這樣的bug將被更快地修復。當前屬於使用者/核心API的一部分的表達式，或者反映已
+發布標準或規範中使用的術語的表達式，不被視為bug。
 
 執行
 ----
 
-行爲準則中列出的地址屬於行爲準則委員會。https://kernel.org/code-of-conduct.html
-列出了在任何給定時間接收這些電子郵件的確切成員。成員不能訪問在加入委員會之前
+行為準則中列出的地址屬於行為準則委員會。https://kernel.org/code-of-conduct.html
+列出了在任何給定時間接收這些電子郵件的確切成員。成員不能存取在加入委員會之前
 或離開委員會之後所做的報告。
 
-最初的行爲準則委員會由TAB的志願者以及作爲中立第三方的專業調解人組成。委員會
-的首要任務是建立文件化的流程，並將其公開。
+行為準則委員會由TAB任命的社群志願者成員以及作為中立第三方的專業調解人組成。
+行為準則委員會處理報告所使用的流程各不相同，將取決於個別情況，但本文件可
+作為其所使用之一般流程的說明。
 
 如果報告人不希望將整個委員會納入投訴或關切，可直接聯繫委員會的任何成員，包括
 調解人。
 
-行爲準則委員會根據流程審查案例（見上文），並根據需要和適當與TAB協商，例如請求
-和接收有關內核社區的信息。
+行為準則委員會根據流程審查案例（見上文），並根據需要和適當與TAB協商，例如請求
+和接收有關核心社群的資訊。
 
-委員會做出的任何決定都將提交到表中，以便在必要時與相關維護人員一起執行。行爲
-準則委員會的決定可以通過三分之二的投票推翻。
+任何有關執法建議的決定都將提交給TAB，以便在必要時與相關維護人員一起實施
+執法。一旦TAB以參與表決成員的三分之二多數批准了禁令範圍中列出的一項或多項
+措施，行為準則委員會將執行TAB批准的措施。任何同時在TAB任職的行為準則委員會
+成員不參與對這些措施的表決。
 
-每季度，行爲準則委員會和標籤將提供一份報告，概述行爲準則委員會收到的匿名報告
-及其狀態，以及任何否決決定的細節，包括完整和可識別的投票細節。
+每季度，行為準則委員會和TAB將提供一份報告，概述行為準則委員會收到的匿名
+報告及其狀態，以及任何TAB批准之決定的細節，包括完整和可識別的投票細節。
 
-我們希望在啓動期之後爲行爲準則委員會人員配備建立一個不同的流程。發生此情況時，
-將使用該信息更新此文檔。
+由於我們對行為準則的解釋和執行會隨著時間演變，本文件將在必要時更新，以反映
+任何變化。
+
+不可接受行為之行為準則違規的執法
+--------------------------------
+
+行為準則委員會致力於確保我們的社群持續具有包容性，促進多元的討論和觀點，並
+致力於隨著時間改進這些特質。行為準則委員會收到的大多數報告，源於對開發過程
+以及維護者的角色、責任及其對程式碼接受與否的決定權的錯誤理解。這些報告透過
+澄清開發過程和行為準則的範圍來解決。
+
+不可接受的行為可能在短時間內中斷相互尊重的協作，並對社群的健康造成長期的
+負面影響。當個人在違規發生的場合承認自己的行為並加以糾正時，不可接受的行為
+通常就能得到解決。
+
+當不可接受的行為未能透過社群討論解決時，行為準則委員會會收到相關報告。當
+不可接受的行為對相互尊重的協作關係造成負面影響時，行為準則委員會會採取措施
+恢復有成效且相互尊重的協作。
+
+行為準則委員會有義務對報告和報告者的資訊保密。報告可能來自受害方，也可能
+來自目睹不可接受行為的社群成員。行為準則委員會有責任與所有相關方合作，對這
+類報告進行調查並予以處理。
+
+行為準則委員會與當事人合作，促使其理解以下事項的重要性：修復其行為對受害方
+造成的傷害，以及對社群的長期負面影響。
+
+目標是達成所有各方都能接受的解決方案。如果與當事人的合作未能達到預期的結果，
+行為準則委員會將評估其他措施，例如要求公開道歉以修復傷害。
+
+要求為違規行為公開道歉
+~~~~~~~~~~~~~~~~~~~~~~
+
+行為準則委員會在違規發生的場合公開指出該行為，要求為違規行為公開道歉。
+
+為違規行為公開道歉是重建信任的第一步。信任對於一個以信任和尊重運作的社群的
+持續成功和健康至關重要。
+
+若未為違規行為公開道歉的補救措施
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+行為準則委員會透過向TAB建議補救措施以供批准，決定恢復健康協作的下一步行動。
+
+- 禁止違規者參與核心開發過程，期限最長可達一個完整的核心開發週期。行為準則
+  委員會可以要求公開道歉作為解除禁令的條件。
+
+一段時間內禁令的範圍可能包括：
+
+    a. 拒絕其補丁貢獻和拉取請求
+    b. 透過忽略其貢獻和/或封鎖其電子郵件帳戶，暫停與違規者的協作
+    c. 限制其透過kernel.org平臺（如郵件列表和社交媒體網站）進行交流的能力
+
+一旦TAB以參與表決成員的三分之二多數批准了禁令範圍中列出的一項或多項措施，
+行為準則委員會將與社群、維護人員、子維護人員和kernel.org管理員合作，執行
+TAB批准的措施。任何同時在TAB任職的行為準則委員會成員不參與對這些措施的表決。
+
+行為準則委員會深知要求公開道歉和實施禁令可能對個人造成的負面影響。它也深知
+在發生此類嚴重的公開違規行為時不採取行動可能對社群造成的長期傷害。
+
+TAB批准的補救措施的有效性，取決於社群、維護人員、子維護人員和kernel.org
+管理員在執行這些措施時的信任與合作。
+
+行為準則委員會衷心希望，需要要求公開道歉的不可接受行為，在未來仍然極為罕見。
 
-- 
2.53.0

