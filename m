Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873529;
	b=1Srrd8zNWSuSjQoooPLdfKq8wKSP1RLpOwoEO8krUSl5WeDNQVk3HDRBRK/ZNkZZYI2t
	 Ncao/AoA+tL7+PfSfZ5FlnZLzwGgVbue79077wp/ahsJLWGUrkS3a7QG7auWVb0kLtpAO
	 WI1u+SaCXKOxpJfIIxn6/GuKnO4QaKRTDBWjyFdU2wTle4oeE9FRJ/CmLxuYC8Lhix6Tn
	 3zPdkxrHEzK7RSN+t54voKf2pyiTksUFc0W6QkVujf72F9skIyVG14W7pkaAWt3H+VSY/
	 hV42AAxzLnQCL8EjGNcppxENHzoUPJO/uSzLTi0+EG+gNuhhCFt8BalB4wqhkecYzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ansKNDu5vYTiujuIv+f8g0nhgtdQi9CeLPJlKsMAw5E=;
	b=4Y22X5hDqyjYVlevfC+0bGv8iKXrtaQtIzm4+DO4W3UWM0jDH/L7fyvpSWUmyOqztttC
	 R9gfTvzO1uOvak16oTmfG7mf7Ktc/nVET2vvKIGjG/p221l1HoVVA+XGJMyZxNXfkePmq
	 SmXL/Ci1S+Y6xvuSB0uDbtbqW764rV10PuOLA0VLSt3qFLIUKLg517eNvD7Om1zLawkU0
	 mUpB0S1s6ovOkxiMT2oiJ5wxNCQkGUXmujCjp14hkATc2teGvVSU8WAV1APHCLT6rw+4R
	 dyPL/JJuxBx31ALMI8XqEQN28YDTFgeNMc1LEAVnM8++5n6BEZGb0XYk2lxqdtOYsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqS86w7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6336074F8A;
	Mon, 21 Dec 2026 17:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqS86w7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81231F000DC;
	Mon, 21 Dec 2026 17:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873528;
	bh=ansKNDu5vYTiujuIv+f8g0nhgtdQi9CeLPJlKsMAw5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AqS86w7G/DU+CUHFl7rR73k35dYKOmp0baG1TgN0KJWa85dEvjuBcWj6oyWo6FMRc
	 3mgxpnk6oDU69DXiQDS6E6OWhul7BmJuFev7L0YWQRi88CD7PYJY7TRJQNfsoIaEX+
	 h0/PDiSWz6H975KVSafU/BguodZuX6bFFLREgDcyxvrYm0/rLR7iKbh1Y6a7Hjhz3K
	 05ZVSigwF9ZHxAs7pfleDTEmVe0N0bzaxJS+fbtYyc1pk+aB3UoyAlucql8Ec8r10f
	 ADQq6MlfGmu/K6ldvV7oSVcBwiD99y94sVbp/eLsY3UHrvkTp6oi3PNkoDhysEKbBq
	 MPbiro1Dmhxeg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alex Williamson <alex.williamson@nvidia.com>,
	David Matlack <dmatlack@google.com>,
	Alex Williamson <alex@shazbot.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] vfio: selftests: Extend mix_and_match timeout to 90s
Date: Mon, 21 Dec 2026 11:51:34 -0500
Message-ID: <20261221171316.1184659-179-sashal@kernel.org>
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

[ Upstream commit 24acae9894b96624a69f07b708d58e591d11df98 ]

Systems with firmware first error handling can see heavy SMM load
as a result of the mix_and_match induced IOMMU errors.  For devices
like igb that get wedged on these errors, the resulting FLR is delayed
waiting for the transaction pending register to clear, which never
occurs.  However, due to the background SMM, the backoff delays in
PCI code wildly exceed their timeouts.  As a result, the whole test
can report failure.

Extend the mix_and_match timeout to a value shown to complete reliably
on such systems, with ~2x margin.

Assisted-by: LLM
Reviewed-by: David Matlack <dmatlack@google.com>
Signed-off-by: Alex Williamson <alex.williamson@nvidia.com>
Link: https://lore.kernel.org/r/20260911170429.1642480-4-alex.williamson@nvidia.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

For the checked-out **Linux v7.3.6** tree (`1a0388846138`), the
30-second deadline can kill a passing `mix_and_match` selftest. Alex
Williamson observed the test take about **45 seconds** on physical Intel
82576 hardware and reported that killing it caused subsequent tests to
fail while device release was still pending. Commit `24acae9894b9` gives
that test 90 seconds. The patch applies cleanly, and I built the patched
binary against this checkout. [Hardware report](https://lore.kernel.org/
r/20260911170429.1642480-1-alex.williamson@nvidia.com) · [Local
test](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:193)

