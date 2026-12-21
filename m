Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873758;
	b=N5sUsiFydsXnhOUkyyCBLAjKAPxVrZXjzyYJtYC/RQ/JhTC/fMamNAVEa9ROdn/mMV4m
	 hp1h/9jv80qA1nH1X/yO6HvWU55dyQMlOYIJ5Ih+rr2Djyzoefcm/rXrWcK4x/t7xFsU2
	 DKpMzC+E7xwfxOnGNk4EISe28X/yKK5X4fRXMtdLgcQ3Ep3ym4vzVNZnlvNTIYU4KlPG8
	 9ekksq7agoWRO40Crcfu8xWpdUaLxs7jFRnNsMeRli+NL596SuKMKUQLyFWbVbtFsDbOP
	 n1PaJ76SJNvWHx2EKsFivPCetQHqATZyPa/updQNnSPeAw9JcprfqooUaOL5SI/2JHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IuNXI4e2N+54pCmXP5G8J6+mnQgwESIcGmukEaFljFs=;
	b=kxOoSMsE+AWIpC8KEe0XKryYGqHP7JqmKw6TCBszpdZ9f7hdKyvBDR0d0NKc6mtCqUT3
	 thEBLXM/48GLdbD+UW+TiJJ2aTd8MrRUK+xjUpfWIcZHOrtXL5syTlkfJtfETzdL5mnbs
	 tHKrzQ2JQhJxaGdrth+7z7phoMou8spFFmGNFLoH30biWIdS96WIZJl/UK+dvRCQZa6jC
	 vaT/RHvRU19di3oQDvBBeHSX3P9a3aUTRAL96UwJDDfGL68tybx+SslMuaj5vLnpZG7ot
	 jCQBBu08xaDxs1bG7h+BytbCUW6JQHTz2NtpfC3YYroHBpLZVPy06rYc12jKP5/NrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AUbRd/pz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B847960B27F9;
	Mon, 21 Dec 2026 17:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUbRd/pz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9CC21F000DC;
	Mon, 21 Dec 2026 17:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873758;
	bh=IuNXI4e2N+54pCmXP5G8J6+mnQgwESIcGmukEaFljFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AUbRd/pzefJyWPWX3x4BzKtk0OjbZQsgMme/YxRGR003AIf7UKhwl5t/xYBrZGKsJ
	 SqmYyQNP1ekbC58JfWcChCm/hEhy954owvf6cgm7xOlQD98/7Bja1XudniOlJRjVT1
	 hkagjSSsNmDu7Pd7l+8Nqet1I8mTQK8T7qHFpSGhIrtkEEctbJ+EHA01897G1kuhh7
	 tGfKp+eiTj142VXaj8B6ssNUkE6/t+fmlfeGxtYgdK9UO+Pxiodyyd3oBhGJCKCHB8
	 u3Cpez7A/ykG2zi9e1K5mJZ+J328aAaB+X68Xa9neunpVaD9rfX2xEpLXVDlRIK/1C
	 tpx5XTLu485ww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] iommufd/selftest: Skip when the mock device is not there
Date: Mon, 21 Dec 2026 11:53:41 -0500
Message-ID: <20261221171316.1184659-306-sashal@kernel.org>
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

From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[ Upstream commit b1cf7f04c28ff3389559965dc95addbbd02f9138 ]

Both iommufd tests need the mock device the iommufd module registers
under CONFIG_IOMMUFD_TEST, and they open /dev/iommu in every fixture
without checking, so on a kernel that does not provide it every case
fails on the open.

Checking the open is not enough on its own. /dev/iommu appears as soon
as the iommufd module is loaded, which says nothing about the mock
device: the release config here is CONFIG_IOMMUFD=m with
CONFIG_IOMMUFD_TEST unset, so the open succeeds and the tests fail later
in the ioctls that drive the mock device instead. Only the debug config
sets CONFIG_IOMMUFD_TEST.

