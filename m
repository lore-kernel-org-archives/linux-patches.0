Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915978;
	b=xQbs1ztXVuENjlnvW6GbkU5X5YoTBj7vi1TbBdilmMPOdJekRXbhEY32Zv3s1e3NvuNy
	 XmQmuWLD309izjCmqLZV27he3DWoZ45mihPnDT0dgVmVYExzhdidiSmQ59iFL5pKJkNs+
	 /9VmOqqgk7K3dBgJI5zgOWCXtXfCx1lE43/LbNzBlRSw1ict6/qr/7HgYCOJ5uufIWwmD
	 6MILTFyLvjkX/VdEdO5y1RGz1g0GSsGre+xm97JzS412aXtSIfis8pn1UZGIHi8Gf95R1
	 vx+qspsso1JwxhvfU5pNTxA+f+87SLEHymfksOh9hzZ/hRoVxTsV/e3dO3cOOtckPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kmsfcQcFFBMkthTMrqiwNzD6Om7V6hm5NxR8g8a74lg=;
	b=pZjRA/xzNvCNr4mFfGadKseA0y/T+owLf+MOcQSYWmpAeaN8zvqQf+80yyxQOExaas7G
	 wpPj1vakdWWO27eOb3J/Pw+du6B0pbS9yFge2TdD3CZMCywFPG/9w+N3kXpghVVW0Omjj
	 Ivt8f2fMEtGDN95Qx9kYujbHAYhZRIHwXkgPzADSZHFEmcrPi9uiCRfLE2EeDA1HQOipy
	 V1svZxcG7KirN1qH+L0uX6EibqoQ4NOwaNlUuMv5EqNyH1kCdrvf/Zlw0K4VFakbBGI0l
	 Zo3a7yfRfMDUlqmJdsCnVh1nzU3+24YGVbOwSMLwpc7ePoOy9mMcmNXAOOcbSids+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=szrCf3z9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFCB606A330;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=szrCf3z9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4966F1F00A07;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915977;
	bh=kmsfcQcFFBMkthTMrqiwNzD6Om7V6hm5NxR8g8a74lg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=szrCf3z9a08H7YpuQoYsnsyEyJOCzWDvtG6zEPtoOV5+0WWjv0+qCSzgkElYTgsbv
	 s31quE1h/nx/ub9AILDfx54I4kXh16pG+U4h4XPwQy4xBzvTc1ZFpwdvGZW17qI0vb
	 JHYYfVyTvHo3R8qi6RwMmHtPlKV2oM/73HBZd4TQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 218/502] tipc: free the tunnel packets when failover tunnelling stops early
Date: Thu, 10 Dec 2026 14:36:06 +0100
Message-ID: <20261210134028.996378567@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit 1ad5ef488d42320cdec2cdaeef1ea4741c3207d6 ]

tipc_link_tnl_prepare() returns from the middle of its tunnelling loop
when a packet does not fit the tunnel link MTU and the peer lacks
TIPC_TUNNEL_ENHANCED, when fragmenting such a packet fails, and when a
tunnel packet cannot be allocated. The tunnel packets already built on
the local tnlq are leaked, and for FAILOVER_MSG the receive side
hand-over at the end of the function (drop_point, failover_reasm_skb,
deferdq) is skipped.

Purge tnlq on these paths and go on with the hand-over. The earlier
return taken when the dummy tunnel packet can't be allocated leaks
nothing but skips the same hand-over, so take the same exit there.

Reproduced on net (af6737b90668) under QEMU with kmemleak, with two
guests joined by two TIPC eth links: MTU 9000 (active) and MTU 1500
(standby). The receiving guest runs the same kernel with
TIPC_TUNNEL_ENHANCED removed from TIPC_NODE_CAPABILITIES, to stand in
for a peer whose kernel predates that capability; the sending guest's
kernel is unmodified. The sender blocks the MTU 9000 link in both
directions with tc, sends three 100 byte messages and one 4000 byte
message, and waits for the link to fail. Without this patch that logs

  tipc: Link tunneling error, too large msg <0, 2>: 4040!

