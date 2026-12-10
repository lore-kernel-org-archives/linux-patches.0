Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911995;
	b=Ju6/t7XvuEOyJG7YyPNxXygEQN5MATr6iMO3/+vcsFNqd6g3Hnt0QEmHkKDlvUFGXz4v
	 xX9DSQiowDtI7XOQuFU4CetGfwTOpp2SKhGQPHcRfH9jOmVsLEXy9QhcgJro5T0Yl22ti
	 5IfRaIwAHSnlKvBjEoDwh9eql3bTGx3ikbzHIzLr6pF1F6jTP02/JITbJnZeZETdKSICk
	 Pr1ToD/5XjsuJIrxxDqb0his5D35uh3VddzAMm+dl2tR/JBJdsn3hiSRp554CGTZnPkA9
	 Nur+H9B6P05GoGlTNtdKgZwYq9mq9M2sdMvvYZHnIkVnAoUCPrvQXHy/GbaM8pIyvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jqXUd2G7SRqtoGZeO7oDBjIMeCrKxXBFzdyw+KGnoqs=;
	b=5N6QP/Lu/qjlyCge1vvZFmh8blPebk2HRbnE0vgvAZTxLDsQFVYzDolv5mTZKPVoTfhM
	 8dH449sSC3TXspexJyTKwp7Hbkw/cfLvyqvnHk1tIXs5sXNTbTz/9q9rpMcJXARVI68y3
	 pdGII2dv0BZX3QjVGDxuJo5+0tuAGdCXt7ANvIMBC2+7UQVcnCfSFKi/X2+mLfnUeRfmJ
	 52Vcsui0kN3bwfgTxE7EvgsLJoOmm+nZ7pbEfojZAwiZoXkZ23GOxIQhOlWR/MKn2f4+k
	 6QIFtQYWiLUsJcRbHONeYhpTkw0TteLW5wUqGLs19JUpIishofqpL1veIAZDzasdFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iz9J3s55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00083606A31A;
	Thu, 10 Dec 2026 14:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iz9J3s55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D961F0092B;
	Thu, 10 Dec 2026 14:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911994;
	bh=jqXUd2G7SRqtoGZeO7oDBjIMeCrKxXBFzdyw+KGnoqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iz9J3s55oee743abMWUR2yGoUwxwRP77ylZXI2jBwPpgOO/llsT4UsM0BynjcGsmP
	 j23+Rr1eB//FHhx5+9Czl92Y85gP44HKdqigsqaYwt2qjl1xC1ICBSupdFOseiXCP3
	 kwpa69Y8X302V/TyWYL4u5SrSHN8+fZuZRxri6dA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 158/588] drm/mediatek: mtk_crtc: Look up connector routes in the CRTCs own mmsys
Date: Thu, 10 Dec 2026 14:33:50 +0100
Message-ID: <20261210134036.160203677@linuxfoundation.org>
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
index 337fcff2657ec..e55954914c701 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -59,6 +59,7 @@ struct mtk_crtc {
 #endif
 
 	struct device			*mmsys_dev;
+	struct mtk_drm_private		*mmsys_priv;
 	struct device			*dma_dev;
 	struct mtk_mutex		*mutex;
 	unsigned int			ddp_comp_nr;
@@ -695,7 +696,7 @@ static void mtk_crtc_update_output(struct drm_crtc *crtc,
 	if (!mtk_crtc->num_conn_routes)
 		return;
 
-	priv = ((struct mtk_drm_private *)crtc->dev->dev_private)->all_drm_private[crtc_index];
+	priv = mtk_crtc->mmsys_priv;
 	dev = priv->dev;
 
 	dev_dbg(dev, "connector change:%d, encoder mask:0x%x for crtc:%d\n",
@@ -1051,6 +1052,7 @@ int mtk_crtc_create(struct drm_device *drm_dev, const unsigned int *path,
 
 	mtk_crtc->ddp_comp_nr = path_len;
 	mtk_crtc->mmsys_dev = priv->mmsys_dev;
+	mtk_crtc->mmsys_priv = priv;
 
 	mtk_crtc->mutex = mtk_mutex_get(priv->mutex_dev);
 	if (IS_ERR(mtk_crtc->mutex)) {
-- 
2.53.0



