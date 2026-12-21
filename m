Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874622;
	b=HZR0FVg+wSXPeBoP0FPzAsuEtiAvXNINMVN9K4IPXztP3HsnAwLTo/ct0Op2x8IEmoF2
	 et5nqRv+GXMWk2g45gSG9ocnEP+VVpj/NJQwJeZeMRTsR60PATytsuFg2+DgMB28dSRpm
	 vsPglZpsIAmf6L8cCkwxk3RG6V4a0yzjizbtp9ZQ2QoQLgENHMeebnBpSuiHllboMf8b8
	 b3sDgOfJjp1+fhqRiCweLUma3d+YoapGu9QiiILEPqpSe84hlQp3MpJuB/jYNvQFnPiYE
	 36NTMALt/TNQ1FcyhYmh0x6XZWRElTbZS9nAMfrpQnB1zJS5wi98ICRf3dFh5l1HbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=oukFXCqifVujJv/cRPRxhjI/a08yHt/5jWXzQ0XWlnU=;
	b=ZNL014iYBSOksRjaBzrMsib8gKEjNDnMtBpj2g8XTMUNkGb5SgIh1AuhNWrflSUcU4b0
	 2nlnKJ948qRb8WiGWvGjgC8NkgkY3s7nhkhfQVHi3dO8dk3QA5Pi8qmX/FpthNAFxsQIc
	 aUyPGo4atR9ALZuYKZ2Vgdv163WvzlrKUaPle8f5D+wY2/EJKABOafL35jDvlcAgK6vio
	 jnVqsysCFbotJ4bPGmIl+lI64JOtWkZWa7B8um6W7Z85cDZDhUjSOmX7uCo5zBJkoV4wu
	 kYY3xvBHhY36wwjqHLZf7TLrDTpd7Z/X55+Q21hQcYEDI1U3+4kZlo49l0UTfR2QRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UloMW6cn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF6D607FD75;
	Mon, 21 Dec 2026 17:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UloMW6cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B061F008B3;
	Mon, 21 Dec 2026 17:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874622;
	bh=oukFXCqifVujJv/cRPRxhjI/a08yHt/5jWXzQ0XWlnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UloMW6cncWGkypNFGZSsGWWEG6s43iTi+9iDbhLsblob3I4XFXcfkOuCwB3/sq6GV
	 WmU+PUp62PLGtxMPtCRBkuJJIu8QiHmACIl/zcP4Kz2c9zUUaLxQJhPm3tsn+rzo3r
	 WvCBZRmmOo7ulC1vYaR1zTGebaDzeDD020hG0ga+dK1C3AmGIsEPIE71IK8N4u+ZYp
	 jzBWxlkF/uxK8Vy6nq55E3B6n5Dnkj1QYkR59sAT/7f4ZBKhl5yb1mxGFQ6VnLU7Nk
	 DWiZKGmPMyM23c16Lq1IQ4eJSZx5fMNhupaMiIDuySdNCAXpCNpiuO7f7QdmKtR8EI
	 JjK1NOCvabM+g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vishal Gupta <vishal.gupta_1@philips.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: nxpwifi: synchronize scan cancellation state
Date: Mon, 21 Dec 2026 12:01:24 -0500
Message-ID: <20261221171316.1184659-769-sashal@kernel.org>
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

From: Vishal Gupta <vishal.gupta_1@philips.com>

[ Upstream commit d9dca24659face4c97e466bfe11a44dedc2169e9 ]

Before the change, nxpwifi_cancel_scan() checked scan_processing outside
the lock, then acquired nxpwifi_cmd_lock only to clear it. That left a
gap where another path could change the scan state between the check and
the clear. Read and update scan_processing variable under nxpwifi_cmd_lock
so cancellation cannot race with scan state changes and skip scan completion
when no scan was active.

Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
Reviewed-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d9dca24659fa` to the checked-out Linux v7.3.6 tree.** Its
`nxpwifi_cancel_scan()` can decide to abort a scan using a flag that
firmware completion has since cleared. The patch makes the test and
clear one locked operation. The local file matches the upstream preimage
byte for byte, the patched object compiles, and focused tests passed.
The benefit is correct scan completion reporting on NXP IW61x devices. A
field failure or kernel crash was not verified.

### Phase 1 — Commit message

- **1.1 Record:** `wifi: nxpwifi:` is the subsystem prefix. The verb is
  “synchronize.” The stated intent is to make cancellation act on the
  scan state observed under `nxpwifi_cmd_lock`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Vishal Gupta
  <vishal.gupta_1@philips.com>`, `Reviewed-by: Jeff Chen
  <jeff.chen_1@nxp.com>`, and `Signed-off-by: Jeff Chen
  <jeff.chen_1@nxp.com>`.
