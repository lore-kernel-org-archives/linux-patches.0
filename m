Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435437;
	b=2WeMzvCrmm98inbPO9F5t5v1a6cijutxU2vyuEL+k0LOxHC7ptn3qgQBmjR0jYNYk/37
	 gOminMiSTG41gvv85wvwLb+/k0F7cokII7hTL9q73AFzzoAxL+aDWf1S6MLjkxAW6h3GY
	 LPwPO9xH7s+4yiPSXZnG+AxS1Yi47JYYmWajIrCuAjfU+lQd7had55zOThQrVdk+pwZzk
	 nrPEZuxseluqB8q0P/JJ1VkUWCqGGqgUgqJucIxDG825pyJab/hy7dKZVcH1A8/YXX7za
	 YdBRdSySIGkcgIVDUtyOYx3Ma0ekNvGZEAWTtXF4MPgiBuIsfoKAibOQtnSTfxgpWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dAFICpDXy7BupO6pOb0exSirKEgeq1IkIpCRihXr9So=;
	b=RIsCuQ0jp9EbP/5dpoAjfuyFmb3JYwsWvH5jAyDwgUwL0Wm+/AhOx9O90uJf8U4kh6w4
	 SdQtHzWMuTR2uwUG8FNesDJ4r0zg4FCiLSwrRGTXM1BMc/tRsZYegZ5mtKIfdU4kYuZiV
	 ZP0CNmo32LYj16eAZ2mJiL4mF71JlBHpofFMlcu2/21pfk5E7ozt06hrvRiULU0DGyo9T
	 d/BtWBHkg2s+ld/Wsnd6rmpZ0eyfZnDyvT39SYLCzwkNcXWQ7/o13yn9G2Tyhyl+zSK2I
	 z4h1yL+o/nZqauBFEklvNU3bk1tSQmb5bQBF8fh/7AwriWtfwhc4wQJcVR5iolcdrZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRYRlKpm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE013606A31D;
	Wed, 16 Dec 2026 15:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRYRlKpm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359CA1F00936;
	Wed, 16 Dec 2026 15:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435437;
	bh=dAFICpDXy7BupO6pOb0exSirKEgeq1IkIpCRihXr9So=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRYRlKpmM2+rBIi98+JcnnC0gti1iJuVSmos9uw6fmyKczzUHuKhldlPSb/DVWGSk
	 NBe1xCQszvfI8Mlv+K9CMy/TsCWvsMOXtrEvvBn5U/CYTReyQ9nxVdm6jvpj94GvCZ
	 XfZYwhL7GMWiBWI6fuhESuXBmNbXTGHxn6QpXh6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	Christian Gmeiner <cgmeiner@igalia.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>
Subject: [PATCH 7.3 0662/1124] drm/etnaviv: Check drm_sched_entity_init() return value
Date: Wed, 16 Dec 2026 15:46:43 +0100
Message-ID: <20261216145359.259395695@linuxfoundation.org>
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

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

commit a422f9637735d07ea1d095cd203aed6a6362ce59 upstream.

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>
Signed-off-by: Tvrtko Ursulin <tursulin@ursulin.net>
Link: https://lore.kernel.org/r/20261203143607.7351-2-tvrtko.ursulin@igalia.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c |   22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_devic
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
-		struct etnaviv_gpu *gpu = priv->gpu[i];
 		struct drm_gpu_scheduler *sched;
 
-		if (gpu) {
-			sched = &gpu->sched;
-			drm_sched_entity_init(&ctx->sched_entity[i],
-					      DRM_SCHED_PRIORITY_NORMAL, &sched,
-					      1, NULL);
-		}
+		if (!priv->gpu[i])
+			continue;
+
+		sched = &priv->gpu[i]->sched;
+		ret = drm_sched_entity_init(&ctx->sched_entity[i],
+					    DRM_SCHED_PRIORITY_NORMAL,
+					    &sched, 1, NULL);
+		if (ret)
+			goto out_entity;
 	}
 
 	file->driver_priv = ctx;
 
 	return 0;
 
+out_entity:
+	while (i--) {
+		if (priv->gpu[i])
+			drm_sched_entity_destroy(&ctx->sched_entity[i]);
+	}
+	etnaviv_iommu_context_put(ctx->mmu);
 out_id:
 	xa_erase(&priv->active_contexts, ctx->id);
 out_free:


