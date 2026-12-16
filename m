Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441029;
	b=OHgnHAuddV6UXGKd6Kj8inbNTuzxIM4wsQHxbsUFcGNbEfKJdYzkCbT547Cvihp44eS/
	 qp53bLQyWaGTZ6xpDjcjO9xhBQnKunhAMhjl+yGbkg4334hXGW/HvtPisQ8unEEg/WMqz
	 6lGHinMjFiV672ykC5DhpLQVMSBth88d0SDwoi2Z7c0Qm7DExilEzvoOrheqbnjJZQYB7
	 Ua5TTb5CqCgAdzSDTc1C7xWtrAXrlgcDciUxQUPJinh+7qBer5inyV2tdz9FnWlnGO/Vx
	 YrO6uHneyw6iaId/UAD/uXK2UFGT6f+PwQpIaqC+sudB+n72++Clh2WNcUCZyItgl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pdMXJbefwSNJqpaPhmxWVtgNuS4P6AWyUzLDf+/ivMI=;
	b=Efdt9bVYCpKVYFk5UGjz8/DC5bGnbxnU//InLeFH2hXNUKffakxA6iNJr+d/4xwZH6Nr
	 02AlmVoWK4O1Mm2M67/X3DFC+ZpWMSRd+43+fgiCpvqOvFfZVw6pWzu2uh1VCQyJ5T7nd
	 vGONzrKhiCWnDPK1jRWoCAjjEPqB9vXQZmExr0Rq3va39PLClPIQu46P0FhvvkgudZlXK
	 eA5sfCaDo09byocI2FxuEi2+jxynHVKmlykwKsPJP860Sjy4CXvbjthckmaiMlHyI7gli
	 gqpVFf8ktoCQPyMMctXU8UJ8vJldt90KTUYUH4wMLGM1uPp8YeEk4QptiXzAceFqn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx+VuW3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385CA606A329;
	Wed, 16 Dec 2026 17:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx+VuW3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BF71F01562;
	Wed, 16 Dec 2026 17:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441029;
	bh=pdMXJbefwSNJqpaPhmxWVtgNuS4P6AWyUzLDf+/ivMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vx+VuW3kYb39oTnSA8kDoz2Virbw6wh++dFqfPKPzu9BWViY8614AqGB6xc3eso4R
	 GAzSOjC+s7LydTyl9hWhnFBicNVOChzMx3sXXRtCP8qf1gH+iyIoCh0lM3IPBfbgyK
	 yFLhxcIA3g3SkSRpUPDjTSkpjqhXNe4T/qNNutO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <error27@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 279/747] drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()
Date: Wed, 16 Dec 2026 15:45:49 +0100
Message-ID: <20261216145313.442065328@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 03156bb574e10..2f4e210addb7a 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_gem.c
@@ -201,7 +201,7 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
 {
 	int ret;
 	struct vmw_private *dev_priv = vmw_priv(dev);
-	struct drm_gem_object *gem = NULL;
+	struct drm_gem_object *gem;
 	struct vmw_bo *vbo;
 	struct vmw_bo_params params = {
 		.domain = (dev_priv->has_mob) ? VMW_BO_DOMAIN_SYS : VMW_BO_DOMAIN_VRAM,
@@ -218,8 +218,10 @@ struct drm_gem_object *vmw_prime_import_sg_table(struct drm_device *dev,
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



