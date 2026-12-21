Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873809;
	b=w8p5r0nNLtrF5qms/ACYj+h6bEsxOnu3aF5hVdog49r5T6QaFVrhwJvGBcPBbyhN8Ft3
	 FGtg8Y6bxs8dUYgjlOAWz206gUuDEn6PIPM0ngDBQiWQtbhDOwdJf2f8/nzbpcLew/F4s
	 VDsz4Ks4spvef1g66vwKyi83gzaJC+U8sULq4HG1p3W7pgn/b2JvQ6VVCV/IzJAAk+62D
	 sI5Ourq23gHN0Sp6rFiQShAChfiIwl3lBfC1gvg0QQ8U59Bub6dMnASTBY/pvyC2kB9Yc
	 RrGYlrAvS97qmmyWBqqFvXrJLBiD7Lpn181DXPKnxNxQjR8m3JC8hHYEvANmiJD9EMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=xjcyISVJpKqdMzOTNvxv80DmYpyhBtBDc+QC+devr7I=;
	b=kw0DZAeEGSGP4KI75uX0ZlQiWrf2psGrfTUqDDgJuNpcIoLX2tGNhOGhXY9+NW+D9Cd8
	 t3hgWFKisqTtQV9w1sZAApHCI6b04wmat+hrmY7q0U/9+UwiNGcwxky5i+qY6x87dk5QN
	 G9SiY02VpsntoQrjb05yPCMjwvVvSfhcNy72166PpgUanVJEtL5cXKNdik22GPdUXeTuc
	 /cSpfVo9GsDUQPrdOJPUc1VwQVdUaIXzPWNPrlDudsXIV1g7eglLAW5U508DRVmHpkx7b
	 TL0D6/UQVgL5XX97BADX+wgcnJnGS79+vtCYSPULygrlC4mxhoOPnLMAyZcUWVMWCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpy1YoOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFFB60839C6;
	Mon, 21 Dec 2026 17:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpy1YoOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243E21F000D9;
	Mon, 21 Dec 2026 17:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873809;
	bh=xjcyISVJpKqdMzOTNvxv80DmYpyhBtBDc+QC+devr7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jpy1YoOCWRv+/4QI07KXBE6V6xHCxav9QWApujYkgtMHTZ+FnRfqQNO9vC421dZ9q
	 8Rr37XAHsPnSiNvXEu/3xYXQLiZgkwdHR2UYtgRj005Wra+0IRDw35V0ZGuHy7WWkS
	 XFF3QhXrFsfwsW1SeVOqxmv5t6wlBrh13hgfD/beHAp/GuoFlMTkeWOpJVYJbcJsYj
	 EYt8hTGA6F/IsQoXyfE4/ctcj5B0rTomCyaLy2pop5uvkjg9JGunb1TBk1XHHHPGRa
	 +EKkOCBn48+MP2IaCRloN4mI8dd/hjfqgS55K3c3E1hFVhD6qtAccAEPQI6kSK0Mlg
	 Wren0SF7kDJdA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in programming-language.rst
Date: Mon, 21 Dec 2026 11:54:08 -0500
Message-ID: <20261221171316.1184659-333-sashal@kernel.org>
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

[ Upstream commit 948224c58c73f27490d789c1ddfc69f98b3ade7b ]

