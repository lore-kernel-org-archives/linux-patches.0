Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874374;
	b=pLzvPGWRAH5MBzQGRuxLzbSEUxxwrVNTn5TKdbrDVrsaIdsRhthS1dgo761YpCPL1n9U
	 2uNKdPCpUktGo4nUJMbDeGdYiDNqG6FPptqbjYLd4NQRBdHyKOGyyBiVjdOuP7e7PUOVd
	 kuN4BP4jI/banbsRfO+Gpt+PE+JSF3KzoPN1x7rbN1YaPBAFynTma2gv3XfXRnx71lb9g
	 9pRL0S2vaHFplUYXDyO/fwyMDjBTm4/s+K2TuiwfqbU6aIvprKa/U4oSt4f/PKAdEGpVv
	 gpKpX41INrkQfGV0sTF/mKEEFdiyTb9tuXKCqnFXLp070LKa1QZ9zYgnJdP7cztB4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=31jFPIKjzP+AeoIETcoIXHZDsShiNn1/EuSdAWbaUis=;
	b=AVs6PKJbo82S7KzYI2eSZK3htrCKKzDubquFYrVZZjtbXG3EqVT5kX+JhWQ4h4dAMFKg
	 FubFahksrlWiih+rvhpTc7h9guqQFD/S5mwGVn+6u9REZzqTSCbkk+/LrJjyusxuaXVgf
	 Y5ZNo2kpzWRasT9Y6ejebdxyaxxMInlr83Waf6M+4LXdOJXXFJGp8JRQPnh2DPDdtGWw4
	 mMZ093sUIzpJMJAK93WPqqXR9JL/K5MUkR8V0CSmi0Lxo9EkxO5Uei+koUTXtrzP4BH+p
	 6QM1XrUXe/4PhU5kc5BGcI403StkAkFL14iC0xHlpP0ascc1jlCA15V4KszR7E095gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZlvuOvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40288610EF7F;
	Mon, 21 Dec 2026 17:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZlvuOvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95D31F000DA;
	Mon, 21 Dec 2026 17:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874373;
	bh=31jFPIKjzP+AeoIETcoIXHZDsShiNn1/EuSdAWbaUis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oZlvuOvi6kvUA/dWoR+EwNmvoQKPa4OZOH1PPWuKUayYa3I/OL9PmPACnW+6s9fpd
	 rO4PRof46bGGpvhGjt/h4TlzSUF2xR0owWMBTwytcNcMc0ceupSOdIgZhaY/v4FzIV
	 GyZxH1SdN11UymjL5DdkkoQb5bWa9DqrHbGUdtt3qBeScAu/OZBFyyVt+PHuKCDK+J
	 JRWUOLqm7VpTKnTPQsULP2432xeoJ1XNco3dC17NZcsTVRCUveMEbPsrJJrf6vHelk
	 0VagwIkIxcMNFAGHcMHB0PJ1H2mkeGQ0cSmiQPcJTmGVFSMgvcsuypC2lTWQUhklBv
	 Oe8s+Zs3Trvwg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	yoshfuji@linux-ipv6.org,
	dsahern@kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ip6_gre: Initialise ign->tunnels_wc[0] before register_netdev().
Date: Mon, 21 Dec 2026 11:59:02 -0500
Message-ID: <20261221171316.1184659-627-sashal@kernel.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 3e6af2e485e4cb8bcef0690bdc9a60902b77f905 ]

ip6gre_init_net() links the fallback device ip6gre0 to
ign->tunnels_wc[0] after publishing it by register_netdev().

While ip6_gre module is being loaded, there is a small race window.

If ioctl(SIOCADDTUNNEL) is called before ip6gre0 is linked to
the hash table, a new device could be linked to ign->tunnels_wc[0].

Then, the fallback device overwrites ign->tunnels_wc[0], and the new
device will be no longer found by ip6gre_tunnel_lookup(), resulting
in no RX.

