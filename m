Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874217;
	b=cpLoHUWVZK6jnh+BLPOU4Ob+m0GsCGplGI884DKYjldZahmUCDXQruormw4xF9JGANCQ
	 S9thDlitBHl4lrxLP3ovOdEeJYdNChJ5gXZeBDkQNm76qePzQvpDov3CjRIWAjJNiC+A7
	 VeWBMv4sUhq3X0jt7fdNsBcRLYBOt7kjeWaPwGpLtNuDLSgxw/wHXHlZAZo01RitLKlou
	 eDiMTaRPATay+q8VKG8sYT3HIhJEu1l60CrzDXQc9mL86y8N3sl8lRbVQ/8dQZdrYicXR
	 dQtdYhQIUNe9g9VEaHNFrbHFtWkWMrpG4xqngn3KSc4MhYIw+fLciyK9wG+z47b2olA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SZrJPcik45szlHlU/KdK4HI2YrNrLAsMyicGRmOqroo=;
	b=N2hvhXN3WYghTqTX18bRIiHQzVwQ9s98Yu+L3pxpHgz3Tt0uxcGrShijH1S8Ud9EiZsO
	 RaEyN1usaqtovNoY4k8o2N/jq2eZrJJ3a87q0rPh92OWyPA9rGljmhykBVBFIJg2DGOro
	 ObvUkkU1e7+nTCDhL5qF6P1jiM6NNkqJRtqbZUzRn0y2Vy9D8hmno9oA4avwhAt6s9mNK
	 d6itRHKXhnUDw70514ULcr04nlAla/Xt4t+PVbXYjbfFK52nW7FSXyuZ2CW9qVWZCaBzb
	 9f6lpBDl3BsxujLuvJMpaIoX878nHBqnM371QJ3119EmRtC6xwV342bDg11negc0DCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2EoXEQm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCE96096F4E;
	Mon, 21 Dec 2026 17:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2EoXEQm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89951F000D9;
	Mon, 21 Dec 2026 17:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874217;
	bh=SZrJPcik45szlHlU/KdK4HI2YrNrLAsMyicGRmOqroo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2EoXEQmr+gh+sP2w9XC7+oopcUFYLNPOC8f4e15BSuis+ow3NAilRI2j4UxbpnDh
	 jjYDGX1p1MTALNUURrns6cjLtoStuUzeNEVTU2UYyd6v5U++69Vn8OXx0Z7NN5ZVVE
	 S3ntifyX+bFYVHkxBLnpGAsICGIG+rIcwQabJzOBw/gn/yg4GInwzxWPj55s9ZWKmd
	 IrrfrL2WroFfYYKSYdqf8gynOG7udK3l0vbaI0d/Fnnh6b5SSBEi82vQym27VqHHsf
	 MgjBnImtU1sThnmYIkNnJ6ekqmUXfTM6C87gaS2qe/Dtd7ZJEKX2z4DvydiAPn0ym4
	 CsjofR9nAeu3w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: drv-net: devmem: set reuseaddr on the sender's source port
Date: Mon, 21 Dec 2026 11:57:39 -0500
Message-ID: <20261221171316.1184659-544-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit b8e9e7d82e7eefd5d2d528469d94ec20e96b38c3 ]

devmem.py fails on the HW runners with:

  CMD[remote]: dd if=/dev/zero bs=512 count=1 2>/dev/null | socat -b 512 \
    -u - TCP6:[fd00:2::1]:50051,bind=[fd00:2::2]:50051,nodelay
    STDERR: socat[41018] W bind(5, {AF=10 [fd00:2::2]:50051}, 28): \
            Address already in use

ncdevmem installs a 5-tuple flow rule which matches the source port, so
socat has to bind it explicitly. The port comes from rand_port(), which
checks availability on the DUT - but we bind on the remote...
That said the failure rate seems to high to be random collisions
(~2% per sub-test). It's probably TIME_WAIT sockets on the remote,
run_rx_hds() alone creates 12 of them.

Set reuseaddr so a TIME_WAIT socket does not fail the bind. Collisions
with a live socket are still possible, we'll see if they are frequent
enough to care.

