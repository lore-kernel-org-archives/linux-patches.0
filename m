Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385247;
	b=LGLaX2kRxveku6aJJbaYO6xbvlXvAc2TxwZuS9hwlYWJ2VmXKDsgnxkyD51kiZSY/pon
	 Hc3Kkm7nWe654pgmMlR5ikC8zFmUZGKlBor7NczYxoIW56g/Je1cFhgQocncGBpoKUF92
	 nSYuwsbHGQLxj1H+adXv+eacIhpyMABhpHxF7bjjBVNGpL5VT+xZFgBr6jfuzfWPNaALB
	 fsWlVVnztB2IySg8uIvbqqnvZgoAX/v4pXTxkaRTgNkG9CTBi7pjgPqLGih1GNrwtAcaT
	 KdqkHvGan3pnoux15Jp0Tej/8ahDRCDicsZ7BCvBSbLzJBOpilduXoEwklnaeGd6NvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05dluIYZI4JiCytyJ5sd53oSUZJYfkYUiCEOaS53xOk=;
	b=sgDh0eYPxZyxv4ale+5oDVhQoqfyaUvjj8HpMAE1hm3qjXSc7323nPUMFJ4DVa8/X4i7
	 tdniy4v9FZ6cdUkkhxqKEzBW67YnvvvCBpPquRmYlHKeg/+r98XJTK4CrQfrgF5UxRZkF
	 7OIb9TWPJnYyeuAlJZmJldPn4yRaUGjUiu+ot9b1kXku7ovPaDZzJOmHIcDvgmkmlAKMN
	 mOBjqTAA2YIX/GgIMr5buzjEKEFEy3+yHklH1te4jaS3JM/NxW0klhN6TQwR4O1h0cNCv
	 xwCs2Fv4Ye+ONxS9O9jIm6RfYGPU11zzHWGK8VO/Exa4aXDBuQJ8halXI+p/8shtsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EsirKCMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57801606A680;
	Fri,  4 Dec 2026 11:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EsirKCMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DEFD1F00931;
	Fri,  4 Dec 2026 11:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385246;
	bh=05dluIYZI4JiCytyJ5sd53oSUZJYfkYUiCEOaS53xOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsirKCMlAd6NH1FleZ1/7aVr0HqsX78ryUaNzVgejPwpda8jo3mkM/1I05YO2AKNa
	 Kzcl1/NGCitWTACdeXr9qT5ZWkzSAjBE/exMs4x16MoGG1ylDhuQxjHgPTU9DI67c2
	 rniartwGVztw5+qtVjEo/Dgz+5lKVfxaZKDAE7s8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0478/1167] eth: bnxt: dont leak buffers when XDP agg buffer allocation fails
Date: Fri,  4 Dec 2026 18:58:25 +0900
Message-ID: <20261204100714.511111901@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 1b2f02fb4ba92d01603c8261c94be8d348de65b0 ]

If a replacement agg buffer can't be allocated for a packet received
with XDP attached, bnxt_rx_pkt() drops the packet without returning
its head buffer to the ring. The head buffer leaks, and since rx_prod
still advances, the device gets a BD with a stale DMA address which
points at a buffer the driver no longer owns. When that BD completes
the driver finds no buffer in the slot.

The agg buffers consumed before the failing one have already been
replaced on the agg ring, they are referenced only by the frags of
the xdp_buff, which nobody frees. bnxt_xdp_buff_frags_free() would
skip them since the frags flag is set only on success, so set it
upfront.

Pointed out in LLM review of the first patch of the series.
Tested on a BCM57504 at MTU 9000 with a frags-capable XDP_PASS
program, receiving 8000B ICMPv6 echo requests (a head and two agg
buffers each) while page_pool_alloc_netmems() called from
bnxt_rx_agg_netmems_xdp() failed half of the time (bpftrace
override()). 44.7k packets were dropped, the page pools' inflight
count stayed flat and there were no KASAN or DEBUG_PAGEALLOC splats.

Fixes: 4c6c123c9af9 ("bnxt: adding bnxt_rx_agg_pages_xdp for aggregated xdp")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Link: https://patch.msgid.link/20261027234940.1267225-4-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced this tree's __bnxt_rx_agg_pages(), bnxt_rx_agg_pages_xdp() and plain struct xdp_buff xdp for the upstream netmem names and bnxt_xdp wrapper in the context lines. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9751ddcf416c0..00df2b34ba742 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -1185,16 +1185,19 @@ static u32 bnxt_rx_agg_pages_xdp(struct bnxt *bp,
 	struct skb_shared_info *shinfo = xdp_get_shared_info_from_buff(xdp);
 	u32 total_frag_len = 0;
 
-	if (!xdp_buff_has_frags(xdp))
+	if (!xdp_buff_has_frags(xdp)) {
+		xdp_buff_set_frags_flag(xdp);
 		shinfo->nr_frags = 0;
+	}
 
 	total_frag_len = __bnxt_rx_agg_pages(bp, cpr, shinfo,
 					     idx, agg_bufs, tpa, xdp);
-	if (total_frag_len) {
-		xdp_buff_set_frags_flag(xdp);
-		shinfo->nr_frags = agg_bufs;
-		shinfo->xdp_frags_size = total_frag_len;
+	if (!total_frag_len) {
+		bnxt_xdp_buff_frags_free(cpr->bnapi->rx_ring, xdp);
+		return 0;
 	}
+	shinfo->nr_frags = agg_bufs;
+	shinfo->xdp_frags_size = total_frag_len;
 	return total_frag_len;
 }
 
@@ -1967,8 +1970,10 @@ static int bnxt_rx_pkt(struct bnxt *bp, struct bnxt_cp_ring_info *cpr,
 			u32 frag_len = bnxt_rx_agg_pages_xdp(bp, cpr, &xdp,
 							     cp_cons, agg_bufs,
 							     false);
-			if (!frag_len)
+			if (!frag_len) {
+				bnxt_reuse_rx_data(rxr, cons, data);
 				goto oom_next_rx;
+			}
 
 		}
 		xdp_active = true;
-- 
2.53.0



