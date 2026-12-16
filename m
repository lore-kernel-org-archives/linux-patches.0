Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440725;
	b=epEcq7/1ufNnWJW+Tud0Yy/ZQGAgAzkfUXnA6UkRRqV1lSers6qT7oB2bsVaSFPVJXsT
	 A3d6yL7oHA/7+jU6dj+Gs0N91coKhRoYjoNsgIIQhyGb8q//nAeLeJ0e3M6JtxpF65Y5C
	 rs/00/fKkVDVMdqG3xWZ+hFEP8mnNnYG/7EZybcCckR3s7etLekILQh5N6U45P1bjEtR9
	 9KBdbHPQjYy64WdyCFTcTCEVXpOzZzYAELZNzvqO3JnHLq+cxHCul4IQbSebSdmskr8Vu
	 73ZJ/lnuMTs5vbZ9uvWn+wlFoFQLFAUni96hV+G6q86N5kjBOzzLkCSTaurTg5GoJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3gCvCJ9wWCuCea9Ir47zejOpBL4E0fpWWuCLWNLpngw=;
	b=45LOg4g/ytNBlos9oeiCqIVzpemoa2SOqu8dUKIZEa4PWzZ7Vry46GQJRMYoDjn2r3fn
	 Zwm/5WjP4CP8twk1SIYvOr4Mc+8HmF3uPfa9IXnJhELVmtBoKrn3VrgYCSQw+R6kX+62t
	 l+G55p8CYWcYCpufnFZMyRk6gxu//C2q12LknQIAZSJwQVHzBnwdRSuxFyXdgwq5ENdVV
	 gU9g3oRZN8wLZKgsJ0rWnuRnDwKQhsKD7CEx2Yk6/I97POTbvZW4LsbbVE99P86RCjsqG
	 aFvspo4NWem3BwgRYl6ejjZfhGGzU4SZvM2TvCL0u1lCHBupXKauRgaAXXxr+1NIPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xel++nVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC621606A321;
	Wed, 16 Dec 2026 17:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xel++nVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B071F01567;
	Wed, 16 Dec 2026 17:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440724;
	bh=3gCvCJ9wWCuCea9Ir47zejOpBL4E0fpWWuCLWNLpngw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xel++nVcEuhltdAHC6svZu08dFC8O7GLfI5tqTd7CMNf55jk8nGv7IdYZ9ODf2I4p
	 dAb9Z671R+0y8QiBM1T4c0dbc7dZeIpCYA/+pLYTslIDcteMt0m7PCSAlMRTxjGle6
	 Hv6ZEa8eQ+/yjMv/nrhQAPzsUlYqr5Ye0fLLp888=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Michael Chan <michael.chan@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 169/747] bnxt_en: Refactor TX ring free logic
Date: Wed, 16 Dec 2026 15:43:59 +0100
Message-ID: <20261216145310.239655565@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Michael Chan <michael.chan@broadcom.com>

[ Upstream commit c8a0f7652d61dba8d7b0fee0539a0546ba78deda ]

Add a new bnxt_hwrm_tx_ring_free() function to handle freeing a HW
transmit ring.  The new function will also be used in the next patch
to free the TX ring in queue_stop.

Reviewed-by: Ajit Khaparde <ajit.khaparde@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
Link: https://patch.msgid.link/20250213011240.1640031-10-michael.chan@broadcom.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 2588a4508ceb ("bnxt_en: return the RING_FREE status to callers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 33 +++++++++++++----------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9fa9470716a62..0b9e9f69e664a 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7313,6 +7313,23 @@ static int hwrm_ring_free_send_msg(struct bnxt *bp,
 	return 0;
 }
 
+static void bnxt_hwrm_tx_ring_free(struct bnxt *bp,
+				   struct bnxt_tx_ring_info *txr,
+				   bool close_path)
+{
+	struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
+	u32 cmpl_ring_id;
+
+	if (ring->fw_ring_id == INVALID_HW_RING_ID)
+		return;
+
+	cmpl_ring_id = close_path ? bnxt_cp_ring_for_tx(bp, txr) :
+		       INVALID_HW_RING_ID;
+	hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
+				cmpl_ring_id);
+	ring->fw_ring_id = INVALID_HW_RING_ID;
+}
+
 static void bnxt_hwrm_rx_ring_free(struct bnxt *bp,
 				   struct bnxt_rx_ring_info *rxr,
 				   bool close_path)
@@ -7365,20 +7382,8 @@ static void bnxt_hwrm_ring_free(struct bnxt *bp, bool close_path)
 	if (!bp->bnapi)
 		return;
 
-	for (i = 0; i < bp->tx_nr_rings; i++) {
-		struct bnxt_tx_ring_info *txr = &bp->tx_ring[i];
-		struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
-
-		if (ring->fw_ring_id != INVALID_HW_RING_ID) {
-			u32 cmpl_ring_id = bnxt_cp_ring_for_tx(bp, txr);
-
-			hwrm_ring_free_send_msg(bp, ring,
-						RING_FREE_REQ_RING_TYPE_TX,
-						close_path ? cmpl_ring_id :
-						INVALID_HW_RING_ID);
-			ring->fw_ring_id = INVALID_HW_RING_ID;
-		}
-	}
+	for (i = 0; i < bp->tx_nr_rings; i++)
+		bnxt_hwrm_tx_ring_free(bp, &bp->tx_ring[i], close_path);
 
 	bnxt_cancel_dim(bp);
 	for (i = 0; i < bp->rx_nr_rings; i++) {
-- 
2.53.0



