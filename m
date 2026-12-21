Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875154;
	b=GKb7f+Tn6CaOd2s9KbEnCMvePsScNFuO1fRMPWmL9ClqhTs3gCWk4ySWVJanSRfl3O//
	 oDnZYbVZkmElQ71S+ou2MzLYWCKVCBXde9rREMSG59Y1MNyhmFstxmjwJRA9lXwo4LJ8R
	 GedkIQXO9R/62j7RydQ/puaRFgPORWlmthSpgm7oo9pG6LZ2X39OvJyCEOcQmtqbLtzJ+
	 TKM49trNH3evp4Zytg6iQwVUb+wzYLkpq7V01i907VkDQG31lG4nZAE/JnBCA9RE+u7CU
	 C5yfbspeb2Po2RkOSOqcnzFr75wzYYr74aVk/gGSTTPIeR888fxmJeEVnvuri0S/MYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=vPskcOJFlIpl4sBxGbwZ92hfvTQRzHiBLgD3FOLT3GY=;
	b=UejETtbYyQLy42LuPAxj6epvSOBuppH8l7AbxWumHo86UkYNmq++1HZFqqc6ZIBiP600
	 6/wGNzLg7Nz0DFoNoGfkzLvFU8y8qJvB5UKraUVoncdVhXxWP7Omj3GzJQW8yT2TO7ilf
	 eusdsOJTXQ32sIyzBoHnGuGv8G9VsV3a7IdnDPgwSvOaPye5P018KwcBei8AQLsLQFjCI
	 Yww8HoM1hvqr6PNBudoN7piyPDWf21ZgXVShZjzpPx1CttdiXss8QMRKd/FH6a+UAlsP7
	 x1TwsJczlqPKRg4X5Au+dgp4cPbf5IU/ryyWP+exQaLpz+AC31Q8WLWA409Ro7jJsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwQfIEH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD9360894FD;
	Mon, 21 Dec 2026 17:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwQfIEH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F7E1F000D9;
	Mon, 21 Dec 2026 17:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875154;
	bh=vPskcOJFlIpl4sBxGbwZ92hfvTQRzHiBLgD3FOLT3GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cwQfIEH4a7s4SbWRLMzfRmAjcyimMAfx+uW+/6ceEn51FAtUnDtcUBaW7DRdXOxNS
	 JfLgPsnelLnLM8BxfbrYSGk/H1xUUArcS0PDBn/s1MhNiIjZm8w0wmeXB59H/PVFi8
	 gxvoBGuDQeE3BS9YO5KCFFG4OLS43wcZ0cDRtvwPa0idWBXLdgX0ZI7p4Gy2NbPLey
	 2zlL3Cwopr8wYRdcllVhiqOchFfn4zT8gsblOq0BjngYpzhB79z9uX3VSmcX5xTjUu
	 s2aPqyqreboZIpJELALY+q8rh7XtlNoLr7yGe4l8wZhLi675v0Db/IN0FGd3MAlr5a
	 SbvyQ8gHQmCuw==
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
Subject: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in embargoed-hardware-issues.rst
Date: Mon, 21 Dec 2026 12:06:26 -0500
Message-ID: <20261221171316.1184659-1071-sashal@kernel.org>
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

[ Upstream commit 5f0178db86a3836fcc29ce75a210922806bba020 ]

Localize mainland terms to Taiwanese Mandarin (內核→核心, 硬件→硬體,
信息→資訊, ...) and sync with the English original: silicon-vendor
wording, real PGP/S/MIME key URLs, updated Linux Foundation IT
paragraph, disclosing-party responsibilities, shared-resources rule,
the new "Early access" section, and the current process ambassadors
list. Also fix the broken zh_Contact cross reference.

update to commit cead34ac1ce1 ("MAINTAINERS: update ndesaulniers")

Reviewed-by: Weijie Yuan <wy@wyuan.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `5f0178db86a3` to the checked-out **v7.3.6**
tree. Its Traditional Chinese guide gives a placeholder where a reporter
needs the hardware-security team’s encryption key and tells subscribers
to sign with the server’s key. The patch supplies both published key
URLs and identifies the subscriber as the signer. I verified the URLs,
rendered the page before and after, and confirmed the patch applies
cleanly.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | `docs/zh_TW: process` is the subsystem. The verb is
*localize*. The stated intent is to update Taiwanese terminology and
synchronize the hardware-embargo guide with English. |
| 1.2 Tags | `Reviewed-by: Weijie Yuan <wy@wyuan.org>` · `Assisted-by:
Claude:claude-opus-5` · `Signed-off-by: Chen-Yu Yeh
<chenyou910331@gmail.com>` · `Signed-off-by: Alex Shi
<alexs@kernel.org>`. The commit has no `Fixes`, `Reported-by`, `Tested-
by`, `Acked-by`, `Link`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies stale key locations, disclosure
responsibilities, early-access rules, contacts, and a cross-reference.
`cead34ac1ce1` identifies the English revision used for comparison. The
message gives no crash, affected release, or reported disclosure
incident. |
| 1.4 Understated fix | The subject understates a concrete correction. A
reader following the old subscription instructions is told to use the
wrong party’s signing key. The old initial-contact instructions also
give no usable key URL. |