Localize mainland terms to Taiwanese Mandarin (內核→核心, 變量→變數,
函數→函式, ...) and sync with the English original: drop the stale
icc/architecture paragraph, switch to footnote-style references as in
the English text, and add the Rust section, which now states Rust is
supported (no longer experimental) per commit 9fa7153c31a3 ("rust:
conclude the Rust experiment").

update to commit 26a4cfaff82a ("Merge tag 'docs-7.0-2' of
 git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux")

Reviewed-by: Weijie Yuan <wy@wyuan.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `948224c58c73` to the checked-out Linux v7.3.6 tree.** Its
Traditional Chinese guide tells readers that building with Clang
requires third-party patches, omits the supported Rust configuration,
and gives `pure` as the kernel attribute. The candidate corrects all
three against this checkout. It applies cleanly. I found one cosmetic
defect in the rendered page and verified a one-space correction for it.
[Current translation](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/programming-
language.rst:14) · [English original](/home/sasha/linux-
cve/Documentation/process/programming-language.rst:6)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `docs/zh_TW: process`. Action `localize`. The
stated intent is to use Taiwanese Mandarin terminology and synchronize
the programming-language guide with its English original. |
| 1.2 Tags | `Reviewed-by: Weijie Yuan <wy@wyuan.org>` · `Assisted-by:
Claude:claude-opus-5` · `Signed-off-by: Chen-Yu Yeh
<chenyou910331@gmail.com>` · `Signed-off-by: Alex Shi
<alexs@kernel.org>`. These are all the trailers. |
| 1.3 Body | The author identifies the obsolete compiler paragraph,
outdated reference style, and missing Rust section. The body names
`9fa7153c31a3` for Rust support status and `26a4cfaff82a` as the English
baseline. It gives no affected release range or runtime failure report.
|
| 1.4 Hidden fix | The subject understates the change. A reader
consulting this page to choose a compiler gets factually incorrect Clang
guidance. The diff also corrects the attribute spelling to `__pure`. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`Documentation/translations/zh_TW/process/programming-language.rst`,
with 43 insertions and 55 deletions in one hunk. No functions change. |
| 2.2 Before and after | The hunk adds translator credit, localizes the
title and terminology, replaces the joint Clang/ICC caveat with a link
to the Clang build guide, corrects `pure` to `__pure`, adds the Rust
section covering `CONFIG_RUST`, `rustc`, edition 2021 and unstable
features, and converts the reference list to named citations. |
| 2.3 Mechanism | Documentation drift. The local Makefile selects Clang
under `LLVM`, passes `-std=gnu11`, and uses `--edition=2021` for kernel
Rust. The attribute header defines `__pure`.
[Makefile](/home/sasha/linux-cve/Makefile:483) · [Compiler attribute
definition](/home/sasha/linux-
cve/include/linux/compiler_attributes.h:323) |
| 2.4 Quality | All 11 citations resolve and match the English page’s
URLs. The Clang guide link resolves. A focused Sphinx build exposed one
blemish that produces no warning: the missing space between `用` and the
opening backticks around `gcc` displays the backticks to readers. Adding
that space restored code formatting in a second render. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `390f915a12a66` introduced the translation, including the
stale Clang wording and `pure` example. Ancestry brackets its first
mainline release at v5.15. The English Clang correction,
`905705a8fd432`, predates the translation. |
| 3.2 Introducing commit | There is no `Fixes:` target. I followed both
body references. `9fa7153c31a3` removed “experimental” from the English
Rust description. Both it and `26a4cfaff82a` are ancestors of local
`HEAD`. |
| 3.3 Related changes | English commit `38484a1d0c505` removed the ICC
paragraph and `0b02076f99533` added Rust. The local translation’s
subsequent file history contains the GNU11 update and two email edits.
The compiler paragraph survived those edits. |
| 3.4 Author | The local `MAINTAINERS` file lists both author Chen-Yu
Yeh and reviewer Weijie Yuan as Traditional Chinese documentation
maintainers. The author’s path-limited history at the candidate includes
companion updates to the email-client, licensing and other process
guides. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:27795) |
| 3.5 Dependencies | The English page at the cited baseline and at local
`HEAD` has the identical Git blob. The existing LLVM label, Rust guide
and Kconfig entry satisfy the page’s references independently of the
companion patches. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID
to v3, patch 06/16. Its revision search found v1, v2 and v3. On v1,
Weijie Yuan raised commit-message wrapping and supplied `Reviewed-by`.
On v3, Yuan said the v2 issues had been resolved. The author reported
building the translated HTML without new warnings. [Patch
review](https://lore.kernel.org/all/amDY41uKaPWM0Vqj@wyuan.org/) · [v3
cover letter and test report](https://lore.kernel.org/all/20260806181949
.65648-1-chenyou910331@gmail.com/) · [v3 review
conclusion](https://lore.kernel.org/all/anx4SPAL0Yx13xk5@wyuan.org/) |
| 4.2 Recipients | `b4 dig -w` identified Jonathan Corbet, Alex Shi,
Dongliang Mu, Yanteng Si, Weijie Yuan, Hu Haowen, the author, `linux-
doc` and `linux-kernel`. Yuan supplied the recorded review. [Original su
bmission](https://lore.kernel.org/all/20260806181949.65648-7-
chenyou910331@gmail.com/) |
| 4.3 Bug report | The commit has no `Reported-by:` or bug-report link.
The discrepancy is directly verifiable in the checkout. The number of
affected readers is unknown. |
| 4.4 Series | The cover letter identifies this as a per-document update
within a 16-patch translation series. The page builds and its citations
resolve without the series glossary or sibling edits. |
| 4.5 Stable discussion | Searches of the stable archive for the
filename and localization subject returned zero matches. I found no
stable nomination or patch-specific objection in the retrieved
discussion. |

### Phase 5 — Semantic analysis

| Step | Record: |
|---|---|
| 5.1 Functions | None. The complete change is reStructuredText. |
| 5.2 Callers | The documentation equivalent is the existing
`programming-language` entry in the translated process index. [Process
index](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/index.rst:33) |
| 5.3 Callees | The page points readers to the English original, the
LLVM build guide, compiler attributes, and the Rust guide. The local
targets exist. The eight old reference labels occur only in the page
being replaced. |
| 5.4 Reachability | Readers can navigate from the translations index
through Traditional Chinese → process → programming language. No
syscall, boot, or device path executes this file. [Traditional Chinese
index](/home/sasha/linux-
cve/Documentation/translations/zh_TW/index.rst:31) |
| 5.5 Similar patterns | The local Simplified Chinese page also uses
locale-prefixed citations and has a Rust section, though it still
describes support as experimental. The English original establishes the
correct wording for this checkout. [Simplified Chinese
guide](/home/sasha/linux-
cve/Documentation/translations/zh_CN/process/programming-
language.rst:30) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both the committed and working-tree translation match
the candidate preimage `d2c64a5599e83`. The obsolete paragraph is
present at lines 19–20. [Affected text](/home/sasha/linux-
cve/Documentation/translations/zh_TW/process/programming-
language.rst:19) |
| 6.2 Backport difficulty | `git apply --check --verbose` passed on this
checkout. No prerequisite patch or conflict resolution is needed. The
optional one-space rendering correction is independent of applicability.
|
| 6.3 Equivalent fix | File history and direct content inspection
confirm that the local translation still lacks the Clang correction, the
`__pure` spelling and the Rust section. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for runtime impact. The affected
component is the Traditional Chinese developer documentation. |
| 7.2 Activity | The last 20 path-limited entries show ongoing
translation and reference maintenance, including terminology and
malformed-table fixes. This specific page has only four commits in local
history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of the Traditional Chinese process guide,
particularly developers choosing a toolchain or looking up kernel
attributes. |
| 8.2 Trigger | Reading the existing page exposes the incorrect
guidance. There is no configuration, privilege or timing requirement to
read it. Readership frequency is unverified. |
| 8.3 Severity | **LOW**. The demonstrated failure is misleading
developer guidance. No failed build, crash, corruption or security
impact was reported for this translation. |
| 8.4 Trade-off | The benefit is accurate, release-specific build
guidance. Runtime regression risk is negligible because the diff changes
one document. The observed downside is cosmetic and has a verified one-
space remedy. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** three verifiable factual corrections,
an exact local preimage, matching English baseline, maintainer review
and successful rendering. **Against:** low severity, a literal markup
blemish, and a large hunk for stable. **Unverified:** readership and any
actual failed build attributable to the old text. Neither is needed to
establish the documentation error. |
| 9.2 Stable criteria | The six results appear below. |
| 9.3 Exception | The requested documentation-fix exception applies. The
compiler-support statement and attribute spelling give this patch value
beyond terminology preferences. |
| 9.4 Decision basis | The corrected guidance describes v7.3.6
accurately and can be taken independently. That benefit outweighs the
presentation defect and the hunk-size overrun for this single
documentation page. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Correct and tested | **PASS** | The technical claims match local
sources. The author reported a documentation build, and the focused
local build passed. The `gcc` rendering caveat is cosmetic. |
| 2. Real user-facing bug | **PASS** | The translation explicitly tells
readers third-party patches are needed for Clang. The local build guide
documents `make LLVM=1`. [LLVM instructions](/home/sasha/linux-
cve/Documentation/kbuild/llvm.rst:29) |
| 3. Important runtime or security issue | **FAIL** | Severity is low
and confined to documentation. |
| 4. Small and contained | **FAIL** on the literal size limit | Scope is
one page, but the default unified hunk has 114 lines including context:
43 added, 55 removed and 16 context. The local rule specifies 100
including context. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 5. No new feature or API | **PASS** | Rust support and `CONFIG_RUST`
already exist in this tree. [Kconfig](/home/sasha/linux-
cve/init/Kconfig:2257) |
| 6. Applies to the local tree | **PASS** | Exact preimage match and
successful `git apply --check`. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` confirmed the hash, author, full body, two cited commits and four
trailers. |
| 2 | Inspected `git show --numstat`, the full hunk, and the local
English page, Makefile, Kconfig, Rust source and attribute header. `git
diff --check` passed. Compared all 11 citation definitions and URLs and
inspected their HTML targets. Before-and-after focused Sphinx builds
passed. A kernel-configured focused build reproduced the visible
backticks, and a separately rendered one-space edit corrected them. The
initial kernel-configured attempt required retrying with the temporary
source under a directory named `Documentation`. |
| 3 | Blamed both language pages, inspected the introducing and follow-
up commits, bracketed the translation’s introduction with release
ancestry checks, ran path-limited file and author histories, checked
`MAINTAINERS`, and verified both body references with `git merge-base
--is-ancestor`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`, read the archived thread and
retrieved the patch-specific v1 review with `lei`. Direct web fetch
failed, one broader archive query returned HTTP 503, and the initial
revision lookup timed out. The narrower archive queries and retried `b4
-a` completed. The stable subject searches returned zero results. |
| 5 | With no semcode tool available, searched the documentation
indexes, old labels, new citation names and sibling translations.
Inspected the actual LLVM label, Rust guide, and generated link
destinations. |
| 6 | Checked `git describe HEAD`, Makefile version fields, committed
and working-tree blob IDs, English baseline blob identity, local file
history and forward patch application. The reviewed working-tree file
was unchanged. |
| 7 | Checked the last 20 translation-subsystem history entries and the
complete local history of the affected page to distinguish subsystem
activity from page-specific churn. |
| 8 | Traced the documentation navigation path and checked the full
changed-file inventory. These establish who encounters the text and
bound the impact to documentation. Reader counts and downstream build
failures remain unverified. |
| 9 | Read the checkout’s stable rules and counted the unified hunk
including context. Assessed the size overrun explicitly alongside the
requested documentation exception. |

**YES**

 .../zh_TW/process/programming-language.rst    | 98 ++++++++-----------
 1 file changed, 43 insertions(+), 55 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/programming-language.rst b/Documentation/translations/zh_TW/process/programming-language.rst
index d2c64a5599e83..a5466047b90c1 100644
--- a/Documentation/translations/zh_TW/process/programming-language.rst
+++ b/Documentation/translations/zh_TW/process/programming-language.rst
@@ -5,71 +5,59 @@
 :Original: :ref:`Documentation/process/programming-language.rst <programming_language>`
 :Translator: Alex Shi <alex.shi@linux.alibaba.com>
              Hu Haowen <2023002089@link.tyut.edu.cn>
+             Chen-Yu Yeh <chenyou910331@gmail.com>
 
 .. _tw_programming_language:
 
-程序設計語言
-============
+程式語言
+========
 
-內核是用C語言 :ref:`c-language <tw_c-language>` 編寫的。更準確地說，內核通常是用 :ref:`gcc <tw_gcc>`
-在 ``-std=gnu11`` :ref:`gcc-c-dialect-options <tw_gcc-c-dialect-options>` 下編譯的：ISO C11的 GNU 方言
+Linux核心是用C程式語言 [zh_tw_c-language]_ 編寫的。更準確地說，核心通常使
+用``gcc`` [zh_tw_gcc]_ 編譯，並且使用 ``-std=gnu11``
+[zh_tw_gcc-c-dialect-options]_：這是 ISO C11 的 GNU 方言。``clang``
+[zh_tw_clang]_ 也得到了支援，詳見文件：
+:ref:`使用 Clang/LLVM 建置 Linux <kbuild_llvm>`。
 
-這種方言包含對語言 :ref:`gnu-extensions <tw_gnu-extensions>` 的許多擴展，當然，它們許多都在內核中使用。
-
-對於一些體系結構，有一些使用 :ref:`clang <tw_clang>` 和 :ref:`icc <tw_icc>` 編譯內核
-的支持，儘管在編寫此文檔時還沒有完成，仍需要第三方補丁。
+這種方言包含對C語言的許多擴展 [zh_tw_gnu-extensions]_，當然，它們許多都在核心
+中使用。
 
 屬性
 ----
 
-在整個內核中使用的一個常見擴展是屬性（attributes） :ref:`gcc-attribute-syntax <tw_gcc-attribute-syntax>`
-屬性允許將實現定義的語義引入語言實體（如變量、函數或類型），而無需對語言進行
-重大的語法更改（例如添加新關鍵字） :ref:`n2049 <tw_n2049>`
-
-在某些情況下，屬性是可選的（即不支持這些屬性的編譯器仍然應該生成正確的代碼，
-即使其速度較慢或執行的編譯時檢查/診斷次數不夠）
-
-內核定義了僞關鍵字（例如， ``pure`` ），而不是直接使用GNU屬性語法（例如,
-``__attribute__((__pure__))`` ），以檢測可以使用哪些關鍵字和/或縮短代碼, 具體
-請參閱 ``include/linux/compiler_attributes.h``
-
-.. _tw_c-language:
-
-c-language
-   http://www.open-std.org/jtc1/sc22/wg14/www/standards
-
-.. _tw_gcc:
-
-gcc
-   https://gcc.gnu.org
-
-.. _tw_clang:
-
-clang
-   https://clang.llvm.org
+在整個核心中使用的一個常見擴展是屬性（attributes）
+[zh_tw_gcc-attribute-syntax]_。屬性允許將實作定義的語義引入語言實體（如變
+數、函式或型別），而無需對語言進行重大的語法更改（例如添加新關鍵字）
+[zh_tw_n2049]_。
 
-.. _tw_icc:
+在某些情況下，屬性是可選的（即不支援這些屬性的編譯器仍然應該產生正確的程式碼，
+即使其速度較慢或執行的編譯時檢查/診斷次數不夠）。
 
-icc
-   https://software.intel.com/en-us/c-compilers
+核心定義了偽關鍵字（例如， ``__pure`` ），而不是直接使用GNU屬性語法（例如,
+``__attribute__((__pure__))`` ），以檢測可以使用哪些關鍵字和/或縮短程式碼，
+具體請參閱 ``include/linux/compiler_attributes.h``
 
-.. _tw_gcc-c-dialect-options:
-
-c-dialect-options
-   https://gcc.gnu.org/onlinedocs/gcc/C-Dialect-Options.html
-
-.. _tw_gnu-extensions:
-
-gnu-extensions
-   https://gcc.gnu.org/onlinedocs/gcc/C-Extensions.html
-
-.. _tw_gcc-attribute-syntax:
-
-gcc-attribute-syntax
-   https://gcc.gnu.org/onlinedocs/gcc/Attribute-Syntax.html
-
-.. _tw_n2049:
-
-n2049
-   http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2049.pdf
+Rust
+----
 
+核心支援 Rust 程式語言 [zh_tw_rust-language]_，並可以透過設定選項
+``CONFIG_RUST`` 來啟用。Rust 程式碼使用 ``rustc`` [zh_tw_rustc]_ 編譯器在
+``--edition=2021`` [zh_tw_rust-editions]_ 選項下進行編譯。版本（Editions）是
+一種在語言中引入非後向相容的小型變更的方式。
+
+除此之外，核心中還使用了一些不穩定的特性 [zh_tw_rust-unstable-features]_。
+這些不穩定的特性將來可能會發生變化，因此，一個重要的目標是達到僅使用穩定特性
+的程度。
+
+具體請參閱 Documentation/rust/index.rst
+
+.. [zh_tw_c-language] http://www.open-std.org/jtc1/sc22/wg14/www/standards
+.. [zh_tw_gcc] https://gcc.gnu.org
+.. [zh_tw_clang] https://clang.llvm.org
+.. [zh_tw_gcc-c-dialect-options] https://gcc.gnu.org/onlinedocs/gcc/C-Dialect-Options.html
+.. [zh_tw_gnu-extensions] https://gcc.gnu.org/onlinedocs/gcc/C-Extensions.html
+.. [zh_tw_gcc-attribute-syntax] https://gcc.gnu.org/onlinedocs/gcc/Attribute-Syntax.html
+.. [zh_tw_n2049] http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2049.pdf
+.. [zh_tw_rust-language] https://www.rust-lang.org
+.. [zh_tw_rustc] https://doc.rust-lang.org/rustc/
+.. [zh_tw_rust-editions] https://doc.rust-lang.org/edition-guide/editions/
+.. [zh_tw_rust-unstable-features] https://github.com/Rust-for-Linux/linux/issues/2
-- 
2.53.0

