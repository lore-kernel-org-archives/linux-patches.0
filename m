Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869235;
	b=y/qCXnD2Z76Cz93lFMhryrp3gLYoQvwXYB7G+xaHK7adkyueKSGTb4V9DxEJZ6z6MG58
	 aOmO737pXO2G6xJCrl5+nKjaDzda4kKKhyVeJoEpH6pjFUjd67gz92scQLRw7AC3JzonD
	 91I60PPLJFWYBJi4TND6AoTwic1YY9Muty35v4le+MViSvbQGKMvyytb9ZiO7hSCocBJS
	 AnkdoJ8+gtL710gL87+UYH2H1iqazhtGdl3s738ckeZurWVTZSQL0f4Znk0+f7om+YsYM
	 zQqMsRsALWL7BBGuqKeVotwQcjrV4XG7Dn2F/acuy3Yq8mgszSOVGW75QJjvJ7bgyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7gOVfKxyaYDgy82u7EJW05QOzMEie+t3g1liAHEAOdE=;
	b=BsID8l2y/5MROBLo8yZnIh6vkGFNhyQECZUSbhgpandNoHIQViZFYdzB3Mhtwr8WLr5d
	 Bs68oi69KAhEnz31Y+sgiRRRWcnLZOwAVLEpofl0JparDlrangDeg/739Kk8/oX2OF8ga
	 DxKy8F0zfVEK5v8BJPWbiYR7Xb436Ys026hIw+BBotZn2CBmeTy/xJP/7Kko5Uc7Yt4Ab
	 tYCTzzSwX2xqwJEBIQmRjLQVY8oBVI14KS9GGLkTDyGXZPGK1WDHpLa7Q+QReEMlpTVZw
	 wdEAFgbguoXboMWtyuq7A/9eelZgnba0laL9OdCianvz47I7KEAbB5T4L8BzidvWnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoRRRo3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1125606A31A;
	Mon, 21 Dec 2026 16:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoRRRo3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA681F000D9;
	Mon, 21 Dec 2026 16:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869234;
	bh=7gOVfKxyaYDgy82u7EJW05QOzMEie+t3g1liAHEAOdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QoRRRo3smdr/JpLhXSBYhppT52RtIrnr9gA+2dv6iaLymT/HmEyGW2HRwb4BnxZtA
	 fgXcYbIUJ5vrrJQKIMj+u/RdNXMBbOXKw0Lva9x5Y/RIY4SAD5+nywY1LGkN0uLY45
	 qYvwmtQRuLCgk91xiOzVhZ5qqopHXtx7HPe8Wyhk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 313/359] drm/exynos: reject zero-sized plane destination
Date: Mon, 21 Dec 2026 16:53:33 +0100
Message-ID: <20261221155113.305214879@linuxfoundation.org>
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

From: Shirong Zhao <shxzhaosr@163.com>

[ Upstream commit bc3a28cc7f94739e1f53ff245a8a0b3a5cfaa509 ]

exynos_plane_mode_set() computes the scaling ratio as

	exynos_state->h_ratio = (src_w << 16) / crtc_w;
	exynos_state->v_ratio = (src_h << 16) / crtc_h;

crtc_w/crtc_h are taken directly from the userspace atomic plane state.
drm_atomic_plane_check() only bounds them from above (against INT_MAX),
never rejects zero, so a DRM atomic commit with CRTC_W or CRTC_H set to 0
reaches this division and raises a divide error.  The check runs before
exynos_drm_plane_check_size() as well.

Reject a zero destination size in exynos_plane_atomic_check().

Fixes: 3cabaf7ea704 ("drm/exynos: add ratio calculation")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_drm_plane.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/exynos/exynos_drm_plane.c
index 5c04ef87e4007..62aaf68f8a1f8 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
@@ -242,6 +242,13 @@ static int exynos_plane_atomic_check(struct drm_plane *plane,
 	if (!new_plane_state->crtc || !new_plane_state->fb)
 		return 0;
 
+	/*
+	 * A zero destination width/height divides by zero in
+	 * exynos_plane_mode_set(); the DRM core only bounds these from above.
+	 */
+	if (!new_plane_state->crtc_w || !new_plane_state->crtc_h)
+		return -EINVAL;
+
 	/* translate state into exynos_state */
 	exynos_plane_mode_set(exynos_state);
 
-- 
2.53.0



