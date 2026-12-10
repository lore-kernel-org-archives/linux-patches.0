Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910605;
	b=BOC6Oyr7lxJ2eJKzldUQHK/hplKmilDh4vwRTXUGz5AblO0H5zIYl4UGw+H+8GpHKDJm
	 E/BF/U9yi+6p6wcXSoAeaXQM7/d4C7RWuq4CecBu7X/tEextuxD/ry+7JR+oRfEJQF1ws
	 34JgTRJve6dB8brIy1HUmMOG3ABmYahattq8kSfPq734kVYEzFC5Ushxad1LjZElVxCVk
	 BcFHNBi7mop7LIr185U/gy8dDqCc/+06Uz361a5c1fg2wxPy4KqM2guMC2yPArfKPIq0R
	 im1XE174jK89S8uhH6IbtlFqOovvyOJLNORxyqAHp6RLE6b/kQkyOzAE51XPQX9IEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FwcBqPfbbLvDRUtjKOs/82tJtYkpn6us9MqR4Sgr57U=;
	b=vAPp8B8osf9CAMsebJdUcei2Zu1nD9g9ENOOo4mC/9iLgejguTgnOrn7RLSXTNMgs6No
	 5VyIDbTd74e5YZtjNmcsi1h/jzS8hxFupM8e+q4aBcJsWYwcXHO994m8ZeIrgGbiChswg
	 CE2ueCHL3CAnNJLTodFbOapj5J3DR7cri/LhHCAPM8pXotUESoCsO5dA70DuLpKMlGA38
	 JfTYbgLwgjE2vQ+YR6htNqkyafsUG+IYZM3T1UMeksCrjm7Cob+c7jv3DMfmM5/5wPBuo
	 NbG1HhoFh9HnrVGx1fqCBUgVEJuBXTmvHyEZY4jKZ/MlC5T75NMt8M1WI6jqDU9gyhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6kenx2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C903C606A325;
	Thu, 10 Dec 2026 13:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6kenx2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A4E1F0092B;
	Thu, 10 Dec 2026 13:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910605;
	bh=FwcBqPfbbLvDRUtjKOs/82tJtYkpn6us9MqR4Sgr57U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z6kenx2+DFBAsg7vU/wM6RCx5d2IKl4li++iBKCMvQjL9LUuLsFXuEe7qlf3wqA4G
	 6nugbnQTDxo2CDk46iszPNsV9dKeRR7QldN57lGhvZ5A4rZzH3G6OSRuqP/NkbnFOx
	 lFycYHV32co8mhRhA9At0qUYiZ53ko5f8f3XhX3M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 173/509] drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
Date: Thu, 10 Dec 2026 14:35:20 +0100
Message-ID: <20261210134027.949215283@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 394622b695faf..e4714ccc0fced 100644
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



