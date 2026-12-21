Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875045;
	b=QeoCOR7lXqIkzeM4rCxSHTFPgH7WXxyh5r6YOrifHd2MfxUP426Ukpw+YDQi/fZ/Duck
	 RDSlcy48Ebdhpeg+qYHviEkeAxoPd/zXXZMKkPElhrBub6yC1Dk5RlId7tQZhoj2vTwjG
	 ZMioHxxJjMkLSyY6S6zPwGAgRO/P7pubQ3ibM/BZRqWgw0PPNkEMBAR9W84bjLErqxY2k
	 aQz4uXkXcW4HFtKxJPozDuNmMO5hv5+EGfi6pG7ZLo5DXULkS2b5rMcS2goxiDdiY5gG5
	 7PXHp5anfADNxyfVGsr3/DnWSxsoyi4PP56qGlK2goSRpqI5651ipCPqI92WeYBE3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7J7lUVDOlGRC9HFCW8uqgwKKjLplhGLigvGqgJn6mjw=;
	b=mq/jKynw9Dmu1vXY31vpCw4aHb0dwDDRt5CjlM8jKkne/Urc1cGmuNtsODNaIns6Tspp
	 baIAE2vhjqMpl6v0vX7775+A0gCkCMZ8/WwfClPujFfdlUzc/HoxTA65LVjP+UUsmQuwz
	 eaa4z/XSZax5gtwa+TVGboGiIO29ezRreDxhiirZtaLDNa2oQ6HemCMDAnI/+F2MfcPCb
	 KiROtT+tD4+IMJQ09gDNmtLQXpH3EWdDe51s7HGNswfrqi7VMlla9VOPwrhyjRTg5Lk77
	 ybVrNxjHUDwRpLFSxSro0erp0cGKpcuHguHof2I/OdqIIAgs5Y8xtSodqNhrQqMbLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf4juVXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC4060C9801;
	Mon, 21 Dec 2026 17:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf4juVXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07681F000DA;
	Mon, 21 Dec 2026 17:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875045;
	bh=7J7lUVDOlGRC9HFCW8uqgwKKjLplhGLigvGqgJn6mjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mf4juVXEcAneA2MEKWZhR7wtKxWnpwPRyubsl9oZ+rUwTNpb3iEZaZdCF80d+4+Os
	 hQtHDevqN2IXmDCWMmXyU6r9NJx/IeCd00nMbnOhsUm3xUJXA8dBiw27+/6uw63Kxj
	 izwHotIb2WLinyIWf7GfCxK5M04DzhXeCO0ZPFmD2o3/6T/0bfjBPh0pivK8U/0scB
	 QO6AsyJVJzXQk31dQQlJhxs9o9sCdCLxsU0lCW/v5WsDMR0fxH2zRojWNzcMTjlq8c
	 yugucdF6dSYyP4ex1dtz9j/SD4yVX0C54a0dfkwC1a67P/Lvl9nlE+gl3pbnEteIpa
	 THSqm+NgW80DA==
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mac80211: fix TDLS setup frame length check
Date: Mon, 21 Dec 2026 12:05:24 -0500
Message-ID: <20261221171316.1184659-1009-sashal@kernel.org>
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

[ Upstream commit 2f4bb025e9475e0f9f0b5c29127eccade418b141 ]

If TDLS setup packets are created by AF_PACKET or so, then
the payload may not be present. Since we only care about
those mac80211 generated (which are linear), just replace
the skb->len check with a skb_headlen() check to avoid any
out-of-bounds accesses.