There are **two independent deadlines**. This commit fixes the deadline
inside the binary and has standalone value when the binary runs
directly. The default kselftest runner also limits the *whole binary* to
45 seconds. For affected systems to complete the suite through that
runner, the companion fix `e281aa76bc228` or an equivalent runner
timeout override is also needed. [Local runner](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:21) · [Companion patch](
https://lore.kernel.org/r/20260911170429.1642480-5-
alex.williamson@nvidia.com)

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | A path-limited search of `origin/master` located
`24acae9894b96624a69f07b708d58e591d11df98`. Subsystem `vfio:
selftests:`. Action `Extend`. The claimed intent is to give
`mix_and_match` 90 seconds to complete. |
| 1.2 Tags | `git show` reported `Assisted-by: LLM`, `Reviewed-by: David
Matlack <dmatlack@google.com>`, `Signed-off-by: Alex Williamson
<alex.williamson@nvidia.com>`, the `Link:` below, and `Signed-off-by:
Alex Williamson <alex@shazbot.org>`. There are no `Fixes:`, `Reported-
by:`, `Tested-by:`, `Acked-by:`, or stable `Cc:` trailers. [Commit’s
Link trailer](https://lore.kernel.org/r/20260911170429.1642480-4-
alex.williamson@nvidia.com) |
| 1.3 Body | The author reports that intentional IOMMU faults on a
firmware-first system produce heavy System Management Mode activity. On
`igb`, a wedged device keeps the transaction-pending bit asserted, and
the waits before function-level reset take much longer than their
nominal delays. The symptom is a false test failure. The author reports
reliable completion at 90 seconds with about twofold margin. The message
gives no affected kernel version. |
| 1.4 Hidden fix | The subject describes a timeout adjustment. The
concrete bug is that the harness terminates an otherwise passing test.
The cover letter documents both the observed duration and the subsequent
failures. [Series cover letter](https://lore.kernel.org/r/20260911170429
.1642480-1-alex.williamson@nvidia.com) |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` and the full diff show one hunk,
**+1/−1**, in `tools/testing/selftests/vfio/vfio_pci_driver_test.c`. It
changes the declaration of `mix_and_match`. The `send_msi` name in the
hunk header is surrounding context. |
| 2.2 Before and after | `TEST_F` passes `TEST_TIMEOUT_DEFAULT`, defined
as 30. `TEST_F_TIMEOUT(..., 90)` passes 90 to the same implementation.
The harness polls for child completion using that value in seconds. On
expiry it kills the test process group and records `KSFT_FAIL`. [Fixture
macros](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:397) · [Timeout
handling](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:974) |
| 2.3 Mechanism | This is a selftest correctness bug. Ten iterations
each exercise an unmapped DMA source. On the reported hardware, repeated
recovery can consume the old deadline before the test finishes its
checks. [Test loop](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:198) · [Hardware
report](https://lore.kernel.org/r/20260911170429.1642480-1-
alex.williamson@nvidia.com) |
| 2.4 Quality and risk | The diff preserves every assertion and changes
only this case’s deadline. A genuinely stuck invocation can take 60
additional seconds to report failure at the inner deadline. A passing
invocation returns as soon as its child finishes. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame -L 190,201` attributes the declaration to David
Matlack’s `fded8da4bc38d`, which introduced the test. Ancestry checks
place it after v6.17 and in v6.18-rc1, v6.18, and local `HEAD`. The
specifically reported Intel 82576 selftest driver arrived separately in
`1583ef1175ba5`, after v7.2 and by v7.3-rc1. It is an ancestor of this
checkout. |
| 3.2 Introducing commit | There is no `Fixes:` target to follow. I
inspected the blame-identified commit and the local file history.
`159f1b216447f` made MSI checks conditional, and `df34ecc525264` added
DMA copy chunking. The local declaration still uses the default timeout.
|
| 3.3 File history | Path-limited logs at `HEAD` and at the candidate
show that the upstream parent and local `HEAD` have the **same complete
test-file blob**, `761bf117d624f8b5de6ca6d9f4662b68955e649f`. No
intervening test-file change needs to be ported. |
| 3.4 Author and reviewer | `MAINTAINERS` names Alex Williamson as VFIO
maintainer and David Matlack as VFIO selftests maintainer. Author-
filtered history also shows Williamson’s earlier interrupt re-enable
helpers, `aabaf84560e07`. Matlack both introduced the test and reviewed
this change. [VFIO entry](/home/sasha/linux-cve/MAINTAINERS:28654) ·
[Selftests entry](/home/sasha/linux-cve/MAINTAINERS:28739) |
| 3.5 Dependencies | A path-limited `mix_and_match` history search and
inspection of the local harness found no missing code prerequisite.
Patch 4 addresses a separate, enclosing timeout. It is a companion for
default-runner coverage. |

