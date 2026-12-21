Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874269;
	b=gAllFc+3KAxCMEUbgcWAzy8htmnD5Ml2fRTk94abpJ8LXHqL1HgOeT8vJp1A3C72Xvt1
	 Iu6JeguemxP0gGBSHwlYu5ZX+0NODaCi6J4Z4nv+Mai9RfkQ4eiz8zu4ZPpaSVz2boDHy
	 mKv4hUx+cJPEitT/ZqziUJxhdg0o7XxJ7pMCn7+rwD73h1SF5e/4AFJF5fby4yWeda9T+
	 iCiBO/0EipS4rIJ9dBuzn/1X/Hlk6TZRUlxqoP2CEseuqZgPyLJ3fQ/cVj7Y936ZmPaGk
	 9BB4HrzEsIc/EMq29cRew7O/yhvGKveXQ64FIg0nT4Gqtj2ObUOCQYwONbly8tC3X9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=9rhZGdkLv0zFeJdRzu3OwCkUBTfxbNU4dgDVeO636LE=;
	b=4uKUK6FetNVnBhn6mIlGebjZjl2E2HVS8QwvgiDj+L7PUhmsW+FWGGjFJlsS4i+qQJZn
	 4lSCdSkqCgY6q8WhdpCYRswAqBVUlkhXm7YJaWjFBxpyPnRyTyS8VHX0aF84eSWyHkgRC
	 M2yAV9AGuqGTJFuPPbgRefCX4odpK2sWtBbuilJhkxamrwjXg7CxYio7G4EbX8QBJVmwI
	 x/8diIvrTYzDxNY1C3gZi9DyvxdEFaMs3mow6VuhjpAryYXoGREQNiHdl+7BnGpqsJf1w
	 TAtXYoqNcNE2kM/lKESknKSQxZUb5wfsKEBYGh3e44tB6JDVcz4BsnZLsCKxHZM9EHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRnLOCrH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39C8606AF5C;
	Mon, 21 Dec 2026 17:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRnLOCrH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AEE41F00ACA;
	Mon, 21 Dec 2026 17:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874269;
	bh=9rhZGdkLv0zFeJdRzu3OwCkUBTfxbNU4dgDVeO636LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRnLOCrH5EcmuJUMGjTmR7J7RMqqyBgHJM6aZAipVGAVMV73tkLoLFCh1xyWd1tiM
	 OAWcvaegl9gN9cyEm6FHiRTY6U9YsndDgwNl6LbQxKZ4+bLhB+O8yeGxfXSUMmkcRh
	 n6D4dXuEBWr2lwLjsMjT50tBW7VEiTlSWD1LbQ23JrIB6kl84e6XlxN/8H+2bKvu0k
	 l7D6yKDHGPMCcaHcCvZai7zaPvcBI3mQhajqPfFJ4wW292QrvHR84xXInlZXL5k6EO
	 9SMK+F+YsOI0h5nHOtvi211n6tm29FAfxMu8BbTWX7QPbBAROSTe6E6mxJHstTLNS/
	 78uI0z4O57luA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chen-Yu Yeh <chenyou910331@gmail.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Weijie Yuan <wy@wyuan.org>,
	Alex Shi <alexs@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	src.res@email.cn,
	corbet@lwn.net,
	linux-doc-tw-discuss@lists.sourceforge.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in 8.Conclusion.rst
Date: Mon, 21 Dec 2026 11:58:07 -0500
Message-ID: <20261221171316.1184659-572-sashal@kernel.org>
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

[ Upstream commit d1bd27cb3af20cdd9e99f7b81303f96d0531c6b8 ]

