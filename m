Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912329;
	b=4k+g+Q28+QFxJToCI/rOVVkXtezOAr9TihS2yz/GkiYyN0LbQBJE7AaGYFpgE8dWA5ur
	 FfpRY5zndJcSfAQXE0C4/j82DMNlhaek4r7vHac4nVrTlEje+Me0cRSJsH8GMs3RPcCeq
	 QDSMKqnD5ebwNC2nk4MJ8D+JwR9WH+xxi0INbAN0q+PFexQSPLw13tUt6QyyheyGfU40Q
	 UnKdP7F8kICKbVZlbuj2/XJWExQCCb9/0+vKMtmd0m1FWy/sDXSPvHKVGAI9IVXxK3iK4
	 f5IxvFj0g93S9H1ZEBnP6L5SQiMeRvPE79uyngToojfhwEVAD/Kxe5kCAOh4j+tGjbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8TyTUx9pYsVCdbOfYZXc9qAOiGVe5Z+iKUdUfAMHD8Y=;
	b=kt1jvLVQoP0BMVDJEoNg6nR0Kkfpf5sefBuGi0+MVY2LM7YAR5ufzRqObdSwVWOOrx87
	 3+XirSLlB6gkrvCAimegjDBn5GRHAlafrYP5Q6M++WyQZgiqy5gpDCFsNWnzTHkLvuKN3
	 v/HJr8Ms/9iMy2ee2nGJOSWCx/KaN+ttdREG8hOHq4aG88m15ZWlFwr8iftU33956PbBB
	 BsVWJnSQdUNjlGCVmiZkG1tJ2HRfD9hDUq5i7XBJvElcbVTccE5B7qjw/s7+Sfn6/NZ5M
	 OIcR1Yo/K86bQ+QxK2yJWqDGRxM/YEO2PmmRkDwSnf2UGD5R8pbD9H1pyPUc4+oGdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r21N9jUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85483606A31A;
	Thu, 10 Dec 2026 14:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r21N9jUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D751B1F00A04;
	Thu, 10 Dec 2026 14:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912329;
	bh=8TyTUx9pYsVCdbOfYZXc9qAOiGVe5Z+iKUdUfAMHD8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r21N9jUuCZuQAPYwDh4sh2XkQh5eJBe+qTZoZ62vS4y+9I/stUhTOIU2IOmCOEF4D
	 hlBw1/O5tuGQODtIJsXNUoG/KTfI+hHDs7ssAO/TE/vj0slr68kDJrqfeVNDqN2Q7z
	 OXQqv4NU1jiZJTXLfW4gTNPYdwflnmCZHCD38JJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 277/588] xsk: parse Tx batches in packet units for all shared-UMEM pools
Date: Thu, 10 Dec 2026 14:35:49 +0100
Message-ID: <20261210134039.209712586@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 081695428431f..d56bb195aa515 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -534,18 +534,6 @@ bool xsk_tx_peek_desc(struct xsk_buff_pool *pool, struct xdp_desc *desc)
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
@@ -693,11 +681,6 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_pool *pool, u32 nb_pkts)
 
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



