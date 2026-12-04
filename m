Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383693;
	b=Iz2aMi2TXFf8//Le/LtBHpfLTo6z6X2xZeJIO6A25jCLjMXnJQKpzP+HjX61zwk0iHLU
	 yLJllFqa6LWi4UWpMgftahqLeU8F3KQ0SVMgRSlampeYcVyoGe2AYOl+kXSvIpDDejBbr
	 UJxv2TuIPZCPsKYIC/zaQYEQcO9n+U9JKghbDANO0rksEXAQ0EzE4ThZe3kEkoWFxBrNz
	 WMPERgQqaj3/liF4KBhb75T+qBvHZFGdAFqLN1/OFChoEd/0QBq1JWSXeyUUOCzviYG7q
	 n7eQ6RsIJbjjlCXeP4PTVZY1uxadtYFxWBY1NO6HN47C8FHnzc88HygKkaQIU71B6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PNAPVmTvdi9CSwmmeA3qfOB64RXIHenB+meVNYivKl4=;
	b=TIje6l9QA6RirPqv5RmcEmhh9Fgf1qDKmRMbBF7GZmDYLptRh5go9jdPB8JTpTOSA0uw
	 Crx5/Tgn2cHVQxLFZ22YkiK11tcm2kiz1w26HfyKbYs4CtrqjoY2UugtX449biJa9mNj3
	 HJMAeWcR8aXzKrNxaNBO9TayoOGY34iue2vSOfLHzOk80c+WrSKDHqYLOfVJ4PRrI8V3D
	 0z6++A/2EDxG9H96pMzEIglAVuhqSxfLq8qIfSQEAwszWMqaMC3dffAKDbOb+UP+n+fWv
	 8tbHRyjCB6pEniDBwTMKZDSKCsYETc/ROH0SShZwCeiJUGfL4v14q+RzAEaTvhVVJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mH8/VbrG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACD4606A322;
	Fri,  4 Dec 2026 11:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mH8/VbrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED981F000CE;
	Fri,  4 Dec 2026 11:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383692;
	bh=PNAPVmTvdi9CSwmmeA3qfOB64RXIHenB+meVNYivKl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mH8/VbrGnkTl5J9IlKe4mO1bhB0MGt/aws02wBD31ArtQQY2miDo6yI8ShiWXVwMo
	 evtOuctTT8o2i5W/IMvBGNZQU0+Tf1J+mfsfAzOKf9DsndGmBLUQSZw4mjc/GJ7Beq
	 3fM+1coSHesqkJ0YTmY0/cvg2ISOaFj+TgeAp+rM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zak Kemble <zakkemble@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 280/555] net: bcmgenet: use napi_complete_done return value
Date: Fri,  4 Dec 2026 19:05:23 +0900
Message-ID: <20261204100619.799484151@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Zak Kemble <zakkemble@gmail.com>

[ Upstream commit 28ed9bed5fb24e4235b8d6cffb5a5c68de710a25 ]

Make use of the return value from napi_complete_done(). This allows users to
use the gro_flush_timeout and napi_defer_hard_irqs sysfs attributes for
configuring software interrupt coalescing.

Signed-off-by: Zak Kemble <zakkemble@gmail.com>
Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20250610220403.935-2-zakkemble@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: aa5a537ec43c ("net: bcmgenet: keep DIM from getting stuck after close or suspend")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 7ed77db673976..342ee9d25dab2 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2427,10 +2427,8 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
 	work_done = bcmgenet_desc_rx(ring, budget);
 
-	if (work_done < budget) {
-		napi_complete_done(napi, work_done);
+	if (work_done < budget && napi_complete_done(napi, work_done))
 		bcmgenet_rx_ring_int_enable(ring);
-	}
 
 	if (ring->dim.use_dim) {
 		dim_update_sample(ring->dim.event_ctr, ring->dim.packets,
-- 
2.53.0



