Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875070;
	b=IPEuF0Nqzxo7w9MPpEBZ77EeEFtWIYCL+LPZSduzibwXvYc8UkjR3cDRQD4oEsZOKdd/
	 t/Fc4eiDGUXW7aBzu7uMJqd85qS2HUA/M20kBtp+JA6bmxAAX7jE/WWUt7srLR7/z5U6G
	 XOcznAxuG9jCtEqhquEQkV0LH/DR2J3cd178t3IWenv42kuNmVohA63aDCMgCMx7TMSxq
	 T9+ljKdQ6s8vv9ONudgAm8r2LyenW+Ucy61vx+zO7Gzb7qH/BbHd3CRJza/DHktbGjZQt
	 Y1XoWajdVOWgftgZ6Y8HCMZ7T1c+lo5HBSFmm0LJtdlDVkyVRzpu+jm5N87WqGNKo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y+wiFTEiNY1fY6trtvUb6zz8c8x8AQF/uiuQjhH8Cb0=;
	b=dz3rHMlBpe7kyIGnHipMrEYTlBSbZfUuyz2m+3ZTRsQB5hAhKhg1+B7H+aU/JLIBaCtP
	 M/GkybhsxNV1dVocBZVKbBkERN7TBlMLMf61W6bGTPtJENlA7GRVCj3NQJnc83a8hjt/G
	 o5+GeEnSO/NtbHO7IFP5LbPSmrU4JJdD5fxlaMp+j5SrfJXR2yzgxCmxlFIdBSP1vdsPo
	 IYvxTAz0ChMWDdzqcTYwp+DWbA8kKKOcg9jXldjMZMN16td5CB5KNgezsNCfXO/PGnjm0
	 StNl1FR0+aC8A9cYfUBx8SXjk0c9nd2FiRlACP+iOOI+PCdB9oiKu9qZJZ1gq2mpU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCCrqnw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27836088A1D;
	Mon, 21 Dec 2026 17:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCCrqnw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786E51F000DE;
	Mon, 21 Dec 2026 17:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875070;
	bh=Y+wiFTEiNY1fY6trtvUb6zz8c8x8AQF/uiuQjhH8Cb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCCrqnw5mYmu+686b7Pa0XhUlL59r1CZbiV0ZykbxxHmeKbbHlwk3QImD8JmcZWx6
	 vh6Bp/3WF5l9vruHA8Ce69qJHKNmvqKNlPJxnV56CWfvVZPpz7/NxNNmuSq0Mlp/NI
	 8EtOErIw/H4ikhH6ADvjxJ5G6GlTfNSe7jwPk5r1FSiYpsgF3sUfozWM95UjD/mje0
	 iWHqjNaNKEWu9yM9aC3Et4vjqKuJsL9ulVFGOF8/SiDsaOjlS8rexiaF7VX/lTu4SF
	 aEu4/AiZEx2Gxw+ejKZtOZtzMoLn1lhBp43LTaIYuUzLI5dts12/jUbXwzS15k6HY9
	 Ykrd/6NtdXyRw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Doehyun Baek <doehyunbaek@gmail.com>,
	Alex Shi <alexs@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	siyanteng@loongson.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] docs/zh_CN: update DAMON start translation
Date: Mon, 21 Dec 2026 12:05:39 -0500
Message-ID: <20261221171316.1184659-1024-sashal@kernel.org>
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

From: Doehyun Baek <doehyunbaek@gmail.com>

[ Upstream commit 4bc546fdee6e96e8c7310805a499176db4996217 ]

Update the Chinese translation of .../admin-guide/mm/damon/start.rst.

Update the translation through commit c9380cdd949d
("Docs/{admin-guide,mm}/damon: fix DAMON documentation details").

