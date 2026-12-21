Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873799;
	b=ZWHsnhty9V1sucJkaLzWYgxTaqOQ5q8wf77E9MobgPSEMRTAl+pC05i8P5YDoqRQcF5o
	 rByjldUDzyN3FTTZiWcRCLETWFgvdfZWGwDmpLulc+dXI65xCEXb4W6tu8vMG0ZJFemRl
	 L5eypQtvRqN1zTPkm/2lmwnMHhqVgBnX7EaYeInO455FbEQ4EzDgFpuce9gGMLDKvwqDj
	 uNiqS2fRnLhsJfytsBx4jnQ6SSpgbH0KkyBi0effOMzGBjJzA05JvOknDDDdDVpFLkjZY
	 SEZP0YL85iu0gX3vc+Oz7VGHr+TcWRSO1PxR4iElV8bjLps//ZY8YqmGg+qMycYJ0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=25ezk2sv41w2acOMQYqaSxDqT1AwSxwBbhsvW4+waHI=;
	b=tkJvlgM4PKudLZ4GbU1p7BUwGDsM84TKnMn4upxT8AQlD/liwdWH17ucF0/Rw8VqaQcD
	 PVaO0S8kfws2EA/75NbHGzPwrqoCUrPVQZTbBaACV6RdCCV9dTYcLpveuiTrdyU+bOYgn
	 D3G8md1hDLsEtxQScGbL85njQJQQ23HtyCAwpeouGDf+7Y+1E0o7OFU3XHp3RbMxycTGd
	 4mLmKuvYCbstame031OHs/t4e7cV+t4PKLNdctPhJ3iUmAqMoUI4pUbPceopZE9NGv8xI
	 kXgmAxQwZUGduW2Uq3K2B3N28pXVLVhcXyXcUp78FQQutR4PpuPjyg5fmeb0mVYqB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4sAbN9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B498B606B9BB;
	Mon, 21 Dec 2026 17:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4sAbN9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5383A1F000D9;
	Mon, 21 Dec 2026 17:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873799;
	bh=25ezk2sv41w2acOMQYqaSxDqT1AwSxwBbhsvW4+waHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4sAbN9omyHwhnDMuF6HfxMdt96VoE/BrU/B24SMZueH6eqUSz924wUElXBF5WREs
	 7F2CDQqOBuw0A/NVW92/2ti+jGMPfbOr3ITL45y48Ces7wJsJYpksUEULIEyLVNuQV
	 +8tZ7Od1ItFD7QyTS4NKQkOQy/QhAJ8Bmg3aoyYXQbugHRjYZvvKIkD1g4kiS4/PTS
	 PX8cwykUbsHbuIMRD5F6d9BD4sVOV5a97pYp1YEgh1YSKNjnMNo5NYrSnUPd/Iwsua
	 2UkjL98jE1DoWLbUogJPtyInj9y7cghAcL1fPjY+W7qt5FccjEixZJeRfzEwJgOXVu
	 1YxjHp43wWjtg==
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
Subject: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in stable-kernel-rules.rst
Date: Mon, 21 Dec 2026 11:54:03 -0500
Message-ID: <20261221171316.1184659-328-sashal@kernel.org>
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

[ Upstream commit 41f9ea6798398ff7330b9b7f09dc242d0c5fd67e ]

Retranslate from the current English text, which was heavily
restructured upstream (three submission options, stable tag variants,
tree list), and localize mainland terms to Taiwanese Mandarin
(內核→核心, 隊列→佇列, 數據→資料, ...).

