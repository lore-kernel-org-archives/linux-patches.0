Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875251;
	b=n69nyHBEjvbcOpCYkLbkvR2ggOcvwACpoyzMt2DU4jPTn2VaEfoBDweD6VPfm0v/X6h3
	 k5LRSeUSKg+DWT+v1+mAlxsWpFxYe8S8F4dz5PfyIiejuv++50mhXGliy2ygRA2gr9g7W
	 zouTRzC94MaIKii7wdJb1B7+m31wwAuiDVDm5QUr4I/nHy+KalqvtawLjxtecrB7ga4Zm
	 N12VkED885+2XPVapnWuRcudEcHSlZU0z83wyhiDuN/Onky2mHGkuZp+C4TnYN8psOMkX
	 Jg9Qcsjr6zcy6MvLCquRO2qgyIqnhdtFO0UINuG4WItfNt5KQFBupRERhw19DuUH/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hGBOo3720OUwIUfRe2aVh0ut51I0xp3y0c1TskokgRc=;
	b=F3pBi7O5EAxB0o67MnaEk8kuhnFCv0dJnLC95h8COVDvkqJQjNfTfVT3KJIdGFcT7KpA
	 KkvL71T06i4v4bWJ+F56NhJ4IlVr+C9DDzoqhUOqg4NGvNmKpI9hmymLvHWd6jXE0LGCw
	 aToUpPfjT/bnonbaQCALQacPj+GPnu0YUy7iCZgIbAa1r1BnGyEM55k+srtYSY9DTyNIR
	 KGSZwLzjLlTDDf4OHRsNssL8/ujTjTQd5Fdy3v3hHg/kyv2Ww3vrA897yWk95uO/onvfv
	 FrG16/EG+/fnWsOFfjXZLbHZndawyWl3hfnm01xX+YStgw0JxX9/JFgy80V/t0NuXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuBJB0cs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBBA6074DA7;
	Mon, 21 Dec 2026 17:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuBJB0cs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FD2C1F000D9;
	Mon, 21 Dec 2026 17:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875251;
	bh=hGBOo3720OUwIUfRe2aVh0ut51I0xp3y0c1TskokgRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FuBJB0csU0Uujf/lfz1m55qNKzgq7c9GT96iOo94Qb5002cyuCI+y877cB1L723XO
	 n/3+1auU37LsiaJVWITdo5GtfGx3j6jKIut+BKn2lXKMBSc5ofJFNP2q5HakpBo+0x
	 QAfHRMRecIjOQDZA5rNgEwZZrTGrfprjszQ+NMqq6zKCL5NKfRKGP9ICICpJYYZc7D
	 r7wBg0XaoM/reVDBlFLTR0j3hRpxOwA9QvbAjN9/byfdJdi+NfBmlANiRKWAQcmwm8
	 m/8Vv9Ko3bjsXqJWqbUbLmpspAP6Dh2Nh/aGlpheU6esxa/mESkdOTv+ag7S6KNfeD
	 /F3D7q45sfwMg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Williamson <alex.williamson@nvidia.com>,
	David Matlack <dmatlack@google.com>,
	Alex Williamson <alex@shazbot.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] vfio: selftests: Extend timeout for runner executions
Date: Mon, 21 Dec 2026 12:07:15 -0500
Message-ID: <20261221171316.1184659-1120-sashal@kernel.org>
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

From: Alex Williamson <alex.williamson@nvidia.com>

[ Upstream commit e281aa76bc22865052dc7b7250403ff1258856a0 ]

When executed via the runner, ie. run_kselftest.sh, tests are subject
to a default 45s timeout.  None of the igb, ioatdma, or nv_falcon
drivers can run the vfio_pci_driver_test within this window.

The igb driver is the worst due to the device getting wedged from bad
DMAs in mix_and_match and requiring the full transaction pending
delay prior to FLR.

This is even further exacerbated when the system implements
firmware-first error handling and the transaction pending scheduled
delays are preempted beyond expectations by SMIs.

Worst case observed runtime for the whole vfio_pci_driver_test on
such a setup is 450s.  Round up to 600s.

