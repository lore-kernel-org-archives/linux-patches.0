Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874800;
	b=LX+u2EFbNBfpRN0ztCrCRPPQp+gC+Sz1N0c7kXRcHctqiGFySa/ooP11eREsEZ+C/y1v
	 F0XkDJfRIFToAb3wLCtjHyq1DaXU3Cr80xpyL+owihxPikT8krxfpvFCP9ulxb4EkNyRi
	 VUPlF1vfrLU2vnJil0XofuKFPnWSdaSAiJQk19j+9ngHT+yH/ljLMhX4IZIAsLSNhBDaM
	 H9lqIwZsGAJYSeHXzBE+aanC+6jBKf6LsPndRUG0ANrAhHXo56YiVwJl48opIap8PERQK
	 BAxUmmPyYE3usjlEIJZRhCxWfjpyPY3UqJoE4Y8IxQ1B1UkS4swJHcuAddjj1FDFqqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Jc8YMOJ8AgiCNoCJqcdLKby12pjw8/laGpF7oiyE43E=;
	b=DqL0VgrT0OryCDkDZmVDmbMqcCuQZ+/vsTVVr9hoza6wqiv/jeusq4ZOvU7ZCNhsce9B
	 TzHyCMW2RL1cE5s4ADttvtJhfUEVsxzCXTrgSCCAbAYmtVBM81awzLCrPTmNrWRZo9qEc
	 wnhkwv52C/wRhSeyBOSaU3zw4b6Fqt/VG5o4Acv+FiqGRt4Yf8BHwAu8cn1277aFfRFcp
	 CRt82a/Sry0e3VZwY11r0PX1SOWdHrwhlflqxETNkdC88/KYMKkVSwiqfUL3Hh6aTQZvg
	 rJPh8pfEOw7a4FuQ4cgI1FZDCYucoNqpro4mSmP5cJ6k4iUI9IzcmsdQDjBeRrcNo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl64kKuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFA760BAC15;
	Mon, 21 Dec 2026 17:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl64kKuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3DB1F000E7;
	Mon, 21 Dec 2026 17:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874800;
	bh=Jc8YMOJ8AgiCNoCJqcdLKby12pjw8/laGpF7oiyE43E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dl64kKuBz02iXdJaOUeWnmvW9e8yOxJm5iV31aGNIRK7VVApDMMyTlNqt2gJzobGc
	 BJv10azm9+3mXx4V+yfF1GLM7vpjGgt0HsqWuRFOmFxp0682tPw4mPRwqjQXDUGFB+
	 JATNgtvIVogPK0+o3DvEkqBzdH09MJTjFTmyWydnXJMFHhTXUn2R2qQLcjZDKyrRgQ
	 4dWTfuXnQm3C4j349ugCciBAByWCpiKC1yN8iDPgoJ2rg4mkjIoyzNyU6pS4HoYJ0X
	 ZuTGQIt99+Jx5taiR1GeZoiifKL+0jvX69M5qOuS+snE7DizbjNj0omZheM2kTALWe
	 hxDczASsmAjcA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211: don't read runt headers in injection
Date: Mon, 21 Dec 2026 12:03:02 -0500
Message-ID: <20261221171316.1184659-867-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit a5f361bc57aed2beb44580474fbe05c610df32a5 ]

For injection we only check the header is in the skb
head, but e.g. ACK/CTS are really short, and we then
try to use A2 anyway. Require A1 (no S1G extension
frames) and use A2 only when present.

Assisted-by: LLM
Link: https://patch.msgid.link/20261005224950.0f3c3e88abde.I03477f2444a9f2cb2888d00320ac7c4504f150a3@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a5f361bc57ae` to the checked-out Linux v7.3.6 tree**
(`1a0388846138`). Its monitor transmit path can compare a six-byte
transmitter address that an ACK or CTS frame does not contain. The patch
preserves those frames, skips the invalid comparison, and requires
enough linear data for the first address. Both hunks apply cleanly. The
patched source compiled, and an isolated test of the two guards passed
8,060,928 cases.

### Phase 1 — Commit message

- **1.1 Record:** `wifi: mac80211`; action “don't read”; intent is to
  prevent address reads beyond short injected headers.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Johannes Berg <johannes.berg@intel.com>`, and the `Link:` to
  the [original submission](https://patch.msgid.link/20261005224950.0f3c
  3e88abde.I03477f2444a9f2cb2888d00320ac7c4504f150a3@changeid). There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`,
  or stable `Cc` trailers.
