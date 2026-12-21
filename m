Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874798;
	b=ywQ5Kghc1o5jrr0zLCj+8bTkYq/PEiv0ujT1FuF9+nq+iZs1xDlFIBaA8dVdKqfxc/7o
	 IphbOQRbdilkduaO+bn8AEB3565daWeaQOONJb7k/JIQnL+mW8bJi/Z9kXB5foi5jwGz4
	 HZR/+M/UipcycDxN/0gKP0VKK41431z3O5OUkEm+gnGQUnPAekUUjPMykndGZlVwl76Ty
	 t6GdcYHt5NLxJgz08wHbB7SlYsjncdyWRZNjeYMieb1158x6RoYethtneiNaWXxx27HF3
	 /6qJhM4+qUHYjlR0j5jA64Ynq6EMIfvB8J1h5DZYz0AVJFeSXh/pgVm3p5/Pb8mFvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/CiPTOa4Fl5E3OfMXR2+wnZmN2K4u+Jwxwr6I8MYk9I=;
	b=X5bF+4fwr5VOXvkyPaY+9LhzYYYmISaqe5dnI588N9o0Al27RV7QOWRqIlqhWzmSwkUn
	 4SgCFzcftbrUc5nL8ZhCz/zQ/uvqLSz4g32cKvtefClBU98G2eYwB3Zw2VMV2OaJV6E74
	 eFQMROEo5mHbyr6uFNiauAcMUQQ/9ZbDEjcED7TX36GBlxGnupFk7wU8fsRntr01HHA9M
	 gI4B6r2AB/ejeiKnVSIYmwvSRPMqWsf4cRCQm+nBapgCNXWrOiPkG/JfcawQPh9AauTyz
	 v0NcfWtCb++rzdbrWBABRK8SVEx0zSVOhKghpIy7WY6vIofkOzv9VkAjFZsy0x5UIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PORBi7k/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B076A614B294;
	Mon, 21 Dec 2026 17:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PORBi7k/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5124B1F000E7;
	Mon, 21 Dec 2026 17:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874798;
	bh=/CiPTOa4Fl5E3OfMXR2+wnZmN2K4u+Jwxwr6I8MYk9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PORBi7k/z14l1QQgdAivqJL3z3lvQu8H5QkR3z853yvo4n8OiWMFWW8CSaQxGl+/P
	 TNWRh8UI7KHjZNUFT92y6l/q1UfMwy3d/d+9+l2ElFCCO7Gf9KpryLbiatuBVNEu0a
	 7ePIOpDA/dYrc6BVdxp4iaFz4yKpLsX1SaopoGOMrEVhX3XZH3GZSsKcq7tB7quspm
	 obawJnBxoDuwB3NPj2I0tTvAM1Wd9cQGA6K9ikABEqaDSUh+SkWschcNp02xvg6yAg
	 COwf2jmzJB2El9IZIEmBixgEvHpdXKAHC7HQVNrH+dCpo9XD3zHmCy60cRIWYi5HHK
	 Tj+zVV4gDp5CA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Omar Ramadan <omar@blockcast.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ap420073@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] amt: mark relay data as a UDP tunnel packet before sending it
Date: Mon, 21 Dec 2026 12:03:01 -0500
Message-ID: <20261221171316.1184659-866-sashal@kernel.org>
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

From: Omar Ramadan <omar@blockcast.net>

[ Upstream commit 47bb8dfbe1d214d6031fdd7b9215e381d9675f73 ]

amt_send_multicast_data() encapsulates the multicast packet in
AMT + UDP + IP headers, but unlike other UDP tunnels it never calls
udp_tunnel_handle_offloads().

If tx checksum offload is enabled on the amt device (off by default),
GSO packets (e.g. from a UDP_SEGMENT sender) reach amt_dev_xmit()
unsegmented. They are then sent with neither skb->encapsulation nor
SKB_GSO_UDP_TUNNEL_CSUM set, and the lower device drops them:
__udp_gso_segment() fails because csum_start does not match the
(outer) transport header.

Call udp_tunnel_handle_offloads(skb, true), as other UDP tunnels do.
udp_csum is true because udp_tunnel_xmit_skb() is called with
nocheck == false.

