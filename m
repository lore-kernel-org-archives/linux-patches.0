Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869232;
	b=OszRMlupNO/XLViP7vM7JxWPw+lovy+HzKOoSROLD/SG7CwZXxnsGEd7/AXEtWlrwCCj
	 aHZXm31pOk0t9mhsaDIXrTVfjWI+R1x91RuhtnKYMhMdUzWxF6wMAWacp+EnTtQNmr9PD
	 Qv7ZkuSfEaFcFA5aIoQjTJqNmR9muLeAgguItTrJaBUYHT4ZpBp47gKcBRKOCo0WOFtnS
	 j3KRCi2f76i6FsP0f4HfomtKDIOqrm4AOGxmenx1SWGRRukNVbquf5Et+DIQIf7C06vtB
	 syOWVqtsdpO31wU0zObNDA9JdhxOe0Idcig57nYYhksX03wopAtw9AaVChFJ4LN0CUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ETe3Yr8smJUO0MUVVUNmqH7Y6CJpZSrUKVYjWbscxY=;
	b=y6j1UgCpaR62gwPh9Eau0P7+qthAgnwrcHoKYgI+qxBdNeFqyq6hK5sNd0pJb38f4gVc
	 lFv7TFWgP/Xt8qqNEiza9wpNb0FPTKw9zdL5yYp9eevCI5MA3X1g1UzFcEORhupuyxTRi
	 /F/KR73CPggRy6JxNnxA9nviskoyzNgJWq9jZgrye0CrRCHq19/Y6K4ZQnWnZx6JrgeCz
	 OaTkmGNmBivwBaSRyiBfG5qBnoU9yszNEJPeq0mx8txmTDCrUqYdZ8dJPCaC6na1Oarbm
	 KLON0lfGeVzT/0QZjIYBcsM7yYkWxwn8hBQ15inxDeizlGF0XxEQFK4r5RgFGwvJIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJBcPWXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6BF606A31A;
	Mon, 21 Dec 2026 16:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJBcPWXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA551F000D9;
	Mon, 21 Dec 2026 16:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869232;
	bh=8ETe3Yr8smJUO0MUVVUNmqH7Y6CJpZSrUKVYjWbscxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJBcPWXiVlRAZOS8hIj69FA+5+ZwRKWrFERrJ0/IWVWlfD1I0UvyCsozL3VcLpFtt
	 RwiwOAtrMpJWmn065r5XLZcN4obrEtA1kLyrIZa9rArqvx1c0FTEoW64lRdWCqx2Ek
	 9BZT5ZRwaLK79DVFsl8yW3EOzD+GWpcIpMe1LeNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Peter Griffin <peter.griffin@linaro.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 312/359] drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format
Date: Mon, 21 Dec 2026 16:53:32 +0100
Message-ID: <20261221155113.281987886@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Chen-Yu Tsai <wenst@chromium.org>

[ Upstream commit 8eba8dc68dad4180834172afd635540bcc7241ee ]

The recent size_t format string fix for exynos DRM driver left the "0x"
prefix in front of "%pad" format around. Since the pointer format output
already provides "0x" prefix, this ends up adding an extra prefix.

Drop the redundant "0x" prefix".

Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/exynos/exynos_drm_gem.c
index 0208c92595725..acb8def747def 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
@@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *exynos_gem)
 		return;
 	}
 
-	DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
+	DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
 			  &exynos_gem->dma_addr, exynos_gem->base.size);
 
 	dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exynos_gem->cookie,
-- 
2.53.0



