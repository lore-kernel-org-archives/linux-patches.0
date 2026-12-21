Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874597;
	b=Ou06Xyp9/G40CTBXiFlOWjL2gBnrswNd+mMW4d7lFYKcslSpNqfcv4UqjTWcy8DV3eIb
	 q9q0yMG091g1p3nrsIXrSpfeedWbHdsik54FxGpjipk4qLT+beL9ElcqtqjHiUTbPSAX3
	 qqCB7LfegtzzjYzjHon6T/FJWUZbGSXUo2sA2DeNl2i1WAedFCQbRmJCx5siM92vOhjQG
	 Fw66TH54eNBt1JUKsscolK65bsGsd4eT1vKJKCnveGaLGuSdoISx+Vs/0d2q4iYvSWIKg
	 ASmquKdXQInH0n+rMnlUVnHCDqg5nxDM80SHNlJuRSzwrYihlyTSmIakvWYfY2fYtVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=M8hLArK/RE8UTO4fUgjeshHKz165hY9vXw0gqCtszlw=;
	b=f2k9sWh75RBZJuGvMCeE5zY91RyLPJsigz4ebXUrBjSZEJNYJV0oaSxEcg0Brw/lHHDv
	 Tv2HKB7rPrkGY4TT6N9HdPCaLchYwe69Qfc/OmD1/+Lsvw0IgYKH6zxYuTP2yFNAe+lwj
	 ij9u+SJIlELzTwX5RFOzYpxY0gTCy92r9krDKhx7lLX0j1SgGKINv0ZoS+4GfZSWL4cHz
	 bYNhY5oKa6XJfC3pR1bsy+CWZReMnwmRLYP8sM0s7bjeLzukgRztkGbws2Mux9WzSR7au
	 C8psepnN9sXs7Q54Ok+T6KxsiLamv5XLfPaS5OG41E9YSUZ3aaMEVrrp3nQW7O+8OKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBhn1wfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B696760AFAFF;
	Mon, 21 Dec 2026 17:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBhn1wfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CF41F000E8;
	Mon, 21 Dec 2026 17:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874597;
	bh=M8hLArK/RE8UTO4fUgjeshHKz165hY9vXw0gqCtszlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WBhn1wfCnqFlzklhBewK/c3Y88ea3/40iyEP3reWxIz4gJlvj8xLF8X3Uz9yqWxf6
	 GjYlboE17o4Pnd5s96RtlP4SEtwZJAExKnQfdREG44BDK9GIoZ+BL4JL/+7FtgYc3w
	 yUDQGoKfT6HeHyFNQSC8KybyIlmP2k8ZcZ8MlBqXIPgYOyxqF+NC3Ts5CyZOjtPsdY
	 MACHuNUlGHwM4U6DssJx9UA5XURbQtcFYi5S1Oukn+1xhHaEBnYRLk8kzQK6mGh3ch
	 vtSWBJ790/r93rBiqRupIBuk419FPGPGizjtBdQFmAHMWqNdAHaz/fBsFmnGjkQy6I
	 IXc/aMQVKTt0A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Henry Barreto <me@henrybarreto.dev>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] um: vector: avoid NULL queue dereference in legacy RX mode
Date: Mon, 21 Dec 2026 12:01:11 -0500
Message-ID: <20261221171316.1184659-756-sashal@kernel.org>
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

From: Henry Barreto <me@henrybarreto.dev>

[ Upstream commit 0630560dd79f1a37158f9cd5bc70607044b8438a ]

Bringing a UML vector netdev up can panic in vector_net_open() with a
fault in _raw_spin_lock().

vector_net_open() calls vector_reset_stats(), which takes the RX and TX
queue locks. However, queue allocation depends on runtime transport
options. With tap transport, vector RX/TX queues are not created and the
legacy header buffers are used instead. Taking a queue lock then
dereferences a NULL queue pointer.

Take the queue locks in vector_reset_stats() only when the corresponding
queue exists. Also move the RX queue lock in vector_poll() into the
VECTOR_RX path, so legacy RX does not touch rx_queue.