/sys/bus/iommufd_mock covers both, it exists only once the module is
loaded and the kernel was built with CONFIG_IOMMUFD_TEST. Check for it
once before handing over to the harness, rather than in each of the
fixtures, and report a skip. test_harness_run() is what TEST_HARNESS_MAIN
calls anyway, so the tests still run exactly as they did.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Link: https://patch.msgid.link/20260908214825.2682078-2-eva.kurchatova@virtuozzo.com
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b1cf7f04c28f` to the checked-out **v7.3.6** tree. I reproduced
a false failure in `iommufd.simple_close` with the mock bus absent. The
patch applied cleanly, both binaries built, and the kselftest runner
reported both as `SKIP`. This corrects a result that stable-kernel
testers see, with changes confined to two userspace test entry points.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `iommufd/selftest`, action `Skip`. The stated intent is
to skip the two test programs when their mock bus is unavailable. |
| 1.2 Tags | `Signed-off-by: Eva Kurchatova
<eva.kurchatova@virtuozzo.com>`; `Link: https://patch.msgid.link/2026090
8214825.2682078-2-eva.kurchatova@virtuozzo.com`; `Signed-off-by: Jason
Gunthorpe <jgg@nvidia.com>`. These are the complete trailers. |
| 1.3 Body | The author describes two configurations. An absent
`/dev/iommu` causes an open failure. A loaded iommufd module with
`CONFIG_IOMMUFD_TEST` unset provides `/dev/iommu`, but omits the mock
ioctl used by the tests. The author observed the latter configuration in
a release kernel. The message gives no affected kernel version or crash
trace. [Original submission](https://lists.openwall.net/linux-
kernel/2026/09/08/2946) |
| 1.4 Hidden fix | The fix is explicit. One detail in the message needs
qualification. The basic fixture **does** check `open()` with
`ASSERT_NE(-1, self->fd)`. The bug is that it classifies a missing
prerequisite as a failed test. [Fixture setup](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd.c:63) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `tools/testing/selftests/iommu/iommufd.c` and
`iommufd_fail_nth.c` each change by **+13/−1**, for **+26/−2** total.
Both hunks replace `TEST_HARNESS_MAIN`. The PASID tests named in the
hunk headers are context. |
| 2.2 Flow | Both old entry points called `test_harness_run(argc, argv)`
unconditionally. Each new `main()` first calls
`iommufd_mock_available()`. A failed `access("/sys/bus/iommufd_mock",
F_OK)` exits through `ksft_exit_skip()`. A successful check reaches the
original harness call with the original arguments. |
| 2.3 Mechanism | This is test-result correctness. The kernel registers
the `iommu` misc device independently of the test option.
`CONFIG_IOMMUFD_TEST` controls both the test ioctl and the code that
registers the bus named `iommufd_mock`. That makes the bus a more
specific prerequisite check than opening `/dev/iommu`. [Driver
initialization](/home/sasha/linux-cve/drivers/iommu/iommufd/main.c:785)
· [Ioctl registration](/home/sasha/linux-
cve/drivers/iommu/iommufd/main.c:519) · [Mock bus
registration](/home/sasha/linux-
cve/drivers/iommu/iommufd/selftest.c:2207) |
| 2.4 Quality and risk | The check is small and uses existing
interfaces. Its main limitation is that any failed lookup, including a
hidden sysfs path, produces a skip. It also precedes argument parsing. I
verified that `iommufd -l` loses its test listing when the bus is
absent. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` traced both unconditional entry points and the
basic fixture’s open assertion to `57f0988706fe` (`iommufd: Add a
selftest`). That commit created both files. Ancestry checks place it in
v6.2-rc1, outside v6.1, and in local `HEAD`. |
| 3.2 Fixes target | The message has no `Fixes:` trailer. The
introduction above was established independently by blame, file creation
history, and ancestry. |
| 3.3 Related history | `c4e496d41368` added explicit skips for
inapplicable vIOMMU variants inside individual tests. It leaves the
binary entry points unconditional. Recent boundary, PASID, and dirty-
tracking changes also leave those entry points intact. |
| 3.4 Author | The path-limited author search through the candidate
found this contribution by Eva Kurchatova. The local `MAINTAINERS` entry
lists Jason Gunthorpe and Kevin Tian for IOMMUFD. Jason signed and
committed the change. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:13713) |
| 3.5 Dependencies | The local tree supplies `ksft_exit_skip()`,
`test_harness_run()`, and the named mock bus. Both binaries built with
this patch alone. The other patch in the mail series is independent. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` recovered the original `[PATCH
2/2]` submission by message ID. `b4 dig -a` identified v1. The submitted
and committed hunks use the same check and branch, with different
wrapping of the diagnostic. Jason replied “Applied thanks.” The
recovered thread contains neither an objection to patch 2 nor a stable
nomination. Archive search errors limit claims about other revisions. [S
ubmission](https://patch.msgid.link/20260908214825.2682078-2-
eva.kurchatova@virtuozzo.com) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/09/2308) |
| 4.2 Recipients | `b4 dig -w` confirmed Jason Gunthorpe, Kevin Tian,
Shuah Khan, and the IOMMU, kselftest, and Linux kernel lists. The thread
verifies Jason’s response. Recipient status alone establishes no review
or testing by the others. |
| 4.3 Bug report | The linked submission is the author’s report of the
release/debug configuration difference. It contains no separate bug
tracker, sanitizer report, or count of affected users. [Author’s
report](https://lists.openwall.net/linux-kernel/2026/09/08/2946) |
| 4.4 Series | Patch 1 proposed suppressing a GCC warning in
`_test_cmd_get_hw_info()`. Jason questioned that change in a separate
reply. Patch 2 uses none of its changes, as the standalone build
confirms. [Patch 1](https://lists.openwall.net/linux-
kernel/2026/09/08/2890) · [Patch 1
review](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/05082.html) |
| 4.5 Stable discussion | The direct stable archive query returned HTTP
403, including on retry. A targeted indexed search found no stable-
specific discussion. Whether another request exists remains unverified
and carries no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | Each binary gains a private `iommufd_mock_available()`
and an explicit `main()` in place of the macro-generated `main()`. |
| 5.2 Callers | Each `main()` is the userspace executable entry point
and the sole caller of its own helper. The selftest Makefile lists both
executables in `TEST_GEN_PROGS`. [Makefile](/home/sasha/linux-
cve/tools/testing/selftests/iommu/Makefile:6) |
| 5.3 Callees | The helper calls `access()`. The skip branch prints a
zero-test skip plan and exits with `KSFT_SKIP` (4). The harness branch
parses arguments, selects fixtures, and runs them. [Skip
implementation](/home/sasha/linux-
cve/tools/testing/selftests/kselftest.h:438) ·
[Harness](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:1265) |
| 5.4 Reachability | Ordinary test execution reaches the bug. Even
`iommufd.simple_close`, whose body is empty, opens `/dev/iommu` in setup
and calls `teardown_iommufd()` afterward. With a valid fd, teardown
reopens the device and expects the mock-only
`IOMMU_TEST_OP_MD_CHECK_REFS` ioctl to succeed. This verifies why
checking the open alone misses the second configuration.
[Fixture](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd.c:63) · [Shared
teardown](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd_utils.h:795) |
| 5.5 Similar patterns | The s390 UV-device selftest likewise checks a
device prerequisite in `main()`, calls `ksft_exit_skip()` on failure,
and otherwise enters the harness. The local fail-nth suite separately
checks fault-injection availability inside each test. [UV-device
precedent](/home/sasha/linux-
cve/tools/testing/selftests/drivers/s390x/uvdevice/test_uvdevice.c:260)
· [Fail-nth guard](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd_fail_nth.c:176) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both target files still end in unconditional
`TEST_HARNESS_MAIN`. [Functional test](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd.c:3616) · [Fail-nth
test](/home/sasha/linux-
cve/tools/testing/selftests/iommu/iommufd_fail_nth.c:748) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both hunks. Compared with the candidate’s parent,
local `iommufd.c` differs only in dirty-bitmap test code. The fail-nth
file matches the preimage. An isolated copy of `HEAD` built with the
exact patch. |
| 6.3 Equivalent fixes | The local source and path-limited history show
no equivalent startup check. The existing variant and fault-injection
skips address different prerequisites. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for this change.** The affected code is
the userspace IOMMUFD validation suite. The diff touches neither the
IOMMU driver nor a production kernel execution path. |
| 7.2 Activity | The latest 20 path-limited commits show active
development in IOMMUFD and its tests, including dirty logging, event
queues, and test coverage. Blame establishes that the unconditional
startup behavior predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Affected users are people and CI systems running
these selftests against a kernel or environment without the visible mock
bus. The supplied selftest config requests `CONFIG_IOMMUFD_TEST=y`,
while kernel Kconfig defaults that option off. [Selftest
config](/home/sasha/linux-cve/tools/testing/selftests/iommu/config) ·
[Kconfig](/home/sasha/linux-cve/drivers/iommu/iommufd/Kconfig:51) |
| 8.2 Trigger | Running the test with its prerequisite absent is
sufficient. I reproduced the functional-test failure as an unprivileged
user. The fail-nth binary has an additional guard. On this host its
baseline `basic` case already skipped because fault injection was
unavailable to the process. |
| 8.3 Severity | **MEDIUM for test reporting.** The original
`simple_close` returned 1 and emitted `not ok` before its test body
could exercise anything. Both patched programs returned 4, and the
runner classified both as skipped. The demonstrated consequence is a
false failure in kernel validation. |
| 8.4 Risk–benefit | The benefit is a reliable distinction between a
failed test and an unavailable prerequisite. Regression risk is low and
confined to the test tools. The concrete costs are loss of the offline
listing and the possibility of skipping when the sysfs view hides a
usable bus. The documented kselftest rules explicitly require tests to
handle an unconfigured feature without failing the top-level run.
[Kselftest rules](/home/sasha/linux-cve/Documentation/dev-
tools/kselftest.rst:243) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproduced false failure, correct runner-level
skip, matching kernel configuration guard, clean apply, successful
standalone build, and maintainer acceptance. **Against:** an
inaccessible sysfs path also causes a skip, including for `-l`.
**Unverified:** execution with a live mock bus, a live run with
`/dev/iommu` present and test support disabled, and exhaustive stable-
list or revision history. |
| 9.2 Stable rules | The six requested criteria are recorded below
against the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9). |
| 9.3 Exceptions | None of the listed device-ID, quirk, DT, build, or
documentation exceptions applies. This qualifies on the demonstrated
selftest bug. |
| 9.4 Decision | Backport the commit as written to v7.3.6. The verified
correction to automated test results outweighs the limited test-
interface cost. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Both patched binaries built
and produced the intended skip. Source inspection verified the bus-
present branch delegates to the original harness. |
| 2. Real bug affecting users | PASS | Reproduced an ordinary selftest
reporting failure solely because its prerequisite was absent. |
| 3. Important issue | PASS | A valid kernel configuration produces a
false regression signal, contrary to the documented kselftest
requirement. Severity is medium for validation. |
| 4. Small and contained | PASS | Two userspace entry points, +26/−2. |
| 5. No new feature or API | PASS | Uses existing sysfs, libc, and
kselftest interfaces. |
| 6. Applies to this tree | PASS | Exact patch passed `git apply
--check`, applied to an isolated copy of local `HEAD`, and built. |

### Verification

- **Phase 1.** Checked repository identity, Makefile version, and
  candidate metadata. A path-limited subject lookup located
  `b1cf7f04c28f` on `origin/master`. `git show` confirmed the message,
  trailers, author, and committer.
- **Phase 2.** Inspected both diff hunks, their preimage blobs, the
  harness macro expansion, test exit implementation, driver Makefile,
  Kconfig, and ioctl registration. These establish the scope and the
  distinction between the device node and mock support.
- **Phase 3.** Ran line-limited blame, creation and recent-history
  queries, author and subject searches scoped to the affected paths,
  `git show` on the introducing and variant-skip commits, and `merge-
  base --is-ancestor` checks. These establish the introduction, release
  boundary, maintainer role, and absence of an equivalent local startup
  guard.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the recovered
  four-message thread and checked the original submission, companion
  patch, and maintainer replies against public list mirrors. Direct lore
  searches returned errors. The message-ID lookup recovered the thread,
  but exhaustive archive coverage remains unverified.
- **Phase 5.** Semcode was unavailable. Source searches and direct reads
  traced both entry points, fixture setup and teardown, ioctl dispatch,
  bus registration, runner exit handling, and the sibling UV-device
  pattern.
- **Phase 6.** Compared local source with the candidate parent, checked
  both hunks with `git apply --check --verbose`, and applied the patch
  under `/tmp`. Initial builds exposed stale exported UAPI headers.
  After exporting the checkout’s `iommufd.h` and `vfio.h`, both baseline
  binaries and both patched binaries built successfully. The reviewed
  working-tree paths remained clean.
- **Phase 7.** Read the IOMMUFD and selftest `MAINTAINERS` entries and
  the latest 20 commits scoped to the driver and tests.
- **Phase 8.** Ran the v7.3.6-built binaries on the available
  `7.3.4+deb14-amd64` host, where `/dev/iommu` and
  `/sys/bus/iommufd_mock` were absent. Baseline `simple_close` failed
  with exit 1. Baseline fail-nth `basic` reported its own per-case skip.
  Both patched binaries exited 4. `make run_tests` printed two `# SKIP`
  results. A separate `-l` comparison verified the listing regression.