Assisted-by: LLM
Reviewed-by: David Matlack <dmatlack@google.com>
Signed-off-by: Alex Williamson <alex.williamson@nvidia.com>
Link: https://lore.kernel.org/r/20260911170429.1642480-5-alex.williamson@nvidia.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e281aa76bc228` to the checked-out **v7.3.6** tree. Its runner
gives the entire `vfio_pci_driver_test` executable 45 seconds, while the
VFIO maintainer observed a valid run taking about 450 seconds. I
verified that the patch applies cleanly and that the local runner reads
the proposed 600-second limit. The benefit is reliable VFIO test
results. The trade-off is a longer wait for a genuinely hung VFIO test.
[Runner implementation](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:84) · [Maintainer’s meas
urements](https://lore.kernel.org/r/20260911170429.1642480-1-
alex.williamson@nvidia.com)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `vfio: selftests:` is the subsystem prefix. “Extend”
raises the deadline for executions through the kselftest runner. |
| 1.2 Tags | `Assisted-by: LLM`, `Reviewed-by: David Matlack
<dmatlack@google.com>`, `Signed-off-by: Alex Williamson
<alex.williamson@nvidia.com>`, `Link:` to the v2 submission, and
`Signed-off-by: Alex Williamson <alex@shazbot.org>`. The commit has no
`Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or `Cc:` trailer.
[Linked submission](https://lore.kernel.org/r/20260911170429.1642480-5-
alex.williamson@nvidia.com) |
| 1.3 Body | Williamson reports that igb, ioatdma, and nv_falcon all
exceeded 45 seconds. On physical igb hardware, invalid DMA during
`mix_and_match` wedged the device. Pending transactions delayed
function-level reset, and firmware-first error handling added SMI
delays. He observed about 450 seconds for the whole executable with both
NIC ports under test in parallel. The message names no affected kernel
release. [Series cover letter](https://lore.kernel.org/r/20260911170429.
1642480-1-alex.williamson@nvidia.com) |
| 1.4 Hidden fix | “Extend” fixes a false failure. When the outer
deadline expires, the runner terminates the executable and records a
failed TAP result before the executable can finish its own assertions.
[Timeout handling](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:134) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `tools/testing/selftests/vfio/.gitignore` gains one
line. The new `tools/testing/selftests/vfio/settings` gains five lines,
four of them comments. Total `+6/−0`, with no function changes. |
| 2.2 Hunk behavior | The first hunk adds `!settings` to the directory’s
ignore exceptions. The second sets `timeout=600`. The runner reads that
value for **each executable** in the VFIO collection. The existing
install rule already copies `settings`. [Runner](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:84) · [Install
rule](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:170) |
| 2.3 Mechanism | The outer timer measures cumulative wall time across
subtests. The local executable even gives one subtest, `memcpy_storm`, a
60-second allowance of its own. The 45-second outer timer can cut that
allowance short. [VFIO subtest](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:223) |
| 2.4 Quality and risk | The patch uses the runner’s existing
configuration mechanism. A local probe confirmed that it selects 600
seconds for VFIO and still honors an explicit override. The collection-
wide scope means another hung VFIO executable can also take longer to
report failure. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `852c8cbf34d3b` introduced the generic
45-second timeout. `fded8da4bc38d` added the VFIO executable and
`mix_and_match`, first present in a final release in v6.18. The
`.gitignore` lines trace to `292e9ee22b0ad` and `03e073bc4dbc3`. This
dates the relevant code. The first release on which someone measured a
timeout is unverified. |
| 3.2 `Fixes:` target | No target was supplied. Independent ancestry
checks confirmed that the generic deadline, the test, and all three
reported driver implementations are present in local `HEAD`. |
| 3.3 File history and series | The candidate is patch 4/4. The
preceding commit, `24acae9894b96`, raises the **inner** `mix_and_match`
deadline from 30 to 90 seconds. Local v7.3.6 still uses the 30-second
harness default for that subtest. [Local subtest](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:193) · [Harness
default](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:82) |
| 3.4 Author | Alex Williamson is the listed VFIO maintainer. His
related commits include the inner-timeout change and `aabaf84560e07`,
which added selftest interrupt helpers. David Matlack, who reviewed this
patch, is the listed VFIO selftests maintainer. [VFIO
maintainership](/home/sasha/linux-cve/MAINTAINERS:28654) · [Selftest
maintainership](/home/sasha/linux-cve/MAINTAINERS:28739) |
| 3.5 Prerequisites | The outer-timeout fix works independently with
this tree’s runner. The 90-second companion addresses a separate failure
on slow firmware-first igb systems. Such a system can still fail the
inner subtest after this candidate is applied. [Companion patch](https:/
/lore.kernel.org/r/20260911170429.1642480-4-alex.williamson@nvidia.com)
|

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the commit by patch
ID. It found v1 and v2, with identical diffs for patch 4/4. V2 is the
latest revision found and matches the commit. Matlack supplied
`Reviewed-by` on v1. I found no objection or stable nomination for this
timeout change in the retrieved threads. [V1
review](https://lore.kernel.org/r/aqHU_nqICBENMI7B@google.com) · [V2 pat
ch](https://lore.kernel.org/r/20260911170429.1642480-5-
alex.williamson@nvidia.com) |
| 4.2 Recipients | `b4 dig -w` listed Williamson, Matlack, Jason
Gunthorpe, Kevin Tian, Yi Liu, `kvm`, and `linux-kernel`. Matlack’s
reply establishes his review independently of the recipient list.
[Review reply](https://lore.kernel.org/r/aqHU_nqICBENMI7B@google.com) |
| 4.3 Bug report | The linked submission and cover letter contain the
author’s firsthand measurements. They establish failures with three
drivers. An independent reporter, additional affected-user count, and
hardware retest on this exact checkout are unverified. [Author’s report]
(https://lore.kernel.org/r/20260911170429.1642480-1-
alex.williamson@nvidia.com) |
| 4.4 Series context | Patches 1 and 2 address second-open device state
and its validation. Patch 3 changes the subtest timer. Patch 4 changes
the executable timer. Only patch 4 supplies the collection setting, and
it applied and worked in isolation. [Series contents](https://lore.kerne
l.org/r/20260911170429.1642480-1-alex.williamson@nvidia.com) |
| 4.5 Stable discussion | The stable archive returned no exact-subject
match. Broader results contained incidental references to
`vfio_pci_driver_test`. I found no stable-specific nomination or
objection for this change in those results. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. The behavior comes from existing shell
functions that consume the new settings file. |
| 5.2 Callers | `run_kselftest.sh` enters the selected collection and
calls `run_many()`, which dispatches each executable to `run_one()` on
the normal path. The selftest Makefile runner also calls `run_many()`.
[Installed entry point](/home/sasha/linux-
cve/tools/testing/selftests/run_kselftest.sh:154) · [Makefile entry
point](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:103) |
| 5.3 Callees | `run_one()` initializes the default, reads `settings`,
applies any command-line override, then invokes `tap_timeout()`. When
`/usr/bin/timeout` is available, exit status 124 produces a TAP
`TIMEOUT` failure. [Timer invocation](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:39) · [Result
handling](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:145) |
| 5.4 Reachability | A user running the VFIO collection reaches this
code through the normal installed runner. `vfio_pci_driver_test` selects
the supplied PCI device, checks for a supported test driver, and enters
`test_harness_run()`. The outer deadline covers that entire process.
[Test entry point](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:267) |
| 5.5 Similar settings | The local TPM2 and netdevsim selftest
collections already use the same `timeout=600` setting.
[TPM2](/home/sasha/linux-cve/tools/testing/selftests/tpm2/settings:1) ·
[netdevsim](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/netdevsim/settings:1) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Buggy configuration | `git describe HEAD` returned `v7.3.6`,
commit `1a0388846138e`. The VFIO test is registered, its ioat,
nv_falcon, and igb implementations exist, and the checkout has no
`vfio/settings`. The effective default is 45 seconds. [Test
registration](/home/sasha/linux-
cve/tools/testing/selftests/vfio/Makefile:14) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
hunks. The two target paths match the candidate’s parent exactly. No
adaptation is needed. |
| 6.3 Equivalent fixes | Path-limited history and direct inspection
found no equivalent VFIO timeout setting. The local runner selected 45
seconds in the baseline probe, confirming the effective behavior. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for runtime impact. The affected
component is userspace validation for VFIO PCI devices. Both changed
paths are under `tools/testing/selftests/vfio/`. |
| 7.2 Activity | The latest 20 local commits affecting the VFIO
selftests include device support, reset handling, SR-IOV validation, and
build fixes. The target `.gitignore` has only two commits in local
history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected users are developers and test systems
running the VFIO kselftests with a supported device. |
| 8.2 Trigger | With timeout enforcement available and the default in
effect, an executable taking more than 45 seconds can receive a false
failure. The author observed this with all three named drivers. The
runner is userspace code. Exercising the hardware also requires access
to the relevant VFIO device nodes, which the library opens read/write.
Arbitrary unprivileged hardware access was not established. [Device
open](/home/sasha/linux-
cve/tools/testing/selftests/vfio/lib/vfio_pci_device.c:294) |
| 8.3 Severity | **MEDIUM for validation.** The runner terminates a
legitimate execution, reports failure, and loses the remaining test
coverage for that invocation. The evidence establishes a test failure.
It gives no basis for attributing a production kernel crash or
corruption to this timeout. |
| 8.4 Risk–benefit | **Clear benefit for affected test users, low
regression risk.** The new limit provides 150 seconds of headroom over
the reported worst case. A genuinely hung VFIO executable can consume up
to 555 additional seconds before the outer deadline. An operator can
still override it. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the maintainer’s
measured failure, the same effective deadline in v7.3.6, review by the
selftests maintainer, a clean dry application, and a successful runner
probe. The costs are the collection-wide delay for a hung executable and
the narrow population that benefits. The remaining uncertainties are the
exact runtime on local hardware and how many other users have
encountered it.

**9.2 Record:**

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** — the actual v7.3.6 runner
selected 45 seconds before the setting and 600 afterward. The override
and timeout-failure paths also worked. Hardware timing is author-
reported. |
| 2. Fixes a real user-affecting bug | **PASS** — the maintainer
observed the runner cutting off valid tests on three drivers. |
| 3. Important issue | **PASS** — repeatable loss of a hardware
validation result qualifies under the local rules’ allowance for a real
problem that bothers users. Severity is medium. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:14) |
| 4. Small and contained | **PASS** — six added lines in two files in
one selftest directory. |
| 5. No new feature or API | **PASS** — uses an existing runner setting.
|
| 6. Applies to the local tree | **PASS** — both hunks passed `git apply
--check` against v7.3.6. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
documentation exception is needed. The patch qualifies as a correction
to an existing test.

**9.4 Record:** The outer deadline is independently wrong for measured
workloads, and this candidate corrects it on the checked-out tree. The
separate inner deadline limits what this single backport can fix on slow
igb systems.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Verified the repository root, HEAD, top-level Makefile version,
and release tag. The matching project directory had no memory index. A
path-limited subject search located the candidate on `origin/master`.
`git show` verified its message, author, and trailers. |
| 2 | Inspected the full patch and numstat, both target paths, the
runner parser, and the install rule. `git check-ignore -v` confirmed the
existing `*` rule covers `vfio/settings`. |
| 3 | Blamed `.gitignore`, test registration, `mix_and_match`, and the
runner default. Checked path-limited file, function, and author history.
`git merge-base --is-ancestor` confirmed the test and driver
introductions in HEAD, placed the test introduction between v6.17 and
v6.18-rc1, and showed the 90-second companion absent from HEAD. Read
both timeout commits and their diffs. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read both
revision threads and compared patch IDs. Both timeout diffs matched
`a7513388131e`. Direct web archive searches were inaccessible, and
direct HTTP search returned 403. The `liblore` archive query succeeded
as a fallback. I checked broad stable-list hits for the candidate
subject, message ID, and reported timing. |
| 5 | Semcode was unavailable. Used source reads and `git grep` to trace
both runner entry points, the timer and failure handling, test
registration, device selection, and the inner harness deadline. Searched
sibling `settings` files for the same value. |
| 6 | Compared the target paths with the upstream parent, checked recent
local history for an equivalent fix, and dry-applied the patch. Both
hunks passed. The final working-tree check showed no changes under the
VFIO selftests. |
| 7 | Checked both VFIO entries in `MAINTAINERS`, the last 20 local VFIO
selftest commits, and the history of the modified paths. |
| 8 | Ran the checkout’s `run_kselftest.sh` in a temporary installed-
layout fixture. The probe observed **45** seconds at baseline, **600**
with the exact candidate file, and **45** for a control collection. A
one-second override terminated a sleeping probe, emitted TAP `TIMEOUT`,
and exited with failure. `/dev/vfio` and `/dev/iommu` were absent, so I
could not independently repeat the physical-device timing. |
| 9 | Checked the local stable rules and upstream ancestry. Weighed the
observed test failure, verified scope, companion-patch limitation, and
longer hang-detection interval for this tree. |

**YES**

 tools/testing/selftests/vfio/.gitignore | 1 +
 tools/testing/selftests/vfio/settings   | 5 +++++
 2 files changed, 6 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/settings

diff --git a/tools/testing/selftests/vfio/.gitignore b/tools/testing/selftests/vfio/.gitignore
index 7fadc19d3bca4..fc14bc18bcd8d 100644
--- a/tools/testing/selftests/vfio/.gitignore
+++ b/tools/testing/selftests/vfio/.gitignore
@@ -8,3 +8,4 @@
 !*.mk
 !.gitignore
 !Makefile
+!settings
diff --git a/tools/testing/selftests/vfio/settings b/tools/testing/selftests/vfio/settings
new file mode 100644
index 0000000000000..c9abf1c19f195
--- /dev/null
+++ b/tools/testing/selftests/vfio/settings
@@ -0,0 +1,5 @@
+# Extend kselftest default 45s timeout based on worst case test runtime,
+# currently vfio:vfio_pci_driver_test running on physical NIC, battling
+# SMIs due to invoked firmware-first error handling from bad DMAs and
+# device wedging.  Observed worst case ~450s, extend to 600s.
+timeout=600
-- 
2.53.0

