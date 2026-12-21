Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874356;
	b=1XINe96cHbt0tnPXHL24wm6Li7tN4g5ZdbScfI2l2mtJep7sN7wbldbhpXnejiw24Z5H
	 JbV4ISvBqGijcW5McJ/yXn2lE+OYGMDZPyrO9PFUiZyjeSQqzH3WUVXS66/tF8Q434e8M
	 AljyUR5iloiqV8FM6LnX94wmr14RF9ZcfHxn1OLVOg628OrJ1+WvzVDpe4CVK0/5Tor1P
	 IW6ea1O2NtbnrR2bUtbkIXfPuJhUcgCbZ8JodsX3jL0GAsR1hQMR8BXUhdM760AV0RiE1
	 X0TLtyuhpGKZLlvtT9Yk8I1whtlg9ZNOqHxn9prvYtiAC2Wvi5hFsFmh3IDVZfr+iVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fE1cI5JOiB05baGKqEKLYmLAqAVgvo0v9YMv78amU9E=;
	b=Jq8++dh22aTgezUu89YleMxDJvP/Q+2W6GQKQOcoXf/oL6a90WhQBJVEE1l8K6pZgAHo
	 pG7JtOpxG2EY0CzwdOhALplI1qZSsHZrD6+UmOC1TmLSvyXa850bxXRQAeox16fER7bO+
	 RETgZiAL43Wlj2Dkayn+pjAKlbM7qPLcvH/niVRHWu7lwfzSo3+vWzhC3k7GQSXt7tr43
	 pFlDgawg9GWv/jgFi82/XgPeOGjBifshU7UMn+gfgWGVkXHaksfqMtPZSA9p0vmaI3xpF
	 nmZlcpj+559y3qHFJJtmLzKBsrURmK5KPvfq/KBa0vjaSiEPdDLLHV409uArYmv0RVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1C992dj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B624610CD4D;
	Mon, 21 Dec 2026 17:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1C992dj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A531F000D9;
	Mon, 21 Dec 2026 17:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874356;
	bh=fE1cI5JOiB05baGKqEKLYmLAqAVgvo0v9YMv78amU9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c1C992djfJkduSOkUzOOMwNn+XInlPcomnEUABvKQpNPEw035QYM4mHZiu7MbThTc
	 FK1CbTCRlK2TOwYye8oGYR4Cu6XHD32eFD4McJZeGsFdegyR1WxSfqANYD69mNePWf
	 ZhEyn23BW5OwvLfdZLi4FSKkorxbwVNqSaEjIZqE3URCtTuNI034+jkANo1z0RrJsD
	 SJJ84i/3ILAWFV93rdsHGbx8R8v2QfS5CAw04SPW3Fo3ZblyJ8hbeUn6st6BlIUEK0
	 0y0468fLK1KhFLXLg/855r07NbwR/pRXynRam4+GuxnTFZQGKy4Tx9uhQdaRv9spiA
	 PZv0E7LK/OFSA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests/sched_ext: Drop -rdynamic and stop clobbering LDFLAGS
Date: Mon, 21 Dec 2026 11:58:52 -0500
Message-ID: <20261221171316.1184659-617-sashal@kernel.org>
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

From: Cheng-Yang Chou <yphbchou0911@gmail.com>

[ Upstream commit 60204f773b3851ab8320c83c84b0bd1f67189f76 ]

CFLAGS passes the link-time flag -rdynamic to compile steps ($(CC) -c),
where it is unused. Under -Werror, Clang fails the build:

    $ make CC=clang-21
    clang-21: error: argument unused during compilation: '-rdynamic'
                     [-Werror,-Wunused-command-line-argument]

Nothing needs the exported symbols. Separately, LDFLAGS uses '=' rather than
'+=', discarding USERLDFLAGS from lib.mk.

Drop -rdynamic and append LDFLAGS with '+='. This fixes builds with
CC=clang-N while preserving USERLDFLAGS.

