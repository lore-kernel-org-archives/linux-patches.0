Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911997;
	b=uPHFM2nOt8KN3t+fFBffxwIR3GLTrN7vieNDNGUvjjJVVR1X1AKS2JUsqBhmJ7BkIBOH
	 PONhGdrc7GnvEKAaqYVXr5sb2t1iDse2VbtxOrhqje2CZsDlxKH6RYNzXHj69MReywrFE
	 26HQbcHQ8ABn7NrUcGAv7GR1emO4ymm5pAcJzRqxZD9Qu0XSeGkch/bmgj2K4HLz5qDV5
	 lQ/Xk7Lzn4n466mc/mbE5QFAXOFHnTTU8yQw9A8Dp1HrhHMCarK/nYP1j7XR82SCcrnjd
	 LQO5ZRVy1Eo0gzTt8HvYtg+8/q1wJ5PpncqGaJYrwHhWf6ocdNu+eTR3Y5PXj/Hu43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z3lqJUw3ybHgNTjCVYquNDS8fjbhtediKDp/X3YKMbo=;
	b=ukUU6L7a/eAO7lOLO/upN3pESiXmPo9QuQ3J7pFbHFZBz95lXvvw4z+DoJcG9lQFFKCa
	 aYacYImZ4J0VZUYbXhndocsvoAND6bfC5NwONCl93LFMJV/PVEBIEqnDZM/XlV+B1Cdup
	 FSYDXdpczO7ZQAvEiIt4sYHlIMNP4TBIJKJ2zfFVEQiHEpPebLzYBzBSzf5j3o26q+BU9
	 rYSuzwSLRMR+fpiaZh9r3+wUdIG3vKqX+hNHi2dDTGFTCQLo3zyN3fIbiYydoxmgK2KKu
	 SqEM7oXMaIHG2UR6UTtxEthUe2aZVjpVtmdPOtPp8wFo07qoGIHN7LciXOiAxFivc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sx1QyszS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D2C606A31A;
	Thu, 10 Dec 2026 14:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sx1QyszS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F3F1F00936;
	Thu, 10 Dec 2026 14:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911997;
	bh=Z3lqJUw3ybHgNTjCVYquNDS8fjbhtediKDp/X3YKMbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sx1QyszSVKx+FFWpKAtd1uljwM0b9pPdHgXJ28YP+e9uTZanYSD3WisGrDJritVdQ
	 3qV14mboMeBlhLlqUsGan4WOnIfqnkpl8V4tWwWLVMsPb9OfgEbqJAP4bpAPpjVYOM
	 892geDkHGUQ2DqfDtuAYTLtO1GuvmXvAMDoS/d64=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 159/588] drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
Date: Thu, 10 Dec 2026 14:33:51 +0100
Message-ID: <20261210134036.184911559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: zoan37 <agentzoan@gmail.com>

[ Upstream commit 14356cb3829523f317c05c3929c562b31a4c6cc6 ]

A CRTC created with connector routes gets one extra ddp_comp[] slot for
its output component, and ddp_comp_nr counts it, but the slot stays
NULL until mtk_crtc_update_output() fills it in the first atomic
enable.

mtk_crtc_destroy() walks all ddp_comp_nr slots and passes each one to
mtk_ddp_comp_unregister_vblank_cb(), which dereferences it. Tearing
down a CRTC that was never enabled therefore dereferences NULL: unbinding
or removing mediatek-drm while that display path was never used, or
an error in mtk_drm_kms_init() after the CRTC was created.

Skip the empty slot. Nothing was registered for it anyway: the routed
components (DSI, DPI, DP_INTF, ...) have no vblank callback.

Fixes: 01389b324c97 ("drm/mediatek: Add connector dynamic selection capability")
Signed-off-by: zoan37 <agentzoan@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261011004248.1117649-3-agentzoan@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index e55954914c701..0b0dedb97e332 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -145,6 +145,10 @@ static void mtk_crtc_destroy(struct drm_crtc *crtc)
 		struct mtk_ddp_comp *comp;
 
 		comp = mtk_crtc->ddp_comp[i];
+		/* The connector route slot is empty until the first enable */
+		if (!comp)
+			continue;
+
 		mtk_ddp_comp_unregister_vblank_cb(comp);
 	}
 
-- 
2.53.0