In four runs without this patch, kmemleak reported three skbs (six
objects) allocated by tipc_link_tnl_prepare() in two, five leaks whose
details were not captured in one, and nothing in one. From one of the
two, run on a rebuild of the same commit with debug info enabled,
decoded and trimmed:

  unreferenced object 0xff11000005117b80 (size 472):
    backtrace (crc 539599dc):
      __alloc_skb (net/core/skbuff.c:705 (discriminator 2))
      tipc_buf_acquire (include/linux/skbuff.h:1441 net/tipc/msg.c:72)
      tipc_link_tnl_prepare (net/tipc/link.c:2055)
      __tipc_node_link_down (net/tipc/node.c:1053)
      tipc_rcv (net/tipc/node.c:2008 net/tipc/node.c:2186)
      tipc_l2_rcv_msg (net/tipc/bearer.c:721 (discriminator 1))

In one run with this patch the same test logs the warning and kmemleak
reports nothing. With a 1000 byte message instead of the 4000 byte one,
all four messages reach the receiver over the tunnel with and without
this patch. The allocation failure paths and the skipped hand-over were
found by reading the code and were not exercised. Apart from the
receiver's capability change, no kernel changes, fault injection, debug
code or delays were used. There are no TIPC selftests to run.

Fixes: 2320bcdae628 ("tipc: fix changeover issues due to large packet")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261125155411.66090-1-astellman@stellman-greene.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/link.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index 9bdb054eafaa4..12facdc7ed18a 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -2021,7 +2021,7 @@ void tipc_link_tnl_prepare(struct tipc_link *l, struct tipc_link *tnl,
 			      0, 0, TIPC_ERR_NO_PORT);
 	if (!skb) {
 		pr_warn("%sunable to create tunnel packet\n", link_co_err);
-		return;
+		goto out;
 	}
 	__skb_queue_tail(&tnlq, skb);
 	tipc_link_xmit(l, &tnlq, &tmpxq);
@@ -2061,7 +2061,7 @@ void tipc_link_tnl_prepare(struct tipc_link *l, struct tipc_link *tnl,
 				if (rc) {
 					pr_warn("%sunable to frag msg: rc %d\n",
 						link_co_err, rc);
-					return;
+					goto out;
 				}
 				pktcnt += skb_queue_len(&frags) - 1;
 				pktcnt_need_update = true;
@@ -2069,19 +2069,19 @@ void tipc_link_tnl_prepare(struct tipc_link *l, struct tipc_link *tnl,
 				continue;
 			}
 			/* Unluckily, peer doesn't have TIPC_TUNNEL_ENHANCED
-			 * => Just warn it and return!
+			 * => Just warn it and stop tunnelling!
 			 */
 			pr_warn_ratelimited("%stoo large msg <%d, %d>: %d!\n",
 					    link_co_err, msg_user(hdr),
 					    msg_type(hdr), msg_size(hdr));
-			return;
+			goto out;
 		}
 
 		msg_set_size(&tnlhdr, pktlen + INT_H_SIZE);
 		tnlskb = tipc_buf_acquire(pktlen + INT_H_SIZE, GFP_ATOMIC);
 		if (!tnlskb) {
 			pr_warn("%sunable to send packet\n", link_co_err);
-			return;
+			goto out;
 		}
 		skb_copy_to_linear_data(tnlskb, &tnlhdr, INT_H_SIZE);
 		skb_copy_to_linear_data_offset(tnlskb, INT_H_SIZE, hdr, pktlen);
@@ -2099,6 +2099,9 @@ void tipc_link_tnl_prepare(struct tipc_link *l, struct tipc_link *tnl,
 		}
 
 	tipc_link_xmit(tnl, &tnlq, xmitq);
+out:
+	/* Empty unless tunnelling stopped early */
+	__skb_queue_purge(&tnlq);
 
 	if (mtyp == FAILOVER_MSG) {
 		tnl->drop_point = l->rcv_nxt;
-- 
2.53.0



