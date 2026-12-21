Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873517;
	b=s9XyBRSUTpZD8LlIfawUezsiKjGcDjhXvBUFfqD/bmAc+HkOGK6VpbsOlOvWIYrXUL7C
	 oMe3zmxd6i2TPWExKD+TK89UPVaUon3Qz4Oy6sCDEWWA3/8MnYZX/w3wfwnROclcUciBu
	 WtY5Tfc8CC62K/OrqHUvFqaHnrrtvYOpmVsH6iUGKOsKtP2KaDRFxTh3IpR9qdG/2p+2q
	 nrCeTHhhD+2k2Jdcnhua2Kv35jAZWRLcTvMB0gLBRekceqOxrbjpoP5JR3z/1Yvnig9vu
	 W1fh2TlQWWmTWSpnZdEIYl5eQAgIJygzlOaGoFtzHIVhIFWGHQuTq1Kg3B8ZQBFpvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DBQOQz8KGl7OKfqurkDnIllfSId/51aJE2SUYw6LWnE=;
	b=zk9EL8RoaV2XAszm5vKLRY9CVKs9jA7tOfoxjq/IPB+ehyM/0TJZVW0B+rhemDE8Ts8l
	 2Hc8l1Iy9SV1ZPz3uzarNJnnO2GL/BZ3KMc6BEjwlV3YCtkes1axj5PK1yzzJZAIb/gZU
	 Kj9xlP5UwwxraUk6ycMwvsNVRAA9OQx8CP7aK5y0c4IJNyB03ufO1yV7nPEYEC4mgf+W4
	 bla9xYBpK31OXyjml2PDMWuEgtUX3IqJR6EmT5zH7B6W+ohPqtsieSsG42HawnRE7oke1
	 jFhmQ8OoA4//LYqXWcjO1dwlz+iy1SGe3CHJKwwNMisym+Lod80eif/MBdcQrEPPg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGvZBPVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95876606BA42;
	Mon, 21 Dec 2026 17:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGvZBPVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F105F1F000DA;
	Mon, 21 Dec 2026 17:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873517;
	bh=DBQOQz8KGl7OKfqurkDnIllfSId/51aJE2SUYw6LWnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGvZBPVOY44sgG6ge+dPh4xecKXYBVFxEKC0aZ5juPd/LU8n2pskc0GKpn45SQmc/
	 V8SJSjQ//fC0DyHrjvsI2s8zLge6ttCxFibTQjQpsy7HIqfrvB0lyRGZwpNoj6FoWs
	 4CdeTyy7iaEUCfwwqiXrxM0pTpqS3Lf0/WuSllW+KzrOgMkYtEpT2YFEUV+lpD+dFP
	 Lzp7xG8o+PETY1QFPIdQg5Ao23NafE5v0deonyedqPvXxSAXBKlS39fK4WOK692Max
	 oW1FqE2iyZy4dWTWVn6uQJSv8QCXAthWgmYGY5uqy6Ohv10WqEzD4aLfazkcKqOG9k
	 WNlmD7IywUxrQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hanson Wang <hanson.wang@ugreen.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: usb: aqc111: fix set_mac_address return value
Date: Mon, 21 Dec 2026 11:51:28 -0500
Message-ID: <20261221171316.1184659-173-sashal@kernel.org>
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

From: Hanson Wang <hanson.wang@ugreen.com>

[ Upstream commit c3a1ddd5e116540912441606a2cd4b944be1622a ]

aqc111_set_mac_addr() returns the result of aqc111_write_cmd() on
success. That function wraps usb_control_msg(), which returns the
number of bytes transferred (6 for ETH_ALEN) rather than zero.

Callers such as netif_set_mac_address() and bonding treat any
non-zero return value as failure when setting the MAC address.

Return 0 on success and propagate negative error codes on failure.