Signed-off-by: Henry Barreto <me@henrybarreto.dev>
Acked-By: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Link: https://patch.msgid.link/20260527213524.45903-1-contato@henrybarreto.dev
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0630560dd79f` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** Its UML vector driver can panic during ordinary
interface bring-up because it takes a lock through a queue pointer that
the selected transport deliberately leaves NULL. The patch applies
without edits, preserves locking for allocated queues, and passed 24
focused test cases. [Local queue allocation and interface bring-
up](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:1217)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `um: vector`. Action `avoid`. The stated
  intent is to prevent a NULL queue dereference when UML uses legacy
  receive.
- **1.2 Record:** The commit has four trailers, in order: `Signed-off-
  by: Henry Barreto <me@henrybarreto.dev>`, `Acked-By: Anton Ivanov
  <anton.ivanov@cambridgegreys.com>`, `Link: https://patch.msgid.link/20
  260527213524.45903-1-contato@henrybarreto.dev`, and `Signed-off-by:
  Johannes Berg <johannes.berg@intel.com>`. The original email also had
  a `Fixes:` trailer naming `612a8c8e0b43`. The committed message has no
  `Reported-by:` or `Tested-by:` trailer. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/05/27/2105)
- **1.3 Record:** The author reports a panic in `_raw_spin_lock()`
  during `vector_net_open()`. TAP uses legacy buffers, but stats reset
  assumes both queue objects exist. Polling makes the same assumption
  about RX. The message names the faulting function and gives no full
  trace or affected release. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/05/27/2105)
- **1.4 Record:** This is an explicit crash fix. Both the message and
  the changed expressions identify the invalid access.

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/um/drivers/vector_kern.c`, with 18
  insertions and 8 deletions across two existing functions.
- **2.2 Record:** In `vector_reset_stats()`, the first diff hunk guards
  RX lock/unlock and TX lock acquisition. The second guards TX unlock.
  All counter resets still execute. The third hunk moves the RX lock
  pair inside the vector branch of `vector_poll()`, leaving legacy RX
  free to run without a queue. [Stats reset](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:106) · [Poll](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1160)
- **2.3 Record:** The bug is a NULL-pointer dereference on a normal
  path. Queue absence is intentional for some transports. Neither
  allocation failure nor a timing race is required.
- **2.4 Record:** The guards are independent, which matters for hybrid
  transport: it can have an RX queue and no TX queue. Vector RX still
  holds the same lock across `vector_mmsg_rx()`. The patch adds no lock
  ordering or public interface. [Transport selection](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:207)

### Phase 3 — Git history

- **3.1 Record:** Line blame and the introducing diff identify
  `612a8c8e0b43` (`um: vector: Replace locks guarding queue depth with
  atomics`) as the source of all three unconditional lock acquisitions.
  It is an ancestor of HEAD and v6.12-rc1, and absent from v6.11. The
  regression first shipped in v6.12.
- **3.2 Record:** The original email’s `Fixes:` target agrees with
  blame. That commit reused queue head locks for statistics and put the
  RX lock around both receive modes. The optional queue allocations
  predate it.
- **3.3 Record:** Local file history includes `671cd5eed9db3` for NAPI
  budget accounting and `af421e9aed392` for a use-after-free inside
  vector receive. Both leave the legacy-mode lock accesses in place.
- **3.4 Record:** The path-limited author search found this candidate as
  Henry Barreto’s sole `arch/um` match through the candidate commit. The
  local `MAINTAINERS` entry lists Ivanov and Berg as UML maintainers.
  [UML maintainers](/home/sasha/linux-cve/MAINTAINERS:28498)
- **3.5 Record:** No prerequisite was identified. The functions, option
  bits, queue members, and locks used by the patch all exist locally.
  The submission was a standalone patch.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1, posted May 27, 2026. Berg questioned whether TAP was
  still used. Ivanov confirmed the regression, explained that disabling
  vector I/O also reaches the code, and acked the fix. The seven-message
  thread contained no NAK or reviewer request for stable. [Original
  thread](https://lore.kernel.org/linux-
  um/20260527213524.45903-1-contato@henrybarreto.dev/T/)
- **4.2 Record:** `b4 dig -w` listed UML maintainers Richard Weinberger,
  Anton Ivanov, and Johannes Berg, plus Tiwei Bie, `linux-um`, and
  `linux-kernel`. Ivanov’s acknowledgement is recorded in the commit.
  [Submission recipients](https://lists.openwall.net/linux-
  kernel/2026/05/27/2105)
- **4.3 Record:** In April, Michael Bommarito independently reported TAP
  panics on UML with SMP or lock debugging and a successful boot with
  his broader fix. That corroborates the failure. His boot test covered
  a different patch. The number of affected installations is unknown.
  [Independent report and test](https://www.mail-archive.com/linux-
  um%40lists.infradead.org/msg08782.html)
- **4.4 Record:** The April proposal also changed two ethtool callbacks.
  Berg asked about statistics consistency and allocation failures in
  that discussion. Those additional changes are outside this candidate
  and are unnecessary for its open and poll fixes. [April
  review](https://lore.kernel.org/linux-
  um/2fd57f98e3149ba56c83994a9181e92a0104cfe3.camel@sipsolutions.net/)