### Phase 2 — Diff analysis

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file,
`Documentation/translations/zh_TW/process/embargoed-hardware-
issues.rst`, with 122 insertions and 87 deletions. The Git diff has four
hunks. No function changes. |
| 2.2 Hunk 1 | Adds translator credit, localizes terminology, replaces
the key placeholder with PGP and S/MIME URLs, updates the Linux
Foundation IT description, and assigns timely vendor notification to the
disclosing party. |
| 2.2 Hunk 2 | Adds the expert-nomination, private-list, shared-
resource, and early-access rules. It also revises the release and CVE
wording and most of the ambassador table. |
| 2.2 Hunk 3 | Completes the ambassador table, replaces the remailer-
documentation placeholder, corrects `/MIME` to `S/MIME`, and changes the
contact reference from `zh_Contact` to `tw_Contact`. |
| 2.2 Hunk 4 | Changes the subscription signer from the subscription
server to the subscriber and corrects the S/MIME wording in the
description of list mail. |
| 2.3 Mechanism | Documentation correctness. The old contact reference
actually resolves to the Simplified Chinese page when both translations
are built. The patched reference resolves within the Traditional Chinese
page. |
| 2.4 Quality | Both key URLs match the local English guide and returned
the corresponding public key or certificate. All 18 patched ambassador
entries match the English table. One substantive omission persists: the
English coordinated-release section explicitly rules out pre-
notification, and the patched translation still omits that sentence.
[Local English release policy](/home/sasha/linux-
cve/Documentation/process/embargoed-hardware-issues.rst:254) |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame | `390f915a12a66` introduced the translation with the
placeholder URLs, first released in v5.15. Its contact reference
originally pointed to `tw_Contact`. `f949cb759051b` changed that
reference to `zh_Contact`, first released in v6.7. |
| 3.2 Referenced commit | There is no `Fixes` target. I checked the
cited synchronization baseline instead. `cead34ac1ce1` updated the LLVM
ambassador’s email, is an ancestor of local `HEAD`, and contains the
same English policy file as this checkout. |
| 3.3 Related history | The local translation received AMD and Qualcomm
contact fixes in `273aaa24369cb` and `094666eed2ce7`. English commit
`39fef15b5f2d` clarified disclosure restrictions, and `86fee2877f34`
added early access. Both policies are present in the local English file.
|
| 3.4 Author and reviewer | Local `MAINTAINERS` names both Chen-Yu Yeh
and reviewer Weijie Yuan as Traditional Chinese documentation
maintainers. The author’s upstream history includes related translations
of the stable rules, coding style, and process guide. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:27795) |
| 3.5 Prerequisites | The local translation blob is exactly the
candidate’s preimage, `93d21fd889100`. The English policy, local contact
label, and documentation index entry all exist. This patch can be
applied independently of its series. |

