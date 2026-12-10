Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910603;
	b=qzH+i+ebsS/4XDn4SDm5zkRp/DwxQiO5ms1TNw+m29PcbEfnNn/A36WCHkJwKbMYFJBT
	 cZH2N5Yzwoe5BCxrh6bhSPa46h2tZHOjaEKHTUJBgpSozjOKvWU9VSzPytF+MyLM8qjz7
	 BLAqvjI7Roy5MLc1rK5a4fXWSZi8qwtj0T1LRJ77/058s4ejbz1u4Wo0tHv6Qvn4i4sS9
	 3detyOrXeUnpMmO7OapZ8D4DlsgYO6737BahjXYxVjaONiUoPVk7TOVPQdnEWxbchQaZM
	 5uHNkx+YA+AQY5j4jBODu2w+3Ni2eIMDqA/2nUUPn1oxek1q27Pqzr3DSLUPa3a6iVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4+2u/oYVRi9dNF8j9JCWkxkMIfZKqS1aFiuZGdAUNdQ=;
	b=G3gNebym9Li8sjko8v05SIWfC7+KXWBc7gLZIIqQ3ewlunHjDj5lM6fm9fFzed0aPeFp
	 eRFhRh8TNtuyxjZcnj5LAgOH/u64PY67sNEcFw2Rt0usK5/sg6SUTXVbmiJJpS66dDfI6
	 IgQ6wlJJCougkAiLEPdFfQ0gUa8RhrGAPSOTMLuyaWZveReG1zhFR4zrM3FJWUc0HbNld
	 wUYxyJLKF3FzK8+RnBdLk3fZfh79LPvObWXJOjnnBubGSm5PuUz8bpaS+iSue8jnWAET+
	 eIjZxo97zHCk+v2wF3hSfAgXGH2CqrXhffWqYEQ5y390zKlqr0B0UM18s+kf761Plvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RKqrUGAn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FCD606A31A;
	Thu, 10 Dec 2026 13:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RKqrUGAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911DB1F00936;
	Thu, 10 Dec 2026 13:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910602;
	bh=4+2u/oYVRi9dNF8j9JCWkxkMIfZKqS1aFiuZGdAUNdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RKqrUGAnPxXykr8E2W6lPpGjVOL271Eh2zrJVvvQtuPedJRxkFiWPaI42rcYO8iH3
	 MwGLazHiKQjvKkQb5SZCoKpeuje2yNnIZZZ4lLcis0oxCYqhI17ycbsQ/WWFLIxOz6
	 HP5LRl/ZO0VdhoFpMdjfccc6S2lxa6ROzLGY1z04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 172/509] drm/mediatek: mtk_crtc: Look up connector routes in the CRTCs own mmsys
Date: Thu, 10 Dec 2026 14:35:19 +0100
Message-ID: <20261210134027.922358653@linuxfoundation.org>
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

[ Upstream commit a333fa9ddbfc1b716c84de448b0ad7abd32c7cc5 ]

mtk_crtc_update_output() finds the private data of the display
controller (mmsys) that a CRTC belongs to with

  priv->all_drm_private[drm_crtc_index(crtc)]

but all_drm_private[] has one entry per mmsys (mmsys_dev_num entries),
not one per CRTC. mtk_crtc_create() gets the right entry from its
priv_data_index argument, and the two only agree when every mmsys
drives exactly one CRTC and the CRTCs are created in mmsys order.

When a CRTC with connector routes sits on an mmsys that drives more
than one CRTC, the lookup reads past the end of all_drm_private[] (or
picks another mmsys' data), and the route component taken from that
data's ddp_comp[] array is bogus. On an MT8189 board with connector
routes on the external display path (CRTC 1 on the only mmsys), the
first HDMI hotplug oopsed in the compositor's atomic commit.

With the route tables currently in the tree (only MT8188 VDOSYS0, whose
main path is always CRTC 0 and all_drm_private[0]) the two indices
happen to match, so nothing in-tree hits this yet. It triggers as soon
as routes are used on a path that is not the first CRTC of the first
mmsys.

Remember the mmsys private data mtk_crtc_create() used for the CRTC and
use it in mtk_crtc_update_output().

Fixes: 01389b324c97 ("drm/mediatek: Add connector dynamic selection capability")
Signed-off-by: zoan37 <agentzoan@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261011004248.1117649-2-agentzoan@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index 97e3ff412e6ee..394622b695faf 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -59,6 +59,7 @@ struct mtk_crtc {
 #endif
 
 	struct device			*mmsys_dev;
+	struct mtk_drm_private		*mmsys_priv;
 	struct device			*dma_dev;
 	struct mtk_mutex		*mutex;
 	unsigned int			ddp_comp_nr;
@@ -698,7 +699,7 @@ static void mtk_crtc_update_output(struct drm_crtc *crtc,
 	if (!mtk_crtc->num_conn_routes)
 		return;
 
-	priv = ((struct mtk_drm_private *)crtc->dev->dev_private)->all_drm_private[crtc_index];
+	priv = mtk_crtc->mmsys_priv;
 	dev = priv->dev;
 
 	dev_dbg(dev, "connector change:%d, encoder mask:0x%x for crtc:%d\n",
@@ -1057,6 +1058,7 @@ int mtk_crtc_create(struct drm_device *drm_dev, const unsigned int *path,
 
 	mtk_crtc->ddp_comp_nr = path_len;
 	mtk_crtc->mmsys_dev = priv->mmsys_dev;
+	mtk_crtc->mmsys_priv = priv;
 
 	mtk_crtc->mutex = mtk_mutex_get(priv->mutex_dev);
 	if (IS_ERR(mtk_crtc->mutex)) {
-- 
2.53.0



