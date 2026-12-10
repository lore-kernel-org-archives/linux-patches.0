Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916163;
	b=mHm24hms9qWccLd49GKy1RcjAXG5UwL5i8a+9a+ucP5kKRRmGdpZLdOWToRU/hcmPtB8
	 YJ48OIHSp+KUpSRi4b5F2M1PN8pNq8HzMYG+khfGiI+ABgTCX+DF0QnockVWQVWuzMosq
	 0g6WzZv56vYwFXgYwZ0b8hl1wtulzTw1UVSj9rRsZ6gLPFhLRhP4eZUovs58Zgq0DkMFB
	 /Wt2IRGiS+WNY4KjNwaxHawrYz9OBVF18guH2DD96tA1/DMf2futqzRuw4dK0q2IpRuc3
	 WxiGvYKUpY1dGT8jZRM8lF5u4EhkazzUDnlnTWZFJvrla+gbbU2YrTYXD45BcM91OCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oxv+373ha/T1B11QFQkfXghs3ACumEqxULy4oFt4LpM=;
	b=RAmeSgSPefrE4vANfkh+Wh146E7hR2i3Wm5Q2EZfer37vFSWdDjtJ0YnZ60Iz3ovaq6j
	 wRKMC4ulo10H7+PME+MhyCydCTpiNaDoSKWCua0NwOfQeKLj+zChvSFoU4yfoy35cw5U+
	 QJZMH6X2sPuxQ0oPtQ2IzgXFxsC5zK4+pKEP4MW7t9fZYw3v3yPxXW0NmQa8+jKxqENLz
	 P/gqYveJBDmCuRcpKLfhJ2bwS9y+nzqDIWL/6w34Fx8jwGi0ONNmcxoQuUxV0kd/CGp+2
	 oUIEywmanPnUuOXm5sRCABxnFxfoa1Jmu5Wo7kE3M+6Fv3VpRe0HPlkTdWtEzk4VjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fy3iuN5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C96606A32E;
	Thu, 10 Dec 2026 15:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fy3iuN5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26B81F00936;
	Thu, 10 Dec 2026 15:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916163;
	bh=oxv+373ha/T1B11QFQkfXghs3ACumEqxULy4oFt4LpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fy3iuN5XtmhqFlZy3uDKq8FxkzFYsxl4YTIvB+qbousrlU0VXDy43ueJvgi+499yz
	 lrDNi10/Z7YIKqE1DwIATLgfW1biDZJRy5P12fI+RcO1vKdPA0R3oXcsu5xBkFH+pu
	 7m0SPs8dK3EwIPE+Ijc5LOVFOJipAUydrksvTg68=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 283/502] net: stmmac: set XDP metadata length on the page_pool RX path
Date: Thu, 10 Dec 2026 14:37:11 +0100
Message-ID: <20261210134030.680019766@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 6d9b7c85af57305ec2bd5907124478867edcc60b ]

stmmac_rx() initializes the XDP buffer with the metadata area valid, so
an XDP program can reserve metadata with bpf_xdp_adjust_meta() and write
it in [xdp->data_meta, xdp->data), for example to export the RX hardware
timestamp obtained from the metadata kfunc. When such a frame is passed
to the stack, the skb is built in place around the same page with
napi_build_skb(), but skb_metadata_set() is never called.

napi_build_skb() clears skb_shared_info up to dataref, which includes
meta_len, so skb_metadata_len() stays zero. The stack and TC BPF then see
an empty metadata range even though the bytes are present in the skb
headroom. The AF_XDP zero-copy path already records the length in
stmmac_construct_skb_zc().

Record the metadata length after reserving the headroom and adding the
frame data. No copy is needed because the skb is built over the buffer the
XDP program wrote to. With the length recorded, the software VLAN
stripping path can move the metadata together with the MAC header, as it
already does for zero-copy frames.

Fixes: e3f9c3e34840 ("net: stmmac: add Rx HWTS metadata to XDP receive pkt")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261102-stmmac_meatada_pp_path-v1-1-d93cc4f9a864@oss.qualcomm.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Extended the fresh skb allocation and copy to include metadata from xdp.data_meta, reserving the copied prefix as headroom. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 432bbac1f9fa6..c1ac7f0602d25 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5521,10 +5521,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		}
 
 		if (!skb) {
+			unsigned int metasize = ctx.xdp.data - ctx.xdp.data_meta;
+
 			/* XDP program may expand or reduce tail */
 			buf1_len = ctx.xdp.data_end - ctx.xdp.data;
 
-			skb = napi_alloc_skb(&ch->rx_napi, buf1_len);
+			skb = napi_alloc_skb(&ch->rx_napi, metasize + buf1_len);
 			if (!skb) {
 				rx_dropped++;
 				error = 1;
@@ -5532,8 +5534,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			}
 
 			/* XDP program may adjust header */
-			skb_copy_to_linear_data(skb, ctx.xdp.data, buf1_len);
+			skb_copy_to_linear_data(skb, ctx.xdp.data_meta,
+						metasize + buf1_len);
+			skb_reserve(skb, metasize);
 			skb_put(skb, buf1_len);
+			if (metasize)
+				skb_metadata_set(skb, metasize);
 
 			/* Data payload copied into SKB, page ready for recycle */
 			page_pool_recycle_direct(rx_q->page_pool, buf->page);
-- 
2.53.0



