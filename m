Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874905;
	b=5OXFXk7hRDhidHpuNxxpLvuYc7BNN7oMINd4O1sRHglyG9HNp37RE/counRyr8HZizPO
	 b2SDNrjhen8LyYlse2kaFekK4cRX2jVFHo04A8T/jt1aqL+nYEphZC7iRxYtV50aiPljb
	 OUNnpbellhZuInv7nYFe4qv+U3kLf+a7jTOdM028hsf+PXtJMFMC/05glEHEavrki/3nE
	 aaY/UQFaroY+e9ITBwaIp3tSceSqFsGZiIb0zSXP/fTuBfEsNo49blSFD8UXGgYqIPjVb
	 mKCjg8lAYgHt+J7D0w13/K3USDraaKaanTRc2vfhtO+ZIb5Hjb9CDycJyKxVC4NBOtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=31FP25+yL2u8yDWBbadEAM7vVSniNaGJCd0HLAOdCIY=;
	b=S9wf+bJa4pAoOqbGV9fxMRIYV7p0mJJT+rMDRmQn+GX0hEva3ji5AfcPZePkWcruff/w
	 XUmA7QrreecJE9l4wtqLBY6kpm68nBcGUTREyZzTzbRB5a9pYXEvEitradirzBCUz/Cu5
	 xSt6Gbs4FNArlhZZ0fdLwaV9H0SV6q5JJ+C7yenkxHjJkLayP5w04kFPG3uJDBkORcv/W
	 Z+L5zHmiculMDNWC0vaXr8DmzTk85vC2yEZrVvSlyzDlVDF8CRlVGh7X0asZjKoWdMxxC
	 1aN1h8wz5//zcepHjhvjjxE38pbzH9tRlNTylaFaxFUpEy8PEDtGtpcTTAVZ8hm5z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiMiYBQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A069615E56A;
	Mon, 21 Dec 2026 17:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiMiYBQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07B8D1F000DA;
	Mon, 21 Dec 2026 17:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874905;
	bh=31FP25+yL2u8yDWBbadEAM7vVSniNaGJCd0HLAOdCIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UiMiYBQy+K/eklBubkDXQzYoYVDlCwVO9fEQgkKKJXIQRGgAtrv96ZIKR8sYMowNr
	 xdA2oWRM0xxTKv/2B79R1998wdn4U7mAJJka7EMybaw/NcDkp8DSEnErdzyMUNdkJ1
	 LKsz9jUu4WthOw+15hn6YTkML4YJGpeb5ZKSCXdk/rkKZVfLUft6mztC8V903VHSZd
	 0akgOpVZsDO4pGW8xC8Fm6Hdms8vKKdHr7KbZjoMJp+0PWKmxzoKEm44QJ0wTqQzT8
	 hxfkTjSwlh2ezx1i0Wu+vBQh6UDGmK4KlZfK6twYAU+ynMDWJOY/WdoaPBNmXDNeQP
	 IxtQ2eDhAcNOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kuba Pawlak <kuba.pawlak@canonical.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] selftests: net: Skip so_incoming_cpu on single-CPU systems
Date: Mon, 21 Dec 2026 12:04:04 -0500
Message-ID: <20261221171316.1184659-929-sashal@kernel.org>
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

From: Kuba Pawlak <kuba.pawlak@canonical.com>

[ Upstream commit 5bb36cd12006500fe6b96c17c2fbe870ae89eb96 ]

The test requires at least two CPUs to exercise the distribution of
connections between per-CPU listeners.  It currently enforces this
prerequisite with an assertion, causing all test cases to fail on
single-vCPU systems even though no kernel functionality was tested.

Report the unsupported environment as a skip instead.  Check the
prerequisite before setting up the network namespace so skipped tests do
not make unnecessary system changes.

Link: https://bugs.launchpad.net/ubuntu-kernel-tests/+bug/2023546