Assisted-by: LLM
Link: https://patch.msgid.link/20261005224950.c3cf023d5191.Id537db8aca13e6df999938a3bc4cc6ce2a28f733@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2f4bb025e947` to the checked-out v7.3.6 tree.** Its TDLS
classifier reads `skb->data[14]` after checking total packet length. A
fragmented packet can pass that check with only the 14-byte Ethernet
header in its linear head. The one-line fix checks the storage used by
the read. It applies without edits, the patched transmit file compiles,
and all six focused classifier tests passed. [Local
classifier](/home/sasha/linux-cve/net/mac80211/tx.c:2601) · [Socket-
buffer length definition](/home/sasha/linux-
cve/include/linux/skbuff.h:2515)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: mac80211`. Action `fix`. The stated
intent is to correct the TDLS setup-frame length check. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>` · `Link:` [original submission](https://patch
.msgid.link/20261005224950.c3cf023d5191.Id537db8aca13e6df999938a3bc4cc6c
e2a28f733@changeid). These are the complete trailers. |
| 1.3 Body | The author identifies AF_PACKET as a possible source of
frames whose payload is outside the linear head. mac80211 generates its
own setup frames linearly. The stated failure is an out-of-bounds
access. The message gives no affected version, crash trace, or observed
user symptom. |
| 1.4 Hidden fix | The subject and body explicitly identify a bounds-
check bug. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `net/mac80211/tx.c`, one insertion and one
deletion. The only modified function is `ieee80211_is_tdls_setup()`. |
| 2.2 Before and after | The old predicate accepts `skb->len > 14` as
permission to inspect byte 14. The new predicate requires
`skb_headlen(skb) > 14`. C short-circuit evaluation skips the read when
the head ends at the Ethernet header. This runs during transmit
classification. |
| 2.3 Mechanism | A buffer-bounds error. `skb_headlen()` is `skb->len -
skb->data_len`. Bytes in fragments count toward `skb->len`, but direct
indexing through `skb->data` addresses the linear head. |
| 2.4 Quality | The comparison is exact for zero-based offset 14. A
fragmented frame still qualifies if its marker is in the head. The patch
adds no copy, allocation, lock, or API. mac80211’s own encapsulated TDLS
constructor appends the marker linearly. [TDLS frame
construction](/home/sasha/linux-cve/net/mac80211/tdls.c:803) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame assigns the current helper to `97ffe75791b3e`, which
factored it out for v4.1. Following the expression through that refactor
and `9deba04d0f0b4` identifies the actual origin as `941c93cd03985`,
*mac80211: data path modification for TDLS peers*. It introduced both
the total-length check and the byte-14 read. Ancestry places it in
v3.2-rc1 and v3.2, after v3.1, and confirms it is in local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. The
introducing commit above was verified from its diff and ancestry. |
| 3.3 File history | The recent local `tx.c` history includes radiotap
validation and encapsulation-offload fixes. The adjacent upstream patch,
`a5f361bc57aed`, changes monitor injection in a different function. |
| 3.4 Author | `MAINTAINERS` names Johannes Berg as mac80211 maintainer.
The author-filtered history also shows his nearby transmit fixes,
including radiotap validation and injected-rate bounds. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 3.5 Prerequisites | The candidate references no prerequisite. The
existing local helper and `skb_headlen()` are sufficient. Applying and
compiling this patch in isolation verified that conclusion. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the commit by patch ID
to `[PATCH 10/10]` on October 5, 2026. `b4 dig -a` found v1 only. The
downloaded thread contained the cover letter and ten patches, with no
review reply, objection, or stable nomination for this patch. [Original
submission](https://patch.msgid.link/20261005224950.c3cf023d5191.Id537db
8aca13e6df999938a3bc4cc6ce2a28f733@changeid) |
| 4.2 Recipients | `b4 dig -w` identified `linux-
wireless@vger.kernel.org` and Johannes Berg at his submission and sign-
off addresses. There is no independent `Reviewed-by:` or `Tested-by:`
trailer. |
| 4.3 Bug report | The cover letter says the series arose from private
Sashiko reports. The public thread gives the mechanism but no user count
or crash report. A wireless-archive search found the same series. [Cover
letter](https://lore.kernel.org/linux-
wireless/20261005204950.2303430-12-johannes@sipsolutions.net/) |
| 4.4 Series | The other nine submissions address separate issues,
including monitor injection, beacon allocation, and mesh accounting.
Patch 10 applies independently. [Archived series](https://lore-
kernel.gnuweeb.org/linux-wireless/20261005224950.3fdb8d0ff377.I851e79ac6
25c4926e211642ee7a7e458728b0ad3%40changeid/T/) |
| 4.5 Stable discussion | A stable-list search for the helper and
replacement returned release threads. The exact-subject query returned
HTTP 404. I could not verify a separate stable-specific technical
discussion and gave this search no weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `ieee80211_is_tdls_setup()` is the sole
modified function. |
| 5.2 Callers | Its sole direct caller is `ieee80211_lookup_ra_sta()`.
The lookup has five call sites in local `tx.c` covering ordinary
transmit, 802.3 offload transmit, data-template construction, pending
offload transmit, and control-port transmit. The lookup invokes the
classifier only on its TDLS station branch. [Direct
caller](/home/sasha/linux-cve/net/mac80211/tx.c:2661) |
| 5.3 Callees and result | The new predicate calls only the inline
length accessor. If classification fails for a TDLS peer awaiting
authorization, the lookup returns `-EINVAL`. The ordinary transmit
caller then takes its frame-disposal path. [Transmit
lookup](/home/sasha/linux-cve/net/mac80211/tx.c:4530) |
| 5.4 Reachability | Source inspection connects packet-socket transmit
through netdevice dispatch to `ieee80211_subif_start_xmit()`, its
internal transmit function, and station lookup. The packet-socket path
can keep the link header linear and account for the remainder as
fragments. Creating that socket requires `CAP_NET_RAW` in the user
namespace governing the network namespace. [Packet
transmit](/home/sasha/linux-cve/net/packet/af_packet.c:274) ·
[Capability check](/home/sasha/linux-cve/net/packet/af_packet.c:3412) ·
[mac80211 netdevice dispatch](/home/sasha/linux-
cve/net/mac80211/iface.c:974) |
| 5.5 Similar patterns | Nearby radiotap parsing already uses
`skb_headlen()` before direct header reads. A search of `tx.c` found one
`skb->data[14]` access, in this classifier. [Nearby head-length
checks](/home/sasha/linux-cve/net/mac80211/tx.c:2468) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and bug presence | `HEAD` is `1a0388846138e`, exactly
tagged `v7.3.6`. The Makefile agrees. The checked-out source still has
`skb->len > 14` immediately before the direct read.
[Makefile](/home/sasha/linux-cve/Makefile:2) · [Affected
line](/home/sasha/linux-cve/net/mac80211/tx.c:2606) |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a three-line offset. The same diff applied to an isolated copy of the
`HEAD` file, and the complete patched `tx.c` compiled against the
checkout’s configured headers. No backport adjustment was needed. |
| 6.3 Equivalent fix | The local predicate retains the faulty condition.
Recent file history and a path-limited TDLS history search found no
equivalent protection for this read. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** mac80211 provides the shared software
802.11 networking stack. This particular branch serves TDLS-capable
station interfaces. [Kconfig](/home/sasha/linux-
cve/net/mac80211/Kconfig:2) |
| 7.2 Activity | The latest 20 local mac80211 commits include transmit,
encryption, beacon, and mesh fixes. The subsystem is active, while blame
establishes that this particular comparison is longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of mac80211 station interfaces with TDLS
support. The local configuration enables both mac80211 and packet
sockets. |
| 8.2 Trigger | The lookup must find a TDLS peer awaiting authorization,
and the classifier must see a TDLS EtherType with the marker outside the
linear head. This is a packet-layout condition. The inspected AF_PACKET
entry requires the capability described in Phase 5. Field frequency is
unverified. |
| 8.3 Failure and severity | **HIGH for memory safety.** The predicate
can use a byte beyond the valid linear packet data to decide whether a
frame qualifies for the setup exception. The evidence establishes the
invalid read. It does not establish a kernel crash, disclosure, or
privilege escalation. |
| 8.4 Trade-off | **High benefit for the affected path, low regression
risk.** The fix removes an invalid kernel read. The behavior change is
confined to frames whose marker cannot be read directly. Source
inspection and boundary tests confirm that an accessible marker is still
recognized. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the faulty guard in this
exact tree, a verified transmit path, a one-line correction, clean
application, successful compilation, and six passing classifier tests.
The limits are narrow exposure, no independent test trailer, and no
verified field incident or hardware test. None affects the demonstrated
mismatch between the guard and the read.