- **1.3 Record:** The author identifies a mismatch between checking the
  frame’s computed header length and subsequently assuming a second
  address exists. ACK and CTS are the stated examples. The message gives
  no affected release, crash trace, or observed user symptom.
- **1.4 Record:** This is an explicit bounds fix. The invalid read is
  identifiable directly from the comparison and the header layout.

### Phase 2 — Diff

- **2.1 Record:** One file, `net/mac80211/tx.c`, with 5 insertions and 2
  deletions in `ieee80211_monitor_start_xmit()`. Both hunks affect
  monitor transmission. [Local function](/home/sasha/linux-
  cve/net/mac80211/tx.c:2427)
- **2.2 Record:** The first hunk changes the minimum linear data after
  radiotap from `hdrlen` to `max(hdrlen, end of addr1)`. A shortfall
  takes the existing skb drop path. The second hunk permits the
  interface-address comparison only when `hdrlen` reaches the end of
  `addr2`.
- **2.3 Record:** A1 ends at byte 10 and A2 at byte 16.
  `ieee80211_hdrlen()` returns 10 for ACK/CTS and 4 for extension
  frames. The old comparison reads six bytes beyond an ACK/CTS header.
  The new A2 guard uses the header length, so trailing bytes cannot be
  mistaken for a transmitter address. [Header layout](/home/sasha/linux-
  cve/include/linux/ieee80211.h:297) · [Header-length
  calculation](/home/sasha/linux-cve/net/wireless/util.c:506) · [Address
  comparison](/home/sasha/linux-cve/include/linux/etherdevice.h:381)
- **2.4 Record:** The two checks address different requirements. A1
  needs accessible linear bytes, while the A2 lookup needs a field that
  belongs to the header. A complete ACK/CTS passes the first check and
  skips the lookup. The patch adds no lock, allocation, or API. One
  scope detail matters: it imposes a 10-byte linear minimum on extension
  frames, without categorically rejecting every extension frame.

### Phase 3 — Git history

- **3.1 Record:** Blame through the function move traced the unguarded
  A2 comparison to `25d834e16294`, first released in v2.6.28.
  `5d9cf4a5d7d4` moved it into the current callback, and `b203ca39126b`
  changed the comparison helper. The four-byte extension-header case
  came from `1d47f1198d58`, first released in v5.10. Both lines of
  history are present in this checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. The introducing
  changes above were verified from their diffs and release ancestry.
- **3.3 Record:** Local commit `6f63e919fe1e` changed the validation
  from total skb length to linear head length. It still accepts a
  complete 10-byte ACK/CTS before the unconditional A2 comparison.
  Nearby changes `a9da56f46b23` and `4755b3876cba` address radiotap
  iterator initialization and injected rates.
- **3.4 Record:** Johannes Berg is the listed mac80211 maintainer. His
  nearby commits include the iterator and rate fixes. The candidate
  carries his sign-off. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:15662)
- **3.5 Record:** The candidate has no missing prerequisite here. A
  later upstream change, `339564c7ac50`, rechecks the header *after*
  radiotap FCS removal. That addresses a separate point at which the skb
  can become shorter. Its additional check is absent locally and does
  not protect the earlier A2 comparison.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to **09/10**,
  posted October 5, 2026. Its revision search found v1 only. The
  recovered thread contained the cover letter and ten patches, with no
  review reply, objection, or stable nomination. [Patch
  thread](https://lore.kernel.org/linux-wireless/20261005224950.0f3c3e88
  abde.I03477f2444a9f2cb2888d00320ac7c4504f150a3@changeid/T/)
- **4.2 Record:** `b4 dig -w` listed `linux-wireless@vger.kernel.org`
  and Berg’s posting and Intel addresses. The appropriate list received
  the patch. The thread supplies no independent review or test
  endorsement.
- **4.3 Record:** The cover letter attributes the series to private
  Sashiko reports. The candidate links to its submission. I found no
  public candidate-specific crash report, sanitizer result, or affected-
  user count in the recovered material. [Series cover
  letter](https://lore.kernel.org/linux-
  wireless/20261005204950.2303430-12-johannes@sipsolutions.net/)
- **4.4 Record:** The series covers several independent defects,
  including radiotap parsing, rate validation, and beacon allocation.
  Applying and compiling 09/10 alone on the local source verified its
  standalone applicability.
