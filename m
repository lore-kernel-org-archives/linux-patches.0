Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873813;
	b=voVNNi+bKdg664YfsM5m7d01QDiR6VlU4vXvsVmnhdSnzrHyWuBuTCTbi1LtCJDr7+EV
	 s7iTgDIvsd5byUNB8bDVSiZz0k7G3WRcc9icZFLnheFEfIPLDYKQ6c1h6CnOYX/6jh+mc
	 T3EHLQN4aK8X1w5AwM/tR9ntKhl9DMsTx5j3NMghRyWyOI1TIeDc5Re3QCdUJSwoE7eRq
	 P9pKe64wMqFg38nguksRUt8vyBZx0pCHppm71B3am/j/cDLte9XE4+XEOxIG66yIu3fq0
	 BAzfQ1NK30NhnH7iS1KDDAyFeI2i2zp+jun81ILlTXDz58Gq5ehp8nARB7mZvSZ2OLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kofXpb5ROsjVNLYkFsVvAgC7NC8H1nQ2hfiJ9Q1vwCQ=;
	b=EO31zMniUQc6pM6DxeWgVqfXXegRFr5SuNEdGTQqvNp1zPN4DTu+Nz5uWvP0fZQPVc0I
	 WPjTB6fbDhPcb5/QQYmdBWAoHvEKaCD5ptGdDPJj6Q285x6wPvirqrF0AjolAKtFopbER
	 tE9pKAG6kzq85XrEP5ArxFUywxFITZBRuDO47Hvd4gaXYwwORw2a/IOhEdf0cFnHsDu0+
	 uN3xnqq2bt18LKqobemPpEjBVU3mpJ9qx4LytNsJcgig53yTm/01tDXX1cHuVkwcMn9zb
	 EVfpMa10E1bglhKui1lgzNKZ4TZuvvrWaoR3RsbcTJeoPN1/gnbqOnqnSkljc425Tcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3vVSwNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188E960BAC27;
	Mon, 21 Dec 2026 17:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3vVSwNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0E41F000E4;
	Mon, 21 Dec 2026 17:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873812;
	bh=kofXpb5ROsjVNLYkFsVvAgC7NC8H1nQ2hfiJ9Q1vwCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J3vVSwNkXvVnOU9n3D32ZXARGiiTfpeiUecJOk68GACoUqkZxV+KBeHccZ3KvvlsR
	 sDoKjE4Oy21twPCogpAeLEogEzARVDdaBuCXG3hHj5RYAEDTtnyNsUYv0N8bs2e9dd
	 Eg6XDy/HH+/nWBWusZ501wr1PmkE8Acu6nNjgtz/YJpwfhdlpt0FKHlTZYeRuESY9L
	 mPLSHGWKRak+UHn7ElLqyatl/b4WEWmUtQhndFDYNgzw9Q/2TTPasgoPt1kDQU4tkX
	 YcgwihXICe3P0QOY2qV6ZO1q86JeeCA9xcQ9tdv2gAI1DlF9FRY1AGzgVABJFpZYK9
	 Swp8Bj/ifshaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Luis Vieira <luisflavieira@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] libbpf: Validate ELF symbol table entry size
Date: Mon, 21 Dec 2026 11:54:10 -0500
Message-ID: <20261221171316.1184659-335-sashal@kernel.org>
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

From: Luis Vieira <luisflavieira@gmail.com>

[ Upstream commit 6892723c5eb612c37ad57f50efec54406569a9f1 ]

elf_sym_iter_new() calculates the number of symbols by dividing the
symbol table data size by sh_entsize. A malformed ELF file with a zero
sh_entsize causes a division by zero.

Reject symbol table sections with a zero entry size before calculating
the number of symbols.

Signed-off-by: Luis Vieira <luisflavieira@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20260916-libbpf-elf-entsize-fix-v1-1-cf181da33eab@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `6892723c5eb6` to the checked-out **Linux v7.3.6** tree. Its
userspace libbpf still divides by an unchecked ELF symbol-table entry
size. The one-line fix applies cleanly. In a build of the patched tree,
all three affected lookup paths resolved a valid symbol correctly and
returned `-EINVAL` when given a zero entry size.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `libbpf`. Action `Validate`. The stated
  intent is to reject a zero symbol-table entry size before calculating
  the symbol count.