Signed-off-by: Doehyun Baek <doehyunbaek@gmail.com>
Signed-off-by: Alex Shi <alexs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4bc546fdee6e9` to the checked-out Linux v7.3.6 tree.** Its
Simplified Chinese DAMON guide still teaches a deprecated heatmap
command and scheme-file format. The proposed translation brings all six
example blocks into byte-for-byte agreement with this tree’s English
guide. It applies cleanly and renders successfully. The one drawback is
the loss of a working `sysfs` hyperlink. [Local Chinese
guide](/home/sasha/linux-cve/Documentation/translations/zh_CN/admin-
guide/mm/damon/start.rst:60) · [Local English guide](/home/sasha/linux-
cve/Documentation/admin-guide/mm/damon/start.rst:111)

### Phase 1. Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `docs/zh_CN`, verb `update`. The stated intent is to
bring the DAMON getting-started translation up to date. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Doehyun Baek
<doehyunbaek@gmail.com>` and `Signed-off-by: Alex Shi
<alexs@kernel.org>`. |
| 1.3 Body | The author names `c9380cdd949d` as the translation
baseline. The message gives no affected release, failed command, crash,
or user report. |
| 1.4 Hidden fix | The history substantiates a documentation defect
behind the neutral subject. `60eb644b01279` identifies the old DAMOS
scheme-file format as deprecated. `d24393450b830` identifies `damo
report heats` as deprecated and recommends `damo start` for the scheme
example. |

