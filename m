Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873550;
	b=qkDV9JztPOdGmWFy4BmoBBaK6eNQhdAhwl7UQWwbHko05xbUSvDwK6/qtlwWYnKBk02G
	 qWSYl7XIviGMCwPV+Kb+NosqXeOojqjrfaHqcCIB3Z4SGbFZhBX36jTpZO48q6SK2ZMCq
	 sjQScFyaFnKQEryzBThBc71UCujXJsMrYqltnHIOb6zOSJzb1+HlQKG4njptY27791wCu
	 lMuHqq/5bNxpxMMKGrbx0lyGaWzmmI7EWPptxyCGFtktcq2RjPBZOBfb/BNJuHQVU5Nrz
	 zFvqw+AxUz2QT7UnjJJjmdq31ZP64Nrzb6GfZHHuclAAKOl0621Dg5AAfshH7s1Q21A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sfWcubKR8P9uGdAuPn6q+uENThg9QMtu82ebOnzXkXA=;
	b=PXsbZvMPp83j8MVgDhRLzfIeeeflpb73J0NAhq8kwFKfEypteRiIVMoJbJHEJCuoGkn1
	 rFhC7nJ06ONCqfevtflrXAdsuYqucBMlkMThdPpcJvJh6dZ0+VPHk7UERAAW0UhJM/aRW
	 vJnfyeSWfrlqQ3uq02krE+QWmmnZHVtL/1cvP4R0SDB2LWnuPNI0a/N/XpOS1U8ck7wph
	 Uvpm6AMhAKybV7cXK35v3M269WfEOw+YaEIsHw0KW3dfYW6HvshnST+3Hi9IUtrIB75Qv
	 bNEyXCGPmU61/LUn1wTawC+7dwm4TUzkSl0HRpgQFbrAK1ite+gJ8Q38Ayt/LgpAArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7FiLqHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544BC606C8A8;
	Mon, 21 Dec 2026 17:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7FiLqHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3DF1F000D9;
	Mon, 21 Dec 2026 17:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873549;
	bh=sfWcubKR8P9uGdAuPn6q+uENThg9QMtu82ebOnzXkXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N7FiLqHZyb0DQvizB8ZapO6ULm6czwV3jNiQgXF+KCUdhUYVFUnuopL29mQ0uQovh
	 XIDAbD7adTPPjupr1o337o911o/+Eud12R6eVywOGDyoyObn0Xym2v0TOM96RZg4tJ
	 vgiPVdSJSjl/LEThWy/VWcWq5ZHWX6mdKGNKiml4iAnFjo3tgtvS2/bZaFJ5lheYS/
	 eMBHFrBPs5nAiW9rLtaoB/7jAjUCzom8m5eccCAQ27vn759Z+rf7D0G6L9oygo9dRX
	 9FZe9rkkh4t0aWn93QCUBvb/V2206+oacuSal6JLtzTMnVnh+Mml20UtSmxgiTjAR+
	 cG5msKkNKXXJg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] x86/mtrr: Fix kernel-doc notation of amd_set_mtrr()
Date: Mon, 21 Dec 2026 11:51:45 -0500
Message-ID: <20261221171316.1184659-190-sashal@kernel.org>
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

From: Manuel Ebner <manuelebnerli@mailbox.org>

[ Upstream commit c8beda268a6b21910d1325584ce1d45bce4f22f0 ]

