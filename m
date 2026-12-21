Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874430;
	b=tU2mDT9ucP92feN/kiXniQ6d58kQwAsEmNoc2leLnb9rZ6wzHtQoUDB9UzkvriLxJZg4
	 F9q/3C2vEYHhxLTRs6JjdmtmbSAmu6UK8+U3Ut3IUZlaMQnEKW4XAr7qWkzKXOjFVbGnd
	 mCdzbKN4lTk3MRBaHW9kLtNFB7O5EycrhCZ9lKG7ltGLgwiMrVT79uUUNYf35BR/QtJTR
	 86l7cWa9y7XDQlXj2TvFMX/ljb1s0wCVfy1Pf/wDIds83NC+eZTqzYGRfE2CgTAgYj1HA
	 ieZ98MI4+wEWqE1ilj76ez8AwLqDVcmiBattvqlP79u8yiX/16R7A+wAwswGmH0Kwfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4lABSSdwSxaS2b9tCVOo4QsDwdnJRDqGW7ipUsQnoTI=;
	b=D16O504jnBOf6ItkLbxT8hjtiTBDsjllZO7NZwF8il8uP2zVIxME7PQ61H/X3eM/skzi
	 t1IapcKD0Nougvyl1p+6hQCqs4KCk9yT6oFpC+VqR3NDdEQWrSesdcjwAWlJGJGf05+9e
	 LkYB5+/cMTVyPXEwNsj1usWMIdDqPguBmsefNcb4FfJQe4ouNioEz8z2Mm4SWjwhQ+/Aa
	 bI4QSzcQP4Ot3lfCc+JQQFGIOJO5qnFJgBhExd5XtPfsNHovfAf2AnbNNu3qNVPrbYgOK
	 LAXP5Ew6Zluby9fMG3qb2EpxgaKAagknz7Ci74b3qXjxSna0CqXCHKda7MpW4AhSnQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dboDliIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AAB606EB05;
	Mon, 21 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dboDliIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5B0F1F000DC;
	Mon, 21 Dec 2026 17:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874430;
	bh=4lABSSdwSxaS2b9tCVOo4QsDwdnJRDqGW7ipUsQnoTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dboDliIUbkHuKpwz/VK907CHydHHkLbYqhr8x3xXz3YuumSq4GndYHJcHv6UPCoSf
	 3HXIbpbTjhEXlggxdn8jyECqRtNfXwMWJ1TfcLgS4SdoBGF92u3jF/g9LNYNWNpguL
	 /6tzquNoOl6SWeS6k4D81WsjYa5Cl+bSvtw9A3S0pHsyTNsSUNHToLqPRNsx02SbYZ
	 Jx3E83jMerouhva+gSCA1rWXPvkg1a4a4iHFQPoAxDQARlhZ1/dQZfHV/DOHJnWLtm
	 G6G2FdOS3XJev3ks/qTL5LzphQRE8bzWrg/Ufe4nEgdWRnJkH2Gsr1PskgE4r+ZRup
	 KpzwsSHYAh7Ig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Alex Hung <alex.hung@amd.com>,
	Mariia Nikitash <nikitash.mariiaw@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: fix CONFIG_GCOV for built-in code
Date: Mon, 21 Dec 2026 11:59:32 -0500
Message-ID: <20261221171316.1184659-657-sashal@kernel.org>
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

From: Johannes Berg <johannes@sipsolutions.net>

[ Upstream commit 760f96b7f54beb8dc6f85d97ac7854fddba86835 ]

With contemporary toolchains, CONFIG_GCOV doesn't work because
gcov now relies on both init and exit handlers, but those are
discarded from the binary. Fix the linker scripts to keep them
instead, so that CONFIG_GCOV can work again.

Note that this does not make it work in modules yet, since we
don't call their exit handlers.

Note: the .init_array.* wildcard and the RUNTIME_DISCARD_EXIT
define are already present in this tree; only the matching
.fini_array.* wildcard remained to be added.

