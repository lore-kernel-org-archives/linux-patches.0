Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874250;
	b=CdXb9Fgwdli31aecokxhRUCcRxjARSI8nxMP5LnTbHrHMr0iR3C5WuzETj3qV6BDYRrs
	 niA8xTvlm+Pxwb97VxKwaFlmt4n79i2O+nH8mVKsfkAR2wX9xYttLQ8cAGfdyGiWwroO2
	 STAqDzDUhAafCd+dZrdWhOGmT0zsxyhmr9Gfmd+8WF7o4QS3pkBr9av9qAvi9ffuZXky3
	 F8dyaK8SnOFXJ+iOFsNgee/hgy1qmHv989PrIeI88o6nUxkvTJyHibG7oUiPBWIUlk1P+
	 FcNdf+ovNYf4ggPW2/3oO/4BR5AFBxOAcLOMaRLm31gdDSoIOHd8wjI6oMYlV5qOC1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pDFipGK/Kqwu1SjMoTazgX98Wy5Vds08EVUOyFvsd1o=;
	b=qCw96lsZRrV8YXZGLuycZ+UU1T1OPwPw8AbT2BL/pJdC1Oew6IbPG1S0gEKVIHVL0Lo4
	 omRtCBQbNMgrs2BWDHQ6Efjwq9HLQDVuhq9QUPrtXZ3cLE7bOkqTyUmS6BA+eUZRd2ma4
	 5wS08fHgy5gPw01KHhhFmDlDu+1TlJOyCfzMQavjmrLlkC/oUiyfDOAiIUSZtKPLRPe8F
	 9Pu8QfPtf5JY8gWZ4fgkymziF5QkJe3N9B7QkL+s0PgefoDp5ELlmnfLUnCfQFY4oB0RP
	 KHck27ClQd/fPByUYcyTTLfE8txtDp4xlYp9GSmVzOXeswnzqSkmQWLyiYlVqV9udcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYUA1QGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F4560FD2EE;
	Mon, 21 Dec 2026 17:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYUA1QGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFF641F000D9;
	Mon, 21 Dec 2026 17:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874250;
	bh=pDFipGK/Kqwu1SjMoTazgX98Wy5Vds08EVUOyFvsd1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iYUA1QGezC5Lx5dgN72anO7sRW11FtpgN4XiO7ENh2ziP3ruQIacNzxDfMO6Du+Y4
	 ak/rAQPLfADByU4s1w1NKd4LQztlQQwdde/8Lduql6vpcSwAG+InvpHcudMf7EpkQs
	 S40gTh4c87M6eBJWGcEheMbwbdCxiGcjWr9EWOQIOzLMmSb5PYFVAJ8w+cUR1KXBHB
	 vGvs+lDms4ycwO7+YK5LSO5WWSbbFriTzKxswuWUxvAlJBhsvEW7cm7OPtPw4X/08o
	 9zllOtbOEIWDxsStCdK/o7i+bA+WqdMyDeQAOvpyhhqlxoMTw+BmW2afwpMFrRQfWS
	 3/pHyyeU3ozkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heyang Tan <thy15333007817@163.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: nxpwifi: validate monitor RX extra-header length
Date: Mon, 21 Dec 2026 11:57:57 -0500
Message-ID: <20261221171316.1184659-562-sashal@kernel.org>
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

From: Heyang Tan <thy15333007817@163.com>

[ Upstream commit e7c7c4ca5c41c38bcd6bb08ab57f6ce53f4ed0df ]

nxpwifi_recv_packet_to_monif() assumes that rxpd_extra_info fits
between the rxpd header and the start of the 802.11 frame.  It ensures
that rx_pkt_offset is at least sizeof(*rxpd), but the following check
only proves that sizeof(struct ieee80211_hdr) bytes starting at
rx_pkt_offset are present.

If a malformed descriptor sets RXPD_FLAG_EXTRA_HEADER with a
rx_pkt_offset below sizeof(*rxpd) + sizeof(ext), the 32-byte copy from
rxpd + 1 can extend past the descriptor-reported end of the frame.  For
example, when rx_pkt_offset is sizeof(*rxpd), skb->len can be only
sizeof(*rxpd) + sizeof(struct ieee80211_hdr), while the extra-header
copy reads through offset sizeof(*rxpd) + sizeof(ext) - 1.

