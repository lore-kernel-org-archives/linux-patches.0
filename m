Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874224;
	b=ss2uSRlwzTVJC/pNudvW5Lx+b4D+s919bFIdv01Ez83i7uFPkGnmQ1dZBe0h6+OZuf41
	 N0TiL16bI3C3V8g1Kh17nPzMUKdG4L6nYgqHtZC/rZDKgkPBynSC9HTVTJ3U1GU5P/IgE
	 JCQ9IGEJQrN+laHAK8oJXgUbrVBBjOj2EbdDR7KYsd8Gei7+RqffYqF8A2mJS7QrI1MHZ
	 rZ1+tWG2k/3Omi6yZ7fvzCryly5XTZzdQDeReaf0bazWEFzzXX6loAHFWrfAn4vQRnylR
	 VSA8/m9MEjA0MK5MsldMNXBCdZf9miEbb4ib+lTA5xNg72eaaEZmXo+35V4wxbbr0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aAtUGzzt+hj60h/0Oinez1ezp0XPsbvL03y1yCJu8YE=;
	b=Vh5G3Uo/7m9IsfDWto3M0Ktrroyt5ou96/Gl4c2y2Ni9OtGD0hRlBg9nxio44njncDo3
	 NzUDseSNzzUpcWRHs6ReiS2MPw/ioBeBUGJdGxypNTyQ6SdAx7PYbYcfuAeiH1xM0Nxex
	 67Vvz4GonRBOPTIhnxZETwAxVx0bs+cjK6aV2BNOVFtCSvnYbEQXR9HfjAIqivgT6TggX
	 6hs5YuLnkPzY4uoPJf21QAW/AslAq0GK/JffNyMTr2VhTq/Hq6l8JR8nifxK3AsyWMalc
	 V8OC+djrJmI1sAXwBb4snhuSFQqYiOVBdywP7hkhaK3AK3jkG0DzGMqo0ulJKGQjCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hT3VhMZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C09460F90D4;
	Mon, 21 Dec 2026 17:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hT3VhMZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F9A1F000DD;
	Mon, 21 Dec 2026 17:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874224;
	bh=aAtUGzzt+hj60h/0Oinez1ezp0XPsbvL03y1yCJu8YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hT3VhMZxnYWGyN0AvpQHt49tmixntdGu2tqpRg/DFh9EM/Gi/kR+0K34QKSfCYrKR
	 II6BsnzFFJCi/DaNF153u8roXlWqvS/gbuVt1ac2oc7yCuBHihixaZdAHa9apBHz+m
	 RkpyOJ8PKZSC/T7mTgqerz6py95g1eTA4b8FXBGybMWAcrdql/lfYbI5w2uJ/r/heO
	 qFqp0t2rdz8IpWTufe3tgII9q7wlj5GUbE7Cw0gx5Ap9rJIaFMyQL8s0OSyz78U03r
	 Qv+4ZqrgQ54qIiXZ8VkjaC0x9GbhzlsLB/bE9ziaoq32LR3YrzJrACm9uLkZG8hEey
	 7CFwIl6nLvDIA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Antonio Quartulli <antonio@openvpn.net>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: ovpn: wait for the TCP server key setup before traffic
Date: Mon, 21 Dec 2026 11:57:43 -0500
Message-ID: <20261221171316.1184659-548-sashal@kernel.org>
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

From: Antonio Quartulli <antonio@openvpn.net>

[ Upstream commit 03b7050e67e2d5335cfcec428934d9728d968764 ]

In TCP mode ovpn_add_peer() starts the server side from a background
subshell that first listens for the incoming connections and then
installs the data key of every peer. The subshell PID is discarded, so
nothing synchronizes the test against the key installation.

The sleep 5 that follows does not cover it: it elapses while "listen" is
still waiting for connections, and the peers only connect in the
subsequent ovpn_add_peer() iterations, so the key loop starts well after
that sleep has expired. Until now the test happened to work because of
the unrelated delays that ran in between.

