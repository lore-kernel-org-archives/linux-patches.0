Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433707;
	b=NeKlay01bfsILMm9MPN9Yr3IdRUnQ0Aj41kRoY2gMFxjb9x2agc8mu0WWznHT4pW28/y
	 ZfBzC+vQXZHS9lXdmb2RWNvT9mu5hIOyWM6W7xbQdEcHu+UDI6C9r+VvsvaiUYuDSdLrH
	 5SmIhUDL+LBbYYe9/3NZjfel8N+Wpba3yaDY3FnWjQHlFDyI20zB0mgq+RaiKR08aFCWS
	 nu+MT5M+C983+dmjKtjKisMEHJC4gxmkGlqOeHdYQjWBx3+HGVOq52uBd5jqM0fkGuce5
	 R9OO7sY0CTnRWKTDG26WjGF7wt8rLwZnHFgEr/IKtuESB2A9P/7qooxDTzX8LlrnJ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9T0Iii2HaK3ArOo7vsajnt2rDQzVemRr6Z1QMe1IH/o=;
	b=kHwx0SD37eNCed1sRHHfNaClx6k+AUgXJGZCPMt2eJMoyAfUrSidSI1+yUIxabhTOyI0
	 iIDLk9/D1cML73CclkVTAITQ8o0A84FWunqjVSd0HmB0BpWnaDhk0x2aUr/JX+QRPaQrD
	 Vf/5X+zbMw5nQVM420WwHP8hdfVF1djm0SPtMq5pVKiuUWegY0IOqGPyG5IUIwUPMmMwn
	 Qn7mLN+arhJ4G9qnqjYAvYQP/mqiw8ZkifC9dtduRRrAr2copym279tO+bJ3BbjedAsl1
	 Q76EJGm1vqKX+bkWP3wjc74MFQ57CVBRt+WXb35cGpMp/iumlzi81xhaU3MEcbKk6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c849jMCp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049AE606A320;
	Wed, 16 Dec 2026 15:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c849jMCp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D7A1F00936;
	Wed, 16 Dec 2026 15:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433706;
	bh=9T0Iii2HaK3ArOo7vsajnt2rDQzVemRr6Z1QMe1IH/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c849jMCpBvBHpB/p7H3ZvF1Ec0RwUyK3sqYMECrXkTXbHBwLEC2lh1igjOejEEMuE
	 h2uNCtqJ4uTKqD91f+U0sMUa31ZndPWg/fZ2UnV5EnTIFS5k4MDd1NT3J4ns++kF6x
	 ShZBBVfKPRw/jVSZArLfkkSeCIQwQu/rrklh5VXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <error27@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0301/1124] drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()
Date: Wed, 16 Dec 2026 15:40:42 +0100
Message-ID: <20261216145349.989312744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index a0233729b31a1..2969b74fff17a 100644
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



