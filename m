Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383309;
	b=YtmOnVjHXhdHa5AhnOyZqDW6XwrZrhD2OHtGqLvlwDI52cPG6ZiH3ULYoVv4MiMBNT6c
	 jNqycVa2DlWcI0oRjLGsp7A9/4dnazn/6HrOI9Nd1+xxEG1C9+xuW90XdzCgEPvJfZzEq
	 Wy6OEeSd4z6aNORjGQoEhBVEJhl2Q7qAPLVj8nR2J3oAYbcrRp83dGnkT9enHpANOyvpt
	 EUfJ8Ge682uJzhMur5C2kH/MOrWijw6t4WmxFG/odEjhCfPYRu5sEVfAlCcmkAMT7b8hY
	 8fSx60ywt/XuPcz0eq8PsQT48xHGCVyH2GMl2LQDP0BJLWlatVTaFk1VUzXDwymnAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XzkuXa/7gGA9m8wE3vRmPX477ZbhVCkLkrcPlHFCpv4=;
	b=fEqRa1GEol9JE/U6aCdapqKckck9YwXYWohotoVQsvHPaozbxZhFds4E3nHVtnqWXjbt
	 WvBsFAeacnKxaCbkUjpRT1NpVPI7mCE3YAMymWAzCoqby2mZNRdcusK+7L670z8xvVBzN
	 2mt26It2aguxDpDUzO8aTHaZ4vCoRUoUQYMgenLPArrJaFDuuJUF98s1PoE3yC20wTMY9
	 Olgw1c9tjGxZhgkpuDdGvUAb4nvRrqMJ3qFSzMGaHd9sCNp9tw6YaVp8CDekRpGn40vYa
	 0SSyuIkoeZwxXJcuFeoh5Y0IOhO/PVL9jijec1BH5IxytlJCnBcyWyllYnIgfBw88rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ttQMRpjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D2606A33D;
	Fri,  4 Dec 2026 11:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ttQMRpjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9191F000C2;
	Fri,  4 Dec 2026 11:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383309;
	bh=XzkuXa/7gGA9m8wE3vRmPX477ZbhVCkLkrcPlHFCpv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ttQMRpjPGCDShTlnsdj1htiSE1CIxYqSsjzbBVoT8wJdPS/nd+KOmS2O1bi40i47b
	 ekZQkEXxa4tM0StWY4zdb32+G3GJYAej0JEOw3LerhgRq2zjwQQsjTelVqkbUAfVCb
	 EZaE2yYTZa1W8z913gYF5/Hym22w5z5FSkCkAYsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 134/555] drm/ast: Handle framebuffer from dma-buf
Date: Fri,  4 Dec 2026 19:02:57 +0900
Message-ID: <20261204100612.858143053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Jocelyn Falempe <jfalempe@redhat.com>

[ Upstream commit 3dd0be7a301bb0adcca4f7021cfd2e366ca90a0e ]

In the atomic update callback, ast should call
drm_gem_fb_begin_cpu_access() to make sure it can read the
framebuffer from the CPU, otherwise the data might not be there due
to cache, and synchronization.

Tested on a Lenovo SE100, while rendering on the ArrowLake GPU with
i915 driver, and using ast for display.

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Link: https://patch.msgid.link/20251030091627.340780-1-jfalempe@redhat.com
Signed-off-by: Jocelyn Falempe <jfalempe@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/ast/ast_mode.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_mode.c b/drivers/gpu/drm/ast/ast_mode.c
index 162dc0698f4ac..f3fca438bf5c5 100644
--- a/drivers/gpu/drm/ast/ast_mode.c
+++ b/drivers/gpu/drm/ast/ast_mode.c
@@ -662,9 +662,14 @@ static void ast_primary_plane_helper_atomic_update(struct drm_plane *plane,
 		ast_set_vbios_color_reg(ast, fb->format, vbios_mode_info);
 	}
 
-	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
-	drm_atomic_for_each_plane_damage(&iter, &damage) {
-		ast_handle_damage(ast_plane, shadow_plane_state->data, fb, &damage);
+	/* if the buffer comes from another device */
+	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE) == 0) {
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &damage) {
+			ast_handle_damage(ast_plane, shadow_plane_state->data, fb, &damage);
+		}
+
+		drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 	}
 
 	/*
-- 
2.53.0