- **4.5 Record:** The April proposal explicitly copied stable. I
  verified its three-message thread. The exact-subject stable-archive
  query for the May candidate returned a server error, so separate
  stable discussion of this exact patch remains unverified. [April
  stable thread](https://lore.kernel.org/stable/20260410203028.3717914-
  1-michael.bommarito@gmail.com/T/)

### Phase 5 — Code semantics

- **5.1 Record:** The modified functions are `vector_reset_stats()` and
  `vector_poll()`.
- **5.2 Record:** `vector_net_open()` is the sole direct caller of stats
  reset. It also registers `vector_poll()` as the NAPI callback. Open
  schedules an initial poll, and the driver's RX interrupt handler also
  schedules NAPI. [Open and registration](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1246) · [RX
  interrupt](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:1076)
- **5.3 Record:** Stats reset takes the locks and writes counters. Poll
  conditionally calls `vector_send()`, selects `vector_mmsg_rx()` or
  `vector_legacy_rx()`, then accounts for work. Legacy RX uses
  `uml_vector_recvmsg()` and its header buffer. [Legacy
  RX](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:827)
- **5.4 Record:** An administrative interface-up request reaches
  `__dev_open()`, the driver’s `ndo_open`, and stats reset. The driver
  then schedules NAPI itself, so the poll fix matters even before a
  subsequent receive interrupt. [Network core](/home/sasha/linux-
  cve/net/core/dev.c:9892) · [Driver open](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1290)
- **5.5 Record:** Two sibling callbacks still assume queues exist.
  `vector_get_ringparam()` reads queue depths, and
  `vector_get_ethtool_stats()` takes both locks. These are separate
  remaining defects. [Ring parameters](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:1420) · [Ethtool
  statistics](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:1460)

### Phase 6 — Checked-out tree

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. The unconditional accesses are present at local lines
  114, 126, and 1169. [Stats locks](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:114) · [Poll
  lock](/home/sasha/linux-cve/arch/um/drivers/vector_kern.c:1169)
- **6.2 Record:** `git apply --check --verbose` passed. The poll hunk
  had a two-line offset. Comparing the candidate’s parent with HEAD
  showed differences only in queue destruction and MAC-address setup. No
  backport adjustment is needed.
- **6.3 Record:** Local history and direct inspection found no
  equivalent fix. The earlier legacy-RX error-handling change
  `d47761db97d35` deals with a closed connection.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** in scope. This is the User-Mode Linux
  vector network driver, built under `CONFIG_UML_NET_VECTOR`.
  [Kconfig](/home/sasha/linux-cve/arch/um/drivers/Kconfig:127)
- **7.2 Record:** UML is actively maintained. Its local 20-commit
  history includes scheduler-yield, host compatibility, and networking
  fixes. The vector driver has also received NAPI and receive-buffer
  fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users run UML guests with this driver and a
  transport configuration that omits a queue. TAP omits both. Default
  hybrid omits TX. Disabling vector I/O also reaches legacy handling.
  [Option decoding](/home/sasha/linux-
  cve/arch/um/drivers/vector_kern.c:220)
- **8.2 Record:** The bad access is on routine bring-up once transport
  setup succeeds. An administrative link-state change requires
  `CAP_NET_ADMIN` in the relevant namespace. No unprivileged trigger for
  the reported bring-up panic was established. [Rtnetlink permission
  check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068)
- **8.3 Record:** **CRITICAL for the affected guest.** The reported
  outcome is a UML kernel panic during network setup. The April report
  independently documents the panic under multiple locking
  configurations. [Bug report](https://www.mail-archive.com/linux-
  um%40lists.infradead.org/msg08782.html)
- **8.4 Record:** **High benefit for affected guests, low regression
  risk.** The patch removes the invalid accesses while preserving queue-
  backed RX locking. All 24 focused cases passed across four RX/TX queue
  combinations. The tests used mocked locks, receive/send operations,
  and NAPI. A full UML boot with this exact backport remains unverified.

### Phase 9 — Stable decision

- **9.1 Record:** The local defect, independent panic report, maintainer
  acknowledgement, clean application, and focused test support
  backporting. The limits are the driver-specific population, the two
  outstanding ethtool paths, and the absence of a verified guest boot
  with this exact patch.
- **9.2 Record:** The six requested checks are assessed against the
  [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7).

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Guards match queue allocation.
  All 24 focused cases passed. |
  | Real user-visible bug | PASS | Independently reported failure during
  interface bring-up. |
  | Important issue | PASS | UML guest kernel panic. |
  | Small and contained | PASS | One driver file, two functions, +18/−8.
  |
  | No new feature or API | PASS | Changes only the conditions for
  taking existing locks. |
  | Applies to this tree | PASS | Exact upstream diff passed `git apply
  --check`. |

