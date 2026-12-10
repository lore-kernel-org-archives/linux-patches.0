Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918059;
	b=5B52tSczdR+lw2wEhTrJvgmG/vx1+IVCY5V3QWRMhXS51v0HzfXC3znvmUSLjCHLaB2S
	 OLmbuY+Xq0WT9qhRd8nAXIC86Eb6D389BK97sdL9aZOsojZ+rwd1EG+KikqH7X8AdzdBO
	 vLu5S5SWCTAUGwy7y3ZRJCoNM4ZyoaTkM8PNjUXU/fXj1UMoZ3mejxoDh+3iLsKKQMjrp
	 riOKLHH3ux+iiF5LK6ZpM4MptQ/gEB87g1idrU2BuMJVj9Y1hzBFoygNdYQeYKaxkcNA/
	 WsGBmnMj/BRyY1pgoGZLzbdbYOuUaDjyOLyCitkwZ2iEOE7HYFXdSVP/kezedad9qxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=joylGFzkmrSGp9KInKKI9FkTnv+GTb75ylUAxeXJG+M=;
	b=bc3HSSPJyn59pqVvrOVlpfgVFf9aF9i1C8BphwVuDwKqAr6amGX6NNWPhfts7Nd4BcWr
	 +lPh+FLjBSAq61DKRH8jMj/E+Hqi55eQgC5y6+Op0uc47nGwD0BMYHVMLaN3oouyWZxC5
	 D7KZWHEZeFS7njv0pXNbzhF3CCzvSpeJZMqNDsOHuJ3NpsKF5IaBiFAzcs6Wx9JuPHn55
	 0KYInkctrfun5N5IYRG0TjjAXWZS5r0nYrmFX0w+qDReEbogD7Fz0WcmV/cLR3+7dqoGD
	 frv0pa3NawlN/Y/jq/HKrwHA8MGU2Xmod7CBMdgjqMd2asz/uPdIF5TEdyiDY/Csx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="A8pj4M/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E02C606A325;
	Thu, 10 Dec 2026 15:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A8pj4M/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C2D1F0092B;
	Thu, 10 Dec 2026 15:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918059;
	bh=joylGFzkmrSGp9KInKKI9FkTnv+GTb75ylUAxeXJG+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8pj4M/HdKipVyz9/iwjvGsKm3WgTG3vQH/jbPuUhI+5EcS6rCzTh0hzHIquq5bl3
	 SKxomBDwLzJb4ZVHztFppRAy4DbchR21J1rSrx7LRtcVBUQsPH6ir/kPOiwdZwcOW6
	 uPhvOMsUx2pkgRnImzJprR3QHUrkO8837/Vf9nFk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Douglas Anderson <dianders@chromium.org>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.1 443/443] drm/mediatek: dp: drm_err => dev_err in HPD path to avoid NULL ptr
Date: Thu, 10 Dec 2026 14:40:46 +0100
Message-ID: <20261210134031.845674208@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Douglas Anderson <dianders@chromium.org>

commit 106a6de46cf4887d535018185ec528ce822d6d84 upstream.

The function mtk_dp_wait_hpd_asserted() may be called before the
`mtk_dp->drm_dev` pointer is assigned in mtk_dp_bridge_attach().
Specifically it can be called via this callpath:
 - mtk_edp_wait_hpd_asserted
 - [panel probe]
 - dp_aux_ep_probe

Using "drm" level prints anywhere in this callpath causes a NULL
pointer dereference. Change the error message directly in
mtk_dp_wait_hpd_asserted() to dev_err() to avoid this. Also change the
error messages in mtk_dp_parse_capabilities(), which is called by
mtk_dp_wait_hpd_asserted().

While touching these prints, also add the error code to them to make
future debugging easier.

Fixes: 7eacba9a083b ("drm/mediatek: dp: Add .wait_hpd_asserted() for AUX bus")
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/dri-devel/patch/20250116094249.1.I29b0b621abb613ddc70ab4996426a3909e1aa75f@changeid/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_dp.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -1619,7 +1619,7 @@ static int mtk_dp_parse_capabilities(str
 
 	ret = drm_dp_dpcd_readb(&mtk_dp->aux, DP_MSTM_CAP, &val);
 	if (ret < 1) {
-		drm_err(mtk_dp->drm_dev, "Read mstm cap failed\n");
+		dev_err(mtk_dp->dev, "Read mstm cap failed: %zd\n", ret);
 		return ret == 0 ? -EIO : ret;
 	}
 
@@ -1629,7 +1629,7 @@ static int mtk_dp_parse_capabilities(str
 					DP_DEVICE_SERVICE_IRQ_VECTOR_ESI0,
 					&val);
 		if (ret < 1) {
-			drm_err(mtk_dp->drm_dev, "Read irq vector failed\n");
+			dev_err(mtk_dp->dev, "Read irq vector failed: %zd\n", ret);
 			return ret == 0 ? -EIO : ret;
 		}
 
@@ -1916,7 +1916,7 @@ static int mtk_dp_wait_hpd_asserted(stru
 
 	ret = mtk_dp_parse_capabilities(mtk_dp);
 	if (ret) {
-		drm_err(mtk_dp->drm_dev, "Can't parse capabilities\n");
+		dev_err(mtk_dp->dev, "Can't parse capabilities: %d\n", ret);
 		return ret;
 	}
 