Signed-off-by: Johannes Berg <johannes@sipsolutions.net>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Tested-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Link: https://patch.msgid.link/20260727195515.2306731-1-alex.hung@amd.com
Signed-off-by: Kees Cook <kees@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `760f96b7f54be` to the checked-out **Linux v7.3.6** tree. Its
UML linker script omits GCC’s coverage finalizer from the exit-handler
array. The patch applies unchanged, and a local GCC 16.2 test with the
checkout’s linker rules produced no `.gcda` file before the change and a
valid coverage-data file afterward. An independent x86-64 UML KUnit test
found the same failure with two GCC versions. [KUnit test
report](https://lore.kernel.org/linux-
um/20260923050510.204386-1-nikitash.mariiaw@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | `um` · `fix` · Restore `CONFIG_GCOV` coverage output for built-
in User-Mode Linux code. |
| 1.2 | `Signed-off-by` Johannes Berg `<johannes@sipsolutions.net>`,
Alex Hung `<alex.hung@amd.com>`, and Kees Cook `<kees@kernel.org>`.
`Tested-by` Mariia Nikitash `<nikitash.mariiaw@gmail.com>`. The `Link`
trailer points to the [July submission](https://patch.msgid.link/2026072
7195515.2306731-1-alex.hung@amd.com). These are all the trailers. |
| 1.3 | The author attributes missing coverage to compiler-generated
initialization and exit handlers being omitted. The commit narrows the
outstanding defect to the exit array because this tree already has the
initialization wildcard and `RUNTIME_DISCARD_EXIT`. The body gives no
affected release or crash trace and limits the fix to built-in code. |
| 1.4 | This is an explicit functional fix. The observable symptom is
that a completed coverage run produces no execution-count files for LCOV
to read. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one insertion, zero deletions, zero functions changed.
The only hunk is in the `.fini_array` output-section definition. [Local
linker script](/home/sasha/linux-
cve/arch/um/include/asm/common.lds.S:91) |
| 2.2 | Before the change, the script collects only `*(.fini_array)`
between `__fini_array_start` and `__fini_array_end`. The added
`*(.fini_array.*)` collects priority-suffixed entries inside the same
bounds. This affects final linking and normal process exit. |
| 2.3 | The defect is linker-section placement. Local GCC 16.2 emitted a
`.fini_array.00100` entry for a wrapper calling `__gcov_exit`. With the
old rule, GNU ld retained that entry in a separate ELF section outside
the finalizer array. This explains how the executable can link and run
yet write no coverage data. |
| 2.4 | The change directly matches the missing input-section family.
Its scope extends to any UML input named `.fini_array.*`, so other
priority-suffixed finalizers can also run. The static and dynamic link
tests both produced the expected coverage output. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the current finalizer block to `c7ec16da5adc1`,
present in v2.6.23. Its parent already matched only `.fini_array`, and
the same rule is visible in the initial v2.6.12-rc2 Git import,
`1da177e4c3f41`. That dates the rule. The first kernel/compiler
combination to lose coverage is unverified. |
| 3.2 | There is no `Fixes` trailer to follow. |
| 3.3 | Relevant local history includes `5b301409e8bc5`, which added
`*(.init_array.*)`, and `b99ddbe8336ee`, which defined
`RUNTIME_DISCARD_EXIT`. Both are ancestors of this checkout. |
| 3.4 | `MAINTAINERS` lists Johannes Berg as a UML maintainer. His local
history includes `87c9366e17259`, concerning UML constructor handling,
and `ad3d19911632d`, which disabled this GCOV mode with modules. [UML
maintainers](/home/sasha/linux-cve/MAINTAINERS:28498) |
| 3.5 | The older series also addressed a `mangle_path` symbol
collision. This checkout already has the rename in `4902e56525076`. The
candidate needs no companion patch for built-in coverage. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched Alex Hung’s July 27 standalone submission. `-a`
also found Johannes Berg’s March 2021 series. The six-message July
thread contains testing, follow-up requests, and a question from Kees
Cook about broader coverage. It contains no NAK, stable nomination, or
request to change the one-line fix. No later revision turned up.
[Submission and replies](https://lore.kernel.org/linux-
um/20260727195515.2306731-1-alex.hung@amd.com/T/) |
| 4.2 | `b4 dig -w` identified all three listed UML maintainers, Richard
Weinberger, Anton Ivanov, and Johannes Berg, plus `linux-um`. Nikitash
provided the independent test. The commit carries no `Reviewed-by` or
`Acked-by` trailer. |
| 4.3 | Hung reported missing `.gcda` files in a KUnit workflow in May.
Nikitash later tested the one-line candidate on x86-64 UML
`v7.3-rc3-61-gbc77531b2a6f`. With GCC 13.3.0 and 16.2.0, each unpatched
run produced **731 `.gcno` and zero `.gcda`**. Each patched run produced
**731 `.gcno` and 704 `.gcda`**, and LCOV succeeded. These are two named
accounts of the symptom. [May report](https://lore.kernel.org/linux-
um/20260512232640.1937941-1-alex.hung@amd.com/) · [September test
results](https://lore.kernel.org/linux-
um/20260923050510.204386-1-nikitash.mariiaw@gmail.com/) |
| 4.4 | The predecessor was patch 5/6 in 2021. Module destructor support
was separate, and Berg’s later concerns concerned full module coverage.
The July 2026 submission reduced the built-in fix to the missing
wildcard. [Original series](https://lore.kernel.org/all/20210312095526.1
97739-1-johannes@sipsolutions.net/) |
| 4.5 | Hung asked about merging for the upcoming 7.3 release. I found
no stable-specific technical objection or nomination. Direct stable-
archive queries returned HTTP 403, and mirror and indexed searches did
not establish the full stable-list history. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No C function changes. The affected construct is the UML ELF
finalizer array. |
| 5.2 | Both the static and dynamic UML linker scripts include the
common definition. In the dynamic script it comes before the second,
exact-name `.fini_array` rule, so editing the common definition covers
both. [Static inclusion](/home/sasha/linux-
cve/arch/um/kernel/uml.lds.S:71) · [Dynamic
inclusion](/home/sasha/linux-cve/arch/um/kernel/dyn.lds.S:99) |
| 5.3 | The relevant compiler-generated calls are `__gcov_init` and
`__gcov_exit`. Object relocations verified both, along with their
`.init_array.00100` and `.fini_array.00100` entries. |
| 5.4 | UML’s `CONFIG_GCOV` supplies GCC coverage flags at compile and
link time. On a normal halt, `main()` returns after `linux_main()`.
Process finalization can then invoke the registered GCOV exit wrapper
and write `.gcda` files. This is reachable by running a coverage-enabled
UML executable as an ordinary host user. [Build
flags](/home/sasha/linux-cve/arch/um/Makefile-skas:9) · [UML exit
path](/home/sasha/linux-cve/arch/um/os-Linux/main.c:153) · [UML
execution privileges](/home/sasha/linux-
cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:37) |
| 5.5 | The adjacent initialization array already matches suffixed
entries. The generic linker header also recognizes `.fini_array.*` in
`EXIT_DATA`, but UML defines `RUNTIME_DISCARD_EXIT` and its own
`.exit.data` rule collects only `.exit.data`. Neither places the missing
entry in UML’s finalizer array. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`; the Makefile confirms
7.3.6. HEAD is `1a0388846138`. The incomplete rule is present at
[common.lds.S line 93](/home/sasha/linux-
cve/arch/um/include/asm/common.lds.S:93). |
| 6.2 | The target file matches the upstream patch’s parent blob
exactly, `fd481ac371de0b5fd6b58f896dfeb6a3b2b17816`. `git apply --check
--verbose` succeeded. No adjustment is needed. |
| 6.3 | File history and inspection of both UML link paths found no
equivalent rule that collects the missing entries. The constructor and
runtime-discard changes address different parts of the layout. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** under the requested classification. The change is
architecture-specific to User-Mode Linux. |
| 7.2 | The last 20 `arch/um` commits show active maintenance, including
recent timing and host-compatibility fixes. The common linker script’s
latest local change was the 2022 KASAN update. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The demonstrated failure affects developers collecting built-in
UML coverage with GCC, including KUnit users. Locally, `CONFIG_GCOV`
requires `DEBUG_INFO`, `!KCOV`, and `!MODULES`.
[Configuration](/home/sasha/linux-cve/arch/um/Kconfig.debug:16) |
| 8.2 | The trigger is an ordinary completed run of an affected
instrumented executable. It requires neither special host privileges nor
a timing window. |
| 8.3 | **MEDIUM severity.** The affected run loses its entire
execution-count output. The reported tests completed, but LCOV could not
generate coverage from the unpatched output. |
| 8.4 | **High benefit for affected users, low regression risk.** One
linker rule restores the purpose of a documented configuration. The
residual risk is the inclusion of other matching UML finalizers. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes a user report, full
UML KUnit results on two GCC versions, a local before/after linker test,
and an exact patch preimage. The limiting factors are the specialized
configuration and the wildcard’s reach across UML finalizers. A full
KUnit run on this exact checkout, the earliest affected toolchain, and
exhaustive stable-list history remain unverified.

**9.2 Record:** The six requested criteria give the following results.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The ELF entry moves into the
finalizer array. Independent KUnit runs recover coverage. |
| Real user-visible bug | PASS | Users obtained zero `.gcda` files from
completed coverage runs. |
| Important issue | PASS | Medium severity overall, with complete loss
of the requested output for affected runs. |
| Small and contained | PASS | One insertion in one UML linker script. |
| No new feature or API | PASS | Restores the existing `CONFIG_GCOV`
workflow. |
| Applies to this tree | PASS | Identical parent blob and successful
applicability check. |

**9.3 Record:** No exception is needed. This is a functional linker fix
for an executable that can build successfully and still lose its
coverage output.

**9.4 Record:** Backport the one-line change unchanged to v7.3.6.

### Verification

- **Phase 1:** Compared the supplied message and trailers with `git show
  760f96b7f54be`. The upstream object matched. Initial sandbox reads
  failed because `/tmp` had exhausted its inodes. The retried checkout
  reads succeeded.
- **Phase 2:** Inspected the full diff and used `readelf` and `nm` on
  GCC 16.2 executables linked with the exact before/after UML array
  definitions in a host linker script. Before the fix, both static and
  dynamic executables had a separate `.fini_array.00100` and wrote no
  `.gcda`. Afterward, each wrote a 72-byte `.gcda`.
- **Phase 3:** Ran line-limited blame, inspected the blamed commit’s
  parent and the initial import, checked release and prerequisite
  ancestry, and searched path-limited file and author history. These
  distinguish the age of the rule from the unknown first failing
  toolchain.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the July
  thread and the earlier series and RFC via `b4 mbox`. The patch-ID
  query returned a server error, but the author/subject fallback found
  the matching message and diff. Direct web access to several archive
  pages failed; the retrieved mailboxes supplied the discussion and test
  counts. The separate stable-list search remained inconclusive.
- **Phase 5:** Semcode was unavailable. Used `git grep`, source
  inspection, and object relocations to trace the linker-script
  includes, instrumentation flags, callbacks, and normal UML exit path.
- **Phase 6:** Checked `git describe HEAD`, the Makefile version, the
  target blob, both linker scripts, scoped history, and `git apply
  --check --verbose`. All local applicability checks passed.
- **Phase 7:** Checked `MAINTAINERS` and the last 20 commits under
  `arch/um` to establish ownership and activity.
- **Phase 8:** Checked UML Kconfig, its KUnit coverage fragment, the
  execution-privilege documentation, and the published before/after
  counts to establish population, trigger, and severity.
- **Phase 9:** Compared the findings with the checkout’s stable rules.
  The local execution test was a focused linker test. The full UML KUnit
  results came from Nikitash’s published report.

**YES**

 arch/um/include/asm/common.lds.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/um/include/asm/common.lds.S b/arch/um/include/asm/common.lds.S
index fd481ac371de0..2ed213913afea 100644
--- a/arch/um/include/asm/common.lds.S
+++ b/arch/um/include/asm/common.lds.S
@@ -91,6 +91,7 @@
   .fini_array : {
 	__fini_array_start = .;
 	*(.fini_array)
+	*(.fini_array.*)
 	__fini_array_end = .;
   }
 
-- 
2.53.0

