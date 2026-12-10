Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914750;
	b=qDpXXKqdOBAMmiIghMQ/MuKtodwf/iiwcC+RJI+ulzClTPvJ70Ayd29+OgC+2aF/soyS
	 jtmkvRIm6Yot3LGaXHigC35upPuGrtvN0OOCiTzhM4ah/LwA5BSQMn4uH14dbf4y1ShQl
	 sypgHWSR6enTPtDd6ybehUBuwQ783iP9fNV/x2l1bbwvEchGJdjM/6zbWqqJmUD20nDDn
	 5tlcwln57/5NKEc2jCgRc4JzVlrTt6jTrDeyfbu7c86Zw05VRDs7Ue3GQ9a7O/Bm/Y/ww
	 X62dAUoyOzODWMjbef+nPu9cziZ72qYi1YwUmf6AqisZhUgGnarbk0yygNhqoDbpd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W97vf2ZihQ+fktfECYP7/fJo6vZrkPN8iyeTj6uyM30=;
	b=E9pNK23BHLCUhhYDntNik1baMRpysrU1/h/ebmbfzN6he+iIxomA9xgCr7am5q8i4DA2
	 Tgxt1dEz9wuIxyE8CRDS6r7aQ+jhi5W7H5iAI7cAKnQoQ9UkFmNY2/zu918X50s0jBoUO
	 i5Y1xO+6GvGF54MtBnPSca1ON9T3tuyCY5qemgQO6EYec6gBr9Q5B1z6jsgyTiMBmwdHm
	 OQ67XSJ75mdM8LPG7YjsXy4QRY+8SE2oWpxj/k5xMjfebd1XPsak3mqRoDbeBUCJVFwu1
	 VOxxA5ufibPb2G1I+KVddaNfGZwxIkx/9A/t4myVVvPsgeeBj/+RJGjkV9exuyr/QXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M0bm9+Il;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D5B606A33C;
	Thu, 10 Dec 2026 14:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M0bm9+Il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6954A1F00936;
	Thu, 10 Dec 2026 14:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914750;
	bh=W97vf2ZihQ+fktfECYP7/fJo6vZrkPN8iyeTj6uyM30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M0bm9+IlfWMgVzyh1T9SNbr63AAV/wzhAy4EujMAfSH+m0DGCOjM/+uF6rPzg+CRT
	 U6yIxbfX/AjyrGV39mCvL5hQmujTSHbad6qyFPdVGuFL3m2OQmiK1BaaI73ao9lH4i
	 sgtOrFW28YN8nGKKUqjE7JLnsSkSmGoPBqxVA53o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 378/592] ice: xsk: fix leaking Rx buffers in multi-buffer path
Date: Thu, 10 Dec 2026 14:37:29 +0100
Message-ID: <20261210134041.918675880@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

[ Upstream commit 8b7bd01b9c56c0d1f65d0e2ad304b775e0d709e3 ]

ice_clean_rx_irq_zc() consumes a descriptor without freeing its buffer
when a frag has zero length or when xsk_buff_add_frag() fails, which
happens if the frags array is full or the fill ring has duplicates.
Such buffers are lost to user space until the socket is closed.

Free the buffer in both cases. xp_free() skips a duplicate already
freed with the frame.

Fixes: 1bbc04de607b ("ice: xsk: add RX multi-buffer support")
Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261102124950.958345-4-maciej.fijalkowski@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Kept fragment cleanup in ice_add_xsk_frag(), with the receive loop advancing first_desc past the rejected descriptor. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_xsk.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 334ae945d6404..10a155d54ce35 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -807,8 +807,11 @@ ice_add_xsk_frag(struct ice_rx_ring *rx_ring, struct xdp_buff *first,
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(first);
 
-	if (!size)
+	if (!size) {
+		if (xdp != first)
+			xsk_buff_free(xdp);
 		return 0;
+	}
 
 	if (!xdp_buff_has_frags(first)) {
 		sinfo->nr_frags = 0;
@@ -818,6 +821,7 @@ ice_add_xsk_frag(struct ice_rx_ring *rx_ring, struct xdp_buff *first,
 
 	if (unlikely(sinfo->nr_frags == MAX_SKB_FRAGS)) {
 		xsk_buff_free(first);
+		xsk_buff_free(xdp);
 		return -ENOMEM;
 	}
 
@@ -893,16 +897,17 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring,
 		xsk_buff_set_size(xdp, size);
 		xsk_buff_dma_sync_for_cpu(xdp);
 
+		if (++ntc == cnt)
+			ntc = 0;
+
 		if (!first) {
 			first = xdp;
 		} else if (ice_add_xsk_frag(rx_ring, first, xdp, size)) {
-			break;
+			first = NULL;
+			rx_ring->first_desc = ntc;
 		}
 
-		if (++ntc == cnt)
-			ntc = 0;
-
-		if (ice_is_non_eop(rx_ring, rx_desc))
+		if (ice_is_non_eop(rx_ring, rx_desc) || unlikely(!first))
 			continue;
 
 		xdp_res = ice_run_xdp_zc(rx_ring, first, xdp_prog, xdp_ring,
-- 
2.53.0