Localize mainland terms to Taiwanese Mandarin (內核→核心, 代碼→程式碼,
軟件→軟體, ...), normalize character conventions (爲→為, 裏→裡, 啓→啟,
發佈→發布) to match the zh_TW glossary, fix the zh_CN cross-references
to zh_TW, and rephrase a few sentences for fluency.

Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d1bd27cb3af2` to the checked-out Linux v7.3.6 tree.** Both
LWN links in the local Taiwanese developer guide return HTTP 404. Both
replacements return HTTP 200 and lead to the resources named in the
chapter. The patch also corrects two misleading internal link captions.
It applies cleanly, and a focused Sphinx build verified the rendered
result. [Local chapter](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/8.Conclusion.rst:22) · [LWN
kernel index](https://lwn.net/Kernel/Index/) · [Linux Device Drivers,
Third Edition](https://lwn.net/Kernel/LDD3/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `docs/zh_TW: process`. The verb is
  `localize`. The stated intent is to bring the conclusion into line
  with Taiwanese Mandarin usage.
- **1.2 Record:** The complete trailers are `Reviewed-by: Dongliang Mu
  <dzm91@hust.edu.cn>`, `Reviewed-by: Weijie Yuan <wy@wyuan.org>`,
  `Assisted-by: Claude:claude-opus-5`, `Signed-off-by: Chen-Yu Yeh
  <chenyou910331@gmail.com>`, and `Signed-off-by: Alex Shi
  <alexs@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The body describes mainland terminology, inconsistent
  character forms, and `zh_CN` references in the Taiwanese translation.
  It gives no affected version or runtime symptom.