Reviewed-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Link: https://patch.msgid.link/20260912203101.153688-1-kuba@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b8e9e7d82e7e` to the checked-out **`v7.3.6`** tree. I
reproduced the reported bind failure with the tree’s actual
`socat_send()` command over both IPv4 and IPv6. After confirming the
previous connection was in `TIME_WAIT`, the old sender exited with
`Address already in use`. The patched sender delivered all 512 bytes
from the required source port. The patch applies cleanly and changes two
command strings in the selftest.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests: drv-net: devmem:`. The verb is **set**. The
stated intent is to allow reuse of the sender’s explicitly bound source
port. |
| 1.2 Tags | `Reviewed-by: Breno Leitao <leitao@debian.org>` and
`Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>`. `Signed-off-by:
Jakub Kicinski <kuba@kernel.org>` and `Signed-off-by: Paolo Abeni
<pabeni@redhat.com>`. The `Link:` points to the [v2 submission](https://
patch.msgid.link/20260912203101.153688-1-kuba@kernel.org). No `Fixes:`,
`Reported-by:`, `Tested-by:`, `Acked-by:`, or stable `Cc:` trailer. |
| 1.3 Body | Kicinski reports an IPv6 bind failure on hardware runners,
estimated at about 2% per subtest. `rand_port()` probes the device under
test, while `socat` binds on the remote host. The log establishes the
bind failure. The author identifies remote `TIME_WAIT` as its likely
cause and gives no affected kernel version. |
| 1.4 Hidden fix | This is an explicit test-correctness fix. A bind
failure prevents the test payload from reaching the device. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/drivers/net/hw/devmem_lib.py`, with **2
insertions and 2 deletions** across two functions. |
| 2.2 Before and after | `socat_send()` adds `reuseaddr` to its existing
`bind=<remote-address>:<port>` option. `socat_listen()` adds `reuseaddr`
to `TCP4-LISTEN` or `TCP6-LISTEN`. Both changes affect normal test
setup. |
| 2.3 Mechanism | The old sender can fail to rebind its source port
while a previous connection is in `TIME_WAIT`. The patch requests
`SO_REUSEADDR` and preserves the port that `ncdevmem` can match in its
five-tuple flow rule. |
| 2.4 Quality | The sender passed a controlled repeat of the failing
operation. Both listener variants passed on installed `socat` 1.8.1.3,
whose manual documents automatic address reuse for TCP listeners
starting in 1.8.0. The listener hunk makes that behavior explicit. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both current lines trace to Bobby Eshleman’s
`6cac32fc3f1f8`, first present in `v7.2-rc1`. That refactor made the
header-split test use the fixed-port sender. The original RX source bind
came from `243d47a5e1e47` and the original TX listener from
`2f1a805f32ba3`, both first present in `v6.16-rc1`. All three are
ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes:` trailer. The predecessor diffs
establish the origin independently. |
| 3.3 File history | Subsequent local changes reset header-split mode
(`481e86a822193`) and added large-niov RX coverage (`8ac4255c1e0c8`).
Both affected command strings are still present at `HEAD`. |
| 3.4 Author | `MAINTAINERS` lists Kicinski and Abeni under Networking
Drivers, which covers this path. Kicinski also authored nearby selftest
reliability fixes, including `855631afe0f5a` and `4d2cbd620a7f3`.
Reviewer Eshleman authored the shared helpers. |
| 3.5 Prerequisites | The candidate uses the existing helpers and
`socat` option syntax. It applies standalone. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v2 by patch ID. V1
changed only the sender. Leitao thought TX active-close behavior made a
listener change unnecessary. An automated review identified a separate
case where a later TX listener draws a port left by an earlier RX
sender. Kicinski added listener reuse in v2. Neither thread contained a
NAK or reviewer stable nomination. [V1 discussion](https://lore.kernel.o
rg/netdev/20260908183420.1369630-1-kuba@kernel.org/) · [V2 discussion](h
ttps://lore.kernel.org/netdev/20260912203101.153688-1-kuba@kernel.org/)
|
| 4.2 Recipients | `b4 dig -w` confirmed networking maintainers, Shuah
Khan, both credited reviewers, `netdev`, and `linux-kselftest` were
included. |
| 4.3 Bug report | The author supplied the hardware-runner error in the
submission. Searching the error and `devmem` returned that discussion
and its replies. I found no independent affected-user count. |
| 4.4 Series | `b4 dig -a` found two revisions of one standalone patch,
dated September 8 and 12, 2026. V2 matches the commit. |
| 4.5 Stable discussion | Targeted stable-list archive searches returned
no match. The verdict rests on local applicability and observed
behavior. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `socat_send()` and `socat_listen()`. [Local helper
definitions](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hw/devmem_lib.py:191) |
| 5.2 Callers | `run_rx()`, `run_rx_hds()`, and `run_rx_large_niov()`
use the sender. `run_tx()` and `run_tx_chunks()` use the listener. The
hardware, netkit, and non-init-user-namespace test programs reach these
helpers. |
| 5.3 Callees | The helpers format command strings. Their callers
execute them on `cfg.remote`. `rand_ports()` binds a local socket to
port zero, reads the assigned port, and closes it. [Port
selection](/home/sasha/linux-
cve/tools/testing/selftests/net/lib/py/utils.py:315) |
| 5.4 Reachability | `devmem.py` → `check_rx_hds()` → `run_rx_hds()` →
remote `socat`. The header-split loop makes 12 connections. It shares
its sender with ordinary RX, where `ncdevmem` can match the source port.
[Header-split loop](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hw/devmem_lib.py:299) · [Flow-
rule construction](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hw/ncdevmem.c:678) |
| 5.5 Similar pattern | The neighboring `ntuple.py` selftest already
combines an explicit `socat` source port with `reuseaddr`. [Comparable
sender](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hw/ntuple.py:95) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` reports `v7.3.6` at
`1a0388846138e`. Both affected commands exist verbatim. |
| 6.2 Backport difficulty | **Clean apply.** The local file and the
candidate’s parent have the identical Git blob `3554954a6691b`. `git
apply --check` passed. |
| 6.3 Equivalent fix | The local file still generates the failing sender
command. The file history contains no intervening reuse fix, and the
local command reproduced the failure. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral in runtime scope.** The changed file
belongs to networking driver hardware selftests. Its direct users are
people and CI systems validating devmem TCP. |
| 7.2 Activity | The last 20 path-limited commits show active driver-
selftest development, including new devmem coverage and fixes for
intermittent test failures. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Runners executing the affected devmem selftests. The
demonstrated benefit is reliable regression testing. |
| 8.2 Trigger | A remote test endpoint reuses a source port while the
previous connection is in `TIME_WAIT`. I verified the bind behavior with
unprivileged IPv4 sockets and separately with native IPv6 in an isolated
network namespace. The full device test also requires a suitable devmem
test environment. |
| 8.3 Severity | **Medium for test reliability.** The selftest reports
failure before it can validate the NIC’s handling of that payload. The
hardware report establishes one such failure mode. |
| 8.4 Trade-off | **Meaningful benefit, very low regression risk.** The
two-line change preserves the selected port, flow rule, payload, and
test assertions. A live conflicting socket can still cause failure. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the hardware-runner report,
the repeatable before-and-after sender result, and the exact match to
the local source. The main limitation is scope: this improves test
reliability. The original runner’s socket state, the fraction of its
failures attributable to `TIME_WAIT`, and its post-fix failure rate
remain unverified.

