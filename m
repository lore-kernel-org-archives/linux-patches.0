Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386426;
	b=Nvc6H97WHrCil/1zbuGCnIr9Jzw1Q8k+yt49clHgbwCt/Sk1aADsmlKQ6bwiH8ORveJo
	 D++Ck2YnOb9E4FBeiFuUyiKwxrNcv/m9s2HspGxOtFP+96WlR+w103GWYz03OtR2u55uR
	 E8lss5rg2l7XZEswzOdLKvagVaaftFDU1OV0wL5db/PNzeXR/49aLfeBohJiaOmHMTbDq
	 8kkiIgiNTzfS/MCD67F30Aa1sbyXxcNAgVzb+yQ6i4I7HMwdAAOWFBIX70jw5ZThlXsj6
	 KP3sGXnxpny7FW8/PS25Lh7ngUZg31apBTvYvK43VdqaICSuCc5Ux5TENIRLeAdlz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTk+NJlqlfM8qSdh1EEv1WUod22vdMcN7ERtTEx9xQ8=;
	b=vLuHqLRD/bNNSzNMqigdIAaUUONoVQxZjuqC9Owg3i6fbv91y7qJScrABnTDm0qecNsH
	 HtGGeTqrE+OO2x3ooTV5LCOp+M1pPIqnj+SyW4fx+MNgsudqVFpJSWUQo6HzhCAVIhRJ3
	 PV4ht3FV1B3/dEZUN7W8yjg2acsdkmvKIc8+gwPoN9ZLN7FqRsuKa5+iIigVWddwZrTqx
	 Ud1pz+LFxmAb1WsLoM3XBV40JYtwOHCms9vnvxjG1X9o47RUpIpkv4tA4lGWzgELGMhD3
	 DH+tjNMuMbo+eH974JwOR6uvp+Uy8d8hiDap6pshYA4hfULIUsus80Hb3icJOaw7QbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpZsbyNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E7F606A322;
	Fri,  4 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpZsbyNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46B51F000C2;
	Fri,  4 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386426;
	bh=lTk+NJlqlfM8qSdh1EEv1WUod22vdMcN7ERtTEx9xQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpZsbyNIwzwtLfeQZxo6KfEdcCSsMA1bbtf5RG6PBt9SHiaf4CzSQAAd1f1iES+oM
	 kUWC3SX8/8+tlrGsKFrPOkkD5VIsJv982mhTLOHt3+Ap+1fEMy6buIw+oLkeSHCUeX
	 /ETONh4ogr8P+LP3Ww9E7lSjAKLOpadI3Y3Uk8NI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zak Kemble <zakkemble@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0957/1167] net: bcmgenet: use napi_complete_done return value
Date: Fri,  4 Dec 2026 19:06:24 +0900
Message-ID: <20261204100727.115698653@linuxfoundation.org>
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
index 0b9caf7f35ab2..c613a1f775bb3 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2436,10 +2436,8 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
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