- **1.4 Record:** The diff contains a fix the body omits. It repairs the
  URLs for the LWN kernel index and the online driver book. A reviewer
  independently reported the book link returning 404. [Review discussion
  ](https://lkml.iu.edu/hypermail/linux/kernel/2607.3/00864.html)

### Phase 2 — Diff

- **2.1 Record:** One file,
  `Documentation/translations/zh_TW/process/8.Conclusion.rst`, with 30
  insertions and 28 deletions. No functions or build files change.
- **2.2 Record:** The first Git hunk adds a proofreader credit, updates
  terminology, corrects two displayed paths, replaces the two LWN URLs,
  and corrects Greg Kroah-Hartman’s surname. The second revises the
  conclusion’s wording and line wrapping.
- **2.3 Record:** The external links used lowercase URL paths. Following
  either old HTTP link redirected to HTTPS and ended at 404. The two
  internal references had a different defect. Their visible captions
  said `zh_CN`, while their Sphinx targets already resolved to the
  Taiwanese documents.
- **2.4 Record:** The replacements match the local English original.
  Both versions of the translated chapter passed a focused Sphinx HTML
  build with warnings treated as errors. The rendered links confirm the
  intended changes. Regression risk is confined to the translated page.
  [English original](/home/sasha/linux-
  cve/Documentation/process/8.Conclusion.rst:21)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the lowercase URLs to `390f915a12a6`,
  which introduced the translation in v5.15. Commit `f949cb759051`,
  first present in v6.7, changed the two displayed paths from `zh_TW` to
  `zh_CN`. Both commits are ancestors of local `HEAD`. The URL history
  establishes when the text appeared, not when LWN began returning 404.
- **3.2 Record:** There is no `Fixes` trailer. Direct inspection of both
  historical commits establishes the origins above.
- **3.3 Record:** The latest local change to this chapter,
  `335bbdf01d25`, updated an email address. The candidate belongs to a
  broader localization series. Its edits are confined to this chapter.
- **3.4 Record:** Chen-Yu Yeh and both reviewers are listed as
  Traditional Chinese documentation maintainers. The author’s nearby
  commits include corresponding edits to `howto.rst` and `submitting-
  patches.rst`. [Local MAINTAINERS entry](/home/sasha/linux-
  cve/MAINTAINERS:27795)
- **3.5 Record:** No prerequisite was found. Both Sphinx targets exist
  locally, and the chapter has no reference to the glossary added
  elsewhere in the series.

### Phase 4 — Mailing lists

- **4.1 Record:** After initial HTTP 503 responses, `b4 dig -a` located
  v1, v2, and v3. The committed file matches v3, the latest revision
  found. Dongliang Mu reviewed the earlier terminology work. Weijie Yuan
  flagged the LWN URLs, and v2 incorporated the corrections. No
  objection to this chapter appeared in the recovered v3 thread.
  [Review](https://lkml.iu.edu/hypermail/linux/kernel/2607.3/00864.html)
  · [v2 submission](https://lists.openwall.net/linux-
  kernel/2026/07/28/972) · [v3 submission](https://patch.msgid.link/2026
  0806181949.65648-15-chenyou910331@gmail.com)
- **4.2 Record:** `b4 dig -w` confirmed Jonathan Corbet and Alex Shi as
  direct recipients. Cc included Dongliang Mu, Weijie Yuan, Yanteng Si,
  Hu Haowen, Chen-Yu Yeh, `linux-doc`, and `linux-kernel`. [Archived
  headers](https://lists.openwall.net/linux-kernel/2026/08/06/2018)
- **4.3 Record:** Yuan reported the LDD3 404 during review. Direct HTTP
  checks reproduced it and also found the index link broken. The number
  of affected readers is unknown. [Reviewer’s
  report](https://lkml.iu.edu/hypermail/linux/kernel/2607.3/00864.html)
- **4.4 Record:** This was patch 14 of 16. The series updates individual
  chapters and adds a glossary in patch 16. The author reported an HTML
  documentation build without new warnings. The local applicability and
  rendering checks succeeded independently for patch 14. [Series cover l
  etter](https://patchew.org/linux/20260806181949.65648-1-
  chenyou910331%40gmail.com/)
- **4.5 Record:** No stable nomination or objection surfaced in the
  recovered discussion or indexed search. The direct stable archive
  query returned 403, and two mirror queries returned 404. Stable-list
  history remains unverified and carries no weight in the decision.

### Phase 5 — Semantic analysis

- **5.1 Record:** No function was added or modified.
- **5.2 Record:** The relevant incoming reference is the Taiwanese
  development guide’s table of contents, which includes `8.Conclusion`.
  [Guide contents](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/development-
  process.rst:28)
- **5.3 Record:** The two internal targets are `tw_process_howto` and
  `tw_submittingpatches`. The rendered destinations were identical
  before and after the change. [HOWTO target](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/howto.rst:3) · [Patch
  submission target](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/submitting-patches.rst:5)
- **5.4 Record:** A reader reaches the chapter through the guide and
  encounters the failure by following either LWN link. There is no
  kernel execution path or privilege requirement.
- **5.5 Record:** The same `zh_CN` caption paired with a `tw_` target
  appears in the local `4.Coding.rst` and `5.Posting.rst`. The English
  conclusion already uses both working LWN URLs. [Coding
  chapter](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/4.Coding.rst:35) ·
  [Posting chapter](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/5.Posting.rst:25)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The incorrect captions are on lines 22 and 24. The
  broken URLs are on lines 32 and 43. [Local chapter](/home/sasha/linux-
  cve/Documentation/translations/zh_TW/process/8.Conclusion.rst:22)
- **6.2 Record:** `HEAD`, the working-tree file, and the candidate’s
  parent all have the same chapter blob, `d1634421b62c`. `git apply
  --check --verbose` succeeded. No adjustment is needed.
- **6.3 Record:** The local chapter history and file contents show no
  equivalent correction.

### Phase 7 — Subsystem

- **7.1 Record:** Traditional Chinese process documentation.
  **PERIPHERAL** for kernel runtime criticality. The affected audience
  is readers of this guide.
- **7.2 Record:** The translation tree is maintained. Its recent local
  history includes terminology, reference, and table fixes. This
  particular chapter’s last local edit was in 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers of the Taiwanese
  developer guide, independent of hardware and kernel configuration.
- **8.2 Record:** Ordinary navigation reproduced both failures. Reading
  the chapter also exposes the incorrect captions. Reader frequency is
  unknown.
- **8.3 Record:** **LOW severity.** Two named development resources are
  inaccessible through the published URLs. The internal links work but
  display the wrong locale. The patch changes no executable code.
- **8.4 Record:** The benefit is narrow and verified. Risk is very low
  because the change touches one translated chapter, applies against
  identical source, and renders successfully.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes two reproduced 404s,
  two verified replacements, a reviewer’s report, and a clean standalone
  application. The limitations are low severity and the inclusion of
  wording edits beyond the link repairs. Reader count and complete
  stable-list history are unknown.
- **9.2 Record:** The requested stable checklist gives the following
  results. The local rules exclude trivial changes without user benefit.
  Restoring access to two documented resources provides that benefit.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | HTTP checks, English-source
  comparison, and focused HTML builds |
  | Fixes a real user-facing bug | PASS | Both published LWN URLs ended
  at 404 |
  | Important runtime issue | FAIL | Low-severity documentation
  navigation failure |
  | Small and contained | PASS | One RST file, 97 diff lines including
  headers and context |
  | No new feature or API | PASS | Only documentation text and links
  change |
  | Applies to this tree | PASS | Identical source blob and successful
  apply check |

- **9.3 Record:** The requested **documentation-fix exception** applies.
  The decisive edits repair incorrect references in the local guide.
- **9.4 Record:** The verified reader benefit and very low regression
  risk justify taking the complete commit for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search. Read its
complete Git message and trailers. |
| 2 | Inspected `git show --numstat --patch`, counted 97 diff lines, and
compared the English chapter. HTTP GETs confirmed both `301 → 404`
failures and both replacement `200` responses. |
| 3 | Ran line-limited blame, inspected the introducing diffs, checked
release boundaries and local ancestry with `git merge-base --is-
ancestor`, and examined path-limited file and author histories. Checked
all three maintainer names locally. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Recovered three revisions,
recipient headers, and a 25-message v3 thread. Cross-checked the v1
review and v2 changes in public archives. The separate stable-list
lookup remained inconclusive. |
| 5 | Searched local RST files for incoming references, target
declarations, and sibling caption errors. Compared generated HTML and
confirmed both internal destinations and all four external URL values. |
| 6 | Checked `git describe HEAD`, Makefile version fields, file hashes,
local file history, and `git apply --check --verbose`. The target is
v7.3.6 and the patch applies directly. |
| 7 | Read the Traditional Chinese `MAINTAINERS` entry and inspected the
latest 20 path-limited translation-tree commits. |
| 8 | Built the complete chapter before and after with Sphinx 9.2.0,
using the local disclaimer and target-document excerpts. Both focused
builds passed with warnings treated as errors. A full local
documentation build was not run. |
| 9 | Compared the verified impact, diff size, and applicability with
the checked-out stable rules and the requested documentation exception.
|

**YES**

 .../zh_TW/process/8.Conclusion.rst            | 58 ++++++++++---------
 1 file changed, 30 insertions(+), 28 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/8.Conclusion.rst b/Documentation/translations/zh_TW/process/8.Conclusion.rst
index d1634421b62cc..8f9b4ec6845f6 100644
--- a/Documentation/translations/zh_TW/process/8.Conclusion.rst
+++ b/Documentation/translations/zh_TW/process/8.Conclusion.rst
@@ -11,45 +11,46 @@
 
  吳想成 Wu XiangCheng <bobwxc@email.cn>
  胡皓文 Hu Haowen <2023002089@link.tyut.edu.cn>
+ 葉宸佑 Chen-Yu Yeh <chenyou910331@gmail.com>
 
 .. _tw_development_conclusion:
 
-更多信息
+更多資訊
 ========
 
-關於Linux內核開發和相關主題的信息來源很多。首先是在內核源代碼分發中找到的
-文檔目錄。頂級
-:ref:`Documentation/translations/zh_CN/process/howto.rst <tw_process_howto>`
+關於Linux核心開發和相關主題的資訊來源很多。首先是在核心原始碼分發中找到的
+文件目錄。頂級
+:ref:`Documentation/translations/zh_TW/process/howto.rst <tw_process_howto>`
 文件是一個重要的起點；
-:ref:`Documentation/translations/zh_CN/process/submitting-patches.rst <tw_submittingpatches>`
-也是所有內核開發人員都應該閱讀的內容。許多內部內核API都是使用kerneldoc機制
-記錄的；“make htmldocs”或“make pdfdocs”可用於以HTML或PDF格式生成這些文檔
-（儘管某些發行版提供的tex版本會遇到內部限制，無法正確處理文檔）。
+:ref:`Documentation/translations/zh_TW/process/submitting-patches.rst <tw_submittingpatches>`
+也是所有核心開發人員都應該閱讀的內容。許多內部核心API都是使用kerneldoc機制
+記錄的；“make htmldocs”或“make pdfdocs”可用於以HTML或PDF格式產生這些文件
+（儘管某些發行版提供的tex版本會遇到內部限制，無法正確處理文件）。
 
-不同的網站在各個細節層次上討論內核開發。本文作者想謙虛地建議用 https://lwn.net/
-作爲來源；有關許多特定內核主題的信息可以通過以下網址的 LWN 內核索引找到：
+不同的網站在各個細節層次上討論核心開發。本文作者想謙虛地建議用 https://lwn.net/
+作為來源；有關許多特定核心主題的資訊可以透過以下網址的 LWN 核心索引找到：
 
-  http://lwn.net/kernel/index/
+  https://lwn.net/Kernel/Index/
 
-除此之外，內核開發人員的一個寶貴資源是：
+除此之外，核心開發人員的一個寶貴資源是：
 
   https://kernelnewbies.org/
 
-當然，也不應該忘記 https://kernel.org/ ，這是內核發佈信息的最終位置。
+當然，也不應該忘記 https://kernel.org/ ，這是核心發布資訊的最終位置。
 
-關於內核開發有很多書：
+關於核心開發有很多書：
 
-  《Linux設備驅動程序》第三版（Jonathan Corbet、Alessandro Rubini和Greg Kroah Hartman）
-  線上版本在 http://lwn.net/kernel/ldd3/
+  《Linux設備驅動程序》第三版（Jonathan Corbet、Alessandro Rubini和Greg Kroah-Hartman）
+  線上版本在 https://lwn.net/Kernel/LDD3/
 
-  《Linux內核設計與實現》（Robert Love）
+  《Linux核心設計與實現》（Robert Love）
 
-  《深入理解Linux內核》(Daniel Bovet和Marco Cesati）
+  《深入理解Linux核心》(Daniel Bovet和Marco Cesati）
 
 然而，所有這些書都有一個共同的缺點：它們上架時就往往有些過時，而且已經上架
-一段時間了。不過，在那裏還是可以找到相當多的好信息。
+一段時間了。不過，在那裡還是可以找到相當多的好資訊。
 
-有關git的文檔，請訪問：
+有關git的文件，請造訪：
 
   https://www.kernel.org/pub/software/scm/git/docs/
 
@@ -58,16 +59,17 @@
 結論
 ====
 
-祝賀所有通過這篇冗長的文檔的人。希望它能夠幫助您理解Linux內核是如何開發的，
+祝賀所有通過這篇冗長的文件的人。希望它能夠幫助您理解Linux核心是如何開發的，
 以及您如何參與這個過程。
 
-最後，重要的是參與。任何開源軟件項目都不會超過其貢獻者投入其中的總和。Linux
-內核的發展速度和以前一樣快，因爲它得到了大量開發人員的幫助，他們都在努力使它
-變得更好。內核是一個最成功的例子，說明了當成千上萬的人爲了一個共同的目標一起
+最後，重要的是參與。任何開源軟體專案都不會超過其貢獻者投入其中的總和。Linux
+核心的發展速度和以前一樣快，因為它得到了大量開發人員的幫助，他們都在努力使它
+變得更好。核心是一個最成功的例子，說明了當成千上萬的人為了一個共同的目標一起
 工作時，可以做出什麼。
 
-不過，內核總是可以從更大的開發人員基礎中獲益。總有更多的工作要做。但是同樣
-重要的是，Linux生態系統中的大多數其他參與者可以通過爲內核做出貢獻而受益。使
-代碼進入主線是提高代碼質量、降低維護和分發成本、提高對內核開發方向的影響程度
-等的關鍵。這是一種共贏的局面。啓動你的編輯器，來加入我們吧；你會非常受歡迎的。
+不過，核心總是可以從更大的開發人員基礎中獲益。總有更多的工作要做。但是同樣
+重要的是，Linux生態系統中的大多數其他參與者可以透過為核心做出貢獻而受益。
+使程式碼進入主線是提高程式碼品質、降低維護和分發成本、提高對核心開發方向的
+影響程度等的關鍵。這是一種共贏的局面。啟動你的編輯器，來加入我們吧；你會非
+常受歡迎的。
 
-- 
2.53.0