Record the PID of the background subshell and wait for it once all the
peers have been registered, which is the earliest point at which
"listen" can have returned. A peer that was not given a key yet would
otherwise drop the server-to-client packets and make the first ping
fail.

Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `03b7050e67e2` to the checked-out v7.3.6 tree.** Both OpenVPN
TCP selftests can finish network setup while the server is still
installing peer keys. That makes a ping failure ambiguous: the test can
report a networking regression when it sent traffic too early. The patch
applies cleanly, and isolated tests against both local setup functions
confirmed that it waits for every key and reports which setup command
failed. The benefit is reliable stable-kernel testing. The principal
verified drawback is a temporary log left behind on timeout.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests: ovpn`. Action `wait`. The intent
  is to finish TCP server key setup before generating test traffic.
- **1.2 Record:** The sole trailer is `Signed-off-by: Antonio Quartulli
  <antonio@openvpn.net>`. The commit has no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or stable `Cc`
  trailer.
- **1.3 Record:** The server runs `listen` and then the per-peer
  `new_key` loop in a background shell. The five-second sleep expires
  before the test starts connecting clients. It therefore cannot certify
  completion of a key loop that needs those connections first. The
  author identifies a possible first-ping failure and gives no affected
  version, failure rate, or crash trace. [Original submission](https://l
  ore.kernel.org/all/20260930222542.3839327-6-antonio@openvpn.net/)
- **1.4 Record:** This is an explicit test-ordering fix. It also
  corrects error reporting: an earlier peer’s key installation can fail
  even when the final peer’s installation succeeds.

## Phase 2 — Diff analysis

- **2.1 Record:** `common.sh` changes by +59/−2. `test.sh` and `test-
  close-socket.sh` each gain two lines. The total is **+63/−2 across
  three selftest scripts**. The patch modifies `ovpn_add_peer()` and
  both definitions of `ovpn_prepare_network()`. It adds
  `ovpn_wait_tcp_keys()` and `ovpn_dump_tcp_keys_log()`.
- **2.2 Record:** The first `common.sh` hunk saves the background PID
  and output, attempts every key installation, and retains failure
  status if any installation fails. The second hunk adds a wait with a
  default 30-second deadline, collects the child’s status, and prints
  its saved output on failure. Each test script adds the wait
  immediately after its registration loop, before configuring peer
  timeouts or sending traffic. [Final
  patch](https://lists.openwall.net/netdev/2026/10/12/379)
- **2.3 Record:** The bug is a race between two userspace test
  processes. Registering the last client allows the server to finish
  accepting connections. It does not establish that the server has
  installed any particular peer’s key.
- **2.4 Record:** The wait is correctly placed: waiting during server
  registration would block the same test shell that still has to connect
  the clients. The normal and key-failure paths remove the log. The
  timeout path returns before `rm -f`, and killing the subshell targets
  only that PID. The existing exit cleanup separately targets `ovpn-cli`
  processes. I confirmed the log leak in the shell test. [Final
  review](https://lists.openwall.net/netdev/2026/10/13/378)

## Phase 3 — Git history

- **3.1 Record:** Blame and the original diff identify `959bc330a439` as
  introducing the background `listen`/`new_key` sequence and `sleep 5`.
  It first appeared in the v6.16 development cycle and is an ancestor of
  this checkout. `7c29665a3a3c` later renamed helpers and variables
  while retaining that sequence.
- **3.2 Record:** There is no `Fixes` target to follow. I verified the
  introduction independently against the original file and release
  ancestry.
- **3.3 Record:** `1be93bb979ab` introduced the TAP command flow used
  here. `6c9b1dc218fe` serialized notification-listener startup, and
  `006208026819` added peer-address validation. Neither waits for server
  keys. The candidate was posted in a series and is independently
  applicable.
- **3.4 Record:** The local `MAINTAINERS` entry names Antonio Quartulli
  as OpenVPN data-channel-offload maintainer and covers this selftest
  directory. He authored the original tests and earlier fixes to the
  test CLI’s TCP socket creation and address handling. [Local maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:20522)
- **3.5 Record:** The preceding series patch, `5a5c645415c2`, moved a
  0.3-second capture delay out of the TCP path. That commit is absent
  from v7.3.6. The local delay can mask the race in `test.sh`, but it
  does not check key readiness. `test-close-socket.sh` has no such
  capture delay. The candidate uses no facility introduced by
  `5a5c645415c2`.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` found the September 30 submission by author
  and subject after its patch-ID query returned an error. Its revision
  listing was incomplete. The cover letters establish that the fix first
  appeared in batch v2. V3 added a deadline and propagated failures from
  every peer after Sashiko review. V4 added the dedicated log. I
  verified that the October 12 v4 patch and the commit have identical
  patch IDs. The final review flagged log cleanup and possible PID
  reuse. I found no patch-specific NAK or stable nomination in the
  retrieved threads. [V2
  submission](https://lists.openwall.net/netdev/2026/09/30/694) · [V3
  cover letter](https://lists.openwall.net/netdev/2026/10/07/234) · [V4
  cover letter](https://lists.openwall.net/netdev/2026/10/12/372) ·
  [Final review](https://lists.openwall.net/netdev/2026/10/13/378)
- **4.2 Record:** `b4 dig -w` listed netdev, Antonio Quartulli, Sabrina
  Dubroca, Ralf Lici, Jakub Kicinski, Paolo Abeni, Andrew Lunn, David S.
  Miller, and Eric Dumazet. The final posting confirms those recipients.
  The recorded patch-specific feedback was automated review. [Final
  posting](https://lists.openwall.net/netdev/2026/10/12/379)
- **4.3 Record:** The commit links no separate bug report. I found no
  independent failure log or affected-user count in the threads
  examined. The author’s explanation and the local shell test establish
  the ordering defect.
- **4.4 Record:** The final posting was patch 5 of 6. Patch 4 changed
  TCP socket and capture behavior. The key wait applied and passed the
  focused checks without patch 4. [Series cover
  letter](https://lists.openwall.net/netdev/2026/10/12/372)
- **4.5 Record:** I found no stable-specific discussion in the material
  retrieved. Direct stable-archive searches returned HTTP errors, so the
  broader mailing-list history remains unverified.

## Phase 5 — Code semantics

- **5.1 Record:** The affected functions are `ovpn_add_peer()`, both
  scripts’ `ovpn_prepare_network()`, and the two new wait and log
  helpers.
- **5.2 Record:** `test-tcp.sh` and `test-symmetric-id-tcp.sh` use
  `test.sh`. `test-close-socket-tcp.sh` uses `test-close-socket.sh`.
  Both setup functions call `ovpn_add_peer()` through `ovpn_cmd_ok()`.
  Its underlying wrapper calls the function in the current shell, so the
  later wait can collect the saved child’s status. [Command
  wrapper](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/common.sh:51)
- **5.3 Record:** The local CLI’s `CMD_LISTEN` accepts and registers
  each peers-file entry, receives test data, then daemonizes. Once the
  foreground CLI returns, the background shell can run `new_key` for
  each server peer. The new wait polls that shell and retrieves its exit
  status. [CLI listener](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/ovpn-cli.c:2012)
- **5.4 Record:** Both scripts send pings from the server namespace. On
  transmit, `ovpn_encrypt_one()` returns false if the primary key is
  missing. Its caller `ovpn_send()` increments the transmit-drop counter
  and frees the packet. This verifies the packet-loss mechanism
  described in the commit. [Transmit path](/home/sasha/linux-
  cve/drivers/net/ovpn/io.c:312)
- **5.5 Record:** UDP installs server keys synchronously. The other
  caller in `test-mark.sh` installs its own server keys before
  registering clients. Neither path needs the TCP wait. [Peer
  setup](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/common.sh:224) · [Mark
  selftest](/home/sasha/linux-cve/tools/testing/selftests/net/ovpn/test-
  mark.sh:40)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The local TCP branch still backgrounds the key loop
  and discards its PID. [Local TCP setup](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/common.sh:264)
- **6.2 Record:** `git apply --check --verbose` succeeded for all three
  files. The two `common.sh` hunks applied with a six-line offset. No
  edits or prerequisite backports were needed.
- **6.3 Record:** The checked-out code and path-limited history show no
  equivalent wait. The notification-startup and packet-capture sleeps
  address different events. [Baseline traffic](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/test.sh:129) · [Close-socket
  test](/home/sasha/linux-cve/tools/testing/selftests/net/ovpn/test-
  close-socket.sh:23)

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL in runtime scope.** The change is
  confined to OpenVPN networking selftests. Its users are people and CI
  systems validating the driver.
- **7.2 Record:** The last 20 local commits touching the selftest
  directory include timeout adjustments, ping-count reductions, listener
  serialization, and address-validation coverage. The suite is actively
  maintained.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population runs the OpenVPN TCP selftests
  with the driver and network-namespace support available. The local
  test configuration requests `CONFIG_OVPN=m` and `CONFIG_VETH=y`.
  [Selftest configuration](/home/sasha/linux-
  cve/tools/testing/selftests/net/ovpn/config)
- **8.2 Record:** The trigger is traffic reaching a peer before its
  server key is installed. The harness creates namespaces and configures
  interfaces, which requires the corresponding namespace privileges. The
  defect is reachable through ordinary selftest execution. Its frequency
  on unmodified v7.3.6 systems is unverified.
- **8.3 Record:** **MEDIUM for test reliability.** The kernel can drop a
  packet as designed, while the harness reports a failed networking
  test. A genuine `new_key` failure can also be misreported later as a
  ping failure.
- **8.4 Record:** **Moderate benefit, low backport risk.** Reliable
  pass/fail results and direct setup diagnostics justify the change for
  stable validation. The timeout-log leak is verified. PID reuse was
  raised in review, but I did not observe it. [Review
  discussion](https://lists.openwall.net/netdev/2026/10/13/378)

## Phase 9 — Synthesis

- **9.1 Record:** In favor are a verified local ordering defect, a
  confirmed packet-drop path, an independently applicable patch, and
  focused tests of both callers. Against are the limited impact outside
  testing and incomplete timeout cleanup. The real-network failure rate
  and a full v7.3.6 integration run remain unverified.
- **9.2 Record:** Assessment against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Correct and tested | PASS | Both setup functions waited for delayed
  keys and surfaced an injected failure on the first of two peers.
  Testing used stubbed networking. |
  | Real user-affecting bug | PASS | Both original setup functions
  returned while keys were still outstanding in the controlled test. |
  | Important issue | PASS | A false regression result compromises the
  TCP selftest’s purpose. Severity is medium and confined to validation.
  |
  | Small and contained | PASS | Three scripts, 65 changed lines, 95
  lines counting standard diff context. |
  | No new feature or API | PASS | The timeout setting is internal to
  the selftest. The patch changes no kernel source or UAPI. |
  | Applies to this tree | PASS | Clean apply check and successful
  application to temporary copies of the local files. |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation exception applies.
- **9.4 Record:** Backport this commit on its own. The test needs a key-
  completion check with the TCP behavior already present in v7.3.6.

## Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the commit by exact subject in path-limited history. `git
show` matched the supplied message, sole trailer, and six before/after
blob IDs. |
| 2 | Inspected all four hunks and counted changes with Git. Read the
wrapper and exit cleanup. The focused timeout test confirmed failure
status and the retained log. |
| 3 | Blamed the TCP branch and both registration loops. Read
`959bc330a439` and checked ancestry against `HEAD`, v6.15, and
v6.16-rc1. Examined file history, author history, `MAINTAINERS`, and the
preceding TCP_NODELAY diff. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Read the submission and review
threads, then compared the final email diff with the commit using `git
patch-id --stable`. Both yielded
`0d2aa4424509f695420ffc739e66066a05598ca0`. Direct archive search errors
limited the negative findings about separate bug reports and stable
discussion. |
| 5 | Semcode was unavailable. Traced script callers, the TAP wrapper,
CLI accept/receive/key operations, and the driver transmit path in local
source. Checked UDP, the mark test, and existing listener cleanup for
analogous behavior. |
| 6 | Verified the Git tag, HEAD, and Makefile version. Checked local
file history and ran `git apply --check --verbose`. Confirmed the
reviewed working-tree files were unchanged afterward. |
| 7 | Read the selftest Makefile, configuration, maintainer entry, and
last 20 directory commits to verify scope, entry points, and activity. |
| 8 | Applied the patch to temporary copies and ran `bash -n` on all
three scripts. With networking stubbed, both original setup functions
returned before delayed keys. Both patched functions waited and
propagated a first-peer error even when the second peer succeeded. The
no-PID and timeout checks also passed. An initial harness suppressed
Bash `errexit` while collecting status. The reported results are from
the corrected harness using the scripts’ error behavior. |
| 9 | Compared the results with the checked-out stable rules.
**Unverified:** end-to-end TCP traffic on v7.3.6, failure frequency, and
PID reuse. The host was running a different kernel, the local `ovpn-cli`
binary was absent, and the test process had no effective capabilities.
Intermittent sandbox mount failures were retried for the local checks. |

**YES**

 tools/testing/selftests/net/ovpn/common.sh    | 61 ++++++++++++++++++-
 .../selftests/net/ovpn/test-close-socket.sh   |  2 +
 tools/testing/selftests/net/ovpn/test.sh      |  2 +
 3 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/ovpn/common.sh b/tools/testing/selftests/net/ovpn/common.sh
index 5e9c81e885e66..e6977784a189e 100644
--- a/tools/testing/selftests/net/ovpn/common.sh
+++ b/tools/testing/selftests/net/ovpn/common.sh
@@ -262,14 +262,19 @@ ovpn_add_peer() {
 		fi
 	else
 		if [ ${1} -eq 0 ]; then
+			OVPN_TCP_KEYS_LOG=$(mktemp)
 			(ip netns exec "${server_ns}" ${OVPN_CLI} listen tun0 \
 				1 ${M_ID} ${OVPN_TCP_PEERS_FILE} && {
+				rc=0
 				for p in $(seq 1 ${OVPN_NUM_PEERS}); do
 					ip netns exec "${server_ns}" \
 						${OVPN_CLI} new_key tun0 ${p} \
-						1 0 ${OVPN_ALG} 0 data64.key
+						1 0 ${OVPN_ALG} 0 data64.key \
+						|| rc=1
 				done
-			}) &
+				exit ${rc}
+			}) >"${OVPN_TCP_KEYS_LOG}" 2>&1 &
+			OVPN_TCP_KEYS_PID=$!
 			sleep 5
 		else
 			peer_ns="ovpn_peer${1}"
@@ -287,6 +292,58 @@ ovpn_add_peer() {
 	fi
 }
 
+# In TCP mode the server accepts the peers and installs their data keys from a
+# background subshell. "listen" returns once a connection has been accepted for
+# every entry of the peers file, so the key installation runs after the last
+# ovpn_add_peer() call. Wait for that subshell before generating any traffic,
+# otherwise the first packets may race the key installation and get dropped for
+# lack of a key.
+#
+# The wait is bounded: both the accept loop and the subsequent receive in
+# ovpn-cli are unbounded, so a peer that never connects (for instance when
+# OVPN_NUM_PEERS is smaller than the number of entries in the peers file) would
+# otherwise hang the whole test instead of failing.
+OVPN_TCP_KEYS_TIMEOUT=${OVPN_TCP_KEYS_TIMEOUT:-30}
+
+ovpn_wait_tcp_keys() {
+	local deadline rc
+
+	[ -n "${OVPN_TCP_KEYS_PID:-}" ] || return 0
+
+	deadline=$((SECONDS + OVPN_TCP_KEYS_TIMEOUT))
+	while kill -0 "${OVPN_TCP_KEYS_PID}" 2>/dev/null; do
+		if [ "${SECONDS}" -ge "${deadline}" ]; then
+			printf '%s\n' \
+				"server-side key setup still running after ${OVPN_TCP_KEYS_TIMEOUT}s"
+			kill "${OVPN_TCP_KEYS_PID}" 2>/dev/null
+			wait "${OVPN_TCP_KEYS_PID}" 2>/dev/null
+			ovpn_dump_tcp_keys_log
+			return 1
+		fi
+		sleep 0.2
+	done
+
+	wait "${OVPN_TCP_KEYS_PID}"
+	rc=$?
+
+	# ovpn_cmd_run() has already removed the temporary file this subshell
+	# inherited, so without this its output would be lost and a failed
+	# new_key would only show up later as a ping failure.
+	if [ "${rc}" -ne 0 ]; then
+		ovpn_dump_tcp_keys_log
+	fi
+	rm -f "${OVPN_TCP_KEYS_LOG}"
+
+	return "${rc}"
+}
+
+ovpn_dump_tcp_keys_log() {
+	[ -s "${OVPN_TCP_KEYS_LOG:-}" ] || return 0
+
+	printf '%s\n' "--- server-side key setup output ---"
+	cat "${OVPN_TCP_KEYS_LOG}"
+}
+
 ovpn_compare_ntfs() {
 	local diff_rc=0
 	local diff_file
diff --git a/tools/testing/selftests/net/ovpn/test-close-socket.sh b/tools/testing/selftests/net/ovpn/test-close-socket.sh
index ec9a51bbf3c92..142dc14e2606c 100755
--- a/tools/testing/selftests/net/ovpn/test-close-socket.sh
+++ b/tools/testing/selftests/net/ovpn/test-close-socket.sh
@@ -37,6 +37,8 @@ ovpn_prepare_network() {
 		ovpn_cmd_ok "register peer${p} in overlay" ovpn_add_peer "${p}"
 	done
 
+	ovpn_cmd_ok "wait for server-side key setup" ovpn_wait_tcp_keys
+
 	for p in $(seq 1 ${OVPN_NUM_PEERS}); do
 		peer_ns="ovpn_peer${p}"
 		ovpn_cmd_ok "set peer0 timeout for peer ${p}" \
diff --git a/tools/testing/selftests/net/ovpn/test.sh b/tools/testing/selftests/net/ovpn/test.sh
index 392109d5e14e2..fad182b98081a 100755
--- a/tools/testing/selftests/net/ovpn/test.sh
+++ b/tools/testing/selftests/net/ovpn/test.sh
@@ -45,6 +45,8 @@ ovpn_prepare_network() {
 		ovpn_cmd_ok "register peer${p} in overlay" ovpn_add_peer "${p}"
 	done
 
+	ovpn_cmd_ok "wait for server-side key setup" ovpn_wait_tcp_keys
+
 	for p in $(seq 1 ${OVPN_NUM_PEERS}); do
 		peer_ns="ovpn_peer${p}"
 		ovpn_cmd_ok "set peer0 timeout for peer ${p}" \
-- 
2.53.0

