Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433108;
	b=nFEKCGLZ5bk9mfIBGdYHh/WrdWt9H4iWCv+UvaM5yeseXzYlry856SqN2sHeoYKzi5UJ
	 1lI5kr7x6Q1uKuvjezxPSiVpic/iAzD/18J1t24KkpdLZLGs8oJH0yL6UexgyoHb8wohm
	 Cex6H/V5ejmY16Cf3t90eq3/wgP6B5jcptzjwBnr8gvw5mvTsFVdDpHem+kuclz6yaeFE
	 0GVmA09YCfCsSW7eMUluFAbqSOzjsbkcPRqP3EHTy2jW48JUIy7UlcvBE1awnH8ZeVIC0
	 hglH6G+2lqfwO8CziHG5/1btlLi/JqrWgRDMlUf0IYObIl1fQkGxeO7GlbX26HTSfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HcY8sOGQAywKOzqPrNf4nrYAvy+SyXqGDLMNS9pOnBw=;
	b=UTgoKJoGkmFxhCHfUpYFS9so1vmolpec71qxwGO/heRBy+cfg7+/ifZvXlVGa4TWisg3
	 xlmtX/uPZ6XUFi3iVjc0i+NPKhgNJLlXvxaWvb5spMcB396dGrRSAAM7TO7fy8pvtKtYZ
	 SmN/YF1Vx+MnxqVjUg2Ae/7fPy81hxyK6P6A/KBjqhgXZY3vpwWeq9+SkXv5c85vfP8V9
	 t/iuETpfjtWAXuyZfyHJFCZHwKAg0/SFJR/nM2ervEWri9Ko07z2KFqJ6FIP4UXW6/gYl
	 lb76eiXDR3pNcyiegPwUTcACxddySqg+sxQ5AEerz2Lpv7dR/MdsGEBGtgkuYitK34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VTJ3ylad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF279606A324;
	Wed, 16 Dec 2026 14:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VTJ3ylad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5301F00936;
	Wed, 16 Dec 2026 14:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433107;
	bh=HcY8sOGQAywKOzqPrNf4nrYAvy+SyXqGDLMNS9pOnBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VTJ3yladqJl76DlXomNuG8+RQ51aL/XoUiRfCGfQsDr7fPRQFHku0MSUwumScWKlY
	 P8a5VBXoBprhDELibmymEQrjS16LzK7aLXbQtwiW5aN48AjIBV8NmHOJ+3bxFFxpeV
	 V3stX6x4gJlSMygc+JpIn902rfTWCpS8mOJ+SDHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0088/1124] drm/stm: ltdc: create blend mode property
Date: Wed, 16 Dec 2026 15:37:09 +0100
Message-ID: <20261216145344.842936801@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dario Binacchi <dario.binacchi@amarulasolutions.com>

[ Upstream commit 683dab0ca8a4487def33a7689da77f5eed51fca8 ]

After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
format with alpha exposed") we get warnings at boot:

stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend mode not setup. Please fix.

The LTDC blends the pixel formats with alpha by straight alpha, the
only mode implemented in the driver. Create the blend mode property
with DRM_MODE_BLEND_COVERAGE only.

Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Raphaël Gallais-Pou <raphael.gallais-pou@foss.st.com>
Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>
Link: https://patch.msgid.link/20261028131823.2649142-1-dario.binacchi@amarulasolutions.com
Signed-off-by: Raphaël Gallais-Pou <raphael.gallais-pou@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/stm/ltdc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 8818dcf98da79..bf331b7edae29 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -1642,6 +1642,7 @@ static struct drm_plane *ltdc_plane_create(struct drm_device *ddev,
 	drm_plane_helper_add(plane, &ltdc_plane_helper_funcs);
 
 	drm_plane_create_alpha_property(plane);
+	drm_plane_create_blend_mode_property(plane, BIT(DRM_MODE_BLEND_COVERAGE));
 
 	drm_dbg_driver(plane->dev, "plane:%d created\n", plane->base.id);
 
-- 
2.53.0