Add ':' to arguments in kernel-doc comment to fix:

  $ ./scripts/kernel-doc -none arch/x86/kernel/cpu/mtrr/amd.c
  Warning: arch/x86/kernel/cpu/mtrr/amd.c:63 function parameter 'reg' not described in 'amd_set_mtrr'
  Warning: arch/x86/kernel/cpu/mtrr/amd.c:63 function parameter 'base' not described in 'amd_set_mtrr'
  Warning: arch/x86/kernel/cpu/mtrr/amd.c:63 function parameter 'size' not described in 'amd_set_mtrr'
  Warning: arch/x86/kernel/cpu/mtrr/amd.c:63 function parameter 'type' not described in 'amd_set_mtrr'

  [ bp: Massage commit message. ]

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20260915103136.171924-3-manuelebnerli@mailbox.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c8beda268a6b` to the checked-out Linux v7.3.6 tree.** I
reproduced the documentation defect on this checkout. With the original
file, kernel-doc renders all four parameters as *undescribed* and exits
with status 3 under `-Werror`. With the candidate’s file, it renders all
four descriptions correctly and exits 0. The patch applies cleanly and
changes one comment. [Local source](/home/sasha/linux-
cve/arch/x86/kernel/cpu/mtrr/amd.c:52)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `x86/mtrr`. Action `Fix`. The stated intent is
to correct the kernel-doc notation for `amd_set_mtrr()`. |
| 1.2 Tags | `Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>`
and `Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>`. The sole
`Link:` points to the [original submission](https://patch.msgid.link/202
60915103136.171924-3-manuelebnerli@mailbox.org). No other trailers
appear. |
| 1.3 Body | The author gives the checker command and names the four
parameters it flags at line 63: `reg`, `base`, `size`, and `type`. Their
descriptions already exist, but each parameter name lacks the colon
kernel-doc expects. The message identifies no affected release and
reports no runtime failure. Petkov records an edit to the commit
message. |
| 1.4 Hidden fix | The subject accurately describes the fix. The
additional verified consequence is that strict kernel-doc checking fails
on this file. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `arch/x86/kernel/cpu/mtrr/amd.c`,
**+4/−5**. It edits the comment above `amd_set_mtrr()`. The
`amd_get_mtrr()` name in the hunk header is preceding context. |
| 2.2 Before and after | Before the edit, the generated parameter
section shows four *undescribed* entries and puts the explanatory text
in the general description. Adding the four colons and removing one
blank comment line puts each explanation under its parameter. |
| 2.3 Mechanism | This is a documentation parsing error. The proposed
`@argument:` form matches the local [kernel-doc syntax
guide](/home/sasha/linux-cve/Documentation/doc-guide/kernel-doc.rst:74).
|
| 2.4 Quality | The declaration, function body, and parameter
descriptions are identical across the two blobs. The checker and
rendered output both verify the correction. Runtime regression risk is
negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `42204455f160d` converted the old comment to kernel-doc
and introduced all four malformed entries in 2009. Ancestry checks place
it after v2.6.31 and by v2.6.32-rc1. The first final release containing
it was v2.6.32. It is an ancestor of local `HEAD`. |
| 3.2 Fixes tag | None to follow. The introducing diff independently
confirms the origin established by blame. |
| 3.3 File history | Later changes include MTRR operations
initialization (`f8bd9f25c9815`), vendor selection (`0340906952097`),
and MSR access (`a415e3520545e`). The malformed comment persists through
all three. |
| 3.4 Author | The path-limited x86 author search through the candidate
returned this patch alone. `MAINTAINERS` identifies signatory Borislav
Petkov as an x86 maintainer. It does not list Manuel Ebner in that
entry. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:29553) |
| 3.5 Prerequisites | The candidate introduces no symbol or dependency.
Its parent’s `amd.c` blob exactly matches the local `HEAD` blob,
`a73715d6f05c1`. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched Ebner’s September 15,
2026 submission by patch ID. The recovered thread contains the patch and
the tip-bot reply. `b4 dig -a` reported the bot message twice as v1. The
author search found no later Ebner revision. The thread contains no
objection or stable nomination. [Submission](https://patch.msgid.link/20
260915103136.171924-3-manuelebnerli@mailbox.org) · [Reply](https://patch
.msgid.link/178953287008.1720534.10988452891957515375.tip-bot2@tip-bot2)
|
| 4.2 Recipients and review | `b4 dig -w` confirmed Thomas Gleixner,
Ingo Molnar, Borislav Petkov, Dave Hansen, H. Peter Anvin,
`x86@kernel.org`, and the Linux kernel mailing list were included.
Petkov signed off. The commit has no `Reviewed-by` or `Tested-by`
trailer. |
| 4.3 Bug reports | Ebner supplied the four diagnostics. Independently,
Kael D’Alcamo reported the same four AMD warnings from `make W=1` in
October 2025. This establishes impact on people building the kernel with
extra checks. The number of affected users is unknown. [Earlier report](
https://lore.kernel.org/all/20251005204200.191346-1-dev@kael-k.io/) |
| 4.4 Related series | D’Alcamo’s earlier series also addressed a
Centaur warning. Petkov requested a combined patch and a commit message.
Ebner’s later AMD-only patch is standalone, as confirmed by the local
parser test. [Earlier
v2](https://lore.kernel.org/all/20251026195511.79300-1-dev@kael-k.io/) |
| 4.5 Stable discussion | Targeted stable-list searches by subject and
by `amd_set_mtrr` plus `kernel-doc` found no matching discussion. The
verdict uses the local test results and patch scope. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `amd_set_mtrr()` is the sole documented function
affected. The patch changes no executable statement. |
| 5.2 Callers | `amd_mtrr_ops.set` points to `amd_set_mtrr()`. The MTRR
rendezvous handler and legacy resume handler call the `.set` operation.
[Operations table](/home/sasha/linux-
cve/arch/x86/kernel/cpu/mtrr/amd.c:121) ·
[Rendezvous](/home/sasha/linux-cve/arch/x86/kernel/cpu/mtrr/mtrr.c:118)
· [Resume](/home/sasha/linux-cve/arch/x86/kernel/cpu/mtrr/legacy.c:59) |
| 5.3 Callees | The setter reads `MSR_K6_UWCCR` with `rdmsrq()`,
executes `wbinvd()`, and writes the register with `wrmsrq()`. All three
calls are outside the diff. |
| 5.4 Reachability | On the applicable AMD K6 path, an MTRR range update
can reach the setter through `set_mtrr()` and
`stop_machine_cpuslocked()`. The documentation defect has a separate,
directly tested trigger: running kernel-doc on the source file. It
requires neither K6 hardware nor access to `/proc/mtrr`. |
| 5.5 Sibling pattern | `generic_set_mtrr()` already documents the same
four parameters using the proposed colon syntax. [Sibling
setter](/home/sasha/linux-cve/arch/x86/kernel/cpu/mtrr/generic.c:984) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe --exact-match HEAD` returned
**v7.3.6**, at `1a0388846138`. Lines 55–58 contain the four malformed
entries. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
exact candidate diff. No adjustment is required. |
| 6.3 Equivalent fixes | The local file still reproduces the defect. A
related local commit, `4e15b91c5b791`, corrected documentation in
`generic.c` only. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The source
implements the legacy 32-bit x86 AMD MTRR backend. The people directly
affected by the defect are those checking or rendering its
documentation. |
| 7.2 Activity | The last 20 MTRR-directory commits show ongoing
maintenance. The AMD file has eight entries in its local path history,
with the latest changing MSR access. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Source-documentation readers and builders running
extra checks on configurations that compile `amd.c`. Kbuild includes
this backend under `CONFIG_MTRR` and `CONFIG_X86_32`. |
| 8.2 Trigger | An ordinary user can run the checker directly. Kbuild
also invokes kernel-doc for in-tree C compilation with extra warnings
enabled and passes `KDOCFLAGS` to it. [Build rule](/home/sasha/linux-
cve/scripts/Makefile.build:170) · [KDOCFLAGS
documentation](/home/sasha/linux-
cve/Documentation/kbuild/kbuild.rst:180) |
| 8.3 Severity | **LOW.** On the local file, `-none` exits 0 and prints
four distinct diagnostics, each twice. With `-Werror`, the checker exits
3. The patched file produces no diagnostics and exits 0 in both modes. |
| 8.4 Trade-off | The benefit is narrow and reproducible: readable
parameter documentation and a passing strict check. One comment hunk
delivers it with negligible regression risk. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** independently reported warnings,
locally reproduced rendering and strict-check failures, verified
corrected output, exact preimage, and clean application. **Against:**
low severity and limited audience. A full kernel build and distribution-
wide incidence are unverified. Neither is needed to establish the parser
defect. |
| 9.2 Stable criteria | **1. PASS** — verified with the local parser and
renderer. **2. PASS** — two authors reported the warnings, and the
generated parameter entries are defective. **3. FAIL** — low severity
under the crash, security, corruption, or deadlock criterion. **4.
PASS** — one comment, +4/−5. **5. PASS** — no feature or API change.
**6. PASS** — exact patch applies to v7.3.6. |
| 9.3 Exception | The requested **documentation-fix exception** applies.
The local stable rules exclude trivial edits without user benefit. Here
the corrected output and strict-check result demonstrate a concrete
benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 Decision | Backport the patch as written to this checkout. |

