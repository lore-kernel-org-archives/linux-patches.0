Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381723;
	b=oK+nzCbOh/tNKBVA9VSY3uvRhpOfF7C2qsNxysV5i+idPFR1hqtt4Uc/H1glyCU7HM+0
	 a6SZJuS216LBRYxS5NAyIqOTBRU1fJxntjOR/w4aHx6+9ds56CNFCpsvepv2NeKE3lEVx
	 7zm68BAj2vlTo/0oC/PW5u22i7DJxRPT0NRvYxccpfOgf3Gc/oI6xdVNfPiluqnkz85PL
	 1dnpAiBpnwWLeU0fd3TYPzDzu4th8poax4i5GTsN3LqFVoCShKe30nOc429CQU0v2J3rU
	 zWYFycwAvTBj+FVSVBk6POJaqfYtwqQLufH0VfhUYH+1h5nC2URdqdQI3pedAGHJDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NRivAU1+NcKVyvz0nHmixOqJ9cf0jvYJg1W9OQ8+Mcw=;
	b=eZW4iIwJbvDM8u82lHbFjncMlEYSPHXWIjCoNc7tyFJ061X3rpgNlnnmkr+d0+gVj6Xo
	 mk/9xtUTSg6MHgxVxCyuQORdSDvzV9nvBrcJPy0fgSnZNqWkmUaek5ZcPb/Xdq9O7gzXU
	 J3kSd7HnAtkACgglScqi33EFbmYI/Vk6N0jedB4lslm8Dxzz7GEn2prV2f+Yd6hsCnP2N
	 2Xn5GlcuEg1rRJIkTVoVy1Pm/xDxoyzVZylZC3Bj89DiHTHEplGXBhdZ3RXaDr3AYrx8a
	 8z5eKCjEvcDmaZ8/7G+yeXh0WoZ8l+OiryCnNDF/5V+Dl3nadAviel8NiRFXiS/YGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UanFoBvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D55606A32C;
	Fri,  4 Dec 2026 10:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UanFoBvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD241F000CE;
	Fri,  4 Dec 2026 10:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381723;
	bh=NRivAU1+NcKVyvz0nHmixOqJ9cf0jvYJg1W9OQ8+Mcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UanFoBvPJA3zIkC0PcwAAtinoJ+u4RL4zUWnPYtsZ4LuelkfLmn8LtJ6I9tnu+bIg
	 fEwW2Jk9gp8VTjpijI79CWq7BU+5pZYaOSAKy0NbZPC3iLDSuTP9ldbJRvpRfJ3iQq
	 1J3Mk6uIT8XKI67hUFwi9H4QLoPFq0nkUCIY+IxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 104/703] drm/ast: Handle framebuffer from dma-buf
Date: Fri,  4 Dec 2026 19:00:03 +0900
Message-ID: <20261204100630.552281283@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 30b011ed0a056..0eb6644637b85 100644
--- a/drivers/gpu/drm/ast/ast_mode.c
+++ b/drivers/gpu/drm/ast/ast_mode.c
@@ -572,9 +572,14 @@ static void ast_primary_plane_helper_atomic_update(struct drm_plane *plane,
 		ast_set_vbios_color_reg(ast, fb->format, ast_crtc_state->vmode);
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



