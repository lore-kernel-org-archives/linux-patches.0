Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874987;
	b=huj/k92HgTwB2fHzGK4FwPXR1srVq9UleWVGZIVdVGoKUaid1F+SBTN7VasFJpovlcwx
	 O9FHn5Ramhwxtv4djJqs9zSqbx+yg60YhxZiedzmjtX17DL1HpAXF2OotdA2VvpQqrxWu
	 BskkE8HfDTvWNETMpj7AEuVvIMkzMdYjqj2Z0rA5Bu7iNF6rAciFzjFJPAKlSj7d+aNxc
	 tR7v6rHQm61PX669tSx0E2fNfDCBXCxIQfSXNpLT1TGTzCC0l9N5YBK/m9NYiIG60FLuh
	 h5xmyaHAxkziliFcduah1JBO1+ZA0oeiJlCdtIjmr12eBH3h0paptRrvGWR63b6tnzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=KEsUJ8DPbnpDBXAclrpgjz09ZDSLWrmXUVEQQ65HjIA=;
	b=Zbo4MtAUfiGDGIVlo+17o1xr8TocWuLqE6Au1YAebIuxoFaeenaSHsNCfopLynp/uFyn
	 mM1sx2kuf4e9+AcNM2M1FN5NmnKJY97LinHuwVqVqGCBFGQ2u2iod6Tt4iXSSgg3+WIba
	 v+PbEQ7YvKEADFXFtICMa2Oh6Ngty0MGHkau02IpW+yRFgReW33QAuvD916ALbqCFc6pV
	 HgGaskNMuOikeIQoF31a0rBkJqHA2uU/NPf+t0NBVrksD5kSxxPXRFvghje5HnaZguKoR
	 5egUqIsq9lkUP6uacw2nO/fqNqDDPjbWinKiKxiVDQTzSJ2HOi/J08Z2s/+0P0+Hxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipy+hAP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3FC60C62B8;
	Mon, 21 Dec 2026 17:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipy+hAP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EDD1F000DA;
	Mon, 21 Dec 2026 17:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874987;
	bh=KEsUJ8DPbnpDBXAclrpgjz09ZDSLWrmXUVEQQ65HjIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ipy+hAP7C/igz6qTHqRulcGcAjKGGg+DbQC0F0ZPvS2jtDgPFIshna9OtMncynBGS
	 CCIVzWxEbZf9aMetWvaL4IEwX4J6okMy/tMEeZITrA7XT4jS1T693rd2vsQHy1yB6+
	 Hg0OQ1w55D/7Nkst1IIn9TaqX5FSzDZ5ZWBDF5hrnrMS3wh+MuVPfp99XagZmd5iPu
	 YJEmuQFAlOB8XAzS/05yxEErKKfhOU6K8jFQfOgSMdRhWV0hisa/XxIonJ4EipX7SR
	 /XIYE8NHTDaQpwRsKxXYs1watzMxuYIN0TL22Go24tOTOmGvpD0yH7BQKFQNItsTSa
	 vqutF6BXBa/ig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] sorttable: parse nm output correctly
Date: Mon, 21 Dec 2026 12:04:53 -0500
Message-ID: <20261221171316.1184659-978-sashal@kernel.org>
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

From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>

[ Upstream commit 4719513c0fa2a39a2410448120a83cb1a416b194 ]

sorttable reads a list of functions from vmlinux, provided by the output of
nm, with the -S flag specified providing function sizes.

It does so using fscanf(fp, "%16s %16s %c %*s\n", ...) reading address,
size, type (a single character) and name.

However, nm outputs no size for a symbol which has none, meaning that it
misinterprets these entries - interpreting the type character as the size,
and, if the name is a single character, ignores the newline and swallows
the address of the next entry.

Size-less single character names exist (e.g. the assemblers' loop counters
left over as local absolute symbols):

      0000000000000001 a i
      000000000000000f a i
      0000000000000050 a j
      0000000000000052 a t
      000000000000009f a i
      0000000000000200 a i

sorttable is looking for functions and these are not that, and with nm's
output sorted, it just so happens to be that what's swallowed is never a
function.

However the next commit in this series stops sorting nm's output, so this
bug can results in function names being lost.

Fix the issue by using '%*[^\n]' in fscanf() rather than '%*s' such that
the scan cannot move past the newline.