### Verification

- **Phase 1.** A path-limited subject search identified
  `c8beda268a6b21910d1325584ce1d45bce4f22f0`. Its Git message confirmed
  the subject, diagnostic text, editor’s note, and trailers.
- **Phase 2.** `git show --numstat`, a preimage-to-postimage diff, and
  numbered source inspection established the scope. Kernel-doc `-none`,
  `-none -Werror`, and `-rst -function amd_set_mtrr` were run against
  the checkout and candidate blob.
- **Phase 3.** Line-limited blame, the introducing diff, tagged ancestry
  checks, path-limited file and author histories, `MAINTAINERS`, and
  blob IDs established origin, authorship context, and prerequisites.
- **Phase 4.** Direct web retrieval failed. `b4 dig -c`, `-a`, `-w`, and
  `-m` recovered the submission, revision information, recipients, and
  thread. Public-inbox queries recovered the independent report and
  earlier review. The stable subject query returned `404 No results
  found`.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced the operations table, both indirect callers,
  the setter’s hardware operations, and the sibling notation.
- **Phase 6.** The Makefile version, exact tag, `HEAD` blob, path
  history, parser reproduction, and `git apply --check` verified local
  applicability. The checkout was left untouched.
- **Phase 7.** The x86 and MTRR Makefiles, legacy backend selection,
  maintainer entry, and last 20 subsystem commits established scope and
  activity.