Also reset the mac header of the copy before recording the inner
headers. amt_dev_xmit() pulled the Ethernet header without moving
mac_header, so inner_mac_header would point 14 bytes before the
inner IP header. That makes tnl_hlen negative in
__skb_udp_tunnel_segment().

Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Omar Ramadan <omar@blockcast.net>
Link: https://patch.msgid.link/20261004161200.27196-2-omar@blockcast.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `47bb8dfbe1d2` to the checked-out v7.3.6 tree.** An AMT relay
with transmit checksum offload enabled can drop an entire multicast UDP
burst. The author measured **0 of 900 datagrams delivered before the fix
and 900 of 900 afterward** for both IPv4 and IPv6 inner traffic. The
affected code is present in v7.3.6. The ten-line patch applies cleanly,
and I compiled the patched driver object against this checkout. The
delivery measurements are the author’s, not a local runtime result.
[Original test results](https://lore.kernel.org/netdev/20261004161200.27
196-2-omar@blockcast.net/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `amt`, action *mark*. The intent is to
  identify outgoing relay multicast data as a checksummed UDP tunnel
  packet before segmentation.
- **1.2 Record:** The committed trailers are `Suggested-by: Eric Dumazet
  <edumazet@kernel.org>`, `Signed-off-by: Omar Ramadan
  <omar@blockcast.net>`, `Link:
  https://patch.msgid.link/20261004161200.27196-2-omar@blockcast.net`,
  and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. [Upstream
  commit](https://git.kernel.org/netdev/net-next/c/47bb8dfbe1d2)
- **1.3 Record:** The author describes two errors. The relay omits the
  tunnel offload metadata, so ordinary UDP segmentation compares the
  inner checksum start with the outer transport header and rejects the
  packet. Also, stripping Ethernet leaves the saved MAC header 14 bytes
  behind the inner IP header. The message names the failing functions
  and the non-default trigger. It gives no affected release number or
  crash trace.
- **1.4 Record:** This is an explicit packet-delivery fix despite the
  subject verb *mark*. The body identifies where packets are dropped,
  and the submission supplies receiver counts.

### Phase 2 — Diff

- **2.1 Record:** One file, one function, one hunk. `drivers/net/amt.c`,
  `amt_send_multicast_data()`, **+10/−0**, including the comment and
  blank line. [Local transmit function](/home/sasha/linux-
  cve/drivers/net/amt.c:1062)
- **2.2 Record:** Previously the relay copied the packet, saved its
  existing header offsets, and proceeded to route lookup. The patch
  resets the copy’s MAC header to the start of the inner IP packet,
  saves the inner headers, then calls `udp_tunnel_handle_offloads(skb,
  true)`. On error it frees that copy and returns before acquiring a
  route. The caller retains ownership of the original packet.
- **2.3 Record:** This is a transmit-metadata correctness bug. For GSO,
  the helper sets encapsulation and adds `SKB_GSO_UDP_TUNNEL_CSUM`. That
  matches AMT’s existing `nocheck=false`. The MAC reset is independently
  necessary. The tunnel segmenter measures from outer UDP to inner MAC.
  UDP plus the AMT data header spans 10 bytes. Retaining the stripped
  14-byte Ethernet offset gives **−4** where the segmenter needs **10**.
  [Offload helper](/home/sasha/linux-cve/include/net/udp_tunnel.h:202) ·
  [Tunnel-length calculation](/home/sasha/linux-
  cve/net/ipv4/udp_offload.c:172)
- **2.4 Record:** Both changes address a specific failure. In the
  author’s two runs with only the MAC reset omitted, packets still
  dropped and the debug kernel warned. The main residual risk is that a
  non-GSO `CHECKSUM_PARTIAL` packet also gains the encapsulation flag,
  which affects the lower device’s checksum-offload decision. The author
  tested this path with software egress checksumming. [Test notes](https
  ://lore.kernel.org/netdev/20261004161200.27196-2-omar@blockcast.net/)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the copy and immediate
  `skb_reset_inner_headers()` to `cbc21dc1cfe9`, *amt: add data plane of
  amt interface*. That commit also contains the Ethernet pull and the
  offload feature declarations. Ancestry places it in v5.16-rc1 and
  v5.16, outside v5.15, and in local `HEAD`. The omission dates to the
  original data path. [Introducing
  commit](https://git.kernel.org/linus/cbc21dc1cfe9)
- **3.2 Record:** There is no `Fixes` trailer to follow. I independently
  checked the introducing commit identified by blame.
- **3.3 Record:** Recent local changes include `9cb035a90aa4` in
  receive-side parsing, `afae89de73dd` in General Query delivery, and
  `65c6e06d5aba` in socket storage. The multicast sender still contains
  the original sequence. The candidate was patch 1 of 2. Patch 2 was a
  userspace selftest.
- **3.4 Record:** Omar Ramadan also authored the local receive-parser
  and General Query changes. `MAINTAINERS` lists Taehee Yoo for AMT and
  Eric Dumazet and Jakub Kicinski for general networking. [AMT
  entry](/home/sasha/linux-cve/MAINTAINERS:1457) · [Networking
  entry](/home/sasha/linux-cve/MAINTAINERS:19014)
- **3.5 Record:** No prerequisite commit was identified. The local tree
  provides both helpers, already includes the UDP tunnel header in
  `amt.c`, and selects UDP tunnel support when AMT is enabled. The
  companion selftest supplies no driver code. [AMT
  Kconfig](/home/sasha/linux-cve/drivers/net/Kconfig:302)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v3 by patch ID and found v1 through
  v3. Eric Dumazet suggested using the tunnel helper and targeting `net-
  next` because TX checksum offload is disabled by default. The driver
  logic stayed the same through review. The author revised the
  explanation and comment for v2 and strengthened the selftest for v3. I
  found no maintainer objection to the final driver change or explicit
  stable nomination in those threads. [Eric’s suggestion](https://lore.k
  ernel.org/netdev/CAL4Wiiqw_7Mxa5W1EQgw2=KpJNNxG=cBLXsHvpio29GvD1UKZg@m
  ail.gmail.com/) · [Revision history](https://lore.kernel.org/netdev/20
  261004161200.27196-1-omar@blockcast.net/)
- **4.2 Record:** `b4 dig -w` confirmed that Taehee Yoo, Eric Dumazet,
  Jakub Kicinski, David Miller, Paolo Abeni, Andrew Lunn, Simon Horman,
  and Shuah Khan were included, along with `netdev`, `linux-kselftest`,
  and `linux-kernel`. The record attributes the proposed approach to
  Eric and the maintainer sign-off to Jakub.
- **4.3 Record:** The author found the issue in code review, then
  reproduced it in x86-64 KVM. The v3 selftest gave the expected results
  in 20 of 20 runs per kernel. On the affected traffic the unpatched
  relay’s egress drop counter rose by 100 per 900 datagrams. With the
  fix, all 900 arrived with no reported gateway checksum errors. TX-off
  and plain-datagram controls passed before and after. I found no
  independent production incident or affected-user count. [Driver test n
  otes](https://lore.kernel.org/netdev/20261004161200.27196-2-
  omar@blockcast.net/) · [Selftest results](https://lore.kernel.org/netd
  ev/20261004161200.27196-3-omar@blockcast.net/)
- **4.4 Record:** Jakub declined the companion selftest as excessive.
  His reply was specifically to patch 2. Review also identified a pre-
  existing `SKB_GSO_FRAGLIST` rejection in `skb_copy_expand()`, before
  the lines changed here. That separate case does not account for the
  measured UDP segmentation failure. [Jakub’s reply](https://lore.kernel
  .org/netdev/20261007190832.51d8e16a@kernel.org/) · [Local copy
  guard](/home/sasha/linux-cve/net/core/skbuff.c:2519)
- **4.5 Record:** Targeted stable-list searches for the subject and for
  AMT with `UDP_SEGMENT` returned no matches. I could verify neither a
  stable-specific nomination nor a stable-specific objection. The
  explicit `net-next` preference is relevant evidence about the
  trigger’s limited scope. [Author’s explanation of the target](https://
  lore.kernel.org/netdev/20261004140123.94341-1-omar@blockcast.net/)

### Phase 5 — Code semantics

- **5.1 Record:** `amt_send_multicast_data()` is the only modified
  function.
- **5.2 Record:** Its sole direct caller is `amt_dev_xmit()`, AMT’s
  `ndo_start_xmit`. It calls the sender in relay mode for multicast data
  when a tunnel’s group matches the packet destination. [Relay branch
  and call](/home/sasha/linux-cve/drivers/net/amt.c:1258)
- **5.3 Record:** The sender obtains the tunnel socket under RCU, copies
  the packet with `GFP_ATOMIC`, resolves the IPv4 outer route, pushes
  the AMT header, records the inner IP protocol, and calls
  `udp_tunnel_xmit_skb()`. That function resets the outer transport
  header and sets the UDP checksum. [UDP tunnel
  transmit](/home/sasha/linux-cve/net/ipv4/udp_tunnel_core.c:168)
- **5.4 Record:** A UDP socket using `UDP_SEGMENT` can produce an
  `SKB_GSO_UDP_L4` packet. With the relay configured for TX checksum
  offload, it can reach AMT unsegmented. On software egress, the missing
  tunnel metadata sends it through `__udp_gso_segment()`, whose
  checksum-offset check returns `-EINVAL`. Transmit validation then
  frees the packet and increments the device drop counter. This connects
  the receiver’s missing packets to a specific local error path. [UDP
  sender](/home/sasha/linux-cve/net/ipv4/udp.c:1156) · [Segmentation
  dispatch](/home/sasha/linux-cve/net/ipv4/udp_offload.c:642) · [Offset
  check](/home/sasha/linux-cve/net/ipv4/udp_offload.c:498) · [Transmit
  validation](/home/sasha/linux-cve/net/core/dev.c:4115)
- **5.5 Record:** BareUDP and Geneve both call
  `udp_tunnel_handle_offloads()` before pushing the tunnel headers.
  Geneve also resets the MAC header before recording its encapsulation
  metadata. [BareUDP](/home/sasha/linux-cve/drivers/net/bareudp.c:355) ·
  [Geneve](/home/sasha/linux-cve/drivers/net/geneve.c:1336)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile agrees. The affected function is present
  at line 1062, and the uncorrected inner-header reset is at line 1083.
  The workspace `.config` has AMT disabled, but the release source
  supports it as a selectable driver. [Local source](/home/sasha/linux-
  cve/drivers/net/amt.c:1083)
- **6.2 Record:** `git apply --check --verbose` passed with a two-line
  offset and no edits required. I also applied the exact patch to a
  temporary copy of the local file and compiled `amt.o` with Kbuild
  against the prepared v7.3.6 headers, enabling the AMT and UDP-tunnel
  module defines for that object check. I did not boot or runtime-test a
  patched v7.3.6 kernel.
- **6.3 Record:** The local file history and source show no equivalent
  correction. Comparing the author’s v3 test base with `HEAD` also
  showed identical `udp_offload.c`, `ip_tunnel_core.c`, and
  `udp_tunnel.h`, with no change inside `amt_send_multicast_data()`.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide reach. AMT is an
  optional virtual network driver. This function implements multicast
  data delivery from a relay to subscribed gateways. [Driver
  description](/home/sasha/linux-cve/drivers/net/Kconfig:302)
- **7.2 Record:** The subsystem is active. The twenty most recent
  `drivers/net` entries include multiple November fixes, and the AMT-
  specific history includes receive parsing, query delivery, and
  lifetime fixes. Blame establishes that this particular omission is
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are operators and listeners of an AMT
  relay carrying GSO multicast traffic with TX checksum offload enabled.
  The tests verified loss for both IPv4 and IPv6 inner traffic.
- **8.2 Record:** The trigger requires a configured relay, a matching
  subscribed tunnel, TX checksum offload enabled on the AMT device, and
  a packet that reaches the relay as GSO. Changing the feature requires
  `CAP_NET_ADMIN` in the relevant namespace. Once configured, an
  ordinary UDP sender can exercise the path without that capability.
  Deployment prevalence is unverified. [AMT features](/home/sasha/linux-
  cve/drivers/net/amt.c:3144) · [Feature-setting
  permission](/home/sasha/linux-cve/net/ethtool/netlink.c:1255) · [UDP
  socket option](/home/sasha/linux-cve/net/ipv4/udp.c:3008)
- **8.3 Record:** **HIGH functional severity for the affected flow.**
  Every datagram in the tested burst was lost. The demonstrated
  consequence is a multicast delivery outage. There is no evidence here
  of a system crash, memory corruption, or privilege escalation.
- **8.4 Record:** **High benefit for affected relays, low backport
  risk.** The change restores delivery using the existing tunnel helper
  and touches only the per-tunnel transmit copy. The principal coverage
  gaps are hardware tunnel segmentation, hardware checksum offload for
  non-GSO partial-checksum packets, and forwarded GRO traffic. [Author’s
  coverage limits](https://lore.kernel.org/netdev/20261004161200.27196-
  2-omar@blockcast.net/)

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is repeatable total packet
  loss, passing controls, a verified local failure path, a clean apply,
  and a successful object build. Evidence weighing against it is the
  non-default trigger, Eric’s `net-next` preference, and limited
  hardware coverage. Local runtime behavior and production prevalence
  remain unverified.
- **9.2 Record:** The six requested criteria are assessed against the
  checkout’s stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Header geometry and checksum
mode match the code. Author tested both IP families and omission of the
MAC reset. |
| Real user-visible bug | PASS | Receiver delivery changed from 0/900 to
900/900. |
| Important issue | PASS | Complete loss of the affected multicast
traffic. |
| Small and contained | PASS | One function, one hunk, ten added lines.
|
| No new feature or API | PASS | Corrects metadata for an existing relay
transmit mode. |
| Applies to the local tree | PASS | Clean apply and successful patched-
object compilation. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary functional bug fix.
- **9.4 Record:** Backport the driver change to v7.3.6. The verified
  delivery failure and narrow correction outweigh the limited exposure.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version. Path-limited subject search identified `47bb8dfbe1d2` on
`origin/master`. `git show` verified the author, body, and full
committed trailer list. The matching project directory had no `memory/`
index. |
| 2 | Checked `git show --numstat --patch`, the local sender, both
header-reset helpers, the Ethernet, UDP, and AMT header definitions, and
the tunnel-length calculation. These establish the +10/−0 scope,
ownership, checksum choice, and −4 versus 10 byte offsets. |
| 3 | Ran scoped blame, inspected `cbc21dc1cfe9`, checked release and
`HEAD` ancestry, and searched file, function, and author history.
Compared results with `MAINTAINERS` and Kconfig. Verified that the
candidate is upstream. |
| 4 | Ran `b4 dig` by commit, with `-a`, `-w`, and `-m`. Read the
original withdrawn proposal, all three revision threads, test notes, and
maintainer replies. Direct browser fetches failed, but the lore mboxes
downloaded successfully. Direct stable searches encountered HTTP 403,
targeted archive queries returned no matches, and broader control
searches timed out. Stable-list coverage is incomplete. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace the sole caller, relay group match, UDP sender, header copy,
checksum helper, segmentation dispatch, and drop accounting. Compared
BareUDP and Geneve. |
| 6 | Compared the candidate parent and author’s test base with local
`HEAD`. Ran the apply check and isolated Kbuild object build. `file`
confirmed an x86-64 relocatable object, and `nm` confirmed references to
the offload helper and UDP tunnel transmitter. The tracked driver source
remained unchanged. |
| 7 | Read AMT’s Kconfig and maintainer entries and the twenty most
recent commits for both the driver file and `drivers/net`. |
| 8 | Checked AMT feature defaults, networking-core UDP GSO feature
filtering, ethtool capability enforcement, and UDP socket option
handling. Cross-checked the author’s affected and control cases.
Hardware behavior, local runtime delivery, and the number of production
users affected remain unverified. |
| 9 | Read `Documentation/process/stable-kernel-rules.rst` and applied
the six requested criteria to the verified local source, build, and
published tests. |

**YES**

 drivers/net/amt.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 89c4b61fbc3bd..b145ed3ca6ede 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -1197,7 +1197,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
 	if (!skb)
 		return;
 
+	/* amt_dev_xmit() pulled the Ethernet header without moving the mac
+	 * header. The tunnelled payload has no link-layer header, so the
+	 * inner mac header must coincide with the inner IP header.
+	 */
+	skb_reset_mac_header(skb);
 	skb_reset_inner_headers(skb);
+	if (udp_tunnel_handle_offloads(skb, true)) {
+		kfree_skb(skb);
+		return;
+	}
+
 	memset(&fl4, 0, sizeof(struct flowi4));
 	fl4.flowi4_oif         = amt->stream_dev->ifindex;
 	fl4.daddr              = tunnel->ip4;
-- 
2.53.0

