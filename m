Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874823;
	b=5V9DaGqaWD6sFUoy5JzS1JRJmi8J+tk4ymrfOp2sQeWTJRIjkeLgcFwhrG6O9Q2mfble
	 9gnfijpKi58HFxdtQUJnRV7AUpLfYtM4zqJL2Hb5Cf+gwV3V8ZVtFeco+mQK78+ihzCDW
	 p3SFBVM0+1+5l2gf0dE09TFaQFW15HmHm0LaeOkm9+rPE8NA1YFin9HD0tm7udF+RWtq1
	 ERDhSqwGBXdIV4kh4V5qfnc2QkV2NIzv/bEvjZVjmekXApLfdba3vsxjH7YC++el0uEhb
	 IikyVpluJhzyI+7hDbqKPJT9eu7M6CuN28Il8scwIWy22c0mYANJVNr77LMtP60rGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GOyRigHsZUKtG5EoFidnVagTDrE8KVh4+aoJXwJxkSk=;
	b=d3ngtcNrtl8qoEj/UgncurpOzFgRc0y7psH1CaPId7+13BdTcTOC2tgvOkXa7Bllz7VS
	 Jy5b8+1yY3tBFJMeDr7dwNUp/xQyl/+kD+ATxnRGd/hrdvmP/BAjinHfftbw+Lz8Lvt23
	 hc+MRnNq7A1bb7WgJ1t5RhL9aXHSHkQmfytEmc4mV3ckMdi5bbmGB0t4Wx2G0yf3YNBAK
	 Bpk3VfHRSXjvtBTDpnPcEz4dpmNrpQTb5AKjdj2OyedaNpim4GOxn0GzPUTY6nnMc8rLy
	 AHcGVP8u6gqxNC8+FKFzMwr2hSGkXxLu+EQgdfVhRcaOEpuXcHk7Ehkr+3MKLllQILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxDH+5wP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B04160839F2;
	Mon, 21 Dec 2026 17:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxDH+5wP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCD861F000DE;
	Mon, 21 Dec 2026 17:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874823;
	bh=GOyRigHsZUKtG5EoFidnVagTDrE8KVh4+aoJXwJxkSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IxDH+5wPYL2pAdtrwGe0Ojrjnv2DkhsmZN1N5i3nhLZ38cukCo9r+KjWC4Pz6oN9k
	 Y5IPkTaze0eNtNwRX5cBKt+fu/oN6MtXFDwEcz/6CH9AS+vd7bd07uSwWm3SRkbdkI
	 TC1YMNEqWNA1qTv4RAOVi1Q09FyP4bMTvhNFB9sXLa1ZTz0yHOadK/x9byZbZvpEWS
	 knyXv70fwQ8iVAATZWXnTMPpBpperfLAzQctl8lfng1LLgNX90+YEQoGNpGtVk42zK
	 8HiBSRbd+SpqayeT9fPxbVMLmOwhhzv24xfuugzGvpi9gWoPvhncNS/0+9jDFgbBYL
	 IWTVraMt5kKSA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tianchu Chen <flynnnchen@tencent.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	libertas-dev@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: libertas: fix RX OOB access from device-controlled pkt_ptr
Date: Mon, 21 Dec 2026 12:03:15 -0500
Message-ID: <20261221171316.1184659-880-sashal@kernel.org>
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

From: Tianchu Chen <flynnnchen@tencent.com>

[ Upstream commit 076e00b142a25c689862a2443bad0d1229268eca ]

lbs_process_rxed_packet() computes the packet header pointer as
skb->data + rxpd->pkt_ptr, where pkt_ptr is a 32-bit value supplied
by the device, and never checks it against the packet length. The
only validation (skb->len < ETH_HLEN + 8 + sizeof(struct rxpd))
bounds the total length, not pkt_ptr.

A bogus device can report an arbitrary pkt_ptr:

- the memcmp() against the RFC1042 header reads 6 bytes at
  pkt_ptr + 14, potentially past the skb buffer
- if the compared bytes happen to match, the EthernetII header
  reconstruction writes 12 bytes at pkt_ptr + 8;
- hdrchop derived from pkt_ptr is later passed to skb_pull().