- **Phase 8.** The Kbuild recipe, `KDOCFLAGS` documentation, checker
  exit statuses, and rendered parameter sections established the trigger
  and severity. No full kernel build was run.
- **Phase 9.** The local stable rules and the requested documentation
  exception were checked against the measured effect. Initial sandbox
  commands failed because `/tmp` had exhausted its inodes. The
  repository checks succeeded on retry, with the patched file tested in
  memory.

**YES**

 arch/x86/kernel/cpu/mtrr/amd.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/cpu/mtrr/amd.c b/arch/x86/kernel/cpu/mtrr/amd.c
index a73715d6f05c1..9e440e30c1796 100644
--- a/arch/x86/kernel/cpu/mtrr/amd.c
+++ b/arch/x86/kernel/cpu/mtrr/amd.c
@@ -51,11 +51,10 @@ amd_get_mtrr(unsigned int reg, unsigned long *base,
 
 /**
  * amd_set_mtrr - Set variable MTRR register on the local CPU.
- *
- * @reg The register to set.
- * @base The base address of the region.
- * @size The size of the region. If this is 0 the region is disabled.
- * @type The type of the region.
+ * @reg: The register to set.
+ * @base: The base address of the region.
+ * @size: The size of the region. If this is 0 the region is disabled.
+ * @type: The type of the region.
  *
  * Returns nothing.
  */
-- 
2.53.0