Let's link the fallback device before register_netdev().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260916230353.367014-2-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3e6af2e485e4c` to the checked-out Linux v7.3.6 tree.** The
local driver can successfully register a GRE tunnel and then overwrite
the hash-table entry that receive lookup needs to find it. The candidate
closes that window by moving one existing pointer assignment. It applies
cleanly, builds on v7.3.6, and passes a focused initialization-order
test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ip6_gre`, verb “Initialise”. Set up the
fallback tunnel’s wildcard bucket before registering `ip6gre0`. |
| 1.2 Tags | `Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>` ·
`Link:
https://patch.msgid.link/20260916230353.367014-2-kuniyu@google.com` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. These are the
complete trailers. |
| 1.3 Body | The author describes a module-load race. A tunnel created
after `ip6gre0` becomes visible can enter wildcard bucket zero before
the initializer overwrites its head. The stated symptom is loss of RX on
the newly created tunnel. The message gives no affected version, crash
trace, or field report. |
| 1.4 Hidden fix | The subject describes initialization order, and the
body explicitly identifies the resulting receive failure. The change has
standalone bug-fix value. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `net/ipv6/ip6_gre.c`, confined to
`ip6gre_init_net()`. Three insertions and two deletions move a two-line
statement and add a blank line. |
| 2.2 Before and after | The local initializer sets up the fallback
device, calls `register_netdev()`, then assigns `ign->tunnels_wc[0]`.
The patch moves that assignment immediately before registration. |
| 2.3 Mechanism | `register_netdev()` releases the namespace RTNL lock
before returning. A tunnel insertion under RTNL can therefore publish a
new head before the initializer’s unconditional store. RCU makes the
pointer publication safe for readers, but it does not preserve an
intervening writer’s value. With the new order, an insertion links the
new tunnel ahead of the fallback. |
| 2.4 Quality and risk | The patch adds no lock or receive-path
operation. I checked the main error-path concern from linking earlier.
During module load, the GRE protocol handler is installed only after
per-network initialization succeeds. During namespace creation,
initialization precedes namespace publication. If initialization fails,
`ops_init()` discards the failed per-network state. [Registration
helper](/home/sasha/linux-cve/net/core/dev.c:11699) · [Module
initialization](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:2331) · [Per-
network error handling](/home/sasha/linux-
cve/net/core/net_namespace.c:120) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the registration and the subsequent bucket assignment
trace to `c12b395a46646`, “gre: Support GRE over IPv6”. Its original
source has that ordering. Release-tag ancestry places its first mainline
release at v3.7 and confirms it is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Blame, direct inspection of `c12b395a46646`, and ancestry checks
independently establish the origin. |
| 3.3 File history | The candidate starts a series. The subsequent
`3b2813cc6b1f8` converts the buckets to hlists. The local tree still
uses the singly linked representation on which patch 1 operates. |
| 3.4 Author | Kuniyuki Iwashima is a recurring IPv6 contributor. Local
history includes the tunnel teardown conversion `f76758f18fb86` and the
ERSPAN correction `dd47bcf279f10`. `MAINTAINERS` lists David Ahern and
Ido Schimmel for IPv4/IPv6. |
| 3.5 Prerequisites | The candidate uses the bucket, RCU assignment,
device-private storage, and registration helper already present here. It
applies and compiles independently of the later series patches. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. Its
revision search found v1, patch 1 of 6. The retrieved thread contained
the cover letter, six patches, and a Patchwork bot reply. It contained
no human review objection, change request, test report, or stable
nomination. [Original submission](https://patch.msgid.link/2026091623035
3.367014-2-kuniyu@google.com) |
| 4.2 Recipients | `b4 dig -w` identified David Miller, Eric Dumazet,
Jakub Kicinski, Paolo Abeni, David Ahern, Ido Schimmel, Simon Horman,
the author, and `netdev@vger.kernel.org`. Kicinski signed the commit.
The recipient list establishes who received it, while the trailers
contain no `Reviewed-by:`. |
| 4.3 Bug report | The commit link leads to the patch submission. The
archive search for the bucket and RX symptom returned the series. An
independent reporter, affected-user count, and field incidence remain
unverified. |
| 4.4 Series | The cover letter describes per-network-namespace device
unregistration. Patches 2–6 change the list representation, teardown,
and locking. Patch 1 fixes the existing list’s publication order on its
own. [Series cover letter](https://patch.msgid.link/20260916230353.36701
4-1-kuniyu@google.com) |
| 4.5 Stable discussion | A stable-list-filtered archive query returned
no match. Direct stable archive access failed, so this establishes only
what the search found. The verdict rests on the local code. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `ip6gre_init_net()` is the only modified
function. |
| 5.2 Callers | `ip6gre_net_ops.init` points to it. `ip6gre_init()`
registers those operations for existing namespaces. `setup_net()`
invokes registered initializers for a new namespace. [Callback
registration](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:1617) ·
[Namespace setup](/home/sasha/linux-cve/net/core/net_namespace.c:433) |
| 5.3 Callees | The initializer checks `net_has_fallback_tunnels()`,
allocates `ip6gre0`, assigns its namespace, initializes its private
tunnel, and registers the device. Registration failure reaches
`free_netdev()`. [Local initializer](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:1579) |
| 5.4 Reachability | The socket ioctl path dispatches `SIOCADDTUNNEL` to
`ip6gre_tunnel_siocdevprivate()`. With `CAP_NET_ADMIN` in the user
namespace governing the tunnel’s network namespace, the handler can call
`ip6gre_tunnel_locate()`, register a device, link it, and return
success. Inbound GRE goes through `gre_rcv()`, `ip6gre_rcv()`, and
`ip6gre_tunnel_lookup()`. Once displaced from its bucket, the new tunnel
cannot be selected by that lookup. A fallback can receive the packet
instead, or lookup can fail. [Ioctl dispatch](/home/sasha/linux-
cve/net/core/dev_ioctl.c:832) · [Driver handler](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:1279) · [Tunnel creation](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:315) · [Receive lookup](/home/sasha/linux-
cve/net/ipv6/ip6_gre.c:140) |
| 5.5 Sibling pattern | The local IPv6 tunnel driver already assigns its
wildcard fallback pointer in `ip6_fb_tnl_dev_init()` before calling
`register_netdev()`. [Sibling initializer](/home/sasha/linux-
cve/net/ipv6/ip6_tunnel.c:1999) · [Registration call](/home/sasha/linux-
cve/net/ipv6/ip6_tunnel.c:2359) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The Makefile agrees. Local line 1603 registers the
fallback and line 1607 assigns the bucket. [Affected
code](/home/sasha/linux-cve/net/ipv6/ip6_gre.c:1603) |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a seven-line offset. I applied the unmodified patch to a temporary copy
and built `net/ipv6/ip6_gre.o` for x86-64 with `CONFIG_IPV6_GRE=m`. |
| 6.3 Other fixes | Direct source inspection confirms the overwrite
remains possible. The related local `dd47bcf279f10` corrects an ERSPAN
metadata unlink in `ip6erspan_changelink()`. It does not touch fallback
registration. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for users of GRE over IPv6.
`CONFIG_IPV6_GRE` selects this driver, and the affected initializer
additionally requires fallback tunnels to be enabled for the namespace.
[Kconfig](/home/sasha/linux-cve/net/ipv6/Kconfig:210) · [Fallback
policy](/home/sasha/linux-cve/include/linux/netdevice.h:743) |
| 7.2 Activity | The last 20 local `net/ipv6` commits show active
maintenance across routing, tunnels, and sockets. File-specific history
also shows recent GRE and ERSPAN fixes. Blame distinguishes this
longstanding ordering bug from that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users configuring a GRE-over-IPv6 tunnel that shares
wildcard bucket zero with `ip6gre0`. Other hash buckets are unaffected
by this store. |
| 8.2 Trigger | A privileged tunnel creation must overlap fallback-
device publication during module initialization in an existing
namespace. The window is narrow. Its frequency in deployed systems is
unverified. |
| 8.3 Severity | **HIGH for the affected tunnel.** Configuration can
report success, yet inbound traffic cannot reach that interface through
GRE lookup. The damage persists beyond the initialization window because
the entry has been disconnected from the list. |
| 8.4 Trade-off | The benefit is preventing complete receive loss on an
affected interface. Regression risk is low given the single
initialization-order change, the checked failure paths, and successful
local validation. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified lost update, user-visible receive
failure, longstanding local code, clean application, successful build,
and focused testing. **Against:** narrow timing and limited affected
population. **Unresolved:** field frequency and live-kernel traffic
validation. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** The patched
driver object built, and a harness executing the patched initializer
verified the bucket at registration entry. **2. Real user-visible bug —
PASS.** Successful creation can leave RX lookup unable to find the
device. **3. Important issue — PASS.** The affected tunnel loses receive
service. **4. Small and contained — PASS.** One function, `+3/−2`. **5.
No new feature or API — PASS.** One existing assignment moves. **6.
Applies to this tree — PASS.** The upstream diff applied directly.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8) |
| 9.3 Exception | No exception is needed. This qualifies as a networking
correctness fix. |
| 9.4 Decision | Backport this commit alone to the checked-out v7.3.6
tree. |