v2: Drop -rdynamic instead of moving it to LDFLAGS (Tejun Heo).

Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `60204f773b385` to the checked-out **v7.3.6**
tree. Its original Makefile fails to compile `util.o` with Clang 21.1.8.
With the candidate applied, the full `sched_ext` selftest runner built
successfully, honored a user-supplied linker flag, and listed the same
33 tests as a control runner linked with `-rdynamic`.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests/sched_ext`. The verbs are “Drop”
and “stop clobbering.” The intent is to remove a link-only option from
compilation and preserve caller-supplied linker flags. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Cheng-Yang
Chou <yphbchou0911@gmail.com>` and `Signed-off-by: Tejun Heo
<tj@kernel.org>`. The commit has no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailer. |
| 1.3 Body | The author reports that `make CC=clang-21` fails because
`-Werror` makes the unused `-rdynamic` argument fatal during
compilation. The second defect is silent: the local `LDFLAGS =`
assignment discards `USERLDFLAGS` accumulated by `lib.mk`. The body
identifies the compiler version and gives no affected kernel version. |
| 1.4 Hidden fix | Both defects are explicit. The build failure and the
lost linker flag were independently observable in this checkout. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/sched_ext/Makefile`, with two additions and two
deletions. Two variable assignments change. No function or recipe
changes. |
| 2.2 Before and after | At line 56, removing `-rdynamic` from `CFLAGS`
removes it from both compile-only commands and the final runner link.
`-Werror` stays enabled. At line 65, changing `LDFLAGS =` to `LDFLAGS
+=` retains the incoming flags and appends the same four libraries in
the same order. [Local Makefile](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/Makefile:56) |
| 2.3 Mechanism | These are build-system correctness bugs. The compile
recipe passes a linker option to `clang-21 -c`. Separately, the Makefile
includes `lib.mk` before overwriting the linker flags it supplies.
[Compile recipe](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/Makefile:214) · [Shared linker
flags](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:205) |
| 2.4 Quality and risk | The material risk is losing exported symbols
that the runner needs. Testcases register through ELF constructors that
directly call `scx_test_register()`. Relinking the same objects with and
without `-rdynamic` reduced `.dynsym` from 573 to 164 entries locally
while preserving the identical list of 33 tests. [Registration
macro](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/scx_test.h:75) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both assignments date to David Vernet’s `a5db7817af780`,
“sched_ext: Add selftests.” Ancestry places their first mainline release
in v6.12: the commit is absent from v6.11 and present in v6.12-rc1. It
is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspecting the blame-identified commit confirmed that it introduced both
assignments along with the compile and link recipes. Shared
`USERLDFLAGS` support already existed in `de3ee3f63400a`. |
| 3.3 File history | Recent changes added test targets, including
`cc07fae1de5db`. Earlier changes included a `runner.o` build-order fix,
`9b3c11a867a82`, and a BPF compiler flag change, `01a867c2e090c`.
Neither corrected the assignments under review. |
| 3.4 Author | Cheng-Yang Chou is a recurring contributor to these
selftests. Path-limited history includes the `rt_stall` runner fix
`6b8d2bc44fbb6` and the `select_cpu_dfl` link-leak fix `e18002d2c7914`.
Tejun Heo is listed as a sched_ext reviewer and committed this change
upstream. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:24530) |
| 3.5 Prerequisites | The companion commit `f6365b34c5777` changes the
separate `tools/sched_ext/Makefile` for demo schedulers. Applying only
the candidate and building the local selftests succeeded. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched v2 by patch ID. Its
revision search returned v2 alone, but a separate lore search recovered
v1. Tejun challenged v1’s claim that test registration needed dynamic
symbol export and asked the author to drop the flag entirely. The author
tested that change. Tejun acknowledged applying v2 upstream. No later
revision, outstanding objection, or stable nomination appeared in the
threads inspected. [v1 review](/) · [Author’s test result](https://lore.
kernel.org/all/20260909224341.G8973@cchengyang.duckdns.org/) · [v2 threa
d](https://lore.kernel.org/all/20260909151741.24742-1-
yphbchou0911@gmail.com/) |
| 4.2 Recipients | The submission went to `sched-ext@lists.linux.dev`
and all four listed sched_ext reviewers: Tejun Heo, David Vernet, Andrea
Righi, and Changwoo Min. Tejun gave substantive feedback. [Review reply]
(https://lore.kernel.org/all/69b6f95a0a592588389a45c36f47c4c2@kernel.org
/) |
| 4.3 Bug report | The submission itself contains the compiler failure.
No separate reporter or bug tracker is cited. The author also reported
that all testcases registered and ran after removing the flag. The
number of affected users is unknown. [Original submission](https://lore.
kernel.org/all/20260908134722.8671-3-yphbchou0911@gmail.com/) ·
[Author’s follow-up](https://lore.kernel.org/all/20260909224341.G8973@cc
hengyang.duckdns.org/) |
| 4.4 Series | V1 was patch 2/2. Patch 1 addressed the demo schedulers.
V2 resubmitted the selftest change separately, consistent with the
independently successful local build. [Series cover letter](https://lore
.kernel.org/all/20260908134722.8671-1-yphbchou0911@gmail.com/) |
| 4.5 Stable discussion | Searches of the stable archive for `sched_ext`
and `rdynamic`, and for `rdynamic` from submission through November 27,
returned no matches. This records the search result only. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Affected functions | No C function changes. The consumers of the
changed variables are the host object recipes and the runner link
recipe. |
| 5.2 Callers | The top-level selftest Makefile includes `sched_ext`.
Its default `all` target reaches the runner through `TEST_GEN_PROGS`.
The runner depends on `runner.o`, `util.o`, libbpf, and the testcase
objects. [Selftest target](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:119) · [Runner
dependencies](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/Makefile:217) |
| 5.3 Callees | Host objects use `$(CC) $(CFLAGS) -c`. The final link
uses `$(CC) $(CFLAGS) ... $(LDFLAGS)`. BPF objects have a separate
`$(CLANG) $(BPF_CFLAGS)` recipe. [BPF compile rule](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/Makefile:136) · [Host
rules](/home/sasha/linux-
cve/tools/testing/selftests/sched_ext/Makefile:201) |
| 5.4 Reachability | An ordinary user building the selftests with
`CC=clang-21` and `LLVM` unset reaches the failing compile command. I
reproduced it as UID 1000. The failure occurs before running a scheduler
test. |
| 5.5 Similar patterns | The demo scheduler Makefile also carries
`-rdynamic` locally. The BPF selftests provide a useful distinction:
their `test_progs` crash handler calls `backtrace_symbols_fd()`. A
source search found no corresponding backtrace or dynamic-symbol lookup
call in the sched_ext tests, their shared sched_ext headers, or libbpf.
[BPF crash handler](/home/sasha/linux-
cve/tools/testing/selftests/bpf/test_progs.c:1328) |

### Phase 6 — Applicability to the local tree

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The top-level Makefile agrees. Both faulty assignments
are present in this checkout. [Kernel version](/home/sasha/linux-
cve/Makefile:2) |
| 6.2 Backport difficulty | The exact upstream diff passed `git apply
--check`. I applied it to a temporary copy of the local Makefile and
built against the checkout’s sources. No adjustment was required. |
| 6.3 Equivalent fixes | Local file history and direct inspection found
no equivalent correction. The existing `LLVM` conditional suppresses the
diagnostic only when `LLVM` is nonempty. The original Makefile still
failed the tested `CC=clang-21` build and discarded the supplied map
flag. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral for runtime impact.** The affected
component builds userspace selftests for the extensible scheduler. The
diff touches no kernel scheduler source. |
| 7.2 Activity | The latest 20 local commits touching the selftest
directory include new dequeue and CPU-mask tests, runner fixes, and
fixes for flaky tests. The runner remains an actively maintained test
target. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Builders of the sched_ext selftests who select Clang
directly, and builders who supply `USERLDFLAGS`. |
| 8.2 Trigger | The compile failure reproduced with Clang 21.1.8, `LLVM`
unset, and the Makefile’s normal `-Werror`. Supplying a linker-map
option independently demonstrated flag loss. Both triggers are build
settings and require no special privilege or timing. Their prevalence is
unverified. |
| 8.3 Severity | **Medium.** The compiler error blocks production of the
test runner. The linker defect silently omits a requested option. The
observed impact is confined to building the selftests. |
| 8.4 Trade-off | **High benefit for affected builders, low regression
risk.** The patch restores the build and honors the requested link
option. The full patched runner linked, produced the requested map, and
retained every test registration seen in the control. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a reproduced compiler
failure, independently verified flag loss, a clean application, a
successful full build, and unchanged test registration. The limitations
are the selftest-only scope and reduced dynamic symbol exports. The full
scheduler test suite was not executed locally. The author reported
running it during review.

**9.2 Record:** The local stable rules explicitly include build errors.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before/after compilation, full
runner build, linker map, registration comparison, and author testing. |
| Fixes a real user-visible bug | PASS | Clang rejected `util.o`, and
the original link dropped the requested map option. |
| Important issue | PASS | A supported selftest build is blocked. Build
errors qualify under the local rules. |
| Small and contained | PASS | Two flag assignments in one Makefile,
`+2/−2`. |
| No new feature or API | PASS | Restores the existing `USERLDFLAGS`
mechanism and corrects compiler flag usage. |
| Applies to this tree | PASS | Exact patch passed the applicability
check and built on v7.3.6. |

**9.3 Record:** The **build-fix** exception applies.

**9.4 Record:** Backport the candidate as written to the checked-out
tree.

### Verification

- **Phase 1.** Located `60204f773b3851ab8320c83c84b0bd1f67189f76` by a
  path-limited subject search. `git show` verified the author,
  committer, complete message, and trailers.
- **Phase 2.** Compared the supplied blob IDs, inspected the commit diff
  and `--numstat`, and read both Makefiles. Confirmed two replacements
  and the compile/link flag flow.
- **Phase 3.** Used line-limited blame, inspected the introducing and
  companion commits, checked ancestry with `git merge-base --is-
  ancestor`, and searched file- and author-specific history. Checked
  reviewer roles against `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Direct web fetches of lore failed. `b4` and read-only `lei`
  queries retrieved the original messages, review, author test report,
  and upstream application reply. Separate stable-archive queries
  returned zero matches.
