Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916219;
	b=pMnxeEzTM7n4rjtxUWb+K0XGRsKIskyvFGzylMUpOVplHKV/yDs46W2+aD84F6HUPf5/
	 XGQvTdYQLPt8X9plY3NHogO/KrOKDULIk9cclBgkgIqRegUEBCg1dmQvOmyV+FVEab2F3
	 90q9nNhrHR/bz7Xh020oO5QN+zkNItcQr4jcmTG+rUzI/AcTnhRgUmERDmJjO+rBU39kV
	 eRdC5OKBJrhyjCwwhyvhu7K6u4poF/hZmhqREveC4zDrwhWu4rhvElyJQn63hrztQVsIW
	 OvrsdMrlaT8vxUJjIP2iusBmbNpZ8380w9zwII42VrUQvnlcdVwmfi0VEgE1wqyWKdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MpKQlsiSXoJ2YuQ5r3pojoRLEeg1ZvNQW9hLZTOZ+KY=;
	b=3GpnqQsk0lvY4q0pWqITymo3gBaniNGicXUmAfsOlsF014oMHtGabTzFKup+vg70TROd
	 GEMh372EBuLEogTQR971E+gAWqi5xZQlWHRORaUxUeT/G7fIRuc4bZDEpHFeB0z8xQ0sk
	 /sNSI605yCA7wkDcByzknnZed/JaJ0dy9JhVPr1l7P8I/vZhZJjA/c+lVdhh6+khRDZHT
	 ISXYwCq9wr51JsuhP2g2sSpAJlFBsH+OnI3YaGHu5SUfdo8/DiogxfOG/Pg1SsAsSmqZt
	 3EQ1j1IXoBROrGDQRRb6mBwjoiLCMLLUCfp38Kcp0DPcQulPlgcqKxVzgSdTmd8zpRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mR7ISk9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C8606A329;
	Thu, 10 Dec 2026 15:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mR7ISk9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912051F00936;
	Thu, 10 Dec 2026 15:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916219;
	bh=MpKQlsiSXoJ2YuQ5r3pojoRLEeg1ZvNQW9hLZTOZ+KY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mR7ISk9gANr7sY+vbtSJH7ydMJHxSdiSsTww9X5vtm+LRdTSIAvHJ19dMTvfKDdMx
	 5T16Mdcv786n3mSDxOwjksfcKkT0gOz3ndWf3VPu4lMGQS2YxR/JAO8r+B82CGNtTI
	 9RslGyIQejPPUA37SXCTVGinwAwxz1av0eWgd6y0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 300/502] ice: xsk: fix leaking Rx buffers in multi-buffer path
Date: Thu, 10 Dec 2026 14:37:28 +0100
Message-ID: <20261210134031.134675213@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Moved both buffer releases into ice_add_xsk_frag(), where this branch attaches fragments. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_xsk.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 9a9b8698881b4..f0bf9db8d374d 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -809,8 +809,10 @@ ice_add_xsk_frag(struct ice_rx_ring *rx_ring, struct xdp_buff *first,
 {
 	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(first);
 
-	if (!size)
+	if (unlikely(!size)) {
+		xsk_buff_free(xdp);
 		return 0;
+	}
 
 	if (!xdp_buff_has_frags(first)) {
 		sinfo->nr_frags = 0;
@@ -820,6 +822,7 @@ ice_add_xsk_frag(struct ice_rx_ring *rx_ring, struct xdp_buff *first,
 
 	if (unlikely(sinfo->nr_frags == MAX_SKB_FRAGS)) {
 		xsk_buff_free(first);
+		xsk_buff_free(xdp);
 		return -ENOMEM;
 	}
 
@@ -894,16 +897,17 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring, int budget)
 		xsk_buff_set_size(xdp, size);
 		xsk_buff_dma_sync_for_cpu(xdp, xsk_pool);
 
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
 
 		xdp_res = ice_run_xdp_zc(rx_ring, first, xdp_prog, xdp_ring);
-- 
2.53.0



