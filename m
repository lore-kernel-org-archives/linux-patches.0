Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875290;
	b=wnxV/VMuxQQYWM8UEnO7H01KEdTXe+Mq10bU2GoQ5b8OmphcknBHh6lXuL+rgJHlzHFA
	 8a5WQeHSIRdb5zsEutOcFTsw0FD05P0vNJ8sf0RaWZ1mgT+rXbl7qq+wzSLQl0on6euUw
	 oSAGX6pgPu9O/0hRWAQyc2TExf7KHFkQS0adlZjcXkgv5nqt5vF7W8f26fcffoFhy9Pmo
	 2azLZGJjMXgVBsuxhZKV8RdMqWfLdfIEVO87DJPmgIX82iG2OxnvPwTT7C1hyIDFXKaDE
	 pEEnps7wH9XQ+111lGeEMiZ6soQERU7/pOtqvqB1Vrw226hFfTlNOls9AEowwrAEzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FuLvuhxK2XHbSPU5Jjf8ukH8hivXRi8OrQcz1pyxSog=;
	b=pQCn+Bd50ifMAPmkpaYxAUl8zbgNTd8/WNTf+w/azRJf3R5Hc5Jr+WkRaoKQcXcS420h
	 oY0Y/byxgKbv5FILY212TVocGyEpYh5ukML9qYzc6BV7dw5gkHtaOyHA570DxVea6SuO8
	 qJmVrhamFzNA4e0cWWcllGvnR96N/b8kNShyaaRORtM5JfeIx+W4TOk8YNapGBUyyaDdt
	 /1YnOlVAbNaMX34lh7Eci4kZStuSTKoTo88J03u5X7S0TBVJMC/Jd8nusjFPZBKa/hIyy
	 hm25E99eRtZNsdt9D8CxmcXYPj5yvMavp+tMUN+kQ5h7TH+sVckaixTEH8qiUQ5XkNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WUWn3/27";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2705E6074F93;
	Mon, 21 Dec 2026 17:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUWn3/27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7501F000E8;
	Mon, 21 Dec 2026 17:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875290;
	bh=FuLvuhxK2XHbSPU5Jjf8ukH8hivXRi8OrQcz1pyxSog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WUWn3/27mwS9ddlIIiS1E430oUdDnhu9MCpRt3jnSzmNnpJPfz+I8zDe5rtraVlud
	 +4BqtSu60mrPJDLz7G+OH2ZeBAwvTj0pSX6fxgWWd+iqZDqbdBNYDPVb99fgEHy/2G
	 SLWYNZWJRxjk4jjd+NN6OXAe9mFfUNrkMO/AKdK+hsmeDyueefjavnq+egVgZnMeG3
	 NJRYX0BK7E/5k7hd82ZHPOvwmJovn0Usq2e9/vINQeLHCKQjPiqWCZfF1tPAffbk1T
	 ipmOX8+Z2IQAf9dfuXceTrjlMOvuQOJcwHNqq4Y6/FaWM2C05YaKdkvMoDi3GjPeHW
	 O2tN59VLNIkKg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Anton Danilov <littlesmilingcloud@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	yoshfuji@linux-ipv6.org,
	dsahern@kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ip6_gre: let collect_md ip6gretap send from the unspecified address
Date: Mon, 21 Dec 2026 12:07:33 -0500
Message-ID: <20261221171316.1184659-1138-sashal@kernel.org>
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

From: Anton Danilov <littlesmilingcloud@gmail.com>

[ Upstream commit f3f5d7ab19b53b7a93584e5b16d5ec4c2fa9a06b ]

ip6gre_xmit_ipv6() drops an IPv6 packet whose source address equals the
tunnel remote, to avoid a trivial tunneling loop. On a collect_md
ip6gretap device t->parms.raddr is not the exit point: the outer
destination comes from the per-packet tunnel metadata. Such devices are
normally created without a remote, so raddr is ::, and the check never
matches a real tunnel endpoint. It matches every frame sent from the
unspecified address instead.

On an L2 tunnel those frames are regular link traffic. Duplicate Address
Detection sends its Neighbor Solicitations from :: (RFC 4862, section
5.4.2), and MLD reports are sent from :: while an interface has no
link-local address yet (RFC 3590, section 4). Frames bridged into a
collect_md ip6gretap device, e.g. with tc tunnel_key and mirred, are
dropped even though they carry valid metadata, so DAD cannot detect a
duplicate address on the other side of the tunnel.

