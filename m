Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875013;
	b=jOz0PlIBgr3X+yBpW5CpB5mluYNipxjyx7T/IMnRJMK6SYHAjMB/YN29WtuGmIQZfZk1
	 /1s59bGB7UB00uIazsAm1vXclk7bL+OoAuXULmFlcyj+19KTt0VHw0Jc5g7AeMsNEijCD
	 c5oIlLaGIg1hiJIYBLfXzQInkgvsL9BvBKK4XNyxpXsvqWQxPg21caH1nkOozE5mFyFTg
	 WwajzFzaDyzbmTE/LpvfYMm/VUPT05pJPzoitr5+F1WPkKbyPVp2lhDoDmNfzFEAvnO0k
	 PuqTYzTuWDcUfKaSsET94oJ6JLf9Ei85qjyuKfs56buCvH0jFrhcKMeoX4tacluBweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mqoN+Pg7ZGUVWaZAQsMvQPRo5YTDtBiaZm4QhShW71o=;
	b=2ev7ryqeRZVDC0qNHNFoctJb67BSkfh7/GmA/mKyUua68lco5tctFSBC7Xs5yUn7WvWW
	 F/uPo15Mq5e9LAMsKBiyLnS0rVCGDQQzu8InQOoLMnxN3G7d00xJiWKJg2jKpemT6n+Xh
	 5vzqPu4yD1DPeRQ0cGbgx9JFUYNqae21l3/TpjOiqMnyfE20hrgkS4gyTcimBWImlCXCg
	 Pc6Dl5MU9uPc4Vz3QonLh1vMZ2ChsFCAAi8q5pZgnM4Y+QE4OeJ0iyNoG1V/g2QR9Ue1E
	 5JzV9fCbPFrkOBQtaP/RPt8vkQYlVPl5QoxebzFneYvPyC899jVQnfNyksCa5GQgfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4YOXpmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A6D60C7B8C;
	Mon, 21 Dec 2026 17:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4YOXpmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5371F00AE9;
	Mon, 21 Dec 2026 17:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875013;
	bh=mqoN+Pg7ZGUVWaZAQsMvQPRo5YTDtBiaZm4QhShW71o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4YOXpmPXTaHDTH3wu+b8vPelxhunTXZnCrseY2goGDynDr386wlCCuTgRKJb4PuN
	 Sf0yEumYA3M33sV7bVyNJh9YuKtW0DEB8C447u3HlNddUUIzhjUdsAG2QYOPTvn0Da
	 OOgbeYuwAlHwC0EKnuZ8uL6W6O+cKoW1CWKkUNcg1D85CrFvD3ysn9H+KqiA9MzRxu
	 BBv7uG20+wz61Qnfa+RKeIFLZM8mEGqf5KASgHBK9LVYis+k69fpyoJ938zLVs9q/X
	 jNJjkY2SjY/qHlN5mnKZhdPPS9hm4utDRW4ROKIZ8T94UawvuEqk/FUkjtGagv+o11
	 B4auQMCPZBGCQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] tools build: Fix timerfd feature detection with clang
Date: Mon, 21 Dec 2026 12:05:07 -0500
Message-ID: <20261221171316.1184659-992-sashal@kernel.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit c5429ac2d1f03b91dcb3dd8ba0a970eac433414f ]

