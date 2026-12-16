Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433175;
	b=rrSiKPqJ8JwOivF7dxt/F3mqO6b8FnxIB2Pi2njKEyU6niUPZ3DirChDXg2ks5SDR0et
	 Ag/SXAjoyBD0xRxcLcxjq6zF2fhvzSMQuylj9UCo6WWG6fzGHjD3CHcCNa0Gto8cuSrXO
	 wqwJL0x5NzBMV5NqaAskRlgHxujmBFzHiQkjuUOEbptC7B/zuS0Oi3XIYVKLNdAg34WzW
	 tGxwsrPMunaZXPi1ms8C253/BwkLAookHqpKUMy1dqIIjNsdYTcSlRseCP0ddNLXroM6X
	 mpGlKlAzvPDx5cMqkS7v+8uEzxIs+fj9f2cb1/GGfMV0lJ5XurO7ijbWs+zyDtl1FLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fXOym9uHBAlQlu954/bvhErTSp5wxtYcZ9Q45FlgjhI=;
	b=370DmJdGJ7H/bfeV6ZIHpKMfW07HNH4dD3s8FdbgGxvfoRYAUgmr5j8sIG1p6xZrsDNY
	 TYy9ZHrjIeqNNCUfnZMnAI0tCnieJi1Qv3jPqmYxU7qLguVGpBOk3P3Ca+6vEd+L9Fhs7
	 RaUQyBYOZffm03eTRE/2Mkqn5U2bgIUagJL0h2Atk19f9pg4amu8tOb8Yj9qhI3mJLOBO
	 tyVU2qPXT2SgG7j1c1nRVv7ctho8lCzAUGRYCkRHVmfuFtX5GnzjGsH3IAphs47Sj2QOc
	 0b9oI1HvO007GOiK0oS5Vzx0iW86Y7B0eJg7/bf3dtBmy0LIDggVv3lz4m0X3Rm99PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H8mPBnV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA99606A320;
	Wed, 16 Dec 2026 14:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H8mPBnV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC651F00936;
	Wed, 16 Dec 2026 14:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433175;
	bh=fXOym9uHBAlQlu954/bvhErTSp5wxtYcZ9Q45FlgjhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H8mPBnV+OcH9pWBTUhZal/bGN5bjPQqa9iAPUz4b5t79E6OSmwHr/LYgpsWGi5mPk
	 /Vs0TV7aRBRNr3oSA2kZJVd5MVcgmkdb3v48yb0mFL/ZixNd8BCMI0csDAJ5GT8WiI
	 XGsNu2218KXbafjzOGgtClkeoUecctZXQTzacx9E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0110/1124] drm/verisilicon: check old state CRTC in plane atomic_disable
Date: Wed, 16 Dec 2026 15:37:31 +0100
Message-ID: <20261216145345.374199890@linuxfoundation.org>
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

From: Icenowy Zheng <zhengxingda@iscas.ac.cn>

[ Upstream commit e75c12ea2f5cdcd079aaedf800a419105aaf8cd3 ]

As atomic_update hooks of both planes would utilize atomic_disable
functions to disable the plane when it's set to invisible (even when
technically enabled), the atomic_disable functions need to check whether
the plane is really enabled before.

Add such a check to prevent NULL dereference.

Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261118153448.375639-5-zhengxingda@iscas.ac.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c  | 13 ++++++++++---
 drivers/gpu/drm/verisilicon/vs_primary_plane.c | 13 ++++++++++---
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_cursor_plane.c b/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
index c67abf3873401..d6373c8568a49 100644
--- a/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
+++ b/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
@@ -105,9 +105,16 @@ static void vs_cursor_plane_atomic_disable(struct drm_plane *plane,
 	struct drm_plane_state *state = drm_atomic_get_old_plane_state(atomic_state,
 								       plane);
 	struct drm_crtc *crtc = state->crtc;
-	struct vs_crtc *vcrtc = drm_crtc_to_vs_crtc(crtc);
-	unsigned int output = vcrtc->id;
-	struct vs_dc *dc = vcrtc->dc;
+	struct vs_crtc *vcrtc;
+	unsigned int output;
+	struct vs_dc *dc;
+
+	if (!crtc)
+		return;
+
+	vcrtc = drm_crtc_to_vs_crtc(crtc);
+	output = vcrtc->id;
+	dc = vcrtc->dc;
 
 	regmap_update_bits(dc->regs, VSDC_CURSOR_CONFIG(output),
 			   VSDC_CURSOR_CONFIG_FMT_MASK,
diff --git a/drivers/gpu/drm/verisilicon/vs_primary_plane.c b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
index a7ed3fc99ee5d..5d967a1e4d8f7 100644
--- a/drivers/gpu/drm/verisilicon/vs_primary_plane.c
+++ b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
@@ -66,9 +66,16 @@ static void vs_primary_plane_atomic_disable(struct drm_plane *plane,
 	struct drm_plane_state *state = drm_atomic_get_old_plane_state(atomic_state,
 								       plane);
 	struct drm_crtc *crtc = state->crtc;
-	struct vs_crtc *vcrtc = drm_crtc_to_vs_crtc(crtc);
-	unsigned int output = vcrtc->id;
-	struct vs_dc *dc = vcrtc->dc;
+	struct vs_crtc *vcrtc;
+	unsigned int output;
+	struct vs_dc *dc;
+
+	if (!crtc)
+		return;
+
+	vcrtc = drm_crtc_to_vs_crtc(crtc);
+	output = vcrtc->id;
+	dc = vcrtc->dc;
 
 	regmap_clear_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
 			  VSDC_FB_CONFIG_EX_FB_EN);
-- 
2.53.0