update to commit 10466b17af65 ("docs: stable-kernel-rules: fix typo
sent->send")

Reviewed-by: Weijie Yuan <wy@wyuan.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `41f9ea679839` to the checked-out **v7.3.6**
tree (`1a0388846138`). Its Taiwanese Mandarin guide tells contributors
to email their patch to the stable list and omits the preferred route of
tagging a patch when submitting it upstream. The candidate restores all
three submission options from this tree’s English guide. It applies
cleanly, and a focused Sphinx build passed with warnings treated as
errors. [Current Taiwanese instructions](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/stable-kernel-rules.rst:41)
· [Local English procedure](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:43)

### Phase 1. Commit message

| Record: step | Finding |
|---|---|
| 1.1 Subject | Subsystem `docs/zh_TW: process`. The verb is *localize*.
The stated intent is to update Taiwanese terminology and retranslate the
stable rules from English. |
| 1.2 Trailers | `Reviewed-by: Weijie Yuan <wy@wyuan.org>` · `Assisted-
by: Claude:claude-opus-5` · `Signed-off-by: Chen-Yu Yeh
<chenyou910331@gmail.com>` · `Signed-off-by: Alex Shi
<alexs@kernel.org>`. These are all the commit trailers. |
| 1.3 Body | The author identifies three omissions from the translation:
submission options, stable-tag variants, and the tree list. The body
cites `10466b17af65` as its English baseline. It gives no affected-
version range or report of a failed submission. |
| 1.4 Hidden fix | The subject understates the change. A reader
following the old guide never learns when to tag an upstream submission,
request pickup of a merged commit, or send an adjusted backport. Those
are distinct decisions in the local English guide. |

### Phase 2. Diff

| Record: step | Finding |
|---|---|
| 2.1 Inventory | One file,
`Documentation/translations/zh_TW/process/stable-kernel-rules.rst`, with
**208 insertions and 48 deletions**. No functions change. |
| 2.2 Hunks | The first Git hunk changes the term used for “original
document” in the contact paragraph. The second adds a translator credit
and replaces the Linux 2.6-era body. It updates eligibility, submission
and security procedures, tag examples, review and release-candidate
handling, repository locations, and review committee wording. |
| 2.3 Mechanism | Documentation drift. The old page gives one general
submission instruction. The replacement explains when each of the three
routes applies and what information a contributor must supply. |
| 2.4 Quality | The procedures, addresses, examples, and tree URLs agree
with the local English source. The change is large for a stable patch,
but its scope is one translated page. The relevant regression risks are
inaccurate instructions and broken documentation links. |

### Phase 3. Git history

| Record: step | Finding |
|---|---|
| 3.1 Blame | `390f915a12a66` introduced the translation with both the
Linux 2.6 wording and the direct-email instruction. It first appeared in
the v5.15 release cycle. Blame still attributes the submission
instruction at local line 44 to that commit. |
| 3.2 Origin reference | There is no `Fixes:` target. I checked the
cited `10466b17af65` separately. It corrects *sent* to *send* in English
and is an ancestor of `HEAD`. The English file at that commit and at
`HEAD` has the same blob ID, `edf90bbe30f43`. |
| 3.3 Related history | Local translation history contains the original
addition and three updates, most recently `335bbdf01d255`. Meanwhile,
English commits `88d99e8701431`, `bb12799503d75`, and `af3e4a5ab9a01`
updated the review cycle, unpublished-fix tagging, and automation opt-
out respectively. Those instructions are present in the local English
guide. |
| 3.4 Author | Local `MAINTAINERS` lists both author Chen-Yu Yeh and
reviewer Weijie Yuan as Traditional Chinese documentation maintainers.
The author also updated neighboring process guides, including `coding-
style.rst` and `email-clients.rst`. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:27795) |
| 3.5 Prerequisites | Patch 8 belongs to a translation series, but it
needs no sibling patch here. Its include and English cross-reference
targets already exist, and it defines its three new option labels
itself. |

### Phase 4. Mailing-list research