Clang's uninitialized-const-pointer warning causes a feature test to
fail when building perf with clang. This disables support for 'perf
kvm stat live'. Add default initialization to new_value as a
workaround.

  test-timerfd.c:15:30: error: variable 'new_value' is uninitialized when passed
			       as a const pointer argument here
			       [-Werror,-Wuninitialized-const-pointer]
     15 |         if (timerfd_settime(fd, 0, &new_value, NULL) != 0)
        |                                     ^~~~~~~~~
  1 error generated.

Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://lore.kernel.org/r/20260910213907.3206529-1-irogers@google.com
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c5429ac2d1f0` to the checked-out Linux v7.3.6 tree.** With
Clang 22, perf’s `feature-dump` reported `feature-timerfd=0` and warned
that `perf kvm stat live` was disabled. Applying the one-line
initializer changed that result to `1`. Every other feature result
stayed the same, including `feature-libtraceevent=1`, the other
requirement for live mode.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `tools build` is the subsystem prefix. `Fix` is the
action verb. The stated intent is to restore timerfd detection when
building perf with Clang. |
| 1.2 Tags | `Signed-off-by: Ian Rogers <irogers@google.com>`; `Link:
https://lore.kernel.org/r/20260910213907.3206529-1-irogers@google.com`;
`Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>`. These are
the complete trailers. |
| 1.3 Body | The author supplies the compiler diagnostic. The probe
passes uninitialized `new_value` to `timerfd_settime()` as a const
input. Clang diagnoses it, `-Werror` makes compilation fail, and perf
drops live KVM statistics. The message specifies no affected kernel or
compiler version. |
| 1.4 Hidden fix | The fix is explicit. The visible symptom is loss of a
documented perf command when the underlying timerfd API is available. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, one insertion and one deletion.
The only modified function is `main()` in [test-
timerfd.c](/home/sasha/linux-cve/tools/build/feature/test-timerfd.c:7).
|
| 2.2 Before and after | `struct itimerspec new_value;` becomes `struct
itimerspec new_value = {};`. The normal probe path now passes zeroed
`it_value` and `it_interval` to `timerfd_settime()`. It still compiles
and links calls to both timerfd functions. |
| 2.3 Mechanism | This is an initialization bug in a compile-and-link
feature test. Perf derives the feature flag from the compiler’s exit
status. It can therefore misidentify a compiler warning as missing
timerfd support. [Feature-check rule](/home/sasha/linux-
cve/tools/build/Makefile.feature:9) |
| 2.4 Quality | The initializer supplies valid input and preserves the
API checks. All four tested compilers built the corrected probe, and all
four resulting binaries exited successfully. Regression risk is very
low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` traces the declaration and call to David
Ahern’s `87419c9afff1`, “perf kvm: Disable live command if timerfd is
not supported.” The declaration first shipped in v3.13. It was present
by v3.13-rc1 and is an ancestor of this checkout. That dates the source
defect, not the Clang diagnostic. |
| 3.2 Fixes target | There is no `Fixes:` trailer. Inspecting
`87419c9afff1` independently confirmed that it introduced the probe with
the uninitialized declaration. |
| 3.3 File history | The local history at the current path contains the
move to `tools/build` (`e6c76d620379`) and an SPDX edit
(`b24413180f56`). Neither changed the declaration. The candidate is a
standalone patch. |
| 3.4 Author | `MAINTAINERS` lists Ian Rogers as a performance-events
reviewer and Arnaldo Carvalho de Melo as a maintainer. Rogers also
authored `7e1f74bbbed7`, a fix to the feature-check build rules.
[Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:21389) |
| 3.5 Prerequisites | The patch references no prerequisite commit. The
local probe is byte-identical to the candidate’s parent, and the one-
line patch passed the build checks on its own. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the submission by patch
ID. `-a` found only v1. The retrieved thread contains the submission, an
automated review reporting no issues, and Arnaldo’s reply accepting it
into `perf-tools-next`. Neither reply raised an objection or nominated
it for stable. [Submission](https://lore.kernel.org/r/20260910213907.320
6529-1-irogers@google.com) · [Maintainer
reply](https://lore.kernel.org/r/aqWyyC4n0XvAFvux@x2) |
| 4.2 Recipients | `b4 dig -w` confirmed that perf maintainers,
Clang/LLVM maintainer Nathan Chancellor, and the `linux-perf-users`,
`linux-kernel`, and `llvm` lists were included. The thread establishes
Arnaldo’s response. Recipient status alone establishes no review or
testing. |
| 4.3 Bug report | The commit links to the author’s submission, which
includes the diagnostic. An archive search for the diagnostic and
`timerfd_settime` returned the same three messages. The number of
affected users is unknown. |
| 4.4 Series | The matching submission is a single patch. The revision
and subject searches found no companion patch or later revision. |
| 4.5 Stable discussion | The original thread contains no stable-
specific discussion. Direct stable-archive searches returned HTTP 403 or
404, and the web search found no indexed result. Wider stable-list
discussion remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | Only the feature probe’s `main()` changes. |
| 5.2 Callers | The build compiles the probe individually as `test-
timerfd.bin`. The aggregate test also includes the same source as
`main_test_timerfd()` and references it from its own `main()`. Feature
detection uses compilation and linking. [Individual
target](/home/sasha/linux-cve/tools/build/feature/Makefile:303) ·
[Aggregate test](/home/sasha/linux-cve/tools/build/feature/test-
all.c:73) |
| 5.3 Callees | The probe calls `timerfd_create(CLOCK_MONOTONIC,
TFD_NONBLOCK)` and `timerfd_settime(fd, 0, &new_value, NULL)`. A zero
initial expiration leaves the timer disarmed. [Probe](/home/sasha/linux-
cve/tools/build/feature/test-timerfd.c:9) · [Timer
setup](/home/sasha/linux-cve/fs/timerfd.c:231) |
| 5.4 Reachability | A successful check defines `HAVE_TIMERFD_SUPPORT`.
`cmd_kvm()` dispatches `stat` to `kvm_cmd_stat()`, whose `live` branch
calls `kvm_events_live()` only when timerfd and libtraceevent support
are both compiled in. This connects the build failure directly to the
missing command. [Build condition](/home/sasha/linux-
cve/tools/perf/Makefile.config:823) · [Command
dispatch](/home/sasha/linux-cve/tools/perf/builtin-kvm.c:1984) |
| 5.5 Similar code | The runtime helper `perf_kvm__timerfd_create()`
already assigns all four seconds and nanoseconds fields before calling
`timerfd_settime()`. The defect is confined to the probe in this
comparison. [Runtime helper](/home/sasha/linux-cve/tools/perf/builtin-
kvm.c:1317) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. The checkout contains the uninitialized declaration at
[line 9](/home/sasha/linux-cve/tools/build/feature/test-timerfd.c:9). |
| 6.2 Backport difficulty | Clean apply. The checkout and the candidate
parent both have probe blob `9c72c697a9df`. `git apply --check`
succeeded with the upstream diff. |
| 6.3 Equivalent fix | The local source still contains the defect, and
the unmodified local build reproduced the false negative. There is no
effective alternative fix in this checkout. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to userspace perf tooling. The
affected command provides live KVM event statistics. [perf-kvm
documentation](/home/sasha/linux-cve/tools/perf/Documentation/perf-
kvm.txt:63) |
| 7.2 Activity | The latest 20 local `tools/build` history entries
include feature-test corrections and removals. The timerfd probe itself
has retained this declaration since its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of perf binaries built with an affected Clang
configuration who need `perf kvm stat live`. The command also requires
libtraceevent, which was detected in both full feature-dump runs. |
| 8.2 Trigger | Building perf as an ordinary user reproduced the
failure. Clang 21.1.8, 22.1.8, and 24.0.0git each rejected the original
probe under the tree’s flags. No VM workload or timing condition was
needed. |
| 8.3 Severity | **MEDIUM**. The build continues and produces a
configuration that omits live KVM statistics. The observed impact is a
functional loss in perf. |
| 8.4 Trade-off | The benefit is concrete for affected builds. The risk
is very low given the single local initializer, successful probes, and
identical full feature dumps apart from timerfd. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproduced failure and recovery, a documented
command affected, exact source match, clean application, and independent
local compiler checks. **Against:** the impact is limited to one
optional command and affected builds. **Unresolved:** wider stable-list
discussion, user count, and end-to-end operation against a running VM. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** The diagnostic
disappears and the corrected probes run. **2. Real user bug — PASS.**
The failed check removes the live dispatcher. **3. Important issue —
PASS.** A build error disables documented functionality. **4. Small and
contained — PASS.** One declaration in one probe. **5. No new feature or
API — PASS.** The command and timerfd calls already exist. **6. Applies
locally — PASS.** The upstream patch applies verbatim. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | **Build fix.** The local stable rules explicitly
include build errors. |
| 9.4 Decision | Take the upstream change as written for v7.3.6. |

### Verification

- **Phase 1.** Read the full commit object, checked the subject, body,
  diagnostic, and all trailers against the supplied candidate.
- **Phase 2.** `git show --numstat` and the full diff established the
  `+1/−1` scope. Read the probe, timerfd prototype, `itimerspec`
  definition, and compiler recipe. `git diff --check` passed.
- **Phase 3.** Used line-range blame, inspected the introducing commit,
  and checked ancestry against v3.12, v3.13-rc1, v3.13, and `HEAD`.
  Path-limited file, function, subsystem, and author history established
  the move, SPDX edit, and related author work. An ancestry check also
  confirmed the candidate is in mainline history.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all
  three messages. Direct HTML access failed, but the saved mbox supplied
  the thread. The first programmatic archive query required b4
  configuration initialization. After correction, the subject and
  diagnostic searches recovered the same thread. Stable-list search
  limitations are recorded in step 4.5.
- **Phase 5.** With no semcode tool available, searched and read the
  individual and aggregate probes, make rules, feature flag, command
  dispatcher, runtime helper, and timer setup. Located the live-mode
  documentation in `perf-kvm.txt`.
- **Phase 6.** Confirmed the release from the tag and Makefile, matched
  the checkout and parent blobs, ran `git apply --check`, and searched
  local history for an equivalent fix. The checkout’s tracked perf and
  build sources remained clean.
- **Phase 7.** Checked the performance-events and Clang/LLVM
  `MAINTAINERS` entries and the latest 20 path-limited `tools/build`
  history entries.
- **Phase 8.** Built before-and-after copies with the local feature
  rules. Clang 21, 22, and 24git each changed from `0` to `1`. GCC 16.2
  returned `1` both times. All four patched binaries exited `0` under
  UID 1000.
- **Phase 9.** An initial perf wrapper run used the original probe for
  both builds because the wrapper drops command-line overrides. Repeated
  the comparison through `Makefile.perf` with explicit probe directories
  and fresh outputs. Both targets completed successfully. Comparing the
  [original feature dump](/tmp/timerfd-review.hOLaWqCM/before/perf-
  direct/FEATURE-DUMP) and [patched feature dump](/tmp/timerfd-
  review.hOLaWqCM/after/perf-direct/FEATURE-DUMP) showed exactly one
  difference, `feature-timerfd=0` becoming `1`. Testing covered feature
  detection and the probe executables. Live collection against a VM was
  not exercised.

**YES**

 tools/build/feature/test-timerfd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/build/feature/test-timerfd.c b/tools/build/feature/test-timerfd.c
index 9c72c697a9df1..f88e8cc63ef3d 100644
--- a/tools/build/feature/test-timerfd.c
+++ b/tools/build/feature/test-timerfd.c
@@ -6,7 +6,7 @@
 
 int main(void)
 {
-	struct itimerspec new_value;
+	struct itimerspec new_value = {};
 
 	int fd = timerfd_create(CLOCK_MONOTONIC, TFD_NONBLOCK);
 	if (fd < 0)
-- 
2.53.0