- **Phase 5.** No semcode tools were available. Traced Make
  prerequisites and recipes directly, inspected the registration
  constructor and runner list mode, and searched for dynamic lookup and
  backtrace consumers.
- **Phase 6.** Verified the tag, `HEAD`, Makefile version, original
  lines, recent file history, and clean patch application. The first
  build invocation stopped because its temporary output directory did
  not exist. After creating it, the original `util.o` target failed on
  `-rdynamic` and the patched target succeeded. The checkout’s Makefile
  remained unchanged.
- **Phase 7.** Inspected the subsystem entry and the latest 20 local
  commits under `tools/testing/selftests/sched_ext`.
- **Phase 8.** Built the complete patched target with `CC=clang-21` and
  default build tools. A second build with `USERLDFLAGS=-Wl,-Map,…`
  produced the map. The original link rule, tested against the same
  objects, omitted the option and produced no map. `readelf --dyn-syms`
  verified the export change, and `runner -l` returned identical lists
  of 33 unique tests.
- **Phase 9.** Read the checked-out stable rules and checked each
  criterion against those results. Local runtime execution of the
  scheduler tests and the number of affected users remain unverified.
  Neither is needed to establish the build failure.

**YES**

 tools/testing/selftests/sched_ext/Makefile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index af919a56a4f4f..11f7d2b616905 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -53,7 +53,7 @@ ifneq ($(wildcard $(GENHDR)),)
   GENFLAGS := -DHAVE_GENHDR
 endif
 
-CFLAGS += -g -O2 -rdynamic -pthread -Wall -Werror $(GENFLAGS)			\
+CFLAGS += -g -O2 -pthread -Wall -Werror $(GENFLAGS)				\
 	  -I$(INCLUDE_DIR) -I$(GENDIR) -I$(LIBDIR)				\
 	  -I$(TOOLSINCDIR) -I$(APIDIR) -I$(CURDIR)/include -I$(SCXTOOLSINCDIR)
 
@@ -62,7 +62,7 @@ ifneq ($(LLVM),)
 CFLAGS += -Wno-unused-command-line-argument
 endif
 
-LDFLAGS = -lelf -lz -lpthread -lzstd
+LDFLAGS += -lelf -lz -lpthread -lzstd
 
 IS_LITTLE_ENDIAN = $(shell $(CC) -dM -E - </dev/null |				\
 			grep 'define __BYTE_ORDER__ __ORDER_LITTLE_ENDIAN__')
-- 
2.53.0