- **1.3 Record:** The author describes a gap between checking
  `scan_processing` and acquiring the lock to clear it. The message
  supplies no affected version, observed user symptom, crash trace, or
  reproduction report.
- **1.4 Record:** This is an explicit race fix. The important behavior
  is who proceeds to report an aborted scan after the flag changes.

### Phase 2 — Diff

- **2.1 Record:** One file and one function change,
  `drivers/net/wireless/nxp/nxpwifi/scan.c`, `nxpwifi_cancel_scan()`.
  The diff is **+20/−14**. Much of it is the existing notification loop
  moving out one indentation level. [Local function](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/scan.c:1872)
- **2.2 Record:** The single hunk retains the initial cleanup of pending
  scan commands. Previously, cancellation read the flag unlocked, then
  took the lock to clear it. With the patch, it takes the lock, tests
  the flag, clears it if set, and records that decision in `cancel`.
  After unlocking, it returns if the flag was clear. Otherwise it
  reports outstanding requests as aborted.
- **2.3 Record:** This is a check-then-act race. The firmware completion
  path clears the same flag under `nxpwifi_cmd_lock` **before**
  notifying cfg80211. A cancellation that read the old value can
  therefore enter its abort loop after completion has cleared the flag,
  while the request pointer is still populated. The patch closes that
  ordering. [Firmware completion](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/scan.c:1807)
- **2.4 Record:** The change uses the existing lock and keeps
  `cfg80211_scan_done()` outside it. The idle path gains one short lock
  acquisition. The guarantee is specific to the cancellation decision.
  The normal completion path still handles `priv->scan_request` after
  unlocking, so this patch alone does not establish exclusive ownership
  of the request in every ordering.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the entire local function to
  `73b01e57ed3e`, *wifi: nxp: add nxpwifi driver for IW61x*. Release-tag
  ancestry places its first mainline release in **v7.3**. It was present
  by v7.3-rc1 and is an ancestor of this checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. Inspection of
  the introducing commit, blame, and ancestry independently identifies
  the origin.
- **3.3 Record:** The three subsequent changes to local `scan.c` concern
  beacon information-element validation and a treewide allocation-helper
  conversion. None changes cancellation. The candidate was submitted as
  one patch.
- **3.4 Record:** The author-filtered nxpwifi history through the
  candidate returned this commit alone for Vishal Gupta. The local
  `MAINTAINERS` entry names reviewer Jeff Chen as driver maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:19769)
- **3.5 Record:** The patch references no prerequisite commit. The flag,
  initialized lock, queue helper, and notification API are present
  locally. The exact preimage match and successful compile confirm it
  can stand alone.

### Phase 4 — Mailing-list review

- **4.1 Record:** The retrieved thread contains v1 on October 15, 2026
  and v2 on October 19. Jeff Chen requested a clearer explanation of the
  race and a `nxpwifi_dbg()` alignment correction. He reviewed v2 on
  October 20. Applying the mailed v2 to local `scan.c` produced the
  committed result byte for byte. The four-message thread contains no
  NAK or stable nomination. [Original submission and review
  thread](https://lore.kernel.org/linux-
  wireless/20261015113433.2312077-1-vishal.gupta_1@philips.com/T/)
- **4.2 Record:** Original recipients included Jeff Chen, Johannes Berg,
  Francesco Dolcini, and `linux-wireless@vger.kernel.org`. Jeff is the
  reviewer who supplied the endorsement. [V2 and maintainer
  reply](https://lore.kernel.org/linux-
  wireless/20261019161357.84150-1-vishal.gupta_1@philips.com/T/)
- **4.3 Record:** Neither the commit nor the retrieved thread identifies
  a separate bug report, sanitizer finding, affected-user count, or
  hardware test.
- **4.4 Record:** V1 and v2 are revisions of the same standalone patch.
  The maintainer’s later pull request groups it with separate fixes for
  scan-response parsing, monitor RX, and 11ax processing. [Maintainer
  pull request](https://lore-kernel.gnuweeb.org/linux-
  wireless/20261110125004.85365-1-jeff.chen_1%40oss.nxp.com/)