**9.2 Record:** The six requested stable criteria give the following
results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The guard now measures the
indexed storage. The patched file compiled and six isolated classifier
cases passed. |
| Fixes a real user-reachable bug | PASS | Packet-socket transmit can
supply a fragmented buffer to the affected classifier. |
| Important issue | PASS | Prevents a kernel read outside valid linear
packet data. |
| Small and contained | PASS | One expression in one function, +1/−1. |
| No new feature or API | PASS | Uses an existing inline accessor and
preserves the function signature. |
| Applies to this checkout | PASS | Exact upstream diff applied and
compiled on v7.3.6. |

**9.3 Record:** No exception category is needed. This qualifies as a
direct memory-safety fix.

**9.4 Record:** The technical evidence supports backporting the upstream
change as written to this checkout.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Resolved the exact subject in path-limited Git history. `git show`
verified author, message, all three trailers, and the supplied diff’s
blob IDs. |
| 2 | `git show --numstat` and the full hunk verified +1/−1. Read
`skb_headlen()`, the classifier, and the TDLS constructor to verify the
bounds and the generated-frame behavior. |
| 3 | Ran line-limited blame on the current helper and its earlier
inline forms. Inspected the introducing and refactoring diffs, checked
release and `HEAD` ancestry, reviewed file and author history, and
checked `MAINTAINERS`. The candidate is also an ancestor of the local
upstream `origin/master` ref. |
| 4 | Ran `b4 dig` in match, revision, recipient, and mbox modes. Read
the cover letter and series. Direct web access to lore failed, while
`b4`, a public archive mirror, and a public-inbox wireless query
supplied the thread. The stable-list query limitations are recorded in
4.5. A syzbot search hit contained the SHA in a Git log and supplied no
incident evidence for this fix. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to enumerate the classifier and lookup callers, trace transmit dispatch,
verify packet-fragment accounting and socket permissions, and compare
nearby guards. |
| 6 | Checked the exact tag, commit, Makefile, source against `HEAD`,
local history, and dry-run application. Applied the diff to a temporary
copy and compiled the full patched file. An initial temporary-file
attempt failed because `/tmp` had exhausted its inodes. Workspace
temporary storage succeeded, and the final scoped status check was
clean. |
| 7 | Checked the mac80211 Kconfig and maintainer entry and inspected
the latest 20 path-limited subsystem commits. |
| 8 | Verified interface, peer-state, EtherType, and capability
conditions in source. Ran the patched predicate with local kernel
headers across six cases covering a header-only frame, a marker outside
the head, a fully linear marker, a marker in the head of a fragmented
frame, a different EtherType, and a different marker. All passed after
correcting a compiler annotation in the temporary test harness. |
| 9 | Compared the findings with the checkout’s stable rules. Full-
kernel runtime behavior on hardware, field incidence, and consequences
beyond the invalid read remain unverified and did not drive the
decision. |

**YES**

 net/mac80211/tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 0b04e66122ece..672fc264705df 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -2619,7 +2619,7 @@ static inline bool ieee80211_is_tdls_setup(struct sk_buff *skb)
 	u16 ethertype = (skb->data[12] << 8) | skb->data[13];
 
 	return ethertype == ETH_P_TDLS &&
-	       skb->len > 14 &&
+	       skb_headlen(skb) > 14 &&
 	       skb->data[14] == WLAN_TDLS_SNAP_RFTYPE;
 }
 
-- 
2.53.0