- **4.5 Record:** The archive search for the candidate wording surfaced
  the wireless series and upstream pull traffic. Direct stable-archive
  access returned HTTP 403, and the exact stable-list query through b4
  returned HTTP 404. Stable-specific nomination or objection outside the
  recovered thread remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** `ieee80211_monitor_start_xmit()` is the only modified
  function.
- **5.2 Record:** Its registered caller is the network-device transmit
  operation. mac80211 installs `ieee80211_monitorif_ops` for
  `NL80211_IFTYPE_MONITOR`. This is a transmit callback on a running
  monitor interface. [Callback registration](/home/sasha/linux-
  cve/net/mac80211/iface.c:1008) · [Interface setup](/home/sasha/linux-
  cve/net/mac80211/iface.c:1986)
- **5.3 Record:** The callback validates radiotap, computes the 802.11
  header length, and uses `ether_addr_equal()` to select a local
  interface. It subsequently performs channel checks, parses radiotap,
  and calls `ieee80211_xmit()`. Transmit preparation uses A1 for station
  and multicast handling. [Interface lookup](/home/sasha/linux-
  cve/net/mac80211/tx.c:2502) · [Downstream A1 use](/home/sasha/linux-
  cve/net/mac80211/tx.c:1292)
- **5.4 Record:** Monitor injection is a documented userspace operation.
  The packet-socket send path reaches device transmission and its
  `ndo_start_xmit` callback. Creating that socket requires `CAP_NET_RAW`
  in the user namespace governing the network namespace. [Injection
  documentation](/home/sasha/linux-
  cve/Documentation/networking/mac80211-injection.rst:7) · [Packet-
  socket capability check](/home/sasha/linux-
  cve/net/packet/af_packet.c:3404)
- **5.5 Record:** `ieee80211_tx()` and `ieee80211_get_hdrlen_from_skb()`
  already enforce a 10-byte total-length minimum elsewhere. The monitor
  queue selector also checks the computed header length, but does not
  perform this A2 interface lookup. None supplies the missing guard at
  the comparison. [TX minimum](/home/sasha/linux-
  cve/net/mac80211/tx.c:2013) · [Wireless helper](/home/sasha/linux-
  cve/net/wireless/util.c:552) · [Monitor queue
  selector](/home/sasha/linux-cve/net/mac80211/iface.c:980)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, consistent with
  the Makefile. The reviewed source matches `HEAD`. It contains both the
  header-length-only check and the unconditional A2 comparison. [Length
  check](/home/sasha/linux-cve/net/mac80211/tx.c:2474) ·
  [Comparison](/home/sasha/linux-cve/net/mac80211/tx.c:2508)
- **6.2 Record:** Both working-tree and index `git apply --check`
  passed. An isolated copy accepted the patch with zero fuzz and
  compiled to `tx.o` against the checkout’s configured headers. No
  backport adjustment was needed.
- **6.3 Record:** The related linear-head and radiotap fixes are
  present. Inspection of the callback and path-limited history found no
  equivalent guard. The later post-FCS recheck is also absent.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT.** mac80211 is the hardware-independent
  802.11 stack. The affected operation is specific to monitor
  transmission. This checkout’s configuration enables mac80211,
  cfg80211, and packet sockets. [mac80211 Kconfig](/home/sasha/linux-
  cve/net/mac80211/Kconfig:2)
- **7.2 Record:** The latest 20 local mac80211 commits show active
  maintenance across injection, encryption, beacon handling, and TX
  scheduling. The blame history independently establishes the age of
  this particular defect.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of mac80211 monitor
  injection. The A2 comparison is reached when the interface scan
  encounters a running interface other than monitor or AP-VLAN.
- **8.2 Record:** A valid short control header suffices for the field
  mismatch. Timing is immaterial. The verified userspace route requires
  access to a packet socket; creating one is capability-gated. How often
  users encounter the defect in practice is unknown.
- **8.3 Record:** **HIGH for the kernel bounds violation.** The
  established failure is a kernel read outside the declared frame
  header, potentially beyond the linear packet data, during interface
  selection. Allocation-boundary crossing, panic, disclosure, and
  privilege escalation were not demonstrated.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch removes a concrete invalid read while retaining
  valid one-address control frames. Headers containing both addresses
  retain their interface lookup. The change uses the existing drop path,
  and its boundary behavior passed isolated testing.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified local
  read, documented reachability, long history, clean application,
  successful compile, and boundary tests. The limits are restricted
  exposure, no independent runtime report, and no live-radio test. The
  separate FCS issue limits what this candidate fixes. None of those
  limitations undermines the demonstrated A2 defect.