- **4.5 Record:** A stable-list subject search found no match. A broader
  search returned an AP channel-switch series containing another use of
  `scan_processing`. I found no stable-specific technical objection or
  nomination for this change.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `nxpwifi_cancel_scan()` is the only modified function.
- **5.2 Record:** It has five direct call sites.
  `nxpwifi_cfg80211_change_beacon()` and
  `nxpwifi_cfg80211_authenticate()` invoke it from cfg80211 operations.
  `nxpwifi_process_cmdresp_error()` invokes it for failed firmware scan
  commands. `nxpwifi_cancel_all_pending_cmd()` invokes it during broader
  cancellation, including suspend. `nxpwifi_cancel_pending_ioctl()`
  invokes it from command-timeout handling. [cfg80211
  callbacks](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/cfg80211.c:1492) · [Command
  handling](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/cmdevt.c:678)
- **5.3 Record:** `nxpwifi_cancel_pending_scan_cmd()` drains pending
  scan commands under the queue lock and releases it before returning.
  `nxpwifi_cancel_scan()` then makes the state decision and calls
  `cfg80211_scan_done()` for each outstanding request it aborts. The
  cfg80211 contract gives the driver the request until it calls that
  completion function. [Queue cleanup](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/cmdevt.c:929) · [Request
  ownership](/home/sasha/linux-cve/include/net/cfg80211.h:4988)
- **5.4 Record:** A userspace authentication request reaches the driver
  through `nl80211_authenticate()`, `cfg80211_mlme_auth()`, and the
  driver’s `.auth` callback. Independently, the driver’s main worker
  processes firmware scan reports and reaches
  `nxpwifi_check_next_scan_command()`. Those are distinct execution
  contexts accessing the same adapter flag. [Authentication
  dispatch](/home/sasha/linux-cve/net/wireless/mlme.c:305) · [Driver
  worker](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/main.c:445) · [Extended-scan
  completion](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/scan.c:2537)
- **5.5 Record:** Scan start, scan-start error cleanup, and firmware
  completion all write `scan_processing` under the same command lock.
  Other unlocked reads remain, including the scan-start busy check. The
  local sibling `mwifiex_cancel_scan()` also has the old check-before-
  lock pattern. [Scan start](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/scan.c:1339) · [Sibling
  implementation](/home/sasha/linux-
  cve/drivers/net/wireless/marvell/mwifiex/scan.c:2058)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The unlocked read is present at line 1879. [Local
  code](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/scan.c:1879)
- **6.2 Record:** Local `HEAD:scan.c` and the candidate parent both
  resolve to blob `f3becafb9c23c`. `git apply --check --index` passed.
  No backport adjustment is needed.
- **6.3 Record:** Local path history, cancellation-related history
  searches, and inspection of the current function found no equivalent
  fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  change is confined to NXP’s wireless driver. Its SDIO device table
  identifies IW61x hardware. [Device table](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/sdio.c:459)