- **Phase 9.** Checked the conclusions against the local stable rules
  and kselftest requirements. The positive path and the loaded-without-
  test-support case were verified by source inspection only.

**YES**

 tools/testing/selftests/iommu/iommufd.c          | 14 +++++++++++++-
 tools/testing/selftests/iommu/iommufd_fail_nth.c | 14 +++++++++++++-
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/iommu/iommufd.c b/tools/testing/selftests/iommu/iommufd.c
index 22af28aef13b4..ca2b35e9d443a 100644
--- a/tools/testing/selftests/iommu/iommufd.c
+++ b/tools/testing/selftests/iommu/iommufd.c
@@ -3613,4 +3613,16 @@ TEST_F(iommufd_device_pasid, pasid_attach)
 	test_cmd_mock_domain_replace(self->stdev_id, self->ioas_id);
 }
 
-TEST_HARNESS_MAIN
+static bool iommufd_mock_available(void)
+{
+	return access("/sys/bus/iommufd_mock", F_OK) == 0;
+}
+
+int main(int argc, char **argv)
+{
+	if (!iommufd_mock_available())
+		ksft_exit_skip(
+			"no iommufd mock device, the tests need CONFIG_IOMMUFD_TEST=y and the iommufd module loaded\n");
+
+	return test_harness_run(argc, argv);
+}
diff --git a/tools/testing/selftests/iommu/iommufd_fail_nth.c b/tools/testing/selftests/iommu/iommufd_fail_nth.c
index 25495d8dceb3d..1a31fff3f56cb 100644
--- a/tools/testing/selftests/iommu/iommufd_fail_nth.c
+++ b/tools/testing/selftests/iommu/iommufd_fail_nth.c
@@ -745,4 +745,16 @@ TEST_FAIL_NTH(basic_fail_nth, device)
 	return 0;
 }
 
-TEST_HARNESS_MAIN
+static bool iommufd_mock_available(void)
+{
+	return access("/sys/bus/iommufd_mock", F_OK) == 0;
+}
+
+int main(int argc, char **argv)
+{
+	if (!iommufd_mock_available())
+		ksft_exit_skip(
+			"no iommufd mock device, the tests need CONFIG_IOMMUFD_TEST=y and the iommufd module loaded\n");
+
+	return test_harness_run(argc, argv);
+}
-- 
2.53.0