| Record: step | Finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v3,
patch 8/16**. It found v1, v2, and v3. Weijie reviewed patch 8 in v2.
The v3 range-diff shows trailer changes only for this patch, and Weijie
subsequently confirmed that the v2 concerns had been resolved. I found
no patch-specific NAK or stable nomination in the retrieved discussion.
[Original submission](https://lore.kernel.org/linux-
doc/20260806181949.65648-9-chenyou910331@gmail.com/) · [v2
review](https://lore.kernel.org/linux-doc/anNiwt5jL-tYUeNs@wyuan.org/) ·
[v3 review follow-up](https://lore.kernel.org/linux-
doc/anx4SPAL0Yx13xk5@wyuan.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed that the patch went to Jonathan
Corbet and Alex Shi, with Dongliang Mu, Yanteng Si, Weijie Yuan, Hu
Haowen, the author, `linux-doc`, and `linux-kernel` copied. [Archived
patch headers](https://lists.openwall.net/linux-kernel/2026/08/06/2015)
|
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
I found no individual report of a misdirected submission. The
discrepancy is directly verifiable in the two local guides. |
| 4.4 Series | The cover letter describes a document-by-document update
and reports manual review against English plus a translation build
without new warnings. Dongliang raised a delivery issue with patch 16,
the glossary. Patch 8 has no reference to that glossary. [Series cover
letter](https://lists.openwall.net/linux-kernel/2026/08/06/2004) ·
[Delivery discussion](https://lists.openwall.net/linux-
kernel/2026/08/07/86) |
| 4.5 Stable-list history | An exact-subject search of the stable
archive returned no results. I found no separate stable nomination or
objection. Discussion under a different subject remains unverified. |

### Phase 5. Semantic impact

| Record: step | Finding |
|---|---|
| 5.1 Functions | None. The diff changes reStructuredText prose,
examples, and cross-references. |
| 5.2 Callers | The documentation entry point is the existing Taiwanese
process index, which already includes `stable-kernel-rules`. [Process
index](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/index.rst:49) |
| 5.3 Callees | The page includes the existing Taiwanese disclaimer and
links to the English stable rules, patch-submission guide, and security
guide. All three English links and all three translated option links
resolve in the rendered HTML. |
| 5.4 Reachability | A reader can navigate from the Taiwanese
documentation index through the process index to this page. The change
has no syscall, boot, interrupt, or device execution path. [Taiwanese
documentation index](/home/sasha/linux-
cve/Documentation/translations/zh_TW/index.rst:31) |
| 5.5 Similar patterns | The local Simplified Chinese counterpart also
retains the Linux 2.6 wording and the direct-email instruction. It is
outside this candidate’s diff and is not a prerequisite. [Sibling
translation](/home/sasha/linux-
cve/Documentation/translations/zh_CN/process/stable-kernel-rules.rst:20)
|

### Phase 6. Applicability to the checkout

| Record: step | Finding |
|---|---|
| 6.1 Defect present | `git describe HEAD` returned `v7.3.6`. Its
Taiwanese page is byte-for-byte the candidate’s preimage, blob
`2f8f064f86294`. The obsolete instructions are present in this checkout.
|
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` succeeded on the candidate diff. A standalone render using
this checkout’s documentation dependencies also succeeded. No backport
edits are needed. |
| 6.3 Existing fixes | The local file history and exact preimage match
establish that none of the previous translation updates supplied the
missing procedure. |

### Phase 7. Subsystem context

| Record: step | Finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in kernel-runtime terms. The affected
subsystem is Traditional Chinese process documentation. Its audience
includes contributors preparing stable submissions. |
| 7.2 Activity | The latest 20 commits touching
`Documentation/translations/zh_TW/` include terminology, link, and
formatting fixes. This particular guide has only four commits in local
history and retains its original submission instruction. |

### Phase 8. Impact and risk

| Record: step | Finding |
|---|---|
| 8.1 Population | Readers using the Taiwanese Mandarin stable-
submission guide. The change is independent of hardware and kernel
configuration. |
| 8.2 Trigger | Opening the existing guide exposes the stale
instructions. No privileges or special conditions are required. How many
readers acted on them is unknown. |
| 8.3 Severity | **LOW** for kernel operation. The demonstrated failure
is incomplete contributor guidance. No crash, data loss, or actual
disclosure was reported. |
| 8.4 Trade-off | **Meaningful benefit for the affected readers, low
backport risk.** The preferred upstream-tag workflow, the information
needed to request a pickup, and the procedure for an adjusted patch all
match v7.3.6’s English rules. Maintainer review and a successful render
address the main risks of a translation update. |

### Phase 9. Stable decision

**Record: 9.1 — Evidence.** The case for backporting rests on a
demonstrably obsolete instruction, an exact English-source match, review
by a listed translation maintainer, a clean application, and a
successful documentation build. The counterweights are the patch’s size
and its lack of runtime impact. The number of affected readers and any
differently titled stable-list discussion remain unknown. Neither is
needed to establish the documentation defect.

**Record: 9.2 — Criteria.** [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Compared with the exact
English baseline, maintainer-reviewed, author-reported translation
build, and independently rendered locally. |
| Fixes a real user-facing bug | **PASS** | The local translation omits
the preferred submission route and the distinction between a pickup
request and an adjusted backport. |
| Fixes an important runtime issue | **FAIL** | Severity is low. The
defect affects documentation. |
| Small and contained | **FAIL** | Contained to one page, but 208
additions alone exceed the documented 100-line limit. |
| No new features or APIs | **PASS** | Only an existing translated
`.rst` file changes. |
| Applies to this tree | **PASS** | Exact preimage match and successful
`git apply --check`. |

**Record: 9.3 — Exception.** This qualifies under the requested
**documentation-fix exception**. It corrects instructions that
contributors can act on, including which submission route to use and
where to find the patch queues.

**Record: 9.4 — Decision rationale.** The documentation exception
outweighs the size objection here. The larger diff restores sections
that already exist in the authoritative guide shipped in this checkout.
The patch can be taken independently.

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs to
  `41f9ea679839`. Read its full message and trailers with `git show`.
  The checkout-specific project memory directory had no `memory/` index.
- **Phase 2.** Inspected the full diff, both document texts, raw blob
  IDs, and `--numstat`. Confirmed one file, two default-context Git
  hunks, and `+208/−48`. `git show --check` passed.
- **Phase 3.** Used line-range blame, path-limited file and author logs,
  the introducing commit’s file contents, and `git merge-base --is-
  ancestor`. Confirmed `390f915a12a66` is absent from v5.14 and present
  in v5.15-rc1 and local `HEAD`. Inspected `10466b17af65`, verified its
  ancestry, compared English blob IDs, and checked the local maintainer
  entry.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes.
  Inspected the saved 25-message v3 thread, the earlier review, and the
  cover-letter range-diff. Some direct web requests failed and some `b4`
  lookups returned HTTP 503. The retrieved mail verified the revision,
  review, recipients, and reported build. Stable-list mailbox searches
  returned “No results found” for this subject.
- **Phase 5.** Inspected the Taiwanese indexes, disclaimer, candidate
  references, English target labels, and sibling translation. Checked
  the generated HTML links against their destination anchors.
- **Phase 6.** Verified the release with `git describe HEAD` and the
  Makefile. Compared the candidate preimage with `HEAD`, checked local
  file history, and ran a read-only applicability check. A first
  isolated render warned about an omitted English reference page. After
  including that local page, a fresh `sphinx-build -E -W -b html`
  completed with **zero warnings**. This was a focused build.
- **Phase 7.** Inspected `MAINTAINERS` and the latest 20 path-limited
  translation commits to establish ownership and activity.
- **Phase 8.** Traced the documentation navigation and inspected the
  complete changed-file list to establish readership and runtime scope.
  Actual submission failures and reader counts remain unverified.
- **Phase 9.** Compared those findings with the local eligibility and
  size rules and the documentation exception specified for this review.
  All verification commands finished.

**YES**

 .../zh_TW/process/stable-kernel-rules.rst     | 256 ++++++++++++++----
 1 file changed, 208 insertions(+), 48 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/stable-kernel-rules.rst b/Documentation/translations/zh_TW/process/stable-kernel-rules.rst
index 2f8f064f86294..7d286ad54f2ea 100644
--- a/Documentation/translations/zh_TW/process/stable-kernel-rules.rst
+++ b/Documentation/translations/zh_TW/process/stable-kernel-rules.rst
@@ -6,7 +6,7 @@
 
 :Original: :ref:`Documentation/process/stable-kernel-rules.rst <stable_kernel_rules>`
 
-如果想評論或更新本文的內容，請直接聯繫原文檔的維護者。如果你使用英文
+如果想評論或更新本文的內容，請直接聯繫原文件的維護者。如果你使用英文
 交流有困難的話，也可以向中文版維護者求助。如果本翻譯更新不及時或者翻
 譯存在問題，請聯繫中文版維護者::
 
@@ -16,53 +16,213 @@
             - 李陽  Li Yang <leoyang.li@nxp.com>
             - Kangkai Yin <e12051@motorola.com>
             - 胡皓文 Hu Haowen <2023002089@link.tyut.edu.cn>
+            - 葉宸佑 Chen-Yu Yeh <chenyou910331@gmail.com>
 
-所有你想知道的事情 - 關於linux穩定版發佈
-========================================
-
-關於Linux 2.6穩定版發佈，所有你想知道的事情。
-
-關於哪些類型的補丁可以被接收進入穩定版代碼樹，哪些不可以的規則：
-----------------------------------------------------------------
-
-  - 必須是顯而易見的正確，並且經過測試的。
-  - 連同上下文，不能大於100行。
-  - 必須只修正一件事情。
-  - 必須修正了一個給大家帶來麻煩的真正的bug（不是“這也許是一個問題...”
-    那樣的東西）。
-  - 必須修正帶來如下後果的問題：編譯錯誤（對被標記爲CONFIG_BROKEN的例外），
-    內核崩潰，掛起，數據損壞，真正的安全問題，或者一些類似“哦，這不
-    好”的問題。簡短的說，就是一些致命的問題。
-  - 沒有“理論上的競爭條件”，除非能給出競爭條件如何被利用的解釋。
-  - 不能存在任何的“瑣碎的”修正（拼寫修正，去掉多餘空格之類的）。
-  - 必須被相關子系統的維護者接受。
-  - 必須遵循Documentation/translations/zh_CN/process/submitting-patches.rst裏的規則。
-
-向穩定版代碼樹提交補丁的過程：
-------------------------------
-
-  - 在確認了補丁符合以上的規則後，將補丁發送到stable@vger.kernel.org。
-  - 如果補丁被接受到隊列裏，發送者會收到一個ACK回覆，如果沒有被接受，收
-    到的是NAK回覆。回覆需要幾天的時間，這取決於開發者的時間安排。
-  - 被接受的補丁會被加到穩定版本隊列裏，等待其他開發者的審查。
-  - 安全方面的補丁不要發到這個列表，應該發送到security@kernel.org。
-
-審查週期：
-----------
+所有你想知道的事情 - 關於Linux -stable 版本發布
+===============================================
+
+關於哪些類型的補丁會被接收進入 "-stable" 樹、哪些不會被接收的規則：
+
+- 該補丁或一個等效的修復必須已經存在於Linux主線（上游）。
+- 它必須是顯而易見正確的，並且經過測試的。
+- 連同上下文，它不能大於100行。
+- 它必須遵循
+  :ref:`Documentation/process/submitting-patches.rst <submittingpatches>`
+  裡的規則。
+- 它必須要麼修復一個困擾人們的真實的缺陷，要麼只是添加一個裝置ID。
+  對於前者，詳細來說：
+
+  - 它修復的問題，像是oops、當機、資料損壞、真實的安全問題、硬體怪癖
+    （hardware quirk）、建置錯誤（但不包括標記為CONFIG_BROKEN的東西），
+    或者一些“喔，這可不好”之類的問題。
+  - 發行版核心的使用者所報告的嚴重問題，如果修復的是顯著的效能或互動性
+    問題，也可以被考慮。由於這些修復不那麼顯而易見，並且有較高的風險引入
+    不易察覺的迴歸，它們應該只由發行版核心的維護者提交，並附上補充說明，
+    給出指向bugzilla條目（如果存在）的連結，以及關於使用者可見影響的額外
+    資訊。
+  - 不接受“這可能是一個問題...”之類的東西，比如“理論上的競爭條件”，除非
+    同時提供了缺陷如何被利用的解釋。
+  - 不接受對使用者沒有好處的“瑣碎”修復（拼寫更改、空白清理等）。
+
+
+向 -stable 樹提交補丁的流程
+---------------------------
+
+.. note::
+
+   安全補丁不應（只）由 -stable 審查流程處理，而應遵循
+   :ref:`Documentation/process/security-bugs.rst <securitybugs>`
+   的流程。
+
+要向 -stable 樹提交更改，有三個選項：
+
+1. 在你隨後提交到主線的補丁的描述中，加上一個“stable標籤”。
+2. 請求穩定版團隊撿取一個已經合併到主線的補丁。
+3. 向穩定版團隊提交一個與已合併到主線的更改等效的補丁。
+
+以下小節更詳細地描述每個選項。
+
+:ref:`tw_option_1` 是 **強烈** 推薦的做法，它最簡單也最常見。
+:ref:`tw_option_2` 主要用於提交時沒有考慮向後移植的更改。 :ref:`tw_option_3`
+是前兩個選項之外的替代方案，用於已合併到主線的補丁需要調整才能套用到較舊系列
+的情況（例如由於API變化）。
+
+使用選項2或3時，可以要求將你的更改包含到特定的穩定版系列中。這麼做時，要確保
+該修復或等效修復適用於、已提交到、或已經存在於所有仍在維護的較新穩定版樹中。
+這是為了防止使用者日後更新時可能遇到的迴歸，例如一個合併於5.19-rc1的修復被
+向後移植到5.10.y，卻沒有移植到5.15.y。
+
+.. _tw_option_1:
+
+選項1
+*****
+
+要讓你提交到主線的補丁之後被自動撿取到穩定版樹，請在簽署（sign-off）區加上
+這個標籤::
+
+  Cc: stable@vger.kernel.org
+
+當修復未公開的漏洞時，請改用 ``Cc: stable@kernel.org``：它可以降低透過
+'git send-email' 意外將修復公開的機會，因為發送到該地址的郵件不會被投遞到
+任何地方。
+
+補丁合併到主線後，它將被套用到穩定版樹，而無需作者或子系統維護者再做任何
+事情。
+
+要向穩定版團隊發送額外的指示，可使用shell風格的行內註解來傳遞任意的或預定義
+的備註：
+
+* 指明揀選（cherry pick）所需的額外補丁前置條件::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x: a1f84a3: sched: Check for idle
+    Cc: <stable@vger.kernel.org> # 3.3.x: 1b9508f: sched: Rate-limit newidle
+    Cc: <stable@vger.kernel.org> # 3.3.x: fd21073: sched: Fix affinity logic
+    Cc: <stable@vger.kernel.org> # 3.3.x
+    Signed-off-by: Ingo Molnar <mingo@elte.hu>
+
+  上面標籤序列的含義為::
+
+    git cherry-pick a1f84a3
+    git cherry-pick 1b9508f
+    git cherry-pick fd21073
+    git cherry-pick <this commit>
+
+  注意，對於一個補丁系列，你不必把系列中已有的補丁列為前置條件。例如，如果
+  你有如下補丁系列::
+
+    patch1
+    patch2
+
+  其中patch2依賴patch1，如果你已經把patch1標記為穩定版收錄，就不必再把它列
+  為patch2的前置條件。
+
+* 指出核心版本的前置條件::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x
+
+  該標籤的含義為::
+
+    git cherry-pick <this commit>
+
+  對每個從指定版本開始的“-stable”樹執行。
+
+  注意，如果穩定版團隊可以從Fixes:標籤推導出適當的版本，則無需這樣標記。
+
+* 延遲補丁的撿取::
 
-  - 當穩定版的維護者決定開始一個審查週期，補丁將被髮送到審查委員會，以
-    及被補丁影響的領域的維護者（除非提交者就是該領域的維護者）並且抄送
-    到linux-kernel郵件列表。
-  - 審查委員會有48小時的時間，用來決定給該補丁回覆ACK還是NAK。
-  - 如果委員會中有成員拒絕這個補丁，或者linux-kernel列表上有人反對這個
-    補丁，並提出維護者和審查委員會之前沒有意識到的問題，補丁會從隊列中
-    丟棄。
-  - 在審查週期結束的時候，那些得到ACK回應的補丁將會被加入到最新的穩定版
-    發佈中，一個新的穩定版發佈就此產生。
-  - 安全性補丁將從內核安全小組那裏直接接收到穩定版代碼樹中，而不是通過
-    通常的審查週期。請聯繫內核安全小組以獲得關於這個過程的更多細節。
-
-審查委員會：
-------------
-  - 由一些自願承擔這項任務的內核開發者，和幾個非志願的組成。
+    Cc: <stable@vger.kernel.org> # after -rc3
+
+* 指出已知的問題::
+
+    Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.3
+
+此外，stable標籤還有一種變體，可以讓穩定版團隊的向後移植工具（例如AUTOSEL
+或尋找含有'Fixes:'標籤的提交的腳本）忽略一個更改::
+
+     Cc: <stable+noautosel@kernel.org> # reason goes here, and must be present
+
+.. _tw_option_2:
+
+選項2
+*****
+
+如果補丁已經合併到主線，請發送一封電子郵件到stable@vger.kernel.org，內容
+包含補丁的標題、提交ID、你認為它應該被套用的原因，以及你希望它被套用到哪些
+核心版本。
+
+.. _tw_option_3:
+
+選項3
+*****
+
+在確認補丁符合上述規則後，將補丁發送到stable@vger.kernel.org，並註明你希望
+它被套用到的核心版本。這麼做時，你必須在你所提交補丁的更改日誌中註明上游的
+提交ID，並在提交說明文字上方以單獨一行標註，像這樣::
+
+  commit <sha1> upstream.
+
+或者::
+
+  [ Upstream commit <sha1> ]
+
+如果提交的補丁與原始的上游補丁有出入（例如因為需要為較舊的API調整），則必須
+在補丁描述中非常清楚地記錄並說明理由。
+
+
+提交之後
+--------
+
+當補丁被接受進入佇列後，發送者會收到一個ACK；如果補丁被拒絕，則會收到NAK。
+這個回覆可能需要幾天時間，取決於穩定版團隊成員的日程安排。
+
+如果被接受，補丁將被加入 -stable 佇列，供其他開發人員和相關子系統維護者
+審查。
+
+
+審查週期
+--------
+
+- 當 -stable 維護者決定進行審查週期時，補丁將被發送到審查委員會，以及補丁
+  影響領域的維護者（除非提交者就是該領域的維護者），並抄送到linux-kernel
+  郵件列表。
+- 審查委員會有48小時的時間對補丁作出ACK或NAK。
+- 如果補丁被委員會成員拒絕，或者linux-kernel列表上的成員反對這個補丁並提出
+  了維護者和委員會成員沒有意識到的問題，補丁將從佇列中移除。
+- 通過ACK的補丁將作為釋出候選（-rc）版本的一部分再次發布，以供開發人員和
+  測試人員測試。
+- 通常只會產生一個 -rc 版本，然而如果存在未解決的問題，某些補丁可能會被修改
+  或移除，或者有額外的補丁進入佇列。此後會發布更多的 -rc 版本並加以測試，
+  直到不再發現問題為止。
+- 可以在郵件列表上發送帶有任何所需測試資訊的“Tested-by:”郵件來回覆 -rc
+  版本。“Tested-by:”標籤將被收集並加入到發布提交中。
+- 在審查週期結束時，新的 -stable 版本將被發布，其中包含所有排隊的、經過測試
+  的補丁。
+- 安全補丁將由核心安全團隊直接接受進入 -stable 樹，而不經過正常的審查週期。
+  關於這一流程的更多細節，請聯繫核心安全團隊。
+
+
+樹
+--
+
+- 已完成版本和進行中版本的補丁佇列可以在以下位置找到：
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
+
+- 所有穩定版核心的最終定版並打上標籤的版本，可以在以下位置的每個版本各自的
+  分支中找到：
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
+
+- 所有穩定版核心版本的釋出候選版本可以在以下位置找到：
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git/
+
+  .. warning::
+     -stable-rc 樹是stable-queue樹在某個時間點的快照，會頻繁變動，因此會經常
+     被rebase。它只應被用於測試目的（例如供CI系統使用）。
+
+
+審查委員會
+----------
 
+- 審查委員會由一些自願承擔這項任務的核心開發人員組成，還有幾位不是自願的。
-- 
2.53.0