Reject such descriptors before copying rxpd_extra_info.  A single check
next to the existing flag extraction also covers the HE copy site.

The normal skb allocation has enough slack that the over-read stays
within the allocation, so this is a defensive bounds fix.

Signed-off-by: Heyang Tan <thy15333007817@163.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e7c7c4ca5c41c` to the checked-out Linux v7.3.6 tree.** Its
nxpwifi driver accepts a monitor RX descriptor whose claimed metadata
overlaps the 802.11 frame. That can produce incorrect radiotap
timestamps or channel flags. In the shortest packet the existing checks
accept, the 32-byte metadata copy can also read two bytes past
`skb->len`. The four-line fix applies cleanly, compiles, and uses an
error path that already frees the packet. [Local
parser](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/util.c:590) · [Caller and error
handling](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/sta_rx.c:194)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: nxpwifi` is the subsystem. The verb is
`validate`. The stated intent is to check that the optional RX metadata
fits before the frame starts. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Heyang Tan
<thy15333007817@163.com>` and `Signed-off-by: Jeff Chen
<jeff.chen_1@nxp.com>`. There are no other trailers. |
| 1.3 Body | The author identifies a missing lower bound on
`rx_pkt_offset`, describes the conditional over-read, and says the
normal skb allocation has sufficient slack. The message gives no
affected version, crash trace, or field report. |
| 1.4 Hidden fix | The subject describes the fix directly. The
underlying bug is accepting an inconsistent descriptor and interpreting
frame bytes as receive metadata. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/net/wireless/nxp/nxpwifi/util.c`,
one function, four lines added including a blank line, zero removed. |
| 2.2 Before and after | Previously, the parser checked that the base
descriptor fit before the frame and that an 802.11 header fit after the
offset. It then copied the extension whenever its flag was set. The new
guard returns `-EINVAL` if the flagged extension does not fit before the
frame. It executes before both the initial copy and the later High
Efficiency (HE) copy. |
| 2.3 Mechanism | The local types measure 48 bytes for `struct rxpd`, 32
for `struct rxpd_extra_info`, and 30 for `struct ieee80211_hdr`. The
existing frame-length check therefore leaves a possible two-byte logical
over-read. Even with ample skb data, overlapping the frame makes the
metadata interpretation wrong. |
| 2.4 Quality | Combined with the existing `rx_pkt_offset <= skb->len`
check, the new lower bound proves that the complete extension lies
inside the skb and ends by the frame start. Equality is accepted, the
guard is inactive for unflagged descriptors, and the caller frees a
rejected skb. Regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both copy sites and the original checks trace to
`73b01e57ed3e3`, Jeff Chen’s addition of the IW61x driver. Ancestry
checks place its first mainline release at v7.3 and confirm it is in
local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the introducing commit identified by blame and its subsequent
local file history. |
| 3.3 File history | The two later local `util.c` commits are
`00c786a7581e6` (static-analysis fixes) and `ff9b465ddb95d` (station-
list locking). Neither changed the blamed checks or copies. |
| 3.4 Author | Heyang Tan also authored `93a443bb4e911` and
`5033daff1534a`, two nxpwifi debug-output bounds fixes. `MAINTAINERS`
lists Jeff Chen, the candidate’s committer and second signatory, as
driver maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:19769) |
| 3.5 Prerequisites | The flag, types, variables, and error handling all
exist locally. Comparing local `util.c` to the candidate’s parent showed
differences only in the unrelated debug-output function. The fix stands
alone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v2 by patch ID. It found
v1 on October 29 and v2 on November 1, 2026. Jeff Chen questioned when
the copy could exceed `skb->len` and suggested using the sizes of the
actual objects. V2 addressed both points. The retrieved thread contained
no NAK or stable nomination. [Maintainer
review](https://lore.kernel.org/linux-
wireless/20261030113042.3895883-1-jeff.chen_1@oss.nxp.com/) · [V2 and
author response](https://lore.kernel.org/linux-
wireless/20261101073039.589-1-thy15333007817@163.com/) |
| 4.2 Recipients | `b4 dig -w` listed Jeff Chen, designated reviewer
Francesco Dolcini, Johannes Berg, `linux-wireless`, and `linux-kernel`,
as well as the author. The retrieved review reply was from Chen. |
| 4.3 Bug report | V1 says static analysis found the issue and the
author confirmed it with a KASAN reproducer. The retrieved thread
contains no KASAN trace, independent test result, affected-user count,
or production failure report. [Original
submission](https://lore.kernel.org/linux-
wireless/20261029032957.1422-1-thy15333007817@163.com/) |
| 4.4 Series | Both revisions were single patches. Searches by author,
function, and extra-header terminology returned v1, Chen’s reply, and
v2. No companion patch or later revision appeared. |
| 4.5 Stable discussion | Searches of the stable archive by subject and
by driver plus extra-header terminology returned no matches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | Only `nxpwifi_recv_packet_to_monif()` changes. |
| 5.2 Callers | Its sole local call site is
`nxpwifi_process_sta_rx_packet()`, gated by `enable_net_mon` and packet
type `PKT_TYPE_802DOT11`. The caller’s earlier length checks do not
validate the optional metadata region. [Station RX
path](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/sta_rx.c:166) |
| 5.3 Callees and output | The parser uses extension fields for radiotap
data including timestamp and channel flags, removes the RX descriptor
with `skb_pull()`, makes room with `skb_cow_head()`, prepends radiotap,
and hands the skb to `netif_rx()`. The new rejection occurs before those
operations. [Radiotap construction](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/util.c:633) |
| 5.4 Reachability | SDIO receive or deaggregation, directly or through
the RX workqueue, reaches `nxpwifi_handle_rx_packet()`, then station RX,
then the monitor parser. Userspace can configure monitor operation. The
descriptor comes from the device RX path. I found no evidence that an
unprivileged user can directly choose its offset or flags. [SDIO
dispatch](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/sdio.c:983) · [RX
dispatch](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/txrx.c:18) |
| 5.5 Similar patterns | The second copy is under `format ==
NXPWIFI_RATE_FORMAT_HE && has_ext`, so the same guard covers it.
Searching nxpwifi and the neighboring mwifiex driver found no additional
parser using this extension type or flag. [HE copy](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/util.c:831) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile agrees. Direct inspection confirmed both
unchecked copies in this checkout. |
| 6.2 Application | `git apply --check --verbose` succeeded with a
seven-line offset and no conflict. I applied the exact diff to a
temporary copy of the local driver and compiled the patched `util.o`
against this checkout. No backport adjustment was needed. |
| 6.3 Equivalent fix | Inspection of the parser and caller, local file
history, and a path-limited history search found no equivalent guard in
this tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in the requested classification. The
affected code belongs to the NXP IW61x wireless driver’s monitor receive
path. Its SDIO configuration depends on CFG80211 and MMC. [Driver
Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/Kconfig:12) |
| 7.2 Activity | The latest 20 local driver commits show active
maintenance, including beacon-length validation, RX reorder fixes, and
SDIO error handling. Blame independently establishes the age of this
particular bug. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users capturing monitor traffic with the affected
driver. The current checkout’s saved `.config` disables NXPWIFI and MMC,
so a kernel built with that configuration would not exercise the path. |
| 8.2 Trigger | Monitor reception must be enabled, and the device must
supply an 802.11 RX descriptor claiming an extension with insufficient
space before the frame. Field frequency and unprivileged control of the
descriptor are unverified. |
| 8.3 Severity | **LOW for demonstrated operational impact.** Code
inspection establishes incorrect capture metadata and a source-level
copy extending up to two bytes beyond logical packet data. The SDIO path
allocates aligned buffers and trims packets to their logical length,
consistent with the author’s account of normal allocation slack. I found
no demonstrated crash, disclosure, or corruption of kernel memory. [RX
allocation](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/util.c:1122) |
| 8.4 Trade-off | The benefit is specific: malformed input is discarded
before it can produce a misleading capture record. The cost is one
guarded comparison, with existing ownership and cleanup rules. That
favors backporting even with limited field-impact evidence. |

### Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for inclusion is the demonstrably incorrect
parser bound, its presence in v7.3.6, maintainer review, and clean
application and compilation. The limiting evidence is the narrow
monitor-only path, normal allocation slack, and lack of a field report.
The outstanding questions concern frequency and runtime consequences.
Neither is needed to establish the parsing error.

**9.2 Record:** I applied the six requested criteria using the
checkout’s stable rules, which also allow concrete correctness problems
below crash severity. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | The bounds follow from
the local types. The patched object built, and five compile-time
boundary checks passed. Hardware runtime testing remains unverified. |
| 2. Fixes a real user-affecting bug | **PASS** | The monitor output
path consumes frame bytes as radiotap metadata when the regions overlap.
|
| 3. Important enough for stable | **PASS** | A concrete packet-boundary
violation affects capture correctness. This judgment does not depend on
a security or crash claim. |
| 4. Small and contained | **PASS** | Four added lines in one driver
function. |
| 5. No new feature or API | **PASS** | The sole change rejects an
inconsistent descriptor through an existing error return. |
| 6. Applies to this tree | **PASS** | The exact upstream diff applied
and the changed translation unit compiled against v7.3.6. |

**9.3 Record:** No exception category is needed. This is a receive-
parser bounds fix.

**9.4 Record:** The technical merits support inclusion in this checkout.
The guard enforces the layout the parser already assumes, covers both
copies, and has a verified cleanup path.