Validate pkt_ptr before using it: it must leave room for a full
struct rxpackethdr within the received frame. It is not expected
to affect the driver behavior in most cases, only invalid pkt_ptr
packets being dropped.

Discovered by Atuin - Automated Vulnerability Discovery Engine.

Assisted-by: LLM
Signed-off-by: Tianchu Chen <flynnnchen@tencent.com>
Link: https://patch.msgid.link/f22d4f23e5e54b1debd6038b3b75119f97920a73@linux.dev
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Verdict for v7.3.6: backport (YES)

This tree is v7.3.6. The fix is upstream as 076e00b142a25 (in v7.4-rc1)
and is not in this tree. The code it patches has been here unchanged
since 2007, and the patch applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `wifi: libertas`; verb "fix"; it
  bounds the device-supplied `pkt_ptr` so the RX path can't read or
  write outside the skb.
- **1.2 Tags.** Record: Signed-off-by Tianchu Chen (author) and Johannes
  Berg (wireless maintainer, committer); `Assisted-by: LLM`; Link to the
  lore msgid. There is no Reported-by, Tested-by or Reviewed-by. The
  posted v1 had `Fixes: e45d8e534b67` and `Cc: stable@vger.kernel.org`;
  neither is in the applied commit (see 4.1).
- **1.3 Body.** Record: the device supplies the 32-bit `pkt_ptr` and the
  driver never checks it against `skb->len`. A bad value leads to three
  problems:
  - a 6-byte out-of-bounds read in the `memcmp()`;
  - if those bytes match the RFC1042 header, a 12-byte out-of-bounds
    write when the Ethernet II header is rebuilt;
  - a bogus `hdrchop` passed to `skb_pull()`.

  The bug was found by an automated tool ("Atuin"). There is no crash
trace and no report from real hardware.
- **1.4 Hidden fix?** Record: no. This is an openly labelled memory-
  safety fix.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file, +9 lines, all in
  `lbs_process_rxed_packet()`. It is a surgical fix.
- **2.2 Flow.** Record: before the change, `p_rx_pkt = skb->data +
  pkt_ptr` was dereferenced with nothing bounding `pkt_ptr`. After it, a
  packet with `pkt_ptr > skb->len - sizeof(struct rxpackethdr)` is
  dropped, using the same error pattern as the length check above it
  (`rx_length_errors++`, `dev_kfree_skb`, `-EINVAL`).
- **2.3 Bug class.** Record: out-of-bounds read and write (category d,
  bounds check). I checked the arithmetic:
  - `sizeof(struct rxpackethdr)` is 14 (`eth803hdr`) + 8 (`rfc1042hdr`)
    = 22, which equals `ETH_HLEN + 8`.
  - The existing check guarantees `skb->len >= 22 + sizeof(rxpd)`, so
    `skb->len - 22` cannot underflow.
  - After the check, the whole `rxpackethdr` lies inside the frame. The
    12-byte write lands at `pkt_ptr + 8 .. pkt_ptr + 20`, which is
    inside it, and `hdrchop` is at most `pkt_ptr + 8`, which is at most
    `len`.
- **2.4 Quality.** Record: obviously correct. With normal firmware
  (`pkt_ptr == sizeof(rxpd)`) the new check is exactly the old length
  check, so valid frames are unaffected. A larger `pkt_ptr` was already
  reading the full header, so rejecting short frames there removes only
  out-of-bounds cases. Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame.** Record: the `memcmp` and header-rebuild code comes from
  876c9d3aeb989c (Marcelo Tosatti, 2007-02) and ece56191932623
  (2007-08). The bug has been present since the driver was merged
  (2.6.22 era).