### Verification

- **Phase 1.** Located the commit by a path-limited subject search and
  read `git show`. The local commit object matches the supplied subject,
  body, and three trailers.
- **Phase 2.** Compared the preimage and postimage blobs, checked the
  commit diff and numstat, and inspected `register_netdev()`, driver
  teardown, and per-network failure handling.
- **Phase 3.** Ran line-limited blame, inspected the introducing commit,
  and checked ancestry against release tags and `HEAD`. Examined file-
  and author-limited histories, related commit diffs, function-name
  searches, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`, then
  read all eight saved messages. Direct web fetches failed, and some
  archive endpoints returned HTTP 403 or 503. The recovered mbox
  verified the original discussion. The alternate archive search
  returned the series for the RX symptom and no match for the stable-
  list-filtered query.
- **Phase 5.** Used source searches and direct reads to trace per-
  network registration, socket ioctl dispatch, capability checking, hash
  insertion, RCU traversal, receive fallback, and the sibling IPv6
  tunnel initializer.
- **Phase 6.** Verified `HEAD`, version fields, clean tracked source,
  and exact patch application. Confirmed the resulting object is an
  x86-64 ELF containing `ip6gre_init_net`.
- **Phase 7.** Checked the driver’s Kconfig and Makefile entries,
  namespace fallback policy, and the last 20 local subsystem commits.
- **Phase 8.** Checked lock release against ioctl lock acquisition and
  traced a successful creation through insertion to the receive lookup.
  **Unverified:** production frequency and independent affected-user
  reports.
- **Phase 9.** Read the checkout’s stable rules. A userspace harness ran
  the patched initializer with mocked kernel helpers and passed four
  cases: fallback disabled, allocation failure, registration failure,
  and registration success. It checked bucket initialization at
  registration entry. Live-kernel concurrency and packet delivery were
  not tested.

**YES**

 net/ipv6/ip6_gre.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index d0adc4acf686f..6747b43a2e697 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1602,12 +1602,13 @@ static int __net_init ip6gre_init_net(struct net *net)
 	ip6gre_fb_tunnel_init(ign->fb_tunnel_dev);
 	ign->fb_tunnel_dev->rtnl_link_ops = &ip6gre_link_ops;
 
+	rcu_assign_pointer(ign->tunnels_wc[0],
+			   netdev_priv(ign->fb_tunnel_dev));
+
 	err = register_netdev(ign->fb_tunnel_dev);
 	if (err)
 		goto err_reg_dev;
 
-	rcu_assign_pointer(ign->tunnels_wc[0],
-			   netdev_priv(ign->fb_tunnel_dev));
 	return 0;
 
 err_reg_dev:
-- 
2.53.0