- **7.2 Record:** The driver is actively maintained. Its latest 20 local
  changes include timeout handling, authentication error handling, and
  queue and lifetime fixes. Blame still traces this particular
  cancellation logic to the driver’s introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of an IW61x SDIO
  adapter running nxpwifi. `CONFIG_NXPWIFI_SDIO` depends on MMC and
  cfg80211 and selects the core driver. [Driver
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/Kconfig:13)
- **8.2 Record:** The trigger is timing-dependent overlap between
  cancellation and another scan-state transition. The traced userspace
  scan and authentication commands require `CAP_NET_ADMIN` in the
  applicable network namespace. Trigger frequency and an unprivileged
  trigger were not established. [nl80211 operations](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20028) · [Permission
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
- **8.3 Record:** **MEDIUM** for the demonstrated correctness issue. A
  stale cancellation can report an abort after firmware completion has
  cleared the active flag. That status matters to userspace because
  cfg80211 uses it to choose between `NL80211_CMD_SCAN_ABORTED` and
  `NL80211_CMD_NEW_SCAN_RESULTS`. This is a consequence derived from the
  code. No observed crash, hang, or security impact is needed for the
  recommendation. [Completion status](/home/sasha/linux-
  cve/net/wireless/scan.c:1179) · [Userspace event
  selection](/home/sasha/linux-cve/net/wireless/nl80211.c:20916)
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  removes a reachable stale decision affecting a user-visible operation.
  It uses an established lock, keeps callbacks outside the critical
  section, and needs no prerequisite or adaptation.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the reachable
  competing paths, user-visible completion status, maintainer review,
  exact local applicability, successful compile, and focused behavior
  tests. The limits are the absence of hardware reproduction, unknown
  incidence, and the narrower guarantee around the flag than around the
  request pointer.
- **9.2 Record:** The six requested criteria are assessed against the
  local stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The lock covers the decision and
transition. The patched object compiled and four focused cases passed
with mocked helpers. |
| Real bug affecting users | PASS | Independent cancellation and
firmware paths act on state that determines cfg80211 scan status. |
| Important issue | PASS | A stale abort can misreport a completed
wireless scan. Assessed severity is medium. |
| Small and contained | PASS | One function, one file, +20/−14. |
| No new feature or API | PASS | Only the internal cancellation decision
changes. |
| Applies to this tree | PASS | Identical preimage, clean indexed apply
check, successful object build. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** Backport the commit as written to v7.3.6.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the exact subject with a path-limited upstream history
search. `git show` confirmed the SHA, message, author, and three
trailers. |
| 2 | Compared the before and after blobs, `--numstat`, and the
whitespace-insensitive diff. Confirmed one changed function, the lock
boundaries, and the unchanged callback logic. |
| 3 | Ran line-limited blame, release and `HEAD` ancestry checks, and
path-limited file, author, and function-name history searches. Confirmed
the introducing commit, first release, intervening changes, and
maintainer identity. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and fetched
the v2 mailbox. `-a` listed only v1, but the four-message mailbox
contained both revisions and both replies. Verified the v2 result byte
for byte. Direct lore web requests failed, and an initial archive-
library query lacked b4 configuration. The configured archive client
recovered the thread and completed the wireless- and stable-list
searches. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source reads
identified the five callers, queue helper, worker and timer contexts,
state writers, cfg80211 ownership contract, and sibling implementation.
|
| 6 | Checked `git describe HEAD`, the Makefile, blob IDs, local
history, and `git apply --check --index`. Built the candidate’s `scan.o`
against the prepared v7.3.6 tree in a temporary directory. The object
build passed. |
| 7 | Read `MAINTAINERS`, Kconfig, the SDIO device table, and the latest
20 driver commits. Confirmed the hardware scope and recent maintenance
activity. |
| 8 | Traced nl80211 permissions and scan-event selection. A temporary
harness using the actual patched function passed four cases: inactive
scan, completion before lock acquisition, active cancellation, and
repeated cancellation. It also checked that notification ran with the
command lock released. |
| 9 | Read the checkout’s stable rules and checked upstream ancestry.
**Unverified:** execution on IW61x hardware, real-world incidence, and
any crash or security consequence. The verdict rests on the verified
flag race and its scan-status effect. |

**YES**

 drivers/net/wireless/nxp/nxpwifi/scan.c | 34 +++++++++++++++----------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index 9de1121aac7a0..877cb0c64beb2 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -1890,26 +1890,32 @@ void nxpwifi_cancel_scan(struct nxpwifi_adapter *adapter)
 {
 	struct nxpwifi_private *priv;
 	int i;
+	bool cancel = false;
 
 	nxpwifi_cancel_pending_scan_cmd(adapter);
 
+	spin_lock_bh(&adapter->nxpwifi_cmd_lock);
 	if (adapter->scan_processing) {
-		spin_lock_bh(&adapter->nxpwifi_cmd_lock);
 		adapter->scan_processing = false;
-		spin_unlock_bh(&adapter->nxpwifi_cmd_lock);
-		for (i = 0; i < adapter->priv_num; i++) {
-			priv = adapter->priv[i];
-			if (priv->scan_request) {
-				struct cfg80211_scan_info info = {
-					.aborted = true,
-				};
+		cancel = true;
+	}
+	spin_unlock_bh(&adapter->nxpwifi_cmd_lock);
 
-				nxpwifi_dbg(adapter, INFO,
-					    "info: aborting scan\n");
-				cfg80211_scan_done(priv->scan_request, &info);
-				priv->scan_request = NULL;
-				priv->scan_aborting = false;
-			}
+	if (!cancel)
+		return;
+
+	for (i = 0; i < adapter->priv_num; i++) {
+		priv = adapter->priv[i];
+		if (priv->scan_request) {
+			struct cfg80211_scan_info info = {
+				.aborted = true,
+			};
+
+			nxpwifi_dbg(adapter, INFO,
+				    "info: aborting scan\n");
+			cfg80211_scan_done(priv->scan_request, &info);
+			priv->scan_request = NULL;
+			priv->scan_aborting = false;
 		}
 	}
 }
-- 
2.53.0