### Phase 2. Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `Documentation/translations/zh_CN/admin-
guide/mm/damon/start.rst`, with 54 insertions and 9 deletions. All edits
are reStructuredText. |
| 2.2 Before and after | The first edit retains the mounted-`sysfs`
requirement, removes its hyperlink, adds a live snapshot example, and
moves the `masim` build before its first use. The recording example then
reuses that build. The visualization edit replaces `damo report heats
--heatmap stdout` with `damo report heatmap`. The pageout edit replaces
a scheme file and `damo schemes -c` with one `damo start` command that
explicitly identifies the target PID. |
| 2.3 Mechanism | The translated examples lagged behind the English
guide as DAMO’s command syntax evolved. The replacement preserves the
pageout example’s thresholds of at least 4 KiB, zero accesses, and an
age of at least 60 seconds. |
| 2.4 Quality and risk | All six proposed example blocks, including
sample output, match the local English source exactly. A focused Sphinx
build rendered the snapshot heading and all six blocks. I also verified
that the removed `sysfs` link resolves in this tree. Its loss is a minor
navigation regression. |

### Phase 3. Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `94b140b085972`, first present in v5.18, introduced the
translated heatmap and scheme-file examples. They became stale later.
The English scheme-format correction first appeared in v6.5 and the
heatmap command update in v6.14. `9a833802a04d5` introduced the
translated `sysfs` link. |
| 3.2 Referenced commit | There is no `Fixes:` trailer. I checked the
named baseline separately. `c9380cdd949d` changes English `usage.rst`
and `design.rst`. Local commit `914a458277987` has the identical patch
ID. Neither changes `start.rst`. |
| 3.3 Related history | The relevant English changes are `60eb644b01279`
for scheme syntax, `752f18b9d9c23` for snapshots, `d24393450b830` for
updated commands, and `bff3026320ada` for explicit `--target_pid`. All
four are ancestors of local `HEAD`. |
| 3.4 Author | Doehyun Baek also contributed the DAMON design,
statistics, and index translations in the series. `MAINTAINERS` lists
signatory Alex Shi as a Chinese documentation maintainer. |
| 3.5 Prerequisites | The candidate can be applied independently. The
translated page and its index entry exist, and the English guide already
documents every example. |

### Phase 4. Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v8 patch 4/7 by patch
ID. It identified series revisions v1, v3, v4, v6, v7, and v8. The
archives also confirm v2 of the earlier series. The v6, v7, and v8
patches for this page have identical before-and-after blob IDs. V8 was
the latest match found. [V6 patch](https://lists.openwall.net/linux-
kernel/2026/07/08/568) · [V7
patch](https://lkml.iu.edu/2608.1/07237.html) · [V8 Lore submission](htt
ps://lore.kernel.org/r/20260818070358.455768-5-doehyunbaek@gmail.com) |
| 4.2 Review | Recipients included Chinese documentation maintainers
Alex Shi and Yanteng Si, reviewer Dongliang Mu, DAMON maintainer SJ
Park, Jonathan Corbet, Shuah Khan, and the DAMON, MM, documentation, and
kernel lists. Dongliang suggested terminology changes across the series.
The automated reply to patch 4 reported no issue. Alex acknowledged the
series. The retrieved thread contains no patch-specific human test
report, objection, or stable nomination. [Original
recipients](https://lists.openwall.net/linux-kernel/2026/08/18/447) ·
[Series discussion](https://lore.kernel.org/r/33037304-19c4-4d28-a550-
b0b45a560f55@gmail.com) |
| 4.3 Bug report | The candidate has no `Reported-by:` or `Link:`
trailer. The evidence for the stale instructions comes from the English
guide’s history. The number of affected readers is unverified. |
| 4.4 Series | The six sibling patches cover design, statistics, the
index, usage, reclaim, and LRU sorting. Patch 4 changes only the
existing start page and passes the apply check independently. [Series
cover letter](https://lkml.rescloud.iu.edu/2608.2/03286.html) |
| 4.5 Stable discussion | The retrieved thread and indexed search
yielded no stable-specific rationale either way. Direct stable-archive
searches returned HTTP 403, so wider stable-list discussion remains
unverified. |

### Phase 5. Semantic analysis

| Step | Record: |
|---|---|
| 5.1 Functions | The diff changes no functions or executable files. |
| 5.2 Callers | The relevant entry point is the `start` entry in the
Chinese DAMON guide’s `toctree`. [Local index](/home/sasha/linux-
cve/Documentation/translations/zh_CN/admin-guide/mm/damon/index.rst:19)
|
| 5.3 Callees | The shell commands and sample output render as literal
blocks. Building or reading the guide does not execute them. |
| 5.4 Reachability | A reader reaches the stale examples by opening the
guide. Following the examples is a separate action. The patch changes no
syscall, interrupt, or kernel execution path. |
| 5.5 Similar patterns | A scoped search found the same old heatmap and
scheme-file examples in the Traditional Chinese guide. That file is
outside this candidate. |

### Phase 6. Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Presence | Both `git describe HEAD` and `make -s kernelversion`
identified v7.3.6, at `1a0388846138`. The stale heatmap example is at
line 60 and the scheme-file invocation at line 124 of the local Chinese
guide. |
| 6.2 Application | The local file and candidate preimage have the same
Git blob ID, `cff7b6f98c594`. `git apply --check --index --verbose`
passed without adjustment. |
| 6.3 Equivalent fixes | The local English guide contains the
corrections. The Chinese page’s content and path history confirm that it
still needs this update. |

### Phase 7. Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral** for this change. Its scope is the
Simplified Chinese administration guide for DAMON. |
| 7.2 Activity | The local Chinese start page has three commits in its
history. The English DAMON administration directory shows continuing
updates through July 2026. The two histories explain how the examples
diverged. |

### Phase 8. Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Simplified Chinese readers using the DAMON getting-
started guide, particularly administrators following the monitoring and
pageout examples. |
| 8.2 Trigger | Any reader can encounter the stale instructions. The
revised monitoring and pageout examples use `sudo`. Exposure depends on
consulting the guide and the installed DAMO version. |
| 8.3 Severity | **Low.** The verified failure is inaccurate guidance
about the recommended tool syntax. The evidence does not establish that
every old command fails on every DAMO release. |
| 8.4 Trade-off | The benefit is concrete for readers following the
tutorial. Regression risk is low and confined to documentation. Updating
the commands outweighs the loss of the `sysfs` link. |

### Phase 9. Decision

**9.1 Record:** The case for backporting rests on documented
deprecations, exact agreement with this release’s English examples,
successful rendering, and clean application. The drawbacks are low
severity and the lost hyperlink. I did not execute DAMO against a live
workload. The verdict does not depend on runtime test coverage or
mailing-list nomination.

**9.2 Record:** I checked the requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for the documentation change.
All example blocks match the English guide and render in Sphinx. |
| Fixes a real user-facing bug | **PASS.** The guide teaches syntax
documented as deprecated. |
| Fixes a serious runtime issue | **FAIL.** The verified impact is a
low-severity documentation defect. |
| Small and contained | **PASS.** One page, 63 changed lines, 87 lines
including standard diff context. |
| No new feature or API | **PASS.** The examples describe existing
operations. |
| Applies to this tree | **PASS.** Exact preimage match and successful
apply check. |

**9.3 Record:** The documentation-fix exception applies. Correcting
commands readers are instructed to run provides a practical benefit.

**9.4 Record:** Backport the candidate to v7.3.6 as submitted. It needs
no sibling patch or kernel-side change.

### Verification

- **Phase 1.** Located the commit by path-limited history and inspected
  the full Git message, author, committer, and trailers.
- **Phase 2.** Inspected the complete diff, `--numstat`, whitespace
  check, and context count. Compared all six indented example blocks
  with local English and rendered both page versions. An initial
  isolated build omitted the `sysfs` target. Repeating it with the real
  target confirmed the original hyperlink works and both start pages
  render without page warnings.
- **Phase 3.** Ran scoped blame, file and author histories, subject
  searches, release-tag ancestry checks, and `HEAD` ancestry checks.
  Inspected the English correction messages and compared patch IDs for
  the cited baseline and its local equivalent.
- **Phase 4.** Ran `b4 dig` and its revision, recipient, and mbox modes
  separately after the combined invocation rejected mutually exclusive
  options. Read the retrieved thread and cross-checked archived
  submissions. Some Lore requests returned 503, direct archive reads
  returned 403, and one mirror was unreachable. V5 and a comprehensive
  stable-list history remain **unverified**. [Earlier v2
  submission](https://lists.openwall.net/linux-kernel/2026/06/08/316)
- **Phase 5.** Semcode was unavailable. Inspected the diff, `toctree`,
  parsed Sphinx literal blocks, and sibling translations using local
  source and scoped `git grep`.
- **Phase 6.** Checked the release, HEAD, file history, preimage and
  working-file hashes, and clean application. The target file remained
  unmodified.
- **Phase 7.** Checked the Chinese documentation, DAMON, and
  documentation maintainer entries and both documentation directories’
  scoped histories.
- **Phase 8.** Checked the displayed commands, prerequisites,
  deprecation explanations, and rendered link behavior. Local `damo` was
  unavailable. Live command behavior and reader counts remain
  **unverified**.
- **Phase 9.** Read the checked-out stable rules and verified upstream
  ancestry, diff size, page scope, rendering, and local applicability
  before weighing the documentation exception.

**YES**

 .../zh_CN/admin-guide/mm/damon/start.rst      | 63 ++++++++++++++++---
 1 file changed, 54 insertions(+), 9 deletions(-)

diff --git a/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst b/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst
index cff7b6f98c594..1a7f3382dd158 100644
--- a/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst
+++ b/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst
@@ -35,18 +35,63 @@ https://github.com/damonitor/damo找到。下面的例子假设DAMO在你的$PAT
 这并不是强制性的。
 
 因为DAMO使用了DAMON的sysfs接口（详情请参考:doc:`usage`），你应该确保
-:doc:`sysfs </filesystems/sysfs>` 被挂载。
+``sysfs`` 被挂载。
+
+
+拍摄数据访问模式快照
+====================
+
+下面的命令展示程序在执行时刻的内存访问模式。::
+
+    $ git clone https://github.com/sjp38/masim; cd masim; make
+    $ sudo damo start "./masim ./configs/stairs.cfg --quiet"
+    $ sudo damo report access
+    heatmap: 641111111000000000000000000000000000000000000000000000[...]33333333333333335557984444[...]7
+    # min/max temperatures: -1,840,000,000, 370,010,000, column size: 3.925 MiB
+    0   addr 86.182 TiB   size 8.000 KiB   access 0 %   age 14.900 s
+    1   addr 86.182 TiB   size 8.000 KiB   access 60 %  age 0 ns
+    2   addr 86.182 TiB   size 3.422 MiB   access 0 %   age 4.100 s
+    3   addr 86.182 TiB   size 2.004 MiB   access 95 %  age 2.200 s
+    4   addr 86.182 TiB   size 29.688 MiB  access 0 %   age 14.100 s
+    5   addr 86.182 TiB   size 29.516 MiB  access 0 %   age 16.700 s
+    6   addr 86.182 TiB   size 29.633 MiB  access 0 %   age 17.900 s
+    7   addr 86.182 TiB   size 117.652 MiB access 0 %   age 18.400 s
+    8   addr 126.990 TiB  size 62.332 MiB  access 0 %   age 9.500 s
+    9   addr 126.990 TiB  size 13.980 MiB  access 0 %   age 5.200 s
+    10  addr 126.990 TiB  size 9.539 MiB   access 100 % age 3.700 s
+    11  addr 126.990 TiB  size 16.098 MiB  access 0 %   age 6.400 s
+    12  addr 127.987 TiB  size 132.000 KiB access 0 %   age 2.900 s
+    total size: 314.008 MiB
+    $ sudo damo stop
+
+上面示例的第一条命令下载并构建一个名为 ``masim`` 的人工内存访问
+生成程序。第二条命令要求 DAMO 用给定命令启动该程序，并让 DAMON
+监测新启动的进程。第三条命令从 DAMON 取回该进程当前被监测访问
+模式的快照，并以人类可读的格式显示该模式。
+
+输出的第一行以单行热图格式显示各区域的相对访问温度（热度）。热图
+中的每一列表示被监测虚拟地址空间上大小相同的区域。列在该行中的
+位置和列上的数字表示该区域的相对位置和访问温度。``[...]`` 表示
+虚拟地址空间中未映射的巨大区域。第二行显示帮助理解热图的附加信息。
+
+从第三行开始，输出的每一行显示进程的哪个虚拟地址范围
+（``addr XX size XX``）被访问得有多频繁（``access XX %``），以及
+持续了多长时间（``age XX``）。例如，大小约为 9.5 MiB 的第十一个
+区域在最近 3.7 秒内被访问得最频繁。最后，第四条命令停止 DAMON。
+
+请注意，DAMON 不仅能监测虚拟地址空间，还能监测包括物理地址空间在内
+的多种地址空间。
+
 
 记录数据访问模式
 ================
 
 下面的命令记录了一个程序的内存访问模式，并将监测结果保存到文件中。 ::
 
-    $ git clone https://github.com/sjp38/masim
-    $ cd masim; make; ./masim ./configs/zigzag.cfg &
+    $ ./masim ./configs/zigzag.cfg &
     $ sudo damo record -o damon.data $(pidof masim)
 
-命令的前两行下载了一个人工内存访问生成器程序并在后台运行。生成器将重复地逐一访问两个
+第一行命令再次运行该人工内存访问生成器程序。生成器将重复地逐一访问两个
 100 MiB大小的内存区域。你可以用你的真实工作负载来代替它。最后一行要求 ``damo`` 将
 访问模式记录在 ``damon.data`` 文件中。
 
@@ -57,7 +102,7 @@ https://github.com/damonitor/damo找到。下面的例子假设DAMO在你的$PAT
 你可以在heatmap中直观地看到这种模式，显示哪个内存区域（X轴）何时被访问（Y轴）以及访
 问的频率（数字）。::
 
-    $ sudo damo report heats --heatmap stdout
+    $ sudo damo report heatmap
     22222222222222222222222222222222222222211111111111111111111111111111111111111100
     44444444444444444444444444444444444444434444444444444444444444444444444444443200
     44444444444444444444444444444444444444433444444444444444444444444444444444444200
@@ -117,8 +162,8 @@ https://github.com/damonitor/damo找到。下面的例子假设DAMO在你的$PAT
 数据访问模式感知的内存管理
 ==========================
 
-以下三个命令使每一个大小>=4K的内存区域在你的工作负载中没有被访问>=60秒，就会被换掉。 ::
+以下命令使每一个大小>=4K的内存区域在你的工作负载中没有被访问>=60秒，就会被换掉。 ::
 
-    $ echo "#min-size max-size min-acc max-acc min-age max-age action" > test_scheme
-    $ echo "4K        max      0       0       60s     max     pageout" >> test_scheme
-    $ damo schemes -c test_scheme <pid of your workload>
+    $ sudo damo start --damos_access_rate 0 0 --damos_sz_region 4K max \
+                      --damos_age 60s max --damos_action pageout \
+                      --target_pid <pid of your workload>
-- 
2.53.0

