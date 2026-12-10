Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916263;
	b=PK6yPie0sLZfnj2kH3flGMsu6EA9Rhz9K7GW7b3jnKHI/xcQ+npThJpa6EmlamQaWQ1F
	 a2kdKuS8vDqBpq4hBDjr4wK13KZEYqxCkuOkVd7s4IJgmz2hpB6whlwSazKGxgsWJXiFg
	 k93OMVZeforAnOdrN39i0gnMiFa77xK/SjWtjV+mb2eI888E2uSRh0s5pcjB+jz8o3RmL
	 VRWNEugHsyhxmvrsLsbQzL/HMeP4x0ZRX0Kbc/LMrmk+gnn3bSnQy2Tc7MyzibxCICJRW
	 h99Y+8ndTveVv9ZnypUkXG1xanT9fVT6WmICrEGdjFFRYPB5k50pmydL5Ro54SPJ25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6XuppfnNujFltVqBfpr03Sise/Qepp7JbjfxiqRxcr0=;
	b=HFnP84BxIXWUR5xq//kpIOou6Dv8lOF0n43V/wGd6pl0OYbRjd2mk7Buw9P2Jut7lDJK
	 jXNP4NvsZ21QLeTT9ZOzUibnGyrvgnpjFVRlcXLXCK6ANBKMYuwb52x6Fj+yFp6q2j9+9
	 V4W6WW5Zatv+llOlSbfWCfwEFPkf0xOMMRU7mNGKSy8qZdwGcqgoYVH6YoJlXYF1+Zgb7
	 SlWBJQOFFq9+f08nVD2qAIIDaMDqLXGP9a07IbfMVBmZBSoKc5gio7w7DtdqYVMMcxRIw
	 HiPtGarlRV7ac6t6fA9Nxt++Nq4/KkatnklIQQesE4VhZ26P2rJRQWMa7FO2oRX2ASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1LZUddvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75AE606A325;
	Thu, 10 Dec 2026 15:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1LZUddvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3158E1F00A12;
	Thu, 10 Dec 2026 15:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916263;
	bh=6XuppfnNujFltVqBfpr03Sise/Qepp7JbjfxiqRxcr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1LZUddvFh1s7Tm4JANRRQ44CAjcbu/LbM2B2cGYncKA3HPasrVYPqw5SJVk7xZeB/
	 kp4bssu6yBlmOLywJXYB94xDww7unYT50HMpICZiRSx9Id6htYQmUSJWHmuoQw4+Zu
	 F3MsWUarmqTa2B672lZaQp6ro9gLSHyEmEHCV37I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Duyck <alexanderduyck@fb.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 309/502] net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist
Date: Thu, 10 Dec 2026 14:37:37 +0100
Message-ID: <20261210134031.374363835@linuxfoundation.org>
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

From: Alexander Duyck <alexanderduyck@fb.com>

[ Upstream commit fdca4b030c78fa2773a94fda3a6dc3ce5558a727 ]

The netif_needs_gso function lets a GSO skb reach the device unsegmented
when it is CHECKSUM_PARTIAL or CHECKSUM_UNNECESSARY. The second case was
added for FCoE, whose transmit path marked CRC offload that way at the
time. Commit 253aab0597d9 ("fcoe: Use CHECKSUM_PARTIAL to indicate CRC
offload") moved FCoE back to CHECKSUM_PARTIAL but left the exemption in
place, with nothing left that needed it. Fraglist GSO, added later, is
its only user today, as its segments already carry valid checksums.

A TCP GSO skb can still arrive as CHECKSUM_UNNECESSARY without being
fraglist. Hardware LRO builds its aggregates that way, for example mlx5
sets SKB_GSO_TCPV4 or SKB_GSO_TCPV6 and CHECKSUM_UNNECESSARY, without
SKB_GSO_DODGY. IP forwarding and bridging turn LRO off, but a tc mirred
redirect does not, so such an skb can be sent out another device. It
has no csum_start and its TCP checksum field is whatever the aggregate
left there. Drivers that only set up TSO for CHECKSUM_PARTIAL, such as
fbnic, i40e and ice, then send the whole skb as one oversized frame
with a bad checksum.

Have the validate_xmit_skb function mark any CHECKSUM_UNNECESSARY GSO
skb other than fraglist as CHECKSUM_NONE, which means the same on
transmit but is not exempt in the netif_needs_gso function. The
__skb_gso_segment function then unshares the header and the TCP GSO
code sets the skb up as CHECKSUM_PARTIAL, so a device with TSO segments
it in hardware. Without TSO, and for UDP, it is segmented in software.
The callers of the netif_needs_gso function that decide on segmentation
for themselves, such as tap, are left as they are.

Found by code inspection. In QEMU with an emulated fbnic, TCPv4 and
TCPv6 GSO skbs built this way each went out as a single 11 KB frame
with a bad TCP checksum. With this change they are segmented into
MSS-sized frames with valid checksums.

Fixes: 253aab0597d9 ("fcoe: Use CHECKSUM_PARTIAL to indicate CRC offload")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Inserted the unchanged upstream code immediately before netif_skb_features() because validate_xmit_unreadable_skb() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index c7bf8ec327cae..3d85a5de57054 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3752,6 +3752,18 @@ static struct sk_buff *validate_xmit_skb(struct sk_buff *skb, struct net_device
 {
 	netdev_features_t features;
 
+	/* Only fraglist GSO, whose segments already carry valid checksums,
+	 * can be handed to a device as CHECKSUM_UNNECESSARY. Any other GSO
+	 * skb has no csum_start for the device to segment from. NONE means
+	 * the same on transmit, but makes netif_needs_gso() send it to the
+	 * GSO code, which turns TCP into CHECKSUM_PARTIAL for TSO and
+	 * segments anything the device cannot offload in software.
+	 */
+	if (unlikely(skb->ip_summed == CHECKSUM_UNNECESSARY &&
+		     skb_is_gso(skb) &&
+		     !(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST)))
+		skb->ip_summed = CHECKSUM_NONE;
+
 	features = netif_skb_features(skb);
 	skb = validate_xmit_vlan(skb, features);
 	if (unlikely(!skb))
-- 
2.53.0