- **3.2 Fixes tag.** Record: the applied commit has no Fixes: tag. The
  v1 named e45d8e534b675 ("libertas: add support for Marvell SD8688
  chip", 2009), which is in this tree. Blame shows the code is older
  than that commit, so that tag was inaccurate in any case.
- **3.3 File history.** Record: `rx.c` has had only cleanups since 2020
  (`netif_rx`, the rfc1042 constant). There are no later changes to
  `rx.c` upstream after 076e00b142a25 and no follow-up fixes. The commit
  stands alone.
- **3.4 Author.** Record: an outside contributor who sent a batch of
  similar "device-controlled length" fixes through Johannes: cw1200
  (×2), wilc1000, rsi, mwifiex, plus rtl8723bs through staging.
- **3.5 Dependencies.** Record: none. It uses only existing fields and
  helpers.

## Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 dig` matched the patch by patch-id: v1
  only, https://patch.msgid.link/f22d4f23e5e54b1debd6038b3b75119f97920a7
  3@linux.dev. The thread has no replies, so there were no NAKs. The v1
  carried `Fixes:` and `Cc: stable`, and Johannes removed both when he
  applied it without saying why on the list. He kept `Cc: stable` on the
  sibling wilc1000, rsi and cw1200-TX-padding fixes, and also dropped it
  from the cw1200 link_id fix. Most likely he dropped the inaccurate
  Fixes: tag and the stable Cc went with it. That is not certain, but
  nothing in the record shows he objects to a stable backport.
- **4.2 Recipients.** Record: linux-wireless and libertas-dev. The
  wireless maintainer committed it.
- **4.3 Bug report.** Record: none. The issue was found by a tool.
- **4.4 Series.** Record: a standalone single patch.
- **4.5 Stable history.** Record: no stable discussion of this patch.
  The author's sibling fix "rtl8723bs: fix RX buffer OOB write from
  device-reported length" went to every stable tree from 5.10 to 7.3, so
  this class of fix is routinely accepted.

## Phase 5: Code semantics

- **5.1 Functions.** Record: `lbs_process_rxed_packet()`.
- **5.2 Callers.** Record: the RX completion paths of all three bus
  drivers: `if_usb.c:626` `process_cmdtypedata()` (the URB completion),
  `if_sdio.c:257` and `if_spi.c:773`. It runs on every received data
  frame when not in monitor mode.
- **5.3 Callees.** Record: `memcmp`, `memcpy`, `skb_pull`,
  `eth_type_trans`, `netif_rx`.
- **5.4 Reachability.** Record: `pkt_ptr` comes straight from firmware
  or device data. On USB a malicious or emulated device (BadUSB-style)
  controls it fully. The out-of-bounds write is 12 attacker-supplied
  bytes at an offset of up to 4 GB from the skb, gated on 6 bytes
  matching the RFC1042 header. Unprivileged local users cannot reach it;
  it needs a hostile or broken device.
- **5.5 Similar patterns.** Record: the monitor-mode path
  `process_rxed_802_11_packet()` does not use `pkt_ptr`, so it has no
  equivalent bug.

## Phase 6: Local tree

- **6.1 Buggy code present?** Record: yes. `rx.c` lines 76–135 match the
  patch context exactly.
- **6.2 Backport difficulty.** Record: `git format-patch -1
  076e00b142a25 | git apply --check` passes. It applies cleanly.
- **6.3 Related fixes already here?** Record: none.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: wireless driver (Marvell Libertas
  USB/SDIO/SPI). Criticality PERIPHERAL; it is old hardware (OLPC XO,
  embedded boards).
- **7.2 Activity.** Record: low, mature code. The bug is long-lived.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: users with libertas hardware, or any
  system with `CONFIG_LIBERTAS_USB` built where someone can plug in a
  USB device. Distributions build it as a module, so it autoloads on a
  matching USB ID.
- **8.2 Trigger.** Record: a malicious or faulty device reports a bogus
  `pkt_ptr`. Legitimate firmware does not trigger it.
- **8.3 Failure mode.** Record: an out-of-bounds read (possible oops on
  unmapped memory) and a constrained out-of-bounds kernel write, i.e.
  memory corruption. Severity HIGH; it is a security-relevant physical-
  access attack surface.
- **8.4 Risk and benefit.** Record: benefit medium (memory-safety
  hardening against hostile USB devices). Risk very low: 9 lines, an
  early drop path, no effect on valid frames. The ratio is favourable.

## Phase 9: Synthesis

**9.1 Evidence**
- For:
  - a real out-of-bounds read and write on a device-controlled offset;
  - a tiny, obviously correct fix that the maintainer applied;
  - the author originally asked for stable;
  - the author's sibling fixes of the same class are in every stable
    tree;
  - clean apply;
  - the bug exists here.
- Against:
  - the maintainer removed the `Cc: stable` (probably along with the
    wrong Fixes: tag);
  - the threat model needs a malicious device;
  - no real-world report.
- Unresolved: why exactly Johannes dropped the tags.

**9.2 Stable rules**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct and tested | PASS. Bounds arithmetic checked; in
mainline since v7.4-rc1 with no follow-ups. |
| 2 | Fixes a real bug | PASS. Unchecked device offset used for memory
access. |
| 3 | Important issue | PASS, medium-high severity. Memory corruption
from a hostile USB device. |
| 4 | Small and contained | PASS. +9 lines, one function. |
| 5 | No new features or APIs | PASS. |
| 6 | Applies to the local tree | PASS. `git apply --check` is clean. |

**9.3 Exception category.** Record: none applies; it is judged as a
plain bug fix.

**9.4 Decision.** This closes a memory-safety hole (an out-of-bounds
kernel write driven by device data) that has been in the code since
2007. The fix is 9 lines, trivially correct, leaves valid traffic alone,
and applies cleanly to 7.3.6. It is the same class as the author's
rtl8723bs fixes, which stable already took. The maintainer dropping `Cc:
stable` is a mild negative, but there is no recorded objection, and the
dropped Fixes: tag was inaccurate.

## Verification
- [Phase 1] `git show 076e00b142a25`: tags as quoted above; no Fixes: or
  Cc: stable in the applied commit.
- [Phase 2] Read `rx.c` and `struct rxpd` (`host.h:328`): `pkt_ptr` is
  `__le32`; `rxpackethdr` is 22 bytes; checked that the existing length
  check rules out underflow.
- [Phase 3] `git blame`: the buggy lines come from 876c9d3aeb989c and
  ece56191932623 (2007).
- [Phase 3] e45d8e534b675 (2009) is in HEAD but is newer than the buggy
  code.
- [Phase 3] `git log 076e00b142a25..origin/master -- rx.c`: no follow-
  ups.
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc1
  and not in HEAD.
- [Phase 3] Checked the author's sibling commits: wilc1000, rsi and
  cw1200-TX kept `Cc: stable`; libertas and cw1200 link_id lost it.
- [Phase 4] `b4 dig -a`: only v1. The thread mbox has one message, which
  carried `Fixes:` and `Cc: stable`. `b4 dig -w`: sent to linux-wireless
  and libertas-dev.
- [Phase 4] `lei` searches: no Johannes reply about the tags. The patch
  reached mainline in "Networking for 7.4". The rtl8723bs sibling fixes
  were posted for 5.10 through 7.3 stable.
- [Phase 5] Grepped for callers: `if_usb.c:626`, `if_sdio.c:257`,
  `if_spi.c:773`. Confirmed the USB path checks only the total length
  (30 bytes minimum, buffer size maximum), not `pkt_ptr`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of the upstream
  patch: clean.
- UNVERIFIED: Johannes's reason for removing `Cc: stable`; whether
  anyone has hit this on real hardware; whether the out-of-bounds write
  is practically exploitable.

**YES**

 drivers/net/wireless/marvell/libertas/rx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/marvell/libertas/rx.c b/drivers/net/wireless/marvell/libertas/rx.c
index c34d30f7cbe03..a9d1320d90b15 100644
--- a/drivers/net/wireless/marvell/libertas/rx.c
+++ b/drivers/net/wireless/marvell/libertas/rx.c
@@ -89,6 +89,15 @@ int lbs_process_rxed_packet(struct lbs_private *priv, struct sk_buff *skb)
 		goto done;
 	}
 
+	if (le32_to_cpu(p_rx_pd->pkt_ptr) >
+	    skb->len - sizeof(struct rxpackethdr)) {
+		lbs_deb_rx("rx err: pkt_ptr beyond packet\n");
+		dev->stats.rx_length_errors++;
+		ret = -EINVAL;
+		dev_kfree_skb(skb);
+		goto done;
+	}
+
 	lbs_deb_rx("rx data: skb->len - pkt_ptr = %d-%zd = %zd\n",
 		skb->len, (size_t)le32_to_cpu(p_rx_pd->pkt_ptr),
 		skb->len - (size_t)le32_to_cpu(p_rx_pd->pkt_ptr));
-- 
2.53.0