### Phase 4 — Mailing-list evidence

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified v3, patch 12 of 16.
The archives show v1, v2, and v3. On v1, Yuan suggested `提前取得` for
“Early access,” which appears in the committed text. On v2, Yuan gave
`Reviewed-by` and accepted retaining the existing translation of “Linux
Foundation Fellow.” v3 is the latest revision of this submission I
found. [Original submission](https://lore.kernel.org/linux-
doc/20260806181949.65648-13-chenyou910331@gmail.com/) · [v1
review](https://lists.openwall.net/linux-kernel/2026/07/23/1534) · [v2
review](https://lkml.iu.edu/2608.0/07875.html) |
| 4.2 Recipients | `b4 dig -w` named Jonathan Corbet, Alex Shi,
Dongliang Mu, Yanteng Si, Weijie Yuan, Hu Haowen, the author, `linux-
doc`, and `linux-kernel`. Yuan supplied the recorded review. [Archived
submission headers](https://lists.openwall.net/linux-
kernel/2026/08/06/2022) |
| 4.3 Bug report | The commit links no incident report. The
documentation errors can be verified directly. The number of readers
affected and any actual failed disclosure are unverified. |
| 4.4 Series | The cover letter describes one document per patch. A
separate November follow-up explicitly identifies the missing pre-
notification sentence and other translation discrepancies. These
omissions already existed in the local page. [Series cover
letter](https://lists.openwall.net/linux-kernel/2026/08/06/2004) ·
[Author’s follow-up](https://lkml.indiana.edu/2611.2/23138.html) |
| 4.5 Stable discussion | I found no stable nomination or objection in
the review messages examined. Direct stable-archive queries failed, so a
separate stable discussion remains unverified and carries no weight in
the verdict. |

### Phase 5 — Semantic analysis

| Step | Record: finding |
|---|---|
| 5.1 Functions | None. Every changed line belongs to one
reStructuredText document. |
| 5.2 Callers | The relevant consumer is the documentation build. The
Traditional Chinese process index explicitly includes this page.
[Process index](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/index.rst:51) |
| 5.3 Callees | There are no executable callees. I checked the rendered
contact reference, key URLs, and remailer link. |
| 5.4 Reachability | A reader can reach the page through the
documentation index, translations index, Traditional Chinese index, and
process index. Reading the instructions requires no kernel configuration
or privilege. |
| 5.5 Sibling pattern | The Simplified Chinese sibling also contains the
placeholder URLs and server-key wording. Its `zh_Contact` reference
points to its own label, explaining where the old Traditional Chinese
link took readers. |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Defect present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The local translation contains both placeholders, the
wrong-language contact reference, and the server-key instruction. [Key
placeholder](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/embargoed-hardware-
issues.rst:38) · [Subscription instruction](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/embargoed-hardware-
issues.rst:223) |
| 6.2 Backport difficulty | `git apply --index --check` passed against
this checkout. No adjustment is needed. |
| 6.3 Equivalent fix | The path-limited history shows earlier contact
corrections. The matching preimage and direct inspection establish that
the key, signer, and navigation defects remain at `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for kernel execution. The affected
audience is readers of the Traditional Chinese hardware-security
disclosure procedure. |
| 7.2 Activity | The recent local `zh_TW` history includes terminology,
broken-link, and malformed-table fixes. This particular guide has six
commits in its local file history. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Traditional Chinese readers preparing an encrypted
hardware-security report or subscribing to an incident-specific list. |
| 8.2 Trigger | Consulting the local guide exposes the faulty directions
deterministically. Reader frequency and the number who acted on them are
unknown. |
| 8.3 Severity | **MEDIUM for the reporting process.** The page
withholds the key location and identifies the wrong signer. No kernel
failure or actual embargo breach was established. |
| 8.4 Trade-off | The benefit is concrete for the affected reader.
Kernel runtime regression risk is negligible because the diff changes
only documentation. The material review risk is translation accuracy,
particularly the remaining omission about pre-notification. |

### Phase 9 — Stable decision

**9.1 Record:** The working key URLs, correct signer, same-language
navigation, maintainer review, and clean application favor backporting.
The size of the localization and incomplete policy synchronization weigh
against taking the whole patch. The missing sentence predates the
candidate, and the verified reporting corrections work independently of
it.

**9.2 Record:** Assessment against the requested criteria and the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS for the reporting corrections |
Compared against local English, fetched both key files, and rendered the
original and patched pages with Sphinx. |
| Fixes a real user-facing bug | PASS | The local text gives unusable
key locations and names the wrong signer. |
| Important issue | PASS under the documentation exception | The errors
affect instructions for confidential reporting and authenticated
subscription. |
| Small and contained | FAIL on size | One document, but 209 changed
lines before context exceeds the local 100-line guideline. |
| No new feature or API | PASS | The translated rules already exist in
this tree’s English policy. |
| Applies to this tree | PASS | Exact preimage and successful indexed
apply check. |

**9.3 Record:** The documentation-fix exception applies. The patch
corrects instructions a reporter needs to carry out the existing
process.

**9.4 Record:** For v7.3.6, the verified corrections justify taking the
one-file patch despite its textual size. The decision does not depend on
an assumed disclosure incident or stable nomination.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full Git commit, author, subject, body, and trailers.
Matched the candidate by subject and blob IDs. |
| 2 | Inspected all four Git hunks and `--numstat`. Compared the English
and translated sections and all 18 ambassador rows. Both key endpoints
returned HTTP 200 and contained the expected key or certificate block. |
| 3 | Ran line-range blame, inspected the original translation and
subsequent reference change, checked release-boundary ancestry, and read
path-limited file and author histories. Verified the cited baseline’s
ancestry and English file contents. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. The basic and recipient
lookups succeeded. Lore returned HTTP 503 during revision and mailbox
retrieval. Archived submissions and reviewer replies supplied the
revision and review evidence. Direct stable searches returned HTTP 403,
and a mirror refused the connection. |
| 5 | Traced the documentation indexes and both language labels. A
focused Sphinx HTML build completed before and after with no diagnostics
for the target page. The generated link moved from the Simplified
Chinese page to `#tw-contact`, and the patched HTML contained both key
links and the early-access section. A full kernel documentation build
was not run. |
| 6 | Checked `git describe HEAD`, the Makefile version, local blob
identity, path history, `git diff --check`, and `git apply --index
--check`. Both diff checks passed. |
| 7 | Read the matching `MAINTAINERS` entry and the latest 20 path-
limited translation history entries. |
| 8 | Compared the actual reporting and subscription instructions with
English. **Unverified:** reader counts, operational incidents, and any
separate stable-list discussion. |
| 9 | Read the checked-out stable rules and weighed their size criterion
against the requested documentation exception and the verified reader
benefit. |

**YES**

 .../process/embargoed-hardware-issues.rst     | 209 ++++++++++--------
 1 file changed, 122 insertions(+), 87 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
index 93d21fd889100..611247c816f42 100644
--- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
@@ -5,115 +5,119 @@
 :Original: :ref:`Documentation/process/embargoed-hardware-issues.rst <embargoed_hardware_issues>`
 :Translator: Alex Shi <alex.shi@linux.alibaba.com>
              Hu Haowen <2023002089@link.tyut.edu.cn>
+             Chen-Yu Yeh <chenyou910331@gmail.com>
 
-被限制的硬件問題
+被限制的硬體問題
 ================
 
 範圍
 ----
 
-導致安全問題的硬件問題與隻影響Linux內核的純軟件錯誤是不同的安全錯誤類別。
+導致安全問題的硬體問題與只影響Linux核心的純軟體錯誤是不同的安全錯誤類別。
 
-必須區別對待諸如熔燬(Meltdown)、Spectre、L1TF等硬件問題，因爲它們通常會影響
-所有操作系統（“OS”），因此需要在不同的OS供應商、發行版、硬件供應商和其他各方
-之間進行協調。對於某些問題，軟件緩解可能依賴於微碼或固件更新，這需要進一步的
-協調。
+必須區別對待諸如熔毀(Meltdown)、Spectre、L1TF等硬體問題，因為它們通常會影
+響所有作業系統（“OS”），因此需要在不同的OS供應商、發行版、晶片供應商、硬體
+整合商和其他各方之間進行協調。對於某些問題，軟體緩解可能依賴於微碼或韌體更
+新，這需要進一步的協調。
 
 .. _tw_Contact:
 
 接觸
 ----
 
-Linux內核硬件安全小組獨立於普通的Linux內核安全小組。
+Linux核心硬體安全小組獨立於普通的Linux核心安全小組。
 
-該小組只負責協調被限制的硬件安全問題。Linux內核中純軟件安全漏洞的報告不由該
-小組處理，報告者將被引導至常規Linux內核安全小組(:ref:`Documentation/admin-guide/
-<securitybugs>`)聯繫。
+該小組只負責協調被限制的硬體安全問題。Linux核心中純軟體安全漏洞的報告不由
+該小組處理，報告者將被引導至常規Linux核心安全小組(
+:ref:`Documentation/admin-guide/<securitybugs>`)聯繫。
 
-可以通過電子郵件 <hardware-security@kernel.org> 與小組聯繫。這是一份私密的安全
-官名單，他們將幫助您根據我們的文檔化流程協調問題。
+可以透過電子郵件 <hardware-security@kernel.org> 與小組聯繫。這是一份私密的安全
+官名單，他們將幫助您根據我們的文件化流程協調問題。
 
-郵件列表是加密的，發送到列表的電子郵件可以通過PGP或S/MIME加密，並且必須使用報告
-者的PGP密鑰或S/MIME證書籤名。該列表的PGP密鑰和S/MIME證書可從
-https://www.kernel.org/.... 獲得。
+郵件列表是加密的，發送到列表的電子郵件可以透過PGP或S/MIME加密，並且必須使
+用報告者的PGP密鑰或S/MIME證書籤名。該列表的PGP密鑰和S/MIME證書可從以下URL
+獲得：
 
-雖然硬件安全問題通常由受影響的硬件供應商處理，但我們歡迎發現潛在硬件缺陷的研究
+  - PGP: https://www.kernel.org/static/files/hardware-security.asc
+  - S/MIME: https://www.kernel.org/static/files/hardware-security.crt
+
+雖然硬體安全問題通常由受影響的晶片供應商處理，但我們歡迎發現潛在硬體缺陷的研究
 人員或個人與我們聯繫。
 
-硬件安全官
+硬體安全官
 ^^^^^^^^^^
 
-目前的硬件安全官小組:
+目前的硬體安全官小組:
 
   - Linus Torvalds（Linux基金會院士）
-  - Greg Kroah Hartman（Linux基金會院士）
+  - Greg Kroah-Hartman（Linux基金會院士）
   - Thomas Gleixner（Linux基金會院士）
 
 郵件列表的操作
 ^^^^^^^^^^^^^^
 
-處理流程中使用的加密郵件列表託管在Linux Foundation的IT基礎設施上。通過提供這項
-服務，Linux基金會的IT基礎設施安全總監在技術上有能力訪問被限制的信息，但根據他
-的僱傭合同，他必須保密。Linux基金會的IT基礎設施安全總監還負責 kernel.org 基礎
-設施。
+處理流程中使用的加密郵件列表託管在Linux基金會的IT基礎設施上。透過提供這項
+服務，Linux基金會IT營運人員在技術上有能力存取被限制的資訊，但根據其僱傭
+合約必須保密。Linux基金會的IT人員還負責營運和管理kernel.org的其餘基礎設施。
 
-Linux基金會目前的IT基礎設施安全總監是 Konstantin Ryabitsev。
+Linux基金會目前的IT專案基礎設施總監是 Konstantin Ryabitsev。
 
 保密協議
 --------
 
-Linux內核硬件安全小組不是正式的機構，因此無法簽訂任何保密協議。核心社區意識到
+Linux核心硬體安全小組不是正式的機構，因此無法簽訂任何保密協議。核心社群意識到
 這些問題的敏感性，並提供了一份諒解備忘錄。
 
 諒解備忘錄
 ----------
 
-Linux內核社區深刻理解在不同操作系統供應商、發行商、硬件供應商和其他各方之間
-進行協調時，保持硬件安全問題處於限制狀態的要求。
+Linux核心社群深刻理解在不同作業系統供應商、發行商、晶片供應商和其他各方之間
+進行協調時，保持硬體安全問題處於限制狀態的要求。
 
-Linux內核社區在過去已經成功地處理了硬件安全問題，並且有必要的機制允許在限制
-限制下進行符合社區的開發。
+Linux核心社群在過去已經成功地處理了硬體安全問題，並且有必要的機制允許在限制
+限制下進行符合社群的開發。
 
-Linux內核社區有一個專門的硬件安全小組負責初始聯繫，並監督在限制規則下處理
+Linux核心社群有一個專門的硬體安全小組負責初始聯繫，並監督在限制規則下處理
 此類問題的過程。
 
-硬件安全小組確定開發人員（領域專家），他們將組成特定問題的初始響應小組。最初
+硬體安全小組確定開發人員（領域專家），他們將組成特定問題的初始響應小組。最初
 的響應小組可以引入更多的開發人員（領域專家）以最佳的技術方式解決這個問題。
 
-所有相關開發商承諾遵守限制規定，並對收到的信息保密。違反承諾將導致立即從當前
-問題中排除，並從所有相關郵件列表中刪除。此外，硬件安全小組還將把違反者排除在
-未來的問題之外。這一後果的影響在我們社區是一種非常有效的威懾。如果發生違規
-情況，硬件安全小組將立即通知相關方。如果您或任何人發現潛在的違規行爲，請立即
-向硬件安全人員報告。
+所有相關開發商承諾遵守限制規定，並對收到的資訊保密。違反承諾將導致立即從當前
+問題中排除，並從所有相關郵件列表中刪除。此外，硬體安全小組還將把違反者排除在
+未來的問題之外。這一後果的影響在我們社群是一種非常有效的威懾。如果發生違規
+情況，硬體安全小組將立即通知相關方。如果您或任何人發現潛在的違規行為，請立即
+向硬體安全人員報告。
 
 流程
 ^^^^
 
-由於Linux內核開發的全球分佈式特性，面對面的會議幾乎不可能解決硬件安全問題。
+由於Linux核心開發的全球分散式特性，面對面的會議幾乎不可能解決硬體安全問題。
 由於時區和其他因素，電話會議很難協調，只能在絕對必要時使用。加密電子郵件已被
 證明是解決此類問題的最有效和最安全的通信方法。
 
 開始披露
 """"""""
 
-披露內容首先通過電子郵件聯繫Linux內核硬件安全小組。此初始聯繫人應包含問題的
-描述和任何已知受影響硬件的列表。如果您的組織製造或分發受影響的硬件，我們建議
-您也考慮哪些其他硬件可能會受到影響。
+披露首先按照上述聯繫方式一節，透過電子郵件聯繫Linux核心硬體安全小組。此
+初始聯繫應包含問題的描述和任何已知受影響晶片的列表。如果您的組織製造或分發
+受影響的硬體，我們建議您也考慮哪些其他硬體可能會受到影響。披露方有責任及時
+聯繫受影響的晶片供應商。
 
-硬件安全小組將提供一個特定於事件的加密郵件列表，用於與報告者進行初步討論、
+硬體安全小組將提供一個特定於事件的加密郵件列表，用於與報告者進行初步討論、
 進一步披露和協調。
 
-硬件安全小組將向披露方提供一份開發人員（領域專家）名單，在與開發人員確認他們
-將遵守本諒解備忘錄和文件化流程後，應首先告知開發人員有關該問題的信息。這些開發
-人員組成初始響應小組，並在初始接觸後負責處理問題。硬件安全小組支持響應小組，
+硬體安全小組將向披露方提供一份開發人員（領域專家）名單，在與開發人員確認他們
+將遵守本諒解備忘錄和文件化流程後，應首先告知開發人員有關該問題的資訊。這些開發
+人員組成初始響應小組，並在初始接觸後負責處理問題。硬體安全小組支援響應小組，
 但不一定參與緩解開發過程。
 
-雖然個別開發人員可能通過其僱主受到保密協議的保護，但他們不能以Linux內核開發
-人員的身份簽訂個別保密協議。但是，他們將同意遵守這一書面程序和諒解備忘錄。
+雖然個別開發人員可能透過其僱主受到保密協議的保護，但他們不能以Linux核心開發
+人員的身份簽訂個別保密協議。但是，他們將同意遵守這一書面程式和諒解備忘錄。
 
 披露方應提供已經或應該被告知該問題的所有其他實體的聯繫人名單。這有幾個目的:
 
-  - 披露的實體列表允許跨行業通信，例如其他操作系統供應商、硬件供應商等。
+  - 披露的實體列表允許跨行業通信，例如其他作業系統供應商、硬體供應商等。
 
   - 可聯繫已披露的實體，指定應參與緩解措施開發的專家。
 
@@ -123,67 +127,97 @@ Linux內核社區有一個專門的硬件安全小組負責初始聯繫，並監
 披露
 """"
 
-披露方通過特定的加密郵件列表向初始響應小組提供詳細信息。
+披露方透過特定的加密郵件列表向初始響應小組提供詳細資訊。
 
-根據我們的經驗，這些問題的技術文檔通常是一個足夠的起點，最好通過電子郵件進行
+根據我們的經驗，這些問題的技術文件通常是一個足夠的起點，最好透過電子郵件進行
 進一步的技術澄清。
 
 緩解開發
 """"""""
 
-初始響應小組設置加密郵件列表，或在適當的情況下重新修改現有郵件列表。
+初始響應小組設定加密郵件列表，或在適當的情況下重新修改現有郵件列表。
 
-使用郵件列表接近於正常的Linux開發過程，並且在過去已經成功地用於爲各種硬件安全
+使用郵件列表接近於正常的Linux開發過程，並且在過去已經成功地用於為各種硬體安全
 問題開發緩解措施。
 
-郵件列表的操作方式與正常的Linux開發相同。發佈、討論和審查修補程序，如果同意，
-則應用於非公共git存儲庫，參與開發人員只能通過安全連接訪問該存儲庫。存儲庫包含
-針對主線內核的主開發分支，並根據需要爲穩定的內核版本提供向後移植分支。
+郵件列表的操作方式與正常的Linux開發相同。發布、討論和審查修補程式，如果同意，
+則應用於非公共git儲存庫，參與開發人員只能透過安全連接存取該儲存庫。儲存庫包含
+針對主線核心的主開發分支，並根據需要為穩定的核心版本提供向後移植分支。
+
+最初的響應小組將根據需要從Linux核心開發人員社群中確定更多的專家。任何相關
+方都可以建議增補專家，每位專家都須符合上述相同的要求。
 
-最初的響應小組將根據需要從Linux內核開發人員社區中確定更多的專家。引進專家可以
-在開發過程中的任何時候發生，需要及時處理。
+引進專家可以在開發過程中的任何時候發生，需要及時處理。
 
 如果專家受僱於披露方提供的披露清單上的實體或其成員，則相關實體將要求其參與。
 
 否則，披露方將被告知專家參與的情況。諒解備忘錄涵蓋了專家，要求披露方確認參與。
 如果披露方有令人信服的理由提出異議，則必須在五個工作日內提出異議，並立即與事件
-小組解決。如果披露方在五個工作日內未作出回應，則視爲默許。
+小組解決。如果披露方在五個工作日內未作出回應，則視為默許。
 
 在確認或解決異議後，專家由事件小組披露，並進入開發過程。
 
+列表參與者不得在私有郵件列表之外交流該問題。列表參與者在處理補丁時不得使用
+任何共享資源（例如僱主的建置農場、CI系統等）。
+
+提前取得
+""""""""
+
+在列表上討論和開發的補丁，既不能分發給任何非響應小組成員的個人，也不能分發
+給任何其他組織。
+
+為了讓受影響的晶片供應商能夠與其內部團隊和產業夥伴合作進行測試、驗證和
+後勤工作，提供了以下例外：
+
+	受影響晶片供應商的指定代表可以在任何時候將補丁移交給該晶片供應商
+	的響應小組。該代表必須將移交一事通知核心響應小組。受影響的晶片
+	供應商必須為與其響應小組共享的任何補丁，制定並維護自己的、與本
+	政策一致的文件化安全流程。
+
+	晶片供應商的響應小組可以依照該晶片供應商的文件化安全流程，將這些
+	補丁分發給其產業夥伴及其內部團隊。來自產業夥伴的反饋會回到晶片
+	供應商，並由晶片供應商轉達給核心響應小組。
+
+	移交給晶片供應商的響應小組後，因晶片供應商的內部團隊或產業夥伴的
+	參與而發生的過早披露，核心響應小組不再承擔任何責任或義務。晶片
+	供應商透過同意本流程來保證這一責任免除。
+
 協調發布
 """"""""
 
-有關各方將協商限制結束的日期和時間。此時，準備好的緩解措施集成到相關的內核樹中
+有關各方將協商限制結束的日期和時間。此時，準備好的緩解措施整合到相關的核心樹中
 併發布。
 
-雖然我們理解硬件安全問題需要協調限制時間，但限制時間應限制在所有有關各方制定、
-測試和準備緩解措施所需的最短時間內。人爲地延長限制時間以滿足會議討論日期或其他
-非技術原因，會給相關的開發人員和響應小組帶來了更多的工作和負擔，因爲補丁需要
-保持最新，以便跟蹤正在進行的上游內核開發，這可能會造成衝突的更改。
+雖然我們理解硬體安全問題需要協調限制時間，但限制時間應限制在所有有關各方制定、
+測試和準備緩解措施所需的最短時間內。人為地延長限制時間以滿足會議討論日期或其他
+非技術原因，會給相關的開發人員和響應小組帶來了更多的工作和負擔，因為補丁需要
+保持最新，以便追蹤正在進行的上游核心開發，這可能會造成衝突的更改。
 
 CVE分配
 """""""
 
-硬件安全小組和初始響應小組都不分配CVE，開發過程也不需要CVE。如果CVE是由披露方
-提供的，則可用於文檔中。
+硬體安全小組和初始響應小組都不分配CVE，開發過程也不需要CVE。如果CVE是由披露方
+提供的，則可用於文件記錄目的。
 
 流程專使
 --------
 
-爲了協助這一進程，我們在各組織設立了專使，他們可以回答有關報告流程和進一步處理
+為了協助這一流程，我們在各組織設立了專使，他們可以回答有關報告流程和進一步處理
 的問題或提供指導。專使不參與特定問題的披露，除非響應小組或相關披露方提出要求。
 現任專使名單:
 
   ============= ========================================================
-  ARM
   AMD		Tom Lendacky <thomas.lendacky@amd.com>
-  IBM
+  Ampere	Darren Hart <darren@os.amperecomputing.com>
+  ARM		Catalin Marinas <catalin.marinas@arm.com>
+  IBM Power	Madhavan Srinivasan <maddy@linux.ibm.com>
+  IBM Z		Christian Borntraeger <borntraeger@de.ibm.com>
   Intel		Tony Luck <tony.luck@intel.com>
   Qualcomm	Trilok Soni <quic_tsoni@quicinc.com>
+  RISC-V	Palmer Dabbelt <palmer@dabbelt.com>
+  Samsung	Javier González <javier.gonz@samsung.com>
 
-  Microsoft	Sasha Levin <sashal@kernel.org>
-  VMware
+  Microsoft	James Morris <jamorris@linux.microsoft.com>
   Xen		Andrew Cooper <andrew.cooper3@citrix.com>
 
   Canonical	John Johansen <john.johansen@canonical.com>
@@ -192,27 +226,28 @@ CVE分配
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-  Amazon
   Google	Kees Cook <keescook@chromium.org>
+
+  LLVM		Nick Desaulniers <ndesaulniers@google.com>
   ============= ========================================================
 
-如果要將您的組織添加到專使名單中，請與硬件安全小組聯繫。被提名的專使必須完全
-理解和支持我們的過程，並且在Linux內核社區中很容易聯繫。
+如果要將您的組織添加到專使名單中，請與硬體安全小組聯繫。被提名的專使必須完全
+理解和支援我們的過程，並且在Linux核心社群中很容易聯繫。
 
 加密郵件列表
 ------------
 
 我們使用加密郵件列表進行通信。這些列表的工作原理是，發送到列表的電子郵件使用
-列表的PGP密鑰或列表的/MIME證書進行加密。郵件列表軟件對電子郵件進行解密，並
-使用訂閱者的PGP密鑰或S/MIME證書爲每個訂閱者分別對其進行重新加密。有關郵件列表
-軟件和用於確保列表安全和數據保護的設置的詳細信息，請訪問:
-https://www.kernel.org/....
+列表的PGP密鑰或列表的S/MIME證書進行加密。郵件列表軟體對電子郵件進行解密，並
+使用訂閱者的PGP密鑰或S/MIME證書為每個訂閱者分別對其進行重新加密。有關郵件列表
+軟體和用於確保列表安全和資料保護的設定的詳細資訊，請見：
+https://korg.wiki.kernel.org/userdoc/remail.
 
-關鍵點
-^^^^^^
+列表密鑰
+^^^^^^^^
 
-初次接觸見 :ref:`zh_Contact`. 對於特定於事件的郵件列表，密鑰和S/MIME證書通過
-特定列表發送的電子郵件傳遞給訂閱者。
+初次接觸見上面的 :ref:`tw_Contact` 一節。 對於特定於事件的郵件列表，密鑰和
+S/MIME證書透過特定列表發送的電子郵件傳遞給訂閱者。
 
 訂閱事件特定列表
 ^^^^^^^^^^^^^^^^
@@ -220,13 +255,13 @@ https://www.kernel.org/....
 訂閱由響應小組處理。希望參與通信的披露方將潛在訂戶的列表發送給響應組，以便
 響應組可以驗證訂閱請求。
 
-每個訂戶都需要通過電子郵件向響應小組發送訂閱請求。電子郵件必須使用訂閱服務器
-的PGP密鑰或S/MIME證書籤名。如果使用PGP密鑰，則必須從公鑰服務器獲得該密鑰，
-並且理想情況下該密鑰連接到Linux內核的PGP信任網。另請參見:
+每個訂戶都需要透過電子郵件向響應小組發送訂閱請求。電子郵件必須使用訂閱者
+的PGP密鑰或S/MIME證書籤名。如果使用PGP密鑰，則必須從公鑰伺服器獲得該密鑰，
+並且理想情況下該密鑰連接到Linux核心的PGP信任網。另請參見:
 https://www.kernel.org/signature.html.
 
-響應小組驗證訂閱者，並將訂閱者添加到列表中。訂閱後，訂閱者將收到來自郵件列表
-的電子郵件，該郵件列表使用列表的PGP密鑰或列表的/MIME證書籤名。訂閱者的電子郵件
-客戶端可以從簽名中提取PGP密鑰或S/MIME證書，以便訂閱者可以向列表發送加密電子
-郵件。
+響應小組驗證訂閱者，並將訂閱者添加到列表中。訂閱後，訂閱者將收到來自郵件列
+表的電子郵件，該郵件列表使用列表的PGP密鑰或列表的S/MIME證書籤名。訂閱者的
+電子郵件客戶端可以從簽名中提取PGP密鑰或S/MIME證書，以便訂閱者可以向列表發
+送加密電子郵件。
 
-- 
2.53.0