Signed-off-by: Kuba Pawlak <kuba.pawlak@canonical.com>
Link: https://patch.msgid.link/20260904140334.562593-1-kuba.pawlak@canonical.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5bb36cd12006` to the checked-out v7.3.6 tree.** On one vCPU,
I reproduced all 12 false failures with the local selftest. With the
patch, all 12 reported `SKIP` and the binary exited successfully. On two
vCPUs, all 12 tests exercised the socket behavior and passed both before
and after the change. The patch applies cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests: net` is the subsystem. `Skip` is the action.
The intent is to report that a single-CPU system cannot exercise
distribution between per-CPU listeners. |
| 1.2 Tags | The commit has two `Link:` entries and two `Signed-off-by:`
entries. The signers are Kuba Pawlak `<kuba.pawlak@canonical.com>` and
Jakub Kicinski `<kuba@kernel.org>`. There are no `Fixes:`, `Reported-
by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or stable `Cc:`
trailers. The links point to the [Ubuntu bug
report](https://bugs.launchpad.net/ubuntu-kernel-tests/+bug/2023546) and
the [original submission](https://patch.msgid.link/20260904140334.562593
-1-kuba.pawlak@canonical.com). |
| 1.3 Body | The author describes a fixture assertion that fails every
case when only one CPU is online. Execution stops before any listener
distribution is tested. The proposed fix checks the prerequisite before
network namespace setup. The message names no affected release. |
| 1.4 Hidden fix | The reporting bug is explicit. The additional
practical benefit is that a skipped case avoids creating a namespace,
bringing up loopback, and writing two sysctls. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, four lines added and three
removed. Only `FIXTURE_SETUP(so_incoming_cpu)` changes. [Local fixture
source](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:82) |
| 2.2 Before and after | The old setup creates the network namespace,
calls `get_nprocs()`, then asserts `2 <= nr_server`. The patch reads the
same count first and returns through `SKIP` if it is below two. Counts
of two or more proceed to namespace setup, listener allocation, and the
original tests. |
| 2.3 Mechanism | This is a selftest result-classification bug. A valid
machine configuration produces a failing TAP result before the test
reaches its socket checks. The patch records `KSFT_SKIP` with a reason.
|
| 2.4 Quality and risk | The early return is safe even though
`self->servers` has not been allocated. The local harness checks the
setup exit code before it enables teardown or enters the test body. The
fixture’s close loop therefore cannot run on the skipped path. [Skip
macro](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:133) · [Fixture
wrapper](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:435) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame attributes the current assertion to
`97de5a15edf2d`, which changed the variable to `nr_server` and placed
namespace setup first. Inspecting the original test shows that
`6df96146b2025` already had `ASSERT_LE(2, self->nproc)`. The behavior
first shipped in v6.2. |
| 3.2 `Fixes:` target | No target was supplied. I checked both history-
derived commits with `git merge-base --is-ancestor`. Both are ancestors
of this checkout. |
| 3.3 Related changes | The local file history contains the original
test, `3ff1617450ece` correcting the affinity return-value assertion,
`97de5a15edf2d` addressing port reuse, and `e6fbd1759c9ec` centralizing
the harness include. None corrects the single-CPU result. |
| 3.4 Author | The author-filtered networking-selftest history returned
only this patch at the candidate revision and no entries at local
`HEAD`. The listed networking maintainer who signed and committed the
patch is Jakub Kicinski. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:19014) |
| 3.5 Dependencies | The CPU-count call, namespace helper, and harness
skip support are all present locally. The candidate introduces no helper
or prerequisite commit. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, v1, posted September 4, 2026. The retrieved thread
contains the submission, an automated Sashiko review, and a Patchwork
notification. The review raised a CPU-affinity limitation and two
trailer questions. I found no NAK or explicit stable nomination in the
thread. [Submission](https://patch.msgid.link/20260904140334.562593-1-
kuba.pawlak@canonical.com) · [Review](https://lore.kernel.org/netdev/178
897343132.219967.15956418454562518941@kernel.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed that the submission included
netdev, linux-kselftest, linux-kernel, the networking maintainers,
kselftest maintainer Shuah Khan, and original test author Kuniyuki
Iwashima. The thread contains no human review or testing trailer. |
| 4.3 Bug report | Andrei Gherzan supplied a 12-failure log from
Ubuntu’s AWS `a1.medium` and reported a pass on `c3.xlarge`. Po-Hsu Lin
subsequently reported the issue on Azure `Standard_B1ms`, including the
current `nr_server (1)` assertion. Launchpad lists one affected-person
vote, zero duplicates, and undecided importance. The total affected
population is unknown. [Ubuntu bug
2023546](https://bugs.launchpad.net/ubuntu-kernel-tests/+bug/2023546) |
| 4.4 Series | `b4 dig -a` identified a standalone `[PATCH net-next]`.
The author-and-file archive search returned the same thread. |
| 4.5 Stable discussion | Direct lore web searches returned HTTP 403.
The indexed `b4` searches worked. I found older stable discussions of
the affinity return-value and port-reuse fixes, and no stable-specific
request or objection for this candidate. That finding is limited to the
retrieved results. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | The fixture setup is the sole modified
function. |
| 5.2 Callers | The harness-generated wrappers call setup once for each
test and variant. Three `TEST_F` bodies and four fixture variants give
12 executions. This runs in a userspace test process.
[Variants](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:31) · [Test
bodies](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:235) |
| 5.3 Callees | Setup reads `get_nprocs()`. On the supported path,
`setup_netns()` calls `unshare(CLONE_NEWNET)`, brings up loopback, and
writes `ip_local_port_range` and `tcp_tw_reuse`. Setup then allocates
the server array. [Namespace helper](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:69) |
| 5.4 Reachability | The net selftest Makefile registers the binary. Its
harness runs fixture setup before `create_servers()`,
`create_clients()`, and `verify_incoming_cpu()`. Those functions create
per-CPU listeners, pin clients, and verify accepted sockets with
`getsockopt(SO_INCOMING_CPU)`. The old one-CPU assertion precedes all
three. [Build entry](/home/sasha/linux-
cve/tools/testing/selftests/net/Makefile:198) · [Socket
verification](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:209) |
| 5.5 Similar patterns | Other local networking fixtures already use
`SKIP(return, ...)` for unmet prerequisites. One example checks
privileges at the beginning of fixture setup. [Sibling
selftest](/home/sasha/linux-
cve/tools/testing/selftests/net/af_unix/scm_rights_denial_lsm.c:62) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile confirms 7.3.6. The working file contains
the failing assertion at line 87. [Local assertion](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:87) |
| 6.2 Backport difficulty | **Clean apply.** The working file, `HEAD`
blob, and candidate parent blob all hash to
`4740701f1a9ac840001c9044d7011bf25be7497d`. `git apply --check
--verbose` succeeded with the upstream diff. |
| 6.3 Equivalent fix | Direct source inspection, path-limited history,
and the reproduced 12 failures establish that the checkout still has the
bug. No adjustment is needed. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | Networking kselftests. **Peripheral to kernel
runtime**, with direct impact on distribution test results. The entire
diff is under `tools/testing/selftests/net/`. |
| 7.2 Activity | The directory is actively maintained. Its latest 20
local history entries include November 2026 fixes to checksum handling,
test return values, and other selftests. This individual file has only
four commits in local history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | People and CI systems running this selftest on
single-CPU machines or VMs. Ubuntu documented the failure in both AWS
and Azure validation. |
| 8.2 Trigger | A run with `get_nprocs() == 1` deterministically hits
the old assertion once namespace setup succeeds. That setup requires
`CAP_SYS_ADMIN` in the relevant user namespace. The patched one-CPU skip
happens before that privilege check. [Namespace permission
check](/home/sasha/linux-cve/kernel/nsproxy.c:211) |
| 8.3 Severity | **Medium for validation.** A single invocation reports
12 failures and exits 1, even though it exercised none of the socket
behavior. The observed failure is confined to test reporting. |
| 8.4 Benefit and risk | **High benefit for affected test runners, very
low regression risk.** One-vCPU runs gain an accurate result, and two-
vCPU runs retained all 12 passing checks. The review correctly
identifies a scope limit. The test still counts online CPUs and iterates
numeric CPU IDs, so the patch does not address sparse CPU IDs or cpuset
restrictions. Those configurations were not runtime-tested here. [CPU
iteration](/home/sasha/linux-
cve/tools/testing/selftests/net/so_incoming_cpu.c:184) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For backporting:** a distribution-reported bug
reproduced with the local source, a verified safe skip, passing two-CPU
coverage, and an exact preimage match. **Against:** the impact is
limited to selftest users. **Unresolved:** prevalence beyond the reports
and behavior under restricted CPU masks. Neither is needed to establish
the single-vCPU failure. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** Both sides of
the CPU-count check were exercised. **2. Real user bug — PASS.** Ubuntu
supplied failing logs. **3. Important issue — PASS for validation
impact.** Every case falsely fails on an affected runner. The local
rules include real problems that bother users. **4. Small and contained
— PASS.** One hunk, +4/−3. **5. No new feature or API — PASS.** The
fixture uses existing skip semantics. **6. Local applicability — PASS.**
Exact preimage and successful apply check. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exceptions | None of the listed device-ID, quirk, DT, build, or
documentation exceptions applies. This qualifies as a directly verified
selftest correctness fix. |
| 9.4 Decision | Backport the upstream commit as written to the local
v7.3.6 tree. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject to
`5bb36cd12006500fe6b96c17c2fbe870ae89eb96` with a path-limited upstream
search. Read the full commit message and checked the tags against the
supplied text. |
| 2 | Inspected `git show --numstat --patch`, the entire fixture, and
the local `SKIP`, wrapper, and teardown implementations. Confirmed one
changed setup hunk and a safe early exit. |
| 3 | Blamed the changed lines at `HEAD` and the candidate parent. Read
the originating and intervening commits. Ancestry checks placed the
original test after v6.1 and in v6.2-rc1, v6.2, and local `HEAD`. Ran
file-, function-, and author-limited history searches and checked
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read all three
archived messages. Retrieved the Launchpad page, bug record, comments,
and task importance. Direct web access to lore failed, so I used the
indexed archive. A broad stable search returned 904 messages, which I
filtered for the candidate subject, hash, and bug number. No candidate-
specific discussion was found. |
| 5 | Semcode was unavailable. Used source reads and `git grep` to trace
registration, wrappers, setup, test bodies, teardown, and sibling skip
usage. |
| 6 | Checked `git describe`, Makefile version fields, blob hashes,
path-limited local history, working-file status, and `git apply
--check`. The source matches the upstream preimage and the check passed.
|
| 7 | Read the networking and kselftest maintainer entries and the 20
most recent commits under `tools/testing/selftests/net/`. |
| 8 | Built the before-and-after binaries with the **v7.3.6 checkout’s
harness** and ran them in one- and two-vCPU QEMU guests. The guest
kernel was Debian `7.3.4+deb14-amd64`. On one vCPU, the baseline
recorded 12 CPU-count assertions and exit 1. The patched binary recorded
12 TAP skips with the stated reason and exit 0. On two vCPUs, both
binaries recorded 12 socket verifications, 12 passes, and exit 0. [One-
vCPU log](/tmp/so-incoming-cpu-review.MpN5FMUk/guest-1.log) · [Two-vCPU
log](/tmp/so-incoming-cpu-review.MpN5FMUk/guest-2.log) |
| 9 | Checked the verdict against the local stable rules, the observed
test results, and upstream ancestry. The recommendation relies on the
verified single-vCPU behavior and clean local applicability. |

**YES**

 tools/testing/selftests/net/so_incoming_cpu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/so_incoming_cpu.c b/tools/testing/selftests/net/so_incoming_cpu.c
index 4740701f1a9ac..1b73442386aef 100644
--- a/tools/testing/selftests/net/so_incoming_cpu.c
+++ b/tools/testing/selftests/net/so_incoming_cpu.c
@@ -81,10 +81,11 @@ static int nr_client_per_server, nr_server, nr_client;
 
 FIXTURE_SETUP(so_incoming_cpu)
 {
-	setup_netns(_metadata);
-
 	nr_server = get_nprocs();
-	ASSERT_LE(2, nr_server);
+	if (nr_server < 2)
+		SKIP(return, "requires at least two CPUs");
+
+	setup_netns(_metadata);
 
 	if (NR_CLIENT_PER_SERVER_DEFAULT * nr_server < NR_PORT)
 		nr_client_per_server = NR_CLIENT_PER_SERVER_DEFAULT;
-- 
2.53.0

