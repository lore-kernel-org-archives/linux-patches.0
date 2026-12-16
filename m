Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438271;
	b=PLNSPoSNeXiBPt5IQvHYwRxouRhuWhEfNvZDJo0l9zSDGvtOvF9Oms94NdZ9E/+466uw
	 geKH5cYdcpBbH/+4tWpZ86r3t/heQ/eStP2BCLvlcySq2d6csbuJtX17h6yyf5siQcSSa
	 NcVWbcHpZszdwFxYgCOCSlg0C8TxP6bx1z6R0AvbXvfRLEWMPwXb/hKXjFC+CJ5ATq42K
	 V9OdyMC+Nys3JRjz2WehJXixyvbxBrwNHCbmzK6Y6u2SM+9I0Ywikvh3isfmKUT+XfPAZ
	 dlJV9viETYjl5AV/QoP5zCUVH7rwIiGNIr2AErY1vBH/OGqoKkECEv2vfGhBlY+inIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7GNmkQMo7+0ywwUL1/bRLaHTrjJlmaAMQxBpbBpDk5U=;
	b=Q/7l/RwC9Q/vNHBpHvzHYIcjGUVZ6NTtCN5oeODa+2X3UZOXPmunpKvWsS3ZDJngoG2w
	 Rao4w1xIVL1DnMUROP0kZ7zqADyK6fqaPFDCawjj8Oboxn/LeMc7HLC1EmeAGGSOEoqB6
	 OoF/9SCs20IEIGIxFQb5CXxqLXnMM9IjBc2xlCJVC5N5iJbFdFSMT5kQg7PsoBfuN7LnJ
	 2OyuIjxIjTR3eX4HnLeQkOzQZ9xpxm+sG6LqZpny5wqfxiWJiViuOUHCGGRNvBA005lbt
	 KxSMAEzAYPjD5tZG7T5z7nYmjbVEHCNckVEtKL/YxTENFguDx/q7XVgdcaMyha93skg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tYvxcKA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EDD606A321;
	Wed, 16 Dec 2026 16:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tYvxcKA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1134D1F00936;
	Wed, 16 Dec 2026 16:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438271;
	bh=7GNmkQMo7+0ywwUL1/bRLaHTrjJlmaAMQxBpbBpDk5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tYvxcKA7DtY8nvWnNIbQVo18efIy5StqdaDCbq5QFwZMbBsKA14HNB0YSJ03SH095
	 x2d274h2/QP4Hlm1YDGg7JfGWuRDZVIThGGO5YAjpgT5IH8FyDI2Mrmm5Pafzv5/W0
	 fOgRQC0K5wtbdneQduOHwcdXeNPzChM17BAzBsEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <error27@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 284/986] drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()
Date: Wed, 16 Dec 2026 15:42:23 +0100
Message-ID: <20261216145336.153871266@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Dan Carpenter <error27@gmail.com>

[ Upstream commit 1914e9ac680d04613d25e545a2733d2e4d870fe3 ]

The vmw_prime_import_sg_table() function is expected to return error
pointers on error and not NULL.  Otherwise it leads to a NULL dereference
in the caller drm_gem_prime_import_dev().

Propagate the error code from vmw_bo_create().

Fixes: b32233acceff ("drm/vmwgfx: Fix prime import/export")
Signed-off-by: Dan Carpenter <error27@gmail.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/akPFZ-e9usvsYgf_@stanley.mountain
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c b/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
index 82109602fc50c..08174d4f983d4 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
@@ -187,7 +187,7 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
 {
 	int ret;
 	struct vmw_private *dev_priv = vmw_priv(dev);
-	struct drm_gem_object *gem = NULL;
+	struct drm_gem_object *gem;
 	struct vmw_bo *vbo;
 	struct vmw_bo_params params = {
 		.domain = (dev_priv->has_mob) ? VMW_BO_DOMAIN_SYS : VMW_BO_DOMAIN_VRAM,
@@ -204,8 +204,10 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
 	dma_resv_lock(params.resv, NULL);
 
 	ret = vmw_bo_create(dev_priv, &params, &vbo);
-	if (ret != 0)
+	if (ret != 0) {
+		gem = ERR_PTR(ret);
 		goto out_no_bo;
+	}
 
 	vbo->tbo.base.funcs = &vmw_gem_object_funcs;
 
-- 
2.53.0