- **9.3 Record:** No exception is needed. This qualifies as a crash fix.
- **9.4 Record:** The candidate fixes two reachable panic sites in
  v7.3.6 and can be backported unchanged.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, HEAD, `git describe`, and Makefile. Read
the upstream commit and compared its trailers with the original email.
The project had no memory index. Initial sandbox reads failed because
`/tmp` had exhausted its inodes. Retried successfully with approved
commands. |
| 2 | Compared the before/after blobs and commit diff. Confirmed the
counts, three hunks, counter assignments, and lock placement. |
| 3 | Used line-limited blame, `git show`, release-tag ancestry checks,
and path-limited file, author, and subject history. Verified the
introducing commit, first release, local ancestry, and unrelated
intervening fixes. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`. Read the seven-
message May thread and retrieved the three-message April thread with `b4
mbox`. Direct Lore fetches failed. Archive mirrors corroborated the
reports. The initialized b4 stable-list search found the April thread
and returned an error for the May query. |
| 5 | Traced callers and callbacks with `git grep`, `rg`, and source
inspection. Checked transport flags, queue allocation, legacy receive,
NAPI registration and scheduling, and both ethtool callbacks. |
| 6 | Compared the worktree driver blob with HEAD and the candidate
parent with HEAD. Checked ancestry, ran the clean-application check, and
verified the tracked driver was unmodified after testing. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile, the UML
networking guide, and the path-limited UML history. |
| 8 | Traced the interface-up permission check. Applied the exact diff
to a temporary copy of the HEAD driver and compiled the two changed
functions with UBSan. After redirecting temporary files away from the
full `/tmp`, all 24 cases passed assertions for stats reset, lock
balance, dispatch, and poll accounting. |
| 9 | Checked the local stable rules against the verified scope,
severity, test results, and applicability. Full-guest testing of this
exact backport and deployment prevalence remain unverified. |

**YES**

 arch/um/drivers/vector_kern.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
index 8a70b3a625537..c36858dac417a 100644
--- a/arch/um/drivers/vector_kern.c
+++ b/arch/um/drivers/vector_kern.c
@@ -111,19 +111,26 @@ static void vector_reset_stats(struct vector_private *vp)
 	 * in vector_poll.
 	 */
 
-	spin_lock(&vp->rx_queue->head_lock);
+	if (vp->rx_queue)
+		spin_lock(&vp->rx_queue->head_lock);
+
 	vp->estats.rx_queue_max = 0;
 	vp->estats.rx_queue_running_average = 0;
 	vp->estats.rx_encaps_errors = 0;
 	vp->estats.sg_ok = 0;
 	vp->estats.sg_linearized = 0;
-	spin_unlock(&vp->rx_queue->head_lock);
+
+	if (vp->rx_queue)
+		spin_unlock(&vp->rx_queue->head_lock);
+
 
 	/* TX stats are modified with TX head_lock held
 	 * in vector_send.
 	 */
 
-	spin_lock(&vp->tx_queue->head_lock);
+	if (vp->tx_queue)
+		spin_lock(&vp->tx_queue->head_lock);
+
 	vp->estats.tx_timeout_count = 0;
 	vp->estats.tx_restart_queue = 0;
 	vp->estats.tx_kicks = 0;
@@ -131,7 +138,10 @@ static void vector_reset_stats(struct vector_private *vp)
 	vp->estats.tx_flow_control_xoff = 0;
 	vp->estats.tx_queue_max = 0;
 	vp->estats.tx_queue_running_average = 0;
-	spin_unlock(&vp->tx_queue->head_lock);
+
+	if (vp->tx_queue)
+		spin_unlock(&vp->tx_queue->head_lock);
+
 }
 
 static int get_mtu(struct arglist *def)
@@ -1166,15 +1176,15 @@ static int vector_poll(struct napi_struct *napi, int budget)
 
 	if ((vp->options & VECTOR_TX) != 0)
 		tx_enqueued = (vector_send(vp->tx_queue) > 0);
-	spin_lock(&vp->rx_queue->head_lock);
-	if ((vp->options & VECTOR_RX) > 0)
+	if ((vp->options & VECTOR_RX) > 0) {
+		spin_lock(&vp->rx_queue->head_lock);
 		err = vector_mmsg_rx(vp, budget);
-	else {
+		spin_unlock(&vp->rx_queue->head_lock);
+	} else {
 		err = vector_legacy_rx(vp);
 		if (err > 0)
 			err = 1;
 	}
-	spin_unlock(&vp->rx_queue->head_lock);
 	if (err > 0)
 		work_done += err;
 
-- 
2.53.0

