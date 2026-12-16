Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442949;
	b=3+/gEjU9rPLt9uPwGtPU9NdjgvUXDRfiLQT8GjBrmjlAUTdTenXOyPmLm9BI3EnlptAl
	 Edivr3AyfbCClUxAFkw6ZYNNiE2SPs/kaBfK43Jgb7EVvq4dwbxr/qsD5qjjXk6gb/1r7
	 pUDmlVgxPC39DZp4RcXfgjIZ5IrNDSR5DFBfROgESgSfUqdrPjAMRExU2d+TmyxIJh/ym
	 PfHq/qVLCq6j9/EeaFh8EDjQE0HM//ac7mvPqmAtET/bNYEak+pdLlOZ+VwaJJr6zXmg9
	 EyaBnHUlzRAS3OrWNAXkAvUKH+lwUoS1LUoFkMjBI8QQjE6x7FSc+Cjkubirr2qwi5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzksUg3OjBLECS7bN/19K/LvbTEH9rYkQBlrppy7zdE=;
	b=2Tj47jYzmRmHF2L5ZJH3ljzkLbQ/vx7HUW27InmnpaOR6/3FcWPwgfF/DOEPLCJ9GwTm
	 Gx+QXR4/5EcakTq0v2GOYM2scAU0B0a/u0snZaSRtELoKSVH6a/MKfHpq7RalT+RoDT1G
	 oGIC/5f/gplwgC5uW7oXo403M913CtXtbh3+3IwGGWqnw92ceOXxm+zbxixQ0WmiZgb7+
	 Ui5b/cQ6lI4Bv50R3VUlziwwugoOfOAmPTxTsuETPVXsX1NJFsV6eqgpH5XoUxP0vjv05
	 LPlldNlUK5CM+DrtbumCI0CEQXP6WNQz1s4IlIzx21kGeJhCAJqtYqbVp1HK/eufMAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qbP4Yx9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7C4606A320;
	Wed, 16 Dec 2026 17:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qbP4Yx9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C70F1F00936;
	Wed, 16 Dec 2026 17:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442948;
	bh=kzksUg3OjBLECS7bN/19K/LvbTEH9rYkQBlrppy7zdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qbP4Yx9zjNUV9nJW9sa3QAsXDHdpKygUQQ/IuQWMJqvd5D5HZJchg6qCKbFHNJope
	 Fx/t+rV32EfO8yXpYMs9o8gFgqy5htBJsbn+RugZBZ5c//3uZ1uB8LGTozXbyXaxbP
	 aYK3li2plPq+XUN1Y+jNTXSkl6AZ30s90KUI4rMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <error27@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 218/631] drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()
Date: Wed, 16 Dec 2026 15:46:34 +0100
Message-ID: <20261216145259.917042835@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 30f7e608dab38..b0bc0451e58af 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
@@ -158,7 +158,7 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
 {
 	int ret;
 	struct vmw_private *dev_priv = vmw_priv(dev);
-	struct drm_gem_object *gem = NULL;
+	struct drm_gem_object *gem;
 	struct vmw_bo *vbo;
 	struct vmw_bo_params params = {
 		.domain = (dev_priv->has_mob) ? VMW_BO_DOMAIN_SYS : VMW_BO_DOMAIN_VRAM,
@@ -175,8 +175,10 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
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