- **9.2 Record:** The six requested criteria are assessed below. The
  candidate is also an ancestor of the locally available upstream
  mainline ref. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The guards match the verified
field offsets. The patched object compiled and the isolated predicate
tests passed. |
| Fixes a real user-reachable bug | PASS | The documented monitor TX
path compares an absent A2 on short control headers. |
| Important issue | PASS | Kernel packet-bounds violation in a reachable
transmit operation. |
| Small and contained | PASS | One function, one file, +5/−2. |
| No new feature or API | PASS | Two validation conditions using
existing primitives. |
| Applies to this tree | PASS | Both apply checks and the isolated
patched build succeeded. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  direct bug fix.
- **9.4 Record:** Backport the candidate on its own technical merits to
  v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the exact subject in path-limited upstream history and
read the commit object. The subject, body, trailers, and author match
the supplied candidate. Local `master` did not contain the match;
`origin/master` and `v7.4-rc1` resolved the same object. |
| 2 | Inspected `git show --numstat -p`, both hunks, the complete
callback, `struct ieee80211_hdr`, `ETH_ALEN`, `offsetofend`,
`skb_headlen()`, `ieee80211_hdrlen()`, and `ether_addr_equal()`.
Verified the change count, offsets, length values, six-byte comparison,
and drop behavior. |
| 3 | Ran narrow blames in `tx.c` and `util.c`, followed the comparison
through its move and helper conversion, and inspected the original diff.
Release-tag and `HEAD` ancestry checks established the introduction
dates and local presence. Path-limited file, function-name, and author
history identified the iterator, rate, queue, and post-FCS changes.
Checked Berg’s role in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
recovered mbox and cover letter. Direct web reads failed, but b4
recovered the original thread. A supplementary b4 query initially lacked
configuration; the initialized search returned the series and pull
traffic. The exact stable-list lookup remained inconclusive. |
| 5 | Semantic-index tools were unavailable. Used `git grep`, `rg`, and
source reads to verify callback registration, packet-socket transmission
and capability checks, downstream A1 uses, queue selection, and sibling
length guards. Also checked the monitor-injection documentation. |
| 6 | Verified `HEAD`, Makefile version, reviewed-source identity,
working-tree and index applicability, zero-fuzz application, and
compilation in a temporary directory. An isolated harness exercised the
patched predicates with the local header-length function and kernel
field definitions. Its first build lacked the kernel’s anonymous-
structure compiler option. With the configured option, all 65,536 frame-
control values × 41 linear lengths × 3 radiotap lengths passed. The
checkout’s `tx.c` still matched `HEAD` afterward. Initial sandbox
launches failed from `/tmp` inode exhaustion; the repository checks were
rerun successfully. |
| 7 | Read Kconfig, `.config`, the subsystem maintainer entry, and the
latest 20 path-limited subsystem commits to establish scope, enabled
configuration, and activity. |
| 8 | Checked the loop filters, packet-socket permission gate, short-
header cases, and interface assignment against the local code. These
establish conditional reachability and the invalid read. Live failure
frequency and consequences beyond that read remain unverified. |
| 9 | Read this checkout’s stable rules, verified upstream ancestry, and
assessed the six criteria against the local source, apply checks,
compile, and predicate tests. |

**YES**

 net/mac80211/tx.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 65b4cb501ebce..0b04e66122ece 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -2478,7 +2478,9 @@ netdev_tx_t ieee80211_monitor_start_xmit(struct sk_buff *skb,
 	hdr = (struct ieee80211_hdr *)(skb->data + len_rthdr);
 	hdrlen = ieee80211_hdrlen(hdr->frame_control);
 
-	if (skb_headlen(skb) < len_rthdr + hdrlen)
+	if (skb_headlen(skb) < len_rthdr +
+			       max_t(int, hdrlen,
+				     offsetofend(struct ieee80211_hdr, addr1)))
 		goto fail;
 
 	/*
@@ -2512,7 +2514,8 @@ netdev_tx_t ieee80211_monitor_start_xmit(struct sk_buff *skb,
 		if (tmp_sdata->vif.type == NL80211_IFTYPE_MONITOR ||
 		    tmp_sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
 			continue;
-		if (ether_addr_equal(tmp_sdata->vif.addr, hdr->addr2)) {
+		if (hdrlen >= offsetofend(struct ieee80211_hdr, addr2) &&
+		    ether_addr_equal(tmp_sdata->vif.addr, hdr->addr2)) {
 			sdata = tmp_sdata;
 			break;
 		}
-- 
2.53.0