**9.2 Record:** Applying the checkout’s [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7):

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — repeated IPv4 and IPv6 sends
delivered the payload from the required port. The patched listener also
transferred data. |
| Fixes a real bug affecting users | **PASS** — hardware CI reported the
bind error, and the local helper reproduced it. |
| Important issue | **PASS** — a recurring false failure compromises
hardware regression testing. Severity is medium and confined to the
selftest. |
| Small and contained | **PASS** — two command strings in one file. |
| No new feature or API | **PASS** — uses an existing socket option. |
| Applies to the local tree | **PASS** — identical preimage and
successful apply check. |

**9.3 Record:** No device-ID, hardware-quirk, DT, build, or
documentation exception applies.

**9.4 Record:** The verified sender fix and clean application justify
backporting the upstream patch as written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the upstream Git object, message, and trailers. Matched its
subject, hardware error, estimate, and link to the supplied candidate. |
| 2 | Inspected `git show --numstat --patch`. Ran the old and new
command builders with `socat` 1.8.1.3. Checked its installed manual for
listener defaults. |
| 3 | Used line-limited blame, predecessor diffs, release-tag ancestry
checks, path-limited file and author histories, and `MAINTAINERS` to
verify origins, chronology, and roles. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Browser and HTML archive requests
failed. Direct mailbox retrieval recovered both complete threads.
Public-inbox searches found both revisions and no matching stable-list
discussion. |
| 5 | Semcode was unavailable. Source searches and function-body
inspection verified all five direct callers, the three test entry
points, local port selection, remote execution, flow matching, and the
sibling `ntuple.py` pattern. |
| 6 | Checked the Makefile version, `git describe HEAD`, file blob IDs,
the working file against `HEAD`, local history, and `git apply --check`.
The initial sandbox startup hit `/tmp` inode exhaustion. The local
checks succeeded on retry. |
| 7 | Verified the maintained path in `MAINTAINERS` and inspected the
last 20 networking-driver-selftest commits. |
| 8 | On host kernel `7.3.4+deb14-amd64`, confirmed `TIME_WAIT` before
an immediate repeat using identical endpoint pairs. For both IPv4 and
IPv6, the old sender exited 1 and the patched sender exited 0 with 512
correct bytes and the expected source port. Both loopback-restricted
listener variants passed. Inspected local TCP bind-conflict and
`TIME_WAIT` reuse code. |
| 9 | Checked the local stable rules against the diff, review,
applicability, and socket tests. **Unverified:** I did not run the full
NIC suite or independently measure the author’s roughly 2% hardware
failure rate. |

**YES**

 tools/testing/selftests/drivers/net/hw/devmem_lib.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/devmem_lib.py b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
index 3554954a6691b..71b916c161969 100644
--- a/tools/testing/selftests/drivers/net/hw/devmem_lib.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
@@ -201,7 +201,7 @@ def socat_send(cfg, port, buf_size=0):
     else:
         addr = cfg.baddr
 
-    suffix = f",bind={cfg.remote_baddr}:{port}"
+    suffix = f",bind={cfg.remote_baddr}:{port},reuseaddr"
 
     buf = ""
     if buf_size:
@@ -213,7 +213,7 @@ def socat_send(cfg, port, buf_size=0):
 
 def socat_listen(cfg, port):
     """Socat listen command for TX tests."""
-    return f"socat -U - TCP{cfg.addr_ipver}-LISTEN:{port}"
+    return f"socat -U - TCP{cfg.addr_ipver}-LISTEN:{port},reuseaddr"
 
 
 def setup_test(cfg, bin_local):
-- 
2.53.0