- **1.2 Record:** The complete trailers are `Signed-off-by: Luis Vieira
  <luisflavieira@gmail.com>`, `Signed-off-by: Andrii Nakryiko
  <andrii@kernel.org>`, and `Link:` to the original submission. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`,
  or `Cc` trailers. [Original
  submission](https://lore.kernel.org/bpf/20260916-libbpf-elf-entsize-
  fix-v1-1-cf181da33eab@gmail.com/)
- **1.3 Record:** The author identifies the divisor, its source in the
  ELF section header, and the division-by-zero failure. The message
  gives no affected version, crash trace, or field report. [Upstream com
  mit](https://git.kernel.org/linus/6892723c5eb612c37ad57f50efec54406569
  a9f1)
- **1.4 Record:** This is an explicit correctness fix. The subject says
  “Validate,” and the body identifies the arithmetic operation that
  fails.

## Phase 2 — Diff

- **2.1 Record:** One file, one hunk, one line replaced (`+1/−1`). The
  only modified function is `elf_sym_iter_new()` in
  [tools/lib/bpf/elf.c](/home/sasha/linux-cve/tools/lib/bpf/elf.c:96).
- **2.2 Record:** Previously, a successful `gelf_getshdr()` let iterator
  initialization proceed to `elf_getdata()` and then to the division.
  The replacement condition also returns `-EINVAL` when the header
  reports zero entry size. It does so before reading section data.
  [Local check and division](/home/sasha/linux-
  cve/tools/lib/bpf/elf.c:118)
- **2.3 Record:** This is an input-validation bug with an arithmetic
  consequence. In elfutils 0.196, `gelf_getshdr()` copies the section-
  header field. For symbol tables, `elf_getdata()` checks the data
  length using libelf’s own symbol size. A successful data read
  therefore does not establish that libbpf’s divisor is nonzero.
  [elfutils header reader](https://sourceware.org/git/?p=elfutils.git;a=
  blob;f=libelf/gelf_getshdr.c;hb=elfutils-0.196) · [elfutils data reade
  r](https://sourceware.org/git/?p=elfutils.git;a=blob;f=libelf/elf_getd
  ata.c;hb=elfutils-0.196)
- **2.4 Record:** The guard checks the exact field used in the division
  and reuses the existing invalid-header return. It changes no
  allocation, cleanup, locking, or public interface. The new error path
  and the valid-input path both passed focused tests.

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the current division to
  `3774705db171` (`libbpf: Add elf symbol iterator`), first released in
  v6.6. Following the moved code back one step shows that `433966e3ae04`
  introduced the same unchecked division for function-name uprobe
  attachment, first released in v5.19. Both commits are ancestors of
  local `HEAD`.
- **3.2 Record:** The committed patch has no `Fixes:` trailer to follow.
  I checked both historical commits directly. The distinction matters
  because the iterator inherited the arithmetic from its predecessor.
- **3.3 Record:** File history shows `7ace84c68929` added symbol-list
  resolution, `e613d1d0f7d4` added pattern resolution, and
  `137df1189d12` fixed a separate symbol-version issue. The candidate is
  standalone.
- **3.4 Record:** Luis Vieira also authored `8cca9a6bb681`, a separate
  libbpf log-buffer validation fix. The local `MAINTAINERS` entry lists
  signatory Andrii Nakryiko as a libbpf maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:5019)
- **3.5 Record:** No prerequisite backport is needed. The condition uses
  a field and error return already present in the local function. The
  entire local `elf.c` matches the upstream patch’s input blob.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` found one posted revision, v1. It proposed a
  separate check with a warning. Nakryiko’s reply shows his edit folding
  the condition into the existing check and dropping the warning. The
  resulting diff matches the commit. The three-message thread contains
  no objection or stable nomination.
  [Submission](https://lists.openwall.net/linux-kernel/2026/09/16/2998)
  · [Maintainer reply](https://lists.openwall.net/linux-
  kernel/2026/09/21/3049)
- **4.2 Record:** Original recipients included libbpf maintainers Andrii
  Nakryiko and Eduard Zingerman, listed reviewer Ihor Solodrai, and the
  BPF and Linux kernel mailing lists. Nakryiko replied directly. The
  automated reviewer suggested a `Fixes:` tag for `3774705db171`.
  [Automated review](https://lists.openwall.net/linux-
  kernel/2026/09/16/3078)
- **4.3 Record:** The commit’s link leads to the patch submission. The
  retrieved discussion contains no independent incident report or
  affected-user count. The linked CI run was an AI code-review job
  marked failed. It supplies no runtime test result. [CI
  run](https://github.com/kernel-patches/bpf/actions/runs/35154126900)
- **4.4 Record:** `b4 dig -a` identified one standalone patch. The
  maintainer’s reply accounts for the difference between v1 and the
  committed form.
- **4.5 Record:** The stable-list mirror returned zero exact-subject
  matches. Direct stable-list archive queries failed with HTTP 403/503,
  so discussion under another subject remains unverified.

## Phase 5 — Code semantics

- **5.1 Record:** `elf_sym_iter_new()` is the sole changed function.
- **5.2 Record:** It has three direct callers. `elf_find_func_offset()`
  resolves one function, `elf_resolve_syms_offsets()` resolves a list,
  and `elf_resolve_pattern_offsets()` resolves a pattern. All three stop
  on `-EINVAL`. [Single lookup](/home/sasha/linux-
  cve/tools/lib/bpf/elf.c:317) · [List lookup](/home/sasha/linux-
  cve/tools/lib/bpf/elf.c:440) · [Pattern lookup](/home/sasha/linux-
  cve/tools/lib/bpf/elf.c:521)
- **5.3 Record:** The iterator reads the ELF header, finds the requested
  section, reads its header, obtains its data, and computes the symbol
  count. The new guard precedes both data access and division. [Iterator
  initialization](/home/sasha/linux-cve/tools/lib/bpf/elf.c:106)
- **5.4 Record:** `bpf_program__attach_uprobe_opts()` performs function-
  name lookup for an ELF file or archive member before opening the probe
  event. `bpf_program__attach_uprobe_multi()` reaches the list and
  pattern resolvers after checking for a loaded program FD and before
  creating the link. These are userspace call paths. [Single
  attach](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:13222) · [Multi-
  attach](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:13094)
- **5.5 Record:** A comparable symbol-count calculation in
  `bpf_object__collect_externs()` already checks that the entry size
  equals `sizeof(Elf64_Sym)`. That check belongs to a separate parser
  and does not protect the uprobe iterator. [Comparable
  check](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:4354)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The unchecked division is present
  at [elf.c line 128](/home/sasha/linux-cve/tools/lib/bpf/elf.c:128).
- **6.2 Record:** **Clean apply.** Local `HEAD` and the candidate’s
  parent have the identical `elf.c` blob, `fe136d0259679`. `git apply
  --check` passed. Applying the change to a temporary copy produced the
  exact upstream result blob, `700c3911a0d54`.
- **6.3 Record:** The candidate is not an ancestor of local `HEAD`. More
  importantly, inspection of the iterator and its callers found no
  equivalent guard. The path-limited history search also found no
  intervening fix for this division.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** for applications using libbpf’s uprobe
  symbol resolution. The affected component is the userspace BPF library
  shipped in the kernel source tree. [Subsystem
  entry](/home/sasha/linux-cve/MAINTAINERS:5019)
- **7.2 Record:** The subsystem is active. The local 20-entry libbpf
  history includes recent fixes for BTF bounds checking, USDT
  attachment, and log-level propagation. Blame independently establishes
  the age of this particular division.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is applications using this
  tree’s libbpf to resolve uprobe targets by name, list, or pattern. A
  caller supplying explicit offsets bypasses these lookups. [Multi-
  uprobe dispatch](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:13171)
- **8.2 Record:** The failure requires a selected symbol table with zero
  entry size and a successful section-data read. The parser runs in the
  calling process. I exercised the patched resolvers as UID 1000. Field
  frequency and the ability to affect a separate process are unverified.
- **8.3 Record:** **HIGH for the affected process.** Integer division by
  zero can terminate the libbpf application during symbol resolution.
  The evidence supports a userspace availability impact. There is no
  evidence here of a kernel panic, privilege escalation, or data
  corruption.
- **8.4 Record:** Benefit is high for an application encountering this
  input. Regression risk is very low. A single guard turns the failure
  into an ordinary error, and each of the three lookup modes passed a
  valid-input control.

## Phase 9 — Stable criteria and synthesis

- **9.1 Record:** The evidence for backporting is the reachable
  unchecked division, long-standing local code, maintainer-reviewed
  change, clean application, and successful focused tests. The limiting
  factors are the specialized input and unknown field incidence. No
  technical dependency or local conflict surfaced.
- **9.2 Record:** The six requested criteria give the following results.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The guard checks the
divisor. All three patched resolvers passed valid-input and mocked zero-
size checks. |
| Fixes a real user-visible bug | **PASS** | Userspace uprobe symbol
resolution reaches the unchecked arithmetic. |
| Important issue | **PASS** | A malformed target can terminate the
application performing the lookup. |
| Small and contained | **PASS** | One line replaced in one internal
function. |
| No new feature or API | **PASS** | Reuses the existing `-EINVAL` path.
|
| Applies to this checkout | **PASS** | Exact input-blob match, clean
apply, and successful static libbpf build. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  correctness fix.
- **9.4 Record:** The process-crash consequence and verified local
  applicability justify taking the one-line change for v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a file-limited subject search. Read its
full message and trailers with `git show`. |
| 2 | Checked the complete diff, `--numstat`, local function body, and
elfutils 0.196 header and data readers. Confirmed one changed condition
and the source of the divisor. |
| 3 | Ran line-limited blame on the iterator and predecessor, inspected
both introducing commits, and checked release-tag and `HEAD` ancestry.
Path-limited file, author, and function history established the related
changes. |
| 4 | Ran `b4 dig -c` and its separate `-a`, `-w`, and `-m` modes. Exact
patch-ID lookup failed, but author/subject matching recovered the
thread. A retry recovered the mbox after HTTP 503. Read all three
messages, checked the CI run, and corroborated the discussion against
public mirrors. The direct stable search failed, the local archive
search timed out, and the stable mirror found no exact-subject match. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
identified the three direct callers, public attach paths, error
handling, and analogous validation. In-tree uprobe selftests also call
the symbol-list resolver. |
| 6 | Checked `git describe HEAD`, Makefile version fields, ancestry,
local source, file history, input/output blob IDs, and `git apply
--check`. The checkout matches the patch input exactly. |
| 7 | Read the libbpf `MAINTAINERS` entry and the 20 most recent path-
limited subsystem commits. |
| 8 | Built the patched static libbpf from a temporary copy of `HEAD`
after correcting the build output path. As UID 1000, single, list, and
pattern lookups resolved the same valid symbol offset. With a mocked
zero entry size, all three returned `-EINVAL` before section-data
access. The test exercised the patched error path. An unpatched process
crash and production incidence were not independently measured. |
| 9 | Compared the evidence with the checked-out stable rules, verified
upstream ancestry, and ran `git diff --check` and `checkpatch.pl`. Both
checks passed. |

**YES**

 tools/lib/bpf/elf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
index fe136d0259679..700c3911a0d54 100644
--- a/tools/lib/bpf/elf.c
+++ b/tools/lib/bpf/elf.c
@@ -115,7 +115,7 @@ static int elf_sym_iter_new(struct elf_sym_iter *iter,
 		return -ENOENT;
 	}
 
-	if (!gelf_getshdr(scn, &sh))
+	if (!gelf_getshdr(scn, &sh) || !sh.sh_entsize)
 		return -EINVAL;
 
 	iter->strtabidx = sh.sh_link;
-- 
2.53.0

