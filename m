Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914229;
	b=HvhwcDAXaty3Il5BbOKs5/2z2SQBXan7CU6i3kjqTd/Ox2B+WUv3pIfVRQHlldcmzEz+
	 wLqOSpJJVKirBwxfqS1vKG7aFh2AaKyhvo7DkXm4J03DUa9R9GPI0OvRWm7UFgxk0RSLg
	 ICPE7reSGQu3+J4Avmb8mPrATooGaiof+w2b6nt/zWWNxmQ6nx8Wyu0iG+m5LlXkFcW0S
	 c4ha+VC+nd3UXcVlYJaDFfBX90CczsM1A4Ci4xlBhiHj+OXoIKrQbLUzE6thqGfpUEfoF
	 vsnUMDLcVOKebGGBYamuJObevwK+rsg+zk+E8fLC6eBjJOCmzunZsY1bFqCfYkSzpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HSvCLcbJwVNc0TWrGi67VqC9/+WfTYfiRuwBNmvWx0=;
	b=pS1pLtolj48EJxQ11ykVwDm5VgOg7vjRqwviIgjSW4tV5VzXDAXuAiggoVsILfcVNPNP
	 LLM5Kgl680R/V95pLqwLieqIRPXmuBTKrfP2ncPXJoMDNG4SY+OqPSRJEWFjRwliuenFs
	 iYWX8kT4whod+gmNbUHhw3W3O6BoIkDzesIUlu9RKXGh5ouYWLjAJ+Rcg5YRSca5IN262
	 ZqJ5SbV2AzmwnVH7jFOt81sayi1VtwSizl+9/k7mhvS30bwNPVXO6RsUxjftEU0lEXDvb
	 gV8OTYABNoM4rS/LJDWFKvplEpsREGq3iVEAUuXU1UpXoNWpau5HeCgJvH/9ekuwYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVdjdh1q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E0606A31A;
	Thu, 10 Dec 2026 14:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVdjdh1q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23841F00A06;
	Thu, 10 Dec 2026 14:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914229;
	bh=0HSvCLcbJwVNc0TWrGi67VqC9/+WfTYfiRuwBNmvWx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VVdjdh1qmYdToL0dE47HDBj5w+hWrVkJzbNuBQdYuxr57/vd8DfxIb3HExRqu2Ou1
	 d0wCjGeTdxQ+52nrUan7UiQtsuYLKw1rmHaUj8j3f+xudPTKp4ohvOCUxi9l0IiWHA
	 3chJm9qPDx/TlDS3luHR+m4op5b/0mT7Y+HhjhB8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 194/592] drm/mediatek: Simplify mtk_crtc allocation
Date: Thu, 10 Dec 2026 14:34:25 +0100
Message-ID: <20261210134037.426996352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit d78733e9508637d556e2d9ca629ab2dfad0276d5 ]

Use a flexible array member to combine allocations.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/dri-devel/patch/20260331002357.7995-1-rosenp@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Stable-dep-of: a333fa9ddbfc ("drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index aa8e6f6ddcd32..337fcff2657ec 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -62,7 +62,6 @@ struct mtk_crtc {
 	struct device			*dma_dev;
 	struct mtk_mutex		*mutex;
 	unsigned int			ddp_comp_nr;
-	struct mtk_ddp_comp		**ddp_comp;
 	unsigned int			num_conn_routes;
 	const struct mtk_drm_route	*conn_routes;
 
@@ -71,6 +70,8 @@ struct mtk_crtc {
 	bool				config_updating;
 	/* lock for config_updating to cmd buffer */
 	spinlock_t			config_lock;
+
+	struct mtk_ddp_comp		*ddp_comp[];
 };
 
 struct mtk_crtc_state {
@@ -1042,18 +1043,14 @@ int mtk_crtc_create(struct drm_device *drm_dev, const unsigned int *path,
 		}
 	}
 
-	mtk_crtc = devm_kzalloc(dev, sizeof(*mtk_crtc), GFP_KERNEL);
+	mtk_crtc = devm_kzalloc(dev,
+				struct_size(mtk_crtc, ddp_comp, path_len + (conn_routes ? 1 : 0)),
+				GFP_KERNEL);
 	if (!mtk_crtc)
 		return -ENOMEM;
 
-	mtk_crtc->mmsys_dev = priv->mmsys_dev;
 	mtk_crtc->ddp_comp_nr = path_len;
-	mtk_crtc->ddp_comp = devm_kcalloc(dev,
-					  mtk_crtc->ddp_comp_nr + (conn_routes ? 1 : 0),
-					  sizeof(*mtk_crtc->ddp_comp),
-					  GFP_KERNEL);
-	if (!mtk_crtc->ddp_comp)
-		return -ENOMEM;
+	mtk_crtc->mmsys_dev = priv->mmsys_dev;
 
 	mtk_crtc->mutex = mtk_mutex_get(priv->mutex_dev);
 	if (IS_ERR(mtk_crtc->mutex)) {
-- 
2.53.0



