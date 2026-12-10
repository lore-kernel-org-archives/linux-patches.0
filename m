Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914469;
	b=h0/AK5xULJ5jPKjc/pOr1Xa3KUzUlkMsJkrZodzG4AniyTtv/QIgS4CdtrSN03MMBu4t
	 7+szCngztKXAOM1H1kSEDe6KHKWUKUkhQGHjrz7FRIiV54hPjylFifpI46tzk4h0q7l3u
	 4CyJ4q4hy24ODKtFphuDJSMd4OGoZVgPIwq9F0lwqHWOrZYKxTeN5GSMc/8RIEy9J0fZj
	 yOdXipTAGklK5oD8oyc/p5NGkYitvhE3n+IHCk//1XcaKUrg2+MOJlpo0Lqb0b8TfkSfO
	 BMM1ZQx0t1TBAlBhCIASk+1ie/5dmyvziDdlfjRXtFG4oasja0czJSershXq59vYOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sqXzOf8H18EhgoN7r4OTdv3sNfNXp9m3oGAXURmyxo=;
	b=TK5fTZcnThjgLZP1wA+ciPbMkmdZQEtrHIqTiuaMdcGpZpR2HbtRDdTeK/+zFLZR5EL0
	 xtNbeBE31lUsyaqLvhCGwRCe3fHvCLrDH9R/n9SLh7cGN1xPYX0MHcT9Qo8WelhS16jvR
	 82Q/Mp13kfVw61Nvz8zaQnyGaOFB9ngnY/ruFXaoE9ZgoK0Wed/p4TXn+H33cPSwtVlbW
	 ZU5jnt5tDSMYm013vdXfl+cyxaAw3h0VeFgBD7ghVboKZlaYCVXNgpbtl/eAkuKoTgjmj
	 mEqfUbTD26rABcbWt4wvZlRqlvyvR5o+aWNqJ3u+4LBcLwWrUwsnpUZOrW1MkIqM4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HSipBP4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F264606A327;
	Thu, 10 Dec 2026 14:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HSipBP4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7499F1F00936;
	Thu, 10 Dec 2026 14:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914469;
	bh=+sqXzOf8H18EhgoN7r4OTdv3sNfNXp9m3oGAXURmyxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HSipBP4hmRkAWIwFmi3/wSBjJ6/NnSC/KI/wxLUCdH2bN0IPeT4eeq0+zix0El66T
	 QMbKB04P0VXl4N+K/dmoljcT+5mOzHIjZPr8Edo3U6dxHeH91Q9XC7cn4+QwhwG5XY
	 eHqEihdlzVW6kdelmlywUNiHH88C41MdkF9uu+jU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 280/592] xsk: parse Tx batches in packet units for all shared-UMEM pools
Date: Thu, 10 Dec 2026 14:35:51 +0100
Message-ID: <20261210134039.561462661@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Magnus Karlsson <magnus.karlsson@intel.com>

[ Upstream commit 0d546d385c3045e9b76a3b62e490cb8e0a755baf ]

Zero-copy drivers that use xsk_tx_peek_release_desc_batch() are meant to
receive only complete packets of at most xdp_zc_max_segs descriptors.
Single-socket pools and shared-UMEM pools with XDP_UMEM_SG_FLAG get this
from xskq_cons_read_desc_batch(), which also drains invalid and
oversized packets. Shared-UMEM pools without XDP_UMEM_SG_FLAG still use
xsk_tx_peek_release_fallback(), which peeks one descriptor at a time,
on the assumption that such pools never carry multi-buffer packets.

That assumption does not hold. Descriptor validation accepts
XDP_PKT_CONTD whether or not the UMEM has XDP_UMEM_SG_FLAG, so
descriptors from such a pool can form multi-buffer packets, as they
already do on a single-socket pool. The fallback then hands the driver
a batch that can end in the middle of a packet, packets longer than
xdp_zc_max_segs, and, as xsk_tx_peek_desc() moves on to another socket
when the per-socket budget runs out, descriptors of another socket in
the middle of a packet. On ice, a packet with more than eight data
descriptors triggers a malicious driver detection event.

Use xsk_tx_peek_release_shared_desc_batch() for all shared-UMEM pools,
so that they are parsed like a single non-SG socket, and remove the now
unused fallback.

Implemented a test for this in xskxceiver that opens two sockets in
shared_umem mode and from one socket sends a packet with too many
fragments in between two single-fragment packets. Without this patch,
the NIC resets, but with it the two single-fragment packets are
received and the test passes.

Fixes: d5581966040f ("xsk: support ZC Tx multi-buffer in batch API")
Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261124134808.1103307-1-magnus.karlsson@intel.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 028791b80fbbc..07523df68cb44 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -523,18 +523,6 @@ bool xsk_tx_peek_desc(struct xsk_buff_pool *pool, struct xdp_desc *desc)
 }
 EXPORT_SYMBOL(xsk_tx_peek_desc);
 
-static u32 xsk_tx_peek_release_fallback(struct xsk_buff_pool *pool, u32 max_entries)
-{
-	struct xdp_desc *descs = pool->tx_descs;
-	u32 nb_pkts = 0;
-
-	while (nb_pkts < max_entries && xsk_tx_peek_desc(pool, &descs[nb_pkts]))
-		nb_pkts++;
-
-	xsk_tx_release(pool);
-	return nb_pkts;
-}
-
 static void xsk_tx_commit_batch(struct xsk_buff_pool *pool,
 				struct xsk_tx_batch *batch)
 {
@@ -683,11 +671,6 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_pool *pool, u32 nb_pkts)
 
 	umem_shared = !list_is_singular(&pool->xsk_tx_list);
 
-	if (umem_shared && !(pool->umem->flags & XDP_UMEM_SG_FLAG)) {
-		rcu_read_unlock();
-		return xsk_tx_peek_release_fallback(pool, nb_pkts);
-	}
-
 	/* This is the backpressure mechanism for the Tx path. Try to
 	 * reserve space in the completion queue for all packets, but
 	 * if there are fewer slots available, just process that many
-- 
2.53.0