Signed-off-by: Hanson Wang <hanson.wang@ugreen.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261016124858.1939743-1-hanson.wang@ugreen.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Should c3a1ddd5e1165 ("net: usb: aqc111: fix set_mac_address return
value") go to v7.3.6?

Yes. Changing the MAC address on any aqc111 USB adapter has been broken
since the driver gained MAC support in v5.0. Every change is reported as
a failure even though the address was actually set. The fix is 5 lines,
it applies cleanly to this tree, and it went in through the netdev fixes
tree.

### What the bug is
- `aqc111_set_mac_addr()` (`drivers/net/usb/aqc111.c:464`) returns
  whatever `aqc111_write_cmd()` returns.
- That ends up as the result of `usb_control_msg()`, which on success is
  the number of bytes written. For a MAC address that is 6, not 0.
- `netif_set_mac_address()` (`net/core/dev.c:10135`) treats any non-zero
  value from the driver as an error and returns early. By then
  `eth_mac_addr()` has already changed `dev->dev_addr` and the hardware
  has been programmed. Because of the early return:
  - the `NETDEV_CHANGEADDR` notifier never runs, so bridge, IPv6
    addrconf, ARP and other listeners never learn about the new address;
  - `addr_assign_type` is not set to `NET_ADDR_SET`.

What users see:
- **`ip link set dev X address ...`**: `do_setlink()` jumps to its error
  exit and netlink acks with error = 6, so iproute2 reports a failure.
- **Bonding**: when the adapter is enslaved, `bond_enslave()`
  (`bond_main.c:2077`) logs "Error 6 calling set_mac_address" and the
  enslave fails. As far as I can tell from reading `bond_enslave()`,
  this happens in the default `fail_over_mac` mode, so these adapters
  can't be bonded.
- **Bond MAC changes**: `bond_set_mac_address()` (`bond_main.c:4857`)
  unwinds the change.
- **`SIOCSIFHWADDR` ioctl**: returns 6, which userspace counts as
  success, but the notifier is still skipped. The new address is half-
  applied.

### The fix
Store the return value, pass on anything negative, and return 0
otherwise. It is obviously correct: the error path is unchanged, the
success path now returns 0, and the function's only caller is the
`ndo_set_mac_address` hook. I see no regression risk.

### History and tree checks
- **Origin of the bug:** `git blame` puts all of `aqc111_set_mac_addr()`
  in df2d59a2ab6c9 ("Add support for getting and setting of MAC
  address", merged for v5.0). It is unchanged in v7.3.6.
- **Upstream:** c3a1ddd5e1165 is on origin/master and was applied to
  netdev/net. No other commit in this tree has fixed the same thing.
- **Applying here:** `git format-patch | git apply --check` returns 0,
  so it applies cleanly with no prerequisites.
- **Hardware covered:** Aquantia AQC111U/AQC112U adapters, plus the
  ASIX, TRENDnet and QNAP device IDs in this driver.

### Review on the list
- **v1 (2026-07-03):** At Andrew Lunn's request, the author checked the
  other `drivers/net/usb` drivers and found aqc111 was the only one with
  this bug. Andrew Lunn gave his Reviewed-by.
- **Jakub Kicinski** asked for an indentation fix only.
- **v2 (2026-10-16):** Simon Horman gave his Reviewed-by. The sashiko
  bot found no issues. There were no objections or NAKs, and nobody
  discussed stable either way.
- **Who hit it:** the author works at UGREEN, which sells adapters, so
  this was apparently found by a vendor on real hardware. There is no
  separate user bug report.

### Stable rules checklist
| Rule | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Trivial return-value
normalization; two netdev reviewers |
| Fixes a real bug | PASS | `ip link` reports failure, enslaving to a
bond fails, the notifier is skipped |
| Important enough | PASS (medium) | MAC configuration and bonding are
broken on this hardware; no crash or data loss |
| Small and contained | PASS | +6/−2 lines in one function of one driver
|
| No new features | PASS | Nothing added |
| Applies to this tree | PASS | Clean apply |

Weighing it up: the benefit is moderate, since it affects users of this
hardware rather than everyone, but the bug breaks a common operation
completely. The risk is about as low as it gets. None of the exception
categories (device IDs, quirks and so on) apply; it qualifies as a plain
bug fix.

### Verification
- [Phase 1] Read the subject, tags and body: Reviewed-by Simon Horman,
  Link to the v2 posting, no Fixes: tag or Reported-by.
- [Phase 2] Diff: one hunk in `aqc111_set_mac_addr()`, +6/−2 lines. Read
  `__aqc111_write_cmd()` and `aqc111_write_cmd()` (lines 83–138) and
  confirmed they pass the `usb_control_msg()` result straight back.
- [Phase 2] `drivers/usb/core/message.c:147` documents that
  `usb_control_msg()` returns the number of bytes transferred.
- [Phase 3] `git blame` on lines 464–475 shows df2d59a2ab6c9; `git
  describe --contains` puts it in the v5.0 merge window.
- [Phase 3] Upstream commit is c3a1ddd5e1165 (`git describe --contains`:
  next-20261026). The only earlier upstream change to the file,
  069c8f5aebe4d, is already in HEAD.
- [Phase 4] `b4 dig -a` found v1 (2026-07-03) and v2 (2026-10-16).
  Pulled all 13 messages with `lei q`: Andrew Lunn's R-b and driver
  audit, Jakub's indentation nit, Simon's R-b, sashiko clean, patchwork-
  bot confirms netdev/net.
- [Phase 5] Callers: `net/core/dev.c:10135`, `rtnetlink.c:3227` and its
  error exit (netlink ack check at `af_netlink.c:2592`), `dev_api.c:96`,
  `dev_ioctl.c:561`, `bond_main.c:2077` and `4857`. Each one treats non-
  zero as failure.
- [Phase 6] Tree is v7.3.6 (Makefile 7.3.6); the buggy code is present
  and `git apply --check` returns 0.
- [Phase 7] PERIPHERAL: one USB Ethernet driver. Device IDs read from
  lines 1472–1476.
- [Phase 8] Failure mode: MAC change reported as failed, bond enslave
  fails, notifier skipped. Severity MEDIUM, functional rather than a
  crash.
- UNVERIFIED: how other userspace tools handle a positive netlink ack
  error. Only the kernel side was traced.
- UNVERIFIED: any end-user bug reports beyond the author's own.

**YES**

 drivers/net/usb/aqc111.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/aqc111.c b/drivers/net/usb/aqc111.c
index dd53f413c38f6..12a99df77f0d3 100644
--- a/drivers/net/usb/aqc111.c
+++ b/drivers/net/usb/aqc111.c
@@ -471,8 +471,12 @@ static int aqc111_set_mac_addr(struct net_device *net, void *p)
 		return ret;
 
 	/* Set the MAC address */
-	return aqc111_write_cmd(dev, AQ_ACCESS_MAC, SFR_NODE_ID, ETH_ALEN,
-				ETH_ALEN, net->dev_addr);
+	ret = aqc111_write_cmd(dev, AQ_ACCESS_MAC, SFR_NODE_ID,
+			       ETH_ALEN, ETH_ALEN, net->dev_addr);
+	if (ret < 0)
+		return ret;
+
+	return 0;
 }
 
 static int aqc111_vlan_rx_kill_vid(struct net_device *net,
-- 
2.53.0

