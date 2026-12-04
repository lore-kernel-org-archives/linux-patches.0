Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380282;
	b=QC0OrTzDOeowDBTD6jMCRF3Rbgea9BIy/94Y5lXYbcv/LV65XUXWJj6/8FoBjqATKi1e
	 MGWIVj3XlyJC49wpQeaJF6IAu5GYA2quull/d6xYzDclEwTUYrwHV0FbQFcirwu+FrHfD
	 v07J4fmxqZNjazXVUavtxjLf/7bw8GImK0Jh6srSBi9viLxI6+wW+NBlTT/Ges+laEDZ4
	 d+OXUD7I99b6/kYq0xO+r3uG9O1+ZFfsgx/LYZVlKYpc9TKWD2B3m7MuuIlBPFhuLYZ35
	 S9BzKngmb51HfTVsrezqPfXMfRFNZACTBuB/LxJ66hnzQr7xeIGwM6/WixhaU6SHThw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jgr+CZTKMRXS+K8HYwFmMukim12BrBr4xsgKJCyy+WA=;
	b=YDDW3G9SAntkiFLgbtlI4rldfUrP+OtmJK+nGlSIcTE/PADetC4siDVaOdulhpLsVsfr
	 F51m/63hy65lmExo36d0gkFvScZzDP9TU4DOl3F1KDXCRPBWkzdXY5GobRKtoVlOLrMf0
	 wUXRfGaSVXtCB3Yr/jd4qjHNCmk4HDd/qdiAbuvKarmCgjuo3cv6OCYnv6J34rutSHuzp
	 p4hnhhirP/jbsevyHCQJw/RhIFTJNOysyechQBWGe0xWjKAzFjw1pRHaB5gqTNGweuwGy
	 eoXK+kOIElNWtmOtRKaNktzGYcreY91lgsSbVSv+Uu7D0wDUvYusHDiucQ6b2GOWN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MU+B1XGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA75606A33F;
	Fri,  4 Dec 2026 10:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MU+B1XGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C58B1F00A0C;
	Fri,  4 Dec 2026 10:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380282;
	bh=Jgr+CZTKMRXS+K8HYwFmMukim12BrBr4xsgKJCyy+WA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MU+B1XGEud0Z17xHYj2gdXvfyt9K0718sSelo1uwDZRSBmeET9/JLN6sn9MvUPj7B
	 ojISSoUlGq66sRZYR6fXeA8m2TICH2cUeHOssS09yJvb4WypSUBlRb+YlCyu4syUpe
	 xJfS2pMQ7b8fKE1GNr+EU098QSXmUjHaT8s7CxaQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 179/742] eth: fbnic: skip disabled Tx rings when setting the queue NAPI
Date: Fri,  4 Dec 2026 19:00:43 +0900
Message-ID: <20261204100639.837653733@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Dimitri Daskalakis <daskald@meta.com>

[ Upstream commit 561175f45a23527d2853e2b745d40bf963e87dce ]

When Rx and Tx channels are not combined, each Rx vector gets a Tx
triad whose sub0 is disabled with a q_idx of 0. fbnic_set_netif_napi()
and fbnic_reset_netif_napi() don't skip it, so every Rx vector
associates Tx queue 0 with its own NAPI, and the netlink queue info
reports the wrong NAPI for Tx queue 0.

This bug was found by AI and verified on HW.

Reproduced with "ethtool -L eth0 combined 0 rx 34 tx 34", and reading
the NAPI IDs with "ynl --family netdev --dump queue-get":

  before: tx 0 napi-id 580, tx 1 napi-id 514, rx 33 napi-id 580
                       ^^^ rx 33's NAPI, not vector 0's
  after:  tx 0 napi-id 513, tx 1 napi-id 514, rx 33 napi-id 580

Fixes: cf4facfb132a ("eth: fbnic: Add support for XDP queues")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261117215416.1901246-3-dimitri.daskalakis1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 4d78d5423d608..e5072085cdb71 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -2144,6 +2144,9 @@ static void fbnic_set_netif_napi(struct fbnic_napi_vector *nv)
 	for (i = 0; i < nv->txt_count; i++) {
 		struct fbnic_q_triad *qt = &nv->qt[i];
 
+		if (qt->sub0.flags & FBNIC_RING_F_DISABLED)
+			continue;
+
 		netif_queue_set_napi(nv->napi.dev, qt->sub0.q_idx,
 				     NETDEV_QUEUE_TYPE_TX, &nv->napi);
 	}
@@ -2165,6 +2168,9 @@ static void fbnic_reset_netif_napi(struct fbnic_napi_vector *nv)
 	for (i = 0; i < nv->txt_count; i++) {
 		struct fbnic_q_triad *qt = &nv->qt[i];
 
+		if (qt->sub0.flags & FBNIC_RING_F_DISABLED)
+			continue;
+
 		netif_queue_set_napi(nv->napi.dev, qt->sub0.q_idx,
 				     NETDEV_QUEUE_TYPE_TX, NULL);
 	}
-- 
2.53.0