### Verification

- **Phase 1** — Matched the subject in path-limited git history. `git
  show` confirmed the full message, author, committer, and both
  trailers.
- **Phase 2** — Read the full function, diff, and type definitions. `git
  show --numstat` confirmed `+4/−0`. Kernel compile-time assertions
  verified the 48-, 32-, and 30-byte sizes. Five assertions using the
  patch’s predicate checked the flag-clear case and the lower, exact,
  and above-boundary cases.
- **Phase 3** — Blamed both copy sites, inspected the introducing
  commit, ran release-tag and `HEAD` ancestry checks, and searched path-
  limited file and author histories. Checked roles in `MAINTAINERS`.
- **Phase 4** — Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read all three archived messages. Direct web opens and GET
  searches failed, but the thread mbox and lore’s POST search interface
  succeeded. The stable archive explicitly returned “No results found”
  for both queries.
- **Phase 5** — With no semcode tool available, used `git grep` and
  direct reads of SDIO, RX workqueue, dispatch, station RX, monitor
  configuration, and radiotap code. These established the caller, gates,
  packet ownership, and both copy sites.
- **Phase 6** — Checked `git describe`, the Makefile, local source,
  candidate ancestry, parent diff, and local history. Dry-ran and
  applied the diff, built `util.o` in a temporary directory, and
  confirmed the resulting object contains the changed function. The
  tracked driver files remained clean.
- **Phase 7** — Read the driver Kconfig, maintainer entry, and the
  latest 20 path-limited driver commits.
- **Phase 8** — Checked the saved configuration, RX buffer allocation
  and trimming, descriptor fields consumed, and monitor delivery.
  **Unverified:** hardware runtime behavior, field frequency, direct
  unprivileged control, and production crash or disclosure. The KASAN
  result is the author’s report.
- **Phase 9** — Compared the verified scope, failure mode, test
  coverage, and apply result with the local stable rules. The decision
  rests on capture correctness and the bounded change.

**YES**

 drivers/net/wireless/nxp/nxpwifi/util.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/util.c b/drivers/net/wireless/nxp/nxpwifi/util.c
index cf94fba22f791..7dd122f3c7f58 100644
--- a/drivers/net/wireless/nxp/nxpwifi/util.c
+++ b/drivers/net/wireless/nxp/nxpwifi/util.c
@@ -623,6 +623,10 @@ int nxpwifi_recv_packet_to_monif(struct nxpwifi_private *priv,
 
 	has_ext = rxpd->flags & RXPD_FLAG_EXTRA_HEADER;
 
+	if (has_ext &&
+	    rx_pkt_offset < sizeof(*rxpd) + sizeof(ext))
+		return -EINVAL;
+
 	if (has_ext)
 		memcpy((void *)&ext, (void *)(rxpd + 1), sizeof(ext));
 
-- 
2.53.0

