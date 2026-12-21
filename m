Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869154;
	b=HpUaeYZSBYbct24tFGiRMcVGhIb3bYaBfN9exaDGIgKjtSp0GPBUpKwk7BedhCJ6fnr5
	 r29HZeVwRDxuMJzxG5P0SLE2AzMPIC/eMBciMb9gRZNvreP16OvjQeL/Z0TZDTQLt+TLc
	 McIQjHbpTEkiSx2D1wbiF4AM5sNqx1R5ZxdqGYCbC0MFypz8GGo+7eMVh8x1V/UdnEfZz
	 stQVe76/VIDkq/QRC6gQJysaxeuryOwzwo+VAhFN/LGbvleT2RTXzgPVPqR2E12DrRP2J
	 qPCN+Hu50U+plabnhTtfTHU4YnN0/o7qDbmdSkat/Ry+A4SXPWZ8Li0K9du5diRAaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J1aOt8EP5V8bxH3skHD++mDoxjCz8Sgav8IUpL0DzA4=;
	b=havEGEIXd0ddmyH5m+zc7sI+UlHkZ7z/mv2+GwbNVZtfcetqfQK+7OGBdPuTt3VMuFdC
	 byzMBXSot11AnhUKR6bBFnffGBMCtQ/9RD1gG9Tj/WUd5kMabjSoIxQZca+prD+4RRY1i
	 pglYJ5ihCb8rTGTA80FJj+EGDzUVY82RxQchFBvKevIyvHGSp5k94BZoV37oK8B/9MGcW
	 s8i6TNUVOFjKh9CI0EOtyPP2BYqHNutBbQT/oBpf3ARu6gNqde9Odc0YQRlcsbqVi1NmX
	 SrTifZEqBKqJGx6AmuBBc7YUI8HSQGuaXrpZpzcxdeA4uMfC68DQyOUTFgY/VGnO8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oE4NHsFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10252606A31A;
	Mon, 21 Dec 2026 16:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oE4NHsFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D3E1F000D9;
	Mon, 21 Dec 2026 16:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869153;
	bh=J1aOt8EP5V8bxH3skHD++mDoxjCz8Sgav8IUpL0DzA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oE4NHsFv7ua78kYXHGqx7a3Z465Ci8mnTyevHpadEsZjy/KdseKFOv+uihg/4H5+L
	 pY8+/1wImEqvlBB4MaWMvYbEF2XXYW7dA6RvG8jda2GN/zJ/Suw6LK3BOa3/PtUyFW
	 leoPdy4aLrAFqfn2i8ILtt7cSpi66rQD/Q8FfCYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 284/359] xdp: Size zero-copy skbs from the data, not the frame size
Date: Mon, 21 Dec 2026 16:53:04 +0100
Message-ID: <20261221155112.645222831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit 23a1fa73d5addd61a8d2808e9ab77388ec0ac281 ]

xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
buffer, with the skb shared info at its end. Only multi-buffer pools
reserve tailroom, so a device may fill a single-buffer XSk frame to its
end. Packet data then overwrites the whole shared info of the new skb,
320 bytes on x86_64, its flags, frag list and destructor_arg included.
With 2K chunks, no UMEM headroom and the default MTU, a 1514 byte frame
that XDP passes on ice, idpf or gve needs 256 + 1514 + 320 = 2090 bytes
and gets 2048, and the sender controls the first 48 bytes.

The copies of the head and the fragments also round the length up to
16 bytes, and read and write past the data, with 4K chunks past the
end of the page.

Size the head from the data, and copy the exact length. Heads larger
than a page come from kmalloc, not the page pool.

Found again by an AI code review agent, and the 2K case by reading the
code. Reproduced out of tree, with a test module and the AF_XDP
page-pool RFC on fbnic in QEMU.

Reported-by: Clément Lecigne <clecigne@google.com>
Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261210075229.2611142-3-bjorn@kernel.org
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd6493..33a6740b411f3 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -709,7 +709,7 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 		}
 
 		memcpy(page_address(page) + offset, skb_frag_address(frag),
-		       LARGEST_ALIGN(len));
+		       len);
 		__skb_fill_page_desc_noacc(sinfo, i, page, offset, len);
 
 		tsize += truesize;
@@ -723,6 +723,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 	return true;
 }
 
+static struct sk_buff *xdp_zc_alloc_head(struct page_pool *pp,
+					 struct net_device *dev, u32 size)
+{
+	u32 truesize = SKB_HEAD_ALIGN(size);
+	struct sk_buff *skb;
+	void *data;
+
+	if (truesize > PAGE_SIZE)
+		return __netdev_alloc_skb(dev, size, GFP_ATOMIC | __GFP_NOWARN);
+
+	data = page_pool_dev_alloc_va(pp, &truesize);
+	if (unlikely(!data))
+		return NULL;
+
+	skb = napi_build_skb(data, truesize);
+	if (unlikely(!skb))
+		page_pool_free_va(pp, data, true);
+
+	return skb;
+}
+
 /**
  * xdp_build_skb_from_zc - create an skb from XSk &xdp_buff
  * @xdp: source XSk buff
@@ -730,7 +751,8 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  * Similar to xdp_build_skb_from_buff(), but for XSk frames. Allocate an skb
  * head, new buffer for the head, copy the data and initialize the skb fields.
  * If there are frags, allocate new buffers for them and copy.
- * Buffers are allocated from the system percpu pools to try recycling them.
+ * Buffers are allocated from the system percpu pools to try recycling them,
+ * except a head that does not fit into a page.
  * If new skb was built successfully, @xdp is returned to XSk pool's freelist.
  * On error, it remains untouched and the caller must take care of this.
  *
@@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  */
 struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
 {
+	u32 size = xdp->data_end - xdp->data_hard_start;
 	const struct xdp_rxq_info *rxq = xdp->rxq;
 	u32 len = xdp->data_end - xdp->data_meta;
-	u32 truesize = xdp->frame_sz;
 	struct sk_buff *skb = NULL;
 	struct page_pool *pp;
 	int metalen;
-	void *data;
 
 	if (!IS_ENABLED(CONFIG_PAGE_POOL))
 		return NULL;
 
 	local_lock_nested_bh(&system_page_pool.bh_lock);
 	pp = this_cpu_read(system_page_pool.pool);
-	data = page_pool_dev_alloc_va(pp, &truesize);
-	if (unlikely(!data))
-		goto out;
 
-	skb = napi_build_skb(data, truesize);
-	if (unlikely(!skb)) {
-		page_pool_free_va(pp, data, true);
+	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
+	if (unlikely(!skb))
 		goto out;
-	}
 
 	skb_mark_for_recycle(skb);
 	skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
 
-	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
+	memcpy(__skb_put(skb, len), xdp->data_meta, len);
 
 	metalen = xdp->data - xdp->data_meta;
 	if (metalen > 0) {
-- 
2.53.0