Skip the check for collect_md devices of type ARPHRD_ETHER. It stays for
L3 ip6gre, where sending a packet with an unspecified source means
forwarding it (RFC 4291, section 2.5.2), and for ip6gretap without
collect_md. ip6erspan does not run this check in collect_md mode either.

Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261005191227.894665-1-littlesmilingcloud@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f3f5d7ab19b5` to the checked-out Linux v7.3.6 tree.** The
tunnel drops valid IPv6 Duplicate Address Detection (DAD) probes before
it reads the metadata that identifies their destination. A host can
therefore miss a duplicate address across the tunnel. The author
demonstrated the packet loss and verified the fix in a VM. The patch
applies cleanly to v7.3.6, and only one combination of tunnel mode,
device type, and address equality changes behavior. [Local transmit
check](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:834) · [Author’s test re
sults](https://lore.kernel.org/netdev/20261005233843.936597-1-
littlesmilingcloud@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ip6_gre`, verb **let**. The stated intent is
to allow metadata-driven `ip6gretap` devices to transmit Ethernet frames
whose inner IPv6 source is `::`. |
| 1.2 Tags | The commit has four trailers, in order. `Signed-off-by:
Anton Danilov <littlesmilingcloud@gmail.com>`, `Reviewed-by: Ido
Schimmel <idosch@nvidia.com>`, `Link: https://patch.msgid.link/202610051
91227.894665-1-littlesmilingcloud@gmail.com`, and `Signed-off-by: Jakub
Kicinski <kuba@kernel.org>`. The original submission had additional
trailers, recorded in Phase 4. |
| 1.3 Body | The loop check compares the inner IPv6 source with the
configured remote. Omitting the remote leaves it at `::`, while the
actual outer destination comes from each packet’s metadata. DAD probes
and early Multicast Listener Discovery (MLD) reports legitimately use
`::`. The body describes silent loss and the resulting DAD failure. It
specifies neither a kernel version nor a crash. |
| 1.4 Hidden fix | “Let … send” describes a protocol correctness fix.
The affected frames are part of normal IPv6 link operation. DAD uses
`::` for solicitations, and MLD uses it for reports when no valid link-
local source is available. The separate rule against forwarding such
packets at Layer 3 explains the device-type restriction. [RFC 4862
§5.4.2](https://www.rfc-editor.org/rfc/rfc4862#section-5.4.2) · [RFC
3590 §4](https://www.rfc-editor.org/rfc/rfc3590#section-4) · [RFC 4291
§2.5.2](https://www.rfc-editor.org/rfc/rfc4291#section-2.5.2) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `net/ipv6/ip6_gre.c`, one hunk, one
function, `ip6gre_xmit_ipv6()`. Six lines added and one removed. Four
added lines are a comment. |
| 2.2 Before and after | Previously, address equality always returned
`-1` on the IPv6 transmit path. The new condition bypasses that
comparison when both `collect_md` and `dev->type == ARPHRD_ETHER` hold.
The frame then proceeds through offload handling and normal
encapsulation. |
| 2.3 Mechanism | A false loop detection causes packet loss.
`__gre6_xmit()` validates the transmit metadata and takes `fl6->daddr`
from `key->u.ipv6.dst`. The configured `raddr` used in the earlier
comparison does not identify the exit point in this mode. [Metadata
transmit path](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:738) |
| 2.4 Quality and risk | I evaluated both predicates for all eight
combinations of metadata mode, Ethernet type, and address equality. Only
the tuple with all three true changes. Metadata validation still runs,
and the downstream tunnel code still rejects a route that sends the
encapsulated packet back to the same device. [Route-loop
check](/home/sasha/linux-cve/net/ipv6/ip6_tunnel.c:1199) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `c12b395a4664` introduced the address comparison, first
released in v3.7. `6712abc168eb` added metadata mode for IPv6 GRE and
GRETAP, first released in v4.16, and retained the comparison. That
second change created the affected combination. Both commits are
ancestors of the local `HEAD`. |
| 3.2 Introducing commit | The committed message has no `Fixes:`
trailer. The original submission identifies `6712abc168eb`. Its diff
confirms that it added per-packet destination selection while leaving
the source comparison ahead of it. |
| 3.3 File history | Two local changes are especially relevant.
`e5f7e211b6aa` adjusted error accounting for MLD/DAD packets **missing**
metadata. `97cc84dad1d7` cached metadata status before transmit for
accurate error accounting. Neither addresses the loss of a frame
carrying valid metadata. |
| 3.4 Author | Path-limited history shows prior IPv6 work by Anton
Danilov, including `3cb8d4b9bfeb` on UDP multicast delivery.
`MAINTAINERS` lists reviewer Ido Schimmel for IPv4/IPv6 and signatory
Jakub Kicinski for general networking. [IPv4/IPv6
maintainers](/home/sasha/linux-cve/MAINTAINERS:19127) |
| 3.5 Dependencies | The patch uses existing fields, an existing device
type, and the existing comparison. The related drop-reason work is
independent. No prerequisite change is needed on this checkout. |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. `-a`
found one standalone v1. Ido Schimmel reviewed it for `net-next` because
he considered the behavior longstanding rather than a regression. He
suggested dropping the explanatory comment if a v2 became necessary. The
retrieved thread contains no technical NAK or reviewer request for
stable. [Original submission](https://lore.kernel.org/netdev/20261005191
227.894665-1-littlesmilingcloud@gmail.com/) · [Maintainer review](https:
//lore.kernel.org/netdev/20261008141420.GA1454005@shredder/) |
| 4.2 Recipients | `b4 dig -w` showed `netdev`, `linux-kernel`,
`stable`, IPv4/IPv6 maintainers David Ahern and Ido Schimmel, general
networking maintainers, and William Tu, author of the metadata-mode
change. Ido supplied the recorded review. |
| 4.3 Bug report and testing | In response to a bot asking whether the
issue had been triggered, Danilov reported a VM test. Five DAD-style
solicitations from `::` produced **five TX errors, five drops, and zero
underlay packets**. Link-local-source controls transmitted. With the
patch, the `::` frames transmitted too. He also verified that native
GRETAP and metadata-mode Layer 3 GRE still rejected their control cases.
He identified this as a development test. Production incidence is
unknown. [Test report](https://lore.kernel.org/netdev/20261005233843.936
597-1-littlesmilingcloud@gmail.com/) |
| 4.4 Related series | The issue surfaced during review of patch
**13/14** in a drop-reason series. The author explicitly split out this
behavior fix. The candidate does not depend on those annotations.
[Related discussion](https://lore.kernel.org/netdev/20261005174649.85323
6-1-littlesmilingcloud@gmail.com/) |
| 4.5 Stable discussion | The original email carried `Fixes:
6712abc168eb`, `Cc: stable@vger.kernel.org`, and `Assisted-by: LLM`.
Stable-list searches by subject and by DAD/`ip6gretap` returned the same
five-message thread. I found the author’s nomination and the reviewer’s
preference for `net-next`, with no separate stable-maintainer assessment
in those results. The recommendation here rests on the measured loss and
local code. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `ip6gre_xmit_ipv6()` is the sole modified
function. |
| 5.2 Callers | `git grep` found one direct caller,
`ip6gre_tunnel_xmit()`, in its `ETH_P_IPV6` branch. Both IPv6 GRE and
GRETAP register this transmit callback. GRETAP uses `ether_setup()`,
which sets `ARPHRD_ETHER`. [Protocol dispatch](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:895) · [GRETAP device setup](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:1889) |
| 5.3 Callees | After the guard, the helper conditionally prepares a
native tunnel, handles offloads, and calls `__gre6_xmit()`. The latter
rejects absent, non-TX, or non-IPv6 metadata before building the GRE
header. On the old guard failure, the caller increments `tx_dropped`,
increments `tx_errors` for valid metadata, and frees the packet.
[Transmit error path](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:914) |
| 5.4 Reachability | In the tested path, TC `tunnel_key` attaches
transmit metadata, `mirred` queues the Ethernet frame to the tunnel
device, and the device transmit callback dispatches it to
`ip6gre_xmit_ipv6()`. Linux’s own DAD worker supplies `in6addr_any` to
`ndisc_send_ns()`, and MLD report construction has the same source
fallback. [TC metadata action](/home/sasha/linux-
cve/net/sched/act_tunnel_key.c:42) · [TC egress
redirect](/home/sasha/linux-cve/net/sched/act_mirred.c:237) · [DAD
sender](/home/sasha/linux-cve/net/ipv6/addrconf.c:4339) · [MLD
sender](/home/sasha/linux-cve/net/ipv6/mcast.c:1829) |
| 5.5 Sibling behavior | `ip6erspan_tunnel_xmit()` already takes its
destination from metadata in `collect_md` mode. Its equivalent source
comparison is confined to the native branch. [ERSPAN transmit
path](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:972) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile agrees. The checked-out file contains the
unconditional guard. Netlink parameter parsing zero-initializes `raddr`
and assigns it only when a remote attribute is supplied. [Local
guard](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:834) · [Parameter
parsing](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:1755) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
upstream diff. The single hunk matched with a three-line offset. No
edits are needed. |
| 6.3 Alternative local fix | The path-limited history and current
function body confirm that the earlier metadata-accounting fixes leave
this drop in place. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — IPv6 networking, specifically the
GRE tunnel driver built by `CONFIG_IPV6_GRE`. The affected population is
operators using metadata-driven Ethernet-over-IPv6 GRE.
[Kconfig](/home/sasha/linux-cve/net/ipv6/Kconfig:210) |
| 7.2 Activity | The latest 20 local `net/ipv6/` history entries include
routing, multicast, fragmentation, and tunnel fixes. The subsystem is
actively maintained. Blame establishes the age of this particular defect
independently. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems carrying IPv6 link traffic across a
`collect_md` `ip6gretap` device with the configured remote omitted.
Hosts on the bridged link experience the loss. |
| 8.2 Trigger | A valid metadata-bearing IPv6 frame arrives with inner
source `::`, matching the omitted remote. The loss is deterministic
under those conditions. Tunnel setup requires `CAP_NET_ADMIN` in the
applicable namespace. Once configured, ordinary host DAD traffic reaches
the path without any privileged action by an application. Deployment
frequency is unknown. [Rtnetlink permission check](/home/sasha/linux-
cve/net/core/rtnetlink.c:7068) |
| 8.3 Severity | **MEDIUM** — silent, repeatable loss of control
traffic. If a DAD solicitation cannot reach a peer that already owns the
address, the sender can complete DAD without learning about that peer.
The VM test measured packet loss and recovery. An actual duplicate
assignment in production was not reported. |
| 8.4 Trade-off | **High benefit for affected links, low regression
risk.** DAD depends on these probes crossing the link. The change is
confined to one predicate, the author tested both boundaries of the
exemption, and the local tree has the downstream metadata and routing
checks. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the measured before-and-
after result, the exact faulty comparison in v7.3.6, maintainer review,
verified control cases, and clean applicability. The counterweights are
the narrow configuration, the absence of a reported production incident,
and the reviewer’s view that this longstanding behavior was not a
regression. I did not build or boot a patched v7.3.6 kernel. The runtime
evidence is the author’s published test.

**9.2 Record:** I applied the requested criteria against the checkout’s
[stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The destination comes from
metadata. The VM test covered the repaired case and both boundaries of
the condition. |
| Fixes a real user-visible bug | PASS | Five valid frames were dropped
before the fix. Transmission succeeded afterward. |
| Important issue | PASS | Losing DAD probes can hide an address
conflict across the link. |
| Small and contained | PASS | One function, one hunk, `+6/−1` including
the comment. |
| No new feature or API | PASS | Only an existing packet-rejection
condition changes. |
| Applies to the local tree | PASS | The exact upstream diff passed `git
apply --check`. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
documentation exception is needed.

**9.4 Record:** The reproduced loss of required link traffic and the
tested scope of the correction justify backporting this commit to
v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and body against `git show
f3f5d7ab19b5`. Verified the four committed trailers and checked the
three cited RFC sections. |
| 2 | Inspected the patch and `--numstat`, read the local transmit and
route-loop paths, and evaluated the old and new guards across eight
input combinations. Exactly one changed. `git show --check` found no
whitespace errors. |
| 3 | Used line-limited blame, inspected both introducing commits, and
checked ancestry against `HEAD` and adjacent release tags. Reviewed
path-limited file, function, and author histories and the applicable
`MAINTAINERS` entries. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`, read the five-message thread,
and retrieved the related drop-reason discussion with `b4 mbox`. Direct
archive requests returned HTTP 403, and `/tmp` inode exhaustion
prevented a temporary mbox. Streaming through `b4` recovered the
messages. After initializing the `b4` search configuration, both stable-
list queries returned the original thread. |
| 5 | Used `git grep` and source inspection to trace TC metadata
attachment, egress redirect, device operations, IPv6 dispatch, drop
accounting, and encapsulation. Checked the DAD and MLD senders and the
ERSPAN sibling implementation. |
| 6 | Checked `git describe HEAD`, the Makefile, current source, and
related local commits. The forward patch dry-run succeeded at a three-
line offset. `git diff HEAD` confirmed the target file was unchanged by
the investigation. |
| 7 | Checked Kconfig, Makefile object selection, maintainer coverage,
and the latest 20 path-limited IPv6 history entries. |
| 8 | Checked rtnetlink permissions, kernel-generated DAD traffic, the
reported packet counters, and the control tests. Production prevalence,
a production address collision, and a local runtime rerun remain
unverified. |
| 9 | Read the checkout’s stable rules, verified the candidate in
mainline history, and assessed the six criteria against the local
implementation and published test. |

**YES**

 net/ipv6/ip6_gre.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 6747b43a2e697..b68afe534fadf 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -831,7 +831,12 @@ static inline int ip6gre_xmit_ipv6(struct sk_buff *skb, struct net_device *dev)
 	__u32 mtu;
 	int err;
 
-	if (ipv6_addr_equal(&t->parms.raddr, &ipv6h->saddr))
+	/* The outer destination of a collect_md tunnel comes from the
+	 * metadata, so raddr is not its exit point, and hosts on the link
+	 * bridged into an L2 one do send from :: (DAD, early MLD).
+	 */
+	if (!(t->parms.collect_md && dev->type == ARPHRD_ETHER) &&
+	    ipv6_addr_equal(&t->parms.raddr, &ipv6h->saddr))
 		return -1;
 
 	if (!t->parms.collect_md &&
-- 
2.53.0