### Phase 4 — Mailing lists and external reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c 24acae9894b9` matched patch
3/4 by patch ID. `b4 dig -a` found v1 on September 1 and v2 on September
11, 2026. I retrieved both threads and verified that v1, v2, and the
commit have identical patch IDs. Matlack requested the conventional
subject prefix and supplied his review. V2 incorporated it. No technical
objection to this timeout appeared in the retrieved discussion. [V1
review](https://lore.kernel.org/r/aqHSuljynlgmVxmN@google.com) · [V2 sub
mission](https://lore.kernel.org/r/20260911170429.1642480-4-
alex.williamson@nvidia.com) |
| 4.2 Recipients | `b4 dig -w` identified Williamson, Matlack, Jason
Gunthorpe, Kevin Tian, Yi Liu, `kvm@vger.kernel.org`, and `linux-
kernel@vger.kernel.org`. Matlack is the reviewer recorded for this
patch. |
| 4.3 Bug report | The first-hand report is Williamson’s cover letter.
It describes about 45 seconds for the slowest observed `mix_and_match`
and cascading failures after forced termination. There is no separate
bug tracker or sanitizer report in the commit. The number of other
affected users is unverified. [Original report](https://lore.kernel.org/
r/20260911170429.1642480-1-alex.williamson@nvidia.com) |
| 4.4 Series | V2 patches 1 and 2 concern VFIO cdev second-open handling
and its test. Patch 3 changes the inner deadline. Patch 4 sets the VFIO
runner deadline to 600 seconds after an observed worst case of about 450
seconds for the **whole binary**. The 450-second figure is distinct from
the 45-second measurement for this case. [Runner patch and measurements]
(https://lore.kernel.org/r/20260911170429.1642480-5-
alex.williamson@nvidia.com) |
| 4.5 Stable discussion | Direct web access to lore failed. `b4`
recovered the original discussions, and archive searches for the subject
and for `mix_and_match` with `SMM` returned no stable-list match. I
found no stable nomination or objection in the retrieved messages. This
does not establish that no discussion exists elsewhere. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Changed function | Semcode was unavailable. The diff and fixture
macro definitions identify the generated
`vfio_pci_driver_test_mix_and_match` test. Only its registration timeout
changes. |
| 5.2 Callers | Source inspection traced `main()` → `test_harness_run()`
→ `__run_test()` → registered fixture wrapper → `mix_and_match`. This
executes in a userspace selftest child, once for each enabled fixture
variant. [Test entry point](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:268) · [Harness
dispatch](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:1198) |
| 5.3 Callees | The loop checks a valid DMA copy and its contents,
attempts a copy from an unmapped IOVA, and checks MSI delivery when
supported. The copy helper dispatches to the device driver. In the `igb`
implementation, failure to complete leads to
`igb_error_reset_and_reinit()` and a VFIO device reset. [DMA
helper](/home/sasha/linux-
cve/tools/testing/selftests/vfio/lib/vfio_pci_driver.c:110) · [`igb`
recovery](/home/sasha/linux-
cve/tools/testing/selftests/vfio/lib/drivers/igb/igb.c:504) |
| 5.4 Reachability | The test accepts a PCI device address and checks
for a supported selftest driver. I traced the reset ioctl to
`pci_try_reset_function()`. In the PCIe FLR path, the kernel checks the
transaction-pending bit before reset. The local backoff requests sleeps
of 100, 200, and 400 ms. The additional wall-clock delay under firmware
load is the author’s hardware observation. [VFIO
reset](/home/sasha/linux-cve/drivers/vfio/pci/vfio_pci_core.c:1301) ·
[PCI backoff](/home/sasha/linux-cve/drivers/pci/pci.c:874) ·
[FLR](/home/sasha/linux-cve/drivers/pci/pci.c:4441) |
| 5.5 Similar patterns | A VFIO-scoped `git grep` found an existing use
of the same macro in the adjacent `memcpy_storm` test, which specifies
60 seconds. [Sibling test](/home/sasha/linux-
cve/tools/testing/selftests/vfio/vfio_pci_driver_test.c:223) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local tree and bug | `git describe HEAD` returned `v7.3.6`, the
Makefile reports `7.3.6`, and `HEAD` is `1a0388846138`. The local file
contains the 30-second declaration, the ten-iteration loop, and the
relevant `igb` recovery implementation. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed without
adjustment. I compiled and linked the patched x86-64 selftest with the
local VFIO library. The first link-target build exposed a stale exported
`vfio.h`; exporting this checkout’s UAPI header to a temporary directory
resolved it. Disassembly confirmed the built test registers `0x5a` (90).
There is no VFIO device node here. Running without a device returned
`KSFT_SKIP` (4), so the hardware timing was not independently
reproduced. |
| 6.3 Related fixes | File history, a path-limited timeout search, and
the local declaration show no equivalent inner-timeout fix. `git ls-
tree` found no VFIO `settings` file at `HEAD`, and the companion
`e281aa76bc228` is not an ancestor. The local runner therefore defaults
to 45 seconds unless overridden. [Runner settings and
override](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:84) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL in runtime scope.** The only changed
file builds into a userspace VFIO hardware selftest. Its result matters
to people validating device assignment and DMA recovery. [VFIO selftest
build target](/home/sasha/linux-
cve/tools/testing/selftests/vfio/Makefile:14) |
| 7.2 Activity | The last 20 local commits under
`tools/testing/selftests/vfio` show active development, including the
82576 driver, reset retries, DMA chunking, and build fixes. The reported
hardware path is present in this tree. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hardware- and test-specific. The documented case
affects people running VFIO PCI driver selftests on a physical `igb`
device with firmware-first error handling. |
| 8.2 Trigger | The test must run against an accessible VFIO device, and
recovery must take long enough to exceed the inner deadline. VFIO
supports delegated device access for unprivileged users. Frequency
across systems is unverified. [VFIO access
documentation](/home/sasha/linux-cve/Documentation/driver-
api/vfio.rst:159) |
| 8.3 Severity | **MEDIUM for validation.** The harness reports a false
failure, and the author observed later tests fail while device release
was delayed. The evidence establishes a test-suite failure. [Hardware re
port](https://lore.kernel.org/r/20260911170429.1642480-1-
alex.williamson@nvidia.com) |
| 8.4 Trade-off | **Meaningful benefit on affected systems, very low
regression risk.** The longer deadline lets the existing assertions
decide the result in the observed 45-second case. The cost is slower
detection of a genuinely stuck test. The outer runner limitation is
independently verified. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** measured false failure and cascade, affected
code and hardware support in this checkout, maintainer review, identical
source preimage, clean application, and successful build. **Against:**
narrow test-only impact, up to 60 seconds longer to detect a stall, and
incomplete default-runner coverage on its own. **Unverified:**
independent hardware timing and prevalence. |
| 9.2.1 Obviously correct and tested | **PASS.** Both macros use the
same implementation. The author reports reliable hardware completion
with the new value. The local build confirms the intended value reaches
the binary. |
| 9.2.2 Real bug affecting users | **PASS.** The hardware report
identifies a passing validation workload that the harness kills
prematurely. |
| 9.2.3 Important issue | **PASS.** A false failure that also
invalidates subsequent test results is significant for stable-kernel
validation and meets the local rule covering a real problem that bothers
users. Severity is medium. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.2.4 Small and contained | **PASS.** One declaration replaced in one
selftest, +1/−1. |
| 9.2.5 No new feature or API | **PASS.** The patch uses an existing
per-test timeout facility. |
| 9.2.6 Applies to the local tree | **PASS.** Exact preimage, clean
application check, successful patched build. |
| 9.3 Exception | None required. This qualifies on the documented
selftest failure and the scope of the fix. |
| 9.4 Decision | Backport `24acae9894b9` to this checkout. Its inner
deadline is necessary for the measured case even when the runner is
given sufficient time. |

**YES**

 tools/testing/selftests/vfio/vfio_pci_driver_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/vfio/vfio_pci_driver_test.c b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
index 761bf117d624f..1d532f944cee9 100644
--- a/tools/testing/selftests/vfio/vfio_pci_driver_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
@@ -190,7 +190,7 @@ TEST_F(vfio_pci_driver_test, send_msi)
 	ASSERT_EQ(1, value);
 }
 
-TEST_F(vfio_pci_driver_test, mix_and_match)
+TEST_F_TIMEOUT(vfio_pci_driver_test, mix_and_match, 90)
 {
 	u64 value;
 	int i;
-- 
2.53.0