Then, compare the address and size fields (which are always padded to the
same width if output by nm) - if they differ, then this is a misread, so
simply discard the entry.

It's fine to discard these, as sorttable's raison d'être is to discover
whether a call site is contained within a function and an empty function
can't contain anything.

Assisted-by: LLM
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Link: https://patch.msgid.link/20260923-build-speedup-v4-4-73128809a4a4@kernel.org
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4719513c0fa2` to the checked-out v7.3.6 tree.** I reproduced
a lost ftrace site using the tree’s normal, name-sorted GNU `nm -S`
output. In an x86-64 build, the size-less symbol `j` immediately
preceded `jbd2__journal_restart`. The original `sorttable` zeroed that
function’s tracing entry. The patched tool preserved it. Disassembly
confirmed that the address contains a call to `__fentry__`. The later
`nm -p` optimization is unnecessary to trigger the bug. [Build
comparison](/tmp/sorttable-review.NrrQUiBU/ftrace-comparison.txt) ·
[Actual symbol rows](/tmp/sorttable-review.NrrQUiBU/out/.tmp_vmlinux.nm-
sort:17818)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `sorttable`. Action `parse`. The stated intent
is to read symbol records correctly when `nm` omits the size. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Lorenzo Stoakes (ARM)
<ljs@kernel.org>` · `Link: https://patch.msgid.link/20260923-build-
speedup-v4-4-73128809a4a4@kernel.org` · `Signed-off-by: Nathan
Chancellor <nathan@kernel.org>`. No other trailers appear. |
| 1.3 Body | The author explains how a one-character name lets
`fscanf()` consume the next row’s address. The message gives actual
symbol examples and anticipates lost functions with unsorted input. It
names no affected release and reports no crash. The local build
establishes that sorted input can also lose a function. [Original
submission](https://lists.openwall.net/linux-kernel/2026/09/23/2508) |
| 1.4 Hidden fix | The parser defect is explicit. The additional finding
is its standalone effect on ftrace in this checkout. |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `parse_symbols()` in
`scripts/sorttable.c`, **14 insertions and one deletion**, including the
explanatory comment. |
| 2.2 Before and after | Previously, on `0000000000000050 a j`, the
scanner assigned `a` to the size and `j` to the type. The whitespace
before `%*s` let it consume the following function’s address. The new
scanset stops at the newline, and the width check discards the misread
row before type filtering. |
| 2.3 Mechanism | Record-boundary and field-validation error on the
normal build path. A missing function range can make `sort_mcount_loc()`
zero a valid call site. |
| 2.4 Quality | The change is confined to input parsing. On the affected
image, the patched parser recovered every sized `t`, `T`, and `W` range
in the input, with zero extra ranges. GNU and LLVM `nm` fixtures also
exercised both 32-bit and 64-bit field widths. [Parser and type
filter](/home/sasha/linux-cve/scripts/sorttable.c:312) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ef378c3b8233`, “scripts/sorttable: Zero out weak
functions in mcount_loc table,” introduced the scanner. It first
appeared in the v6.15 release cycle and is an ancestor of local `HEAD`.
|
| 3.2 Introducing commit | There is no `Fixes:` trailer. I inspected the
blame-identified commit directly. It introduced the function-range
lookup to remove tracing entries left behind by overridden weak
functions. |
| 3.3 File history | Subsequent changes covered pre-entry
instrumentation, endianness, ELF parsing, and RISC-V. The original scan
remained in place. The candidate was posted as patch 4 of 22. |
| 3.4 Author | Lorenzo Stoakes had prior contributions to the local
build scripts, including `59351365ac27` and `281b61d408d4` in
`mksysmap`. The local Kbuild maintainer entry lists Nathan Chancellor
and Nicolas Schier. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:14124) |
| 3.5 Dependencies | The next commit, `c2970d8b52d1`, adds `-p` to this
`nm` invocation. Its parent is the parser fix. The local build
reproduced the defect with the original invocation and the fix applied
alone. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched v4 patch 04/22 by
patch ID. `b4 dig -a` found series v1–v4. The v4 changelog identifies
the parser fix as newly added after Sashiko questioned `sorttable`. The
v5 and v6 cover letters list it as already upstream. I found no patch-
specific objection or stable nomination in the retrieved v4 thread. [v4
thread](https://lore.landau.one/lkml/20260923-build-
speedup-v4-0-73128809a4a4%40kernel.org/T/) · [v5 cover
letter](https://lists.openwall.net/linux-kernel/2026/11/04/2855) · [v6
cover letter](https://lore-kernel.gnuweeb.org/rust-for-
linux/20261124-build-speedup-v6-0-141a4f861c67%40kernel.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed Chancellor, Schier, `linux-
kbuild`, `linux-kernel`, and the LLVM list were included. Chancellor
signed off. The commit records no `Reviewed-by`, `Acked-by`, or `Tested-
by` trailer. |
| 4.3 Bug report | The `Link:` points to the submission. I found no
separate affected-user report or affected-user count. The cover letter
reports multi-architecture testing of the series. [Author’s test report]
(https://lkml.indiana.edu/hypermail/linux/kernel/2609.2/21120.html) |
| 4.4 Series | Patch 4 corrects parsing. Patch 5 changes symbol ordering
for build speed. Only patch 4 was used in the successful comparison. |
| 4.5 Stable discussion | Stable-archive searches for the exact subject
and for `sorttable` with `swallows` returned no matches on the
accessible mirror. Broader archive coverage remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `parse_symbols()` is the sole modified function. |
| 5.2 Caller | `main()` calls it for `sorttable -s`. The final kernel
link invokes the host tool when `CONFIG_BUILDTIME_TABLE_SORT=y`.
`CONFIG_BUILDTIME_MCOUNT_SORT` enables the real parser. [Link
invocation](/home/sasha/linux-cve/scripts/link-vmlinux.sh:162) · [Build
guard](/home/sasha/linux-cve/scripts/Makefile:52) |
| 5.3 Callees | The parser reads the symbol file, filters `t`, `T`, and
`W`, converts address and size with `strtoull()`, appends ranges with
`add_field()`, then sorts them for lookup. |
| 5.4 Reachability | `sort_mcount_loc()` uses `find_func()` and writes
zero for an unmatched site. At boot, `ftrace_init()` passes this table
to `ftrace_process_locs()`, which skips zero entries. The build
therefore determines which sites ftrace can register. [Build-time
filtering](/home/sasha/linux-cve/scripts/sorttable.c:523) · [Boot-time
consumer](/home/sasha/linux-cve/kernel/trace/ftrace.c:7688) |
| 5.5 Similar patterns | A search under `scripts/` found this scan
format only in `sorttable.c`. The nearby `kallsyms` reader already takes
one line at a time with `getline()`. [kallsyms
reader](/home/sasha/linux-cve/scripts/kallsyms.c:116) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local scanner is the original one. The checkout’s
existing `.config` disables the function tracer, so I used a separate
tracing-enabled build configuration from the same source. [Test
configuration](/tmp/sorttable-review.NrrQUiBU/out/.config:1986) |
| 6.2 Backport difficulty | **Clean apply.** Local `scripts/sorttable.c`
and the candidate’s parent have the identical Git blob `d7b50581c732`.
`git apply --check` succeeded. |
| 6.3 Equivalent fix | Local source inspection, path-limited history,
and the baseline build confirm the defect persists. The local link
script uses `${NM} -S`; neither the candidate nor the later `-p` commit
is an ancestor of `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is a Kbuild host tool that
generates metadata consumed by dynamic ftrace. The demonstrated effect
is on function-tracing coverage. |
| 7.2 Activity | The last 20 commits under `scripts/` show ongoing
Kbuild fixes. `sorttable.c` also received recent RISC-V and compiler-
warning changes. Blame dates the affected scan itself to February 2025.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of kernels built with build-time mcount sorting
and a symbol layout that loses an instrumented function. The reproduced
configuration used x86-64, dynamic ftrace, built-in ext4/JBD2, and SHA-1
assembly. |
| 8.2 Trigger | During an ordinary link, GNU `nm -S` emitted `a j`
immediately before `T jbd2__journal_restart`. The local SHA-1 assembly
object itself contains the absolute symbol `j`. This is deterministic
for the tested image and requires no runtime syscall or timing race. |
| 8.3 Severity | **MEDIUM.** A legitimate function silently loses
tracing coverage. Of 13,422 entries, the original tool produced 67 zeros
and the patched tool produced 66. The sole restored value was
`0xffffffff811bf930`, the verified `__fentry__` call in
`jbd2__journal_restart`. [Measured table difference](/tmp/sorttable-
review.NrrQUiBU/ftrace-comparison.txt) |
| 8.4 Risk and benefit | **Low backport risk, concrete benefit.** One
parser change restores an actual site. Two smaller test configurations
had identical final tracing entries before and after the fix,
demonstrating that the effect depends on which adjacent symbols are
instrumented. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a reproduced loss of tracing coverage, a clean
standalone patch, and an exact before-and-after comparison. **Against:**
the effect is configuration-dependent and limited to tracing.
**Unresolved:** prevalence across production configurations and direct
observation through tracefs on a booted test image. |
| 9.2 Stable criteria | **1 PASS** — verified with parser fixtures and a
real linked image. **2 PASS** — a valid tracing site was discarded. **3
PASS** — silent loss of supported ftrace coverage is a demonstrated
functional defect of medium severity. **4 PASS** — one function, +14/−1.
**5 PASS** — no feature or API addition. **6 PASS** — identical parent
file and clean application. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | The build completed successfully with both tools. This
qualifies on incorrect generated output under the ordinary bug-fix rule.
|
| 9.4 Decision | Backport the parser fix alone to v7.3.6. |

### Verification

- **Phase 1.** Read the full upstream commit and compared its subject,
  body, and four trailers with the supplied candidate.
- **Phase 2.** Inspected the hunk and `--numstat`. Compiled both parser
  versions. On 32-bit and 64-bit GNU `nm` fixtures, only the patched
  parser retained the function following a size-less `i`. LLVM `nm`
  printed an explicit zero size in these fixtures, and both parsers
  retained the function.
- **Phase 3.** Ran line-limited blame, inspected `ef378c3b8233` and
  `c2970d8b52d1`, checked release ancestry, and searched file- and
  author-scoped history. These checks identified the introduction,
  subsequent changes, and dependency direction.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Direct lore
  requests returned HTTP 403/503, including the mbox export. Two mirrors
  supplied the 30-message v4 thread. I checked the original submission,
  cover letters, replies, and stable-archive results. Some broader
  searches timed out or encountered a bot challenge.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  reads traced the command-line caller, Kconfig guards, range lookup,
  table write, boot-time consumer, and sibling parser.
- **Phase 6.** Checked the tree identity, Makefile version, source
  cleanliness, blob identity, ancestry, and `git apply --check`. The
  separate build reported kernel release `7.3.6`.
- **Phase 7.** Read the local `MAINTAINERS` entry and the 20 most recent
  path-scoped commits for both `scripts/` and `scripts/sorttable.c`.
- **Phase 8.** Built three tracing-enabled configurations. For the
  affected build, I captured the ELF immediately before sorting,
  verified the saved symbol file against fresh `nm -S` output, and ran
  both tools on identical copies. The baseline matched Kbuild’s output.
  I compared every `__mcount_loc` value and disassembled the one
  restored address. [Comparison results](/tmp/sorttable-
  review.NrrQUiBU/ftrace-comparison.txt)
- **Phase 9.** Checked the result against the local stable rules. The
  verdict rests on the observed build artifact. Runtime tracefs output
  and deployment frequency remain unverified.

**YES**

 scripts/sorttable.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sorttable.c b/scripts/sorttable.c
index d7b50581c7329..88e49a5c42512 100644
--- a/scripts/sorttable.c
+++ b/scripts/sorttable.c
@@ -322,10 +322,23 @@ static int parse_symbols(const char *fname)
 		return -1;
 	}
 
-	while (fscanf(fp, "%16s %16s %c %*s\n", addr_str, size_str, &type) == 3) {
+	while (fscanf(fp, "%16s %16s %c%*[^\n]", addr_str, size_str, &type) == 3) {
 		uint64_t addr;
 		uint64_t size;
 
+		/*
+		 * nm outputs size-less entries with a missing 2nd value, which
+		 * means fscanf() just misread its fields.
+		 *
+		 * These don't matter as a call site cannot be in an empty
+		 * function, so just skip them.
+		 *
+		 * nm pads address and size to the same width, so if their
+		 * widths differ, this is a misread.
+		 */
+		if (strlen(size_str) != strlen(addr_str))
+			continue;
+
 		/* Only care about functions */
 		if (type != 't' && type != 'T' && type != 'W')
 			continue;
-- 
2.53.0

