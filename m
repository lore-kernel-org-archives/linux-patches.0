Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433178;
	b=ZgV1hp5IJJHqa2Nwc+8IoDZyiKWW+/IEC9uBhoy+717TeiZUF8phJjVbF/IkH8mGt4Nz
	 NNjsrMK0yAcwvgLT2MHrjWbTsHBGr9Rh91MkCRq1FCM66aCaqla2MsELs7PsgZwux0rOb
	 w3vL332yjFNzYgfMvU4V3wzAVYelI9mR0XTcH79aofupwTTMaebXTTnLB8TuA1lPyZvbQ
	 mBrjNRMn48pH708lEw31jaXu+QvNtUUKUIYncne2TSFqUzTvSPiQKeb7HY08T2xvTPe4b
	 DNVQUB+/9TYlWVB7cl5RWVrcLAmh0TsKjo4DlWjiHZGhDbISTvhQcYaT56ykNLbMoqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ynMuCcCSOJ0c+dbvmajUsKsG863kxajFXiEWQjuQhnI=;
	b=J+Bdph0jpQwzQL/pwgdwWKDqIf6i8XnrhtvMrooxDXElpO3yLJJYinjuX3jzL0YPqsQp
	 wmcGx1iBHDv+Y2zLKHdVwtvgfdVOHfkcOkhV/I2YLQWiMp48iFQqZIeOki4DoFchTmrqm
	 7/AlywotcqYFJ8WgIWhNBo/55lp5Uz2lqxO0SN5cZOw/8of5gsaHrvRP4MCauGiKLC/WX
	 ik0mA/xU8fXr1nSboE/n/S7LY9aB3zpFulIB/EL0KkraqF1g/WW7BmA2bjKAeOwQpnDyW
	 tlJY7ML5l4BIWfC8wXKiYX6QDIv/DeJUXS6Wndxh7NtH/ltj+D8FcZXh7FZr0/aSp2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XMQxZblP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492F4606A321;
	Wed, 16 Dec 2026 14:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XMQxZblP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A861F00936;
	Wed, 16 Dec 2026 14:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433178;
	bh=ynMuCcCSOJ0c+dbvmajUsKsG863kxajFXiEWQjuQhnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XMQxZblPC9XmWIsR3Gfi7NOFe0nKlOW7666VthOArMIew6nJ/GgpB6tVD49ybOXkE
	 nlx+460LXydAXShxflht28nPfVLXbYjLqr95oXeM+KoDGYy927lw8SjJVt1mzfY2Y7
	 DjPQtixUSmdslYzaaaYuN2ABwQ1i2JbDQkORMMpE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0111/1124] drm/verisilicon: nuke planes atomic_disable hooks
Date: Wed, 16 Dec 2026 15:37:32 +0100
Message-ID: <20261216145345.399159777@linuxfoundation.org>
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

[ Upstream commit 7f0cea520a82d1dcf2a16e6ae09c16a1d37cbdf2 ]

As the plane disable routine is called in atomic_update hooks and the
atomic_enable hooks doesn't exit any longer, having atomic_disable hooks
seems to be meaningless and misleading.

Nuke the hooks and leave the disabling routines as subroutines of
atomic_update hooks.

Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261118153448.375639-6-zhengxingda@iscas.ac.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c  | 7 +++----
 drivers/gpu/drm/verisilicon/vs_primary_plane.c | 7 +++----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_cursor_plane.c b/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
index d6373c8568a49..f9d706f5286b0 100644
--- a/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
+++ b/drivers/gpu/drm/verisilicon/vs_cursor_plane.c
@@ -99,8 +99,8 @@ static void vs_cursor_plane_commit(struct vs_dc *dc, unsigned int output)
 			VSDC_CURSOR_CONFIG_IMG_UPDATE);
 }
 
-static void vs_cursor_plane_atomic_disable(struct drm_plane *plane,
-					    struct drm_atomic_commit *atomic_state)
+static void vs_cursor_plane_disable(struct drm_plane *plane,
+				    struct drm_atomic_commit *atomic_state)
 {
 	struct drm_plane_state *state = drm_atomic_get_old_plane_state(atomic_state,
 								       plane);
@@ -136,7 +136,7 @@ static void vs_cursor_plane_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 
 	if (!state->visible) {
-		vs_cursor_plane_atomic_disable(plane, atomic_state);
+		vs_cursor_plane_disable(plane, atomic_state);
 		return;
 	}
 
@@ -221,7 +221,6 @@ static void vs_cursor_plane_atomic_update(struct drm_plane *plane,
 static const struct drm_plane_helper_funcs vs_cursor_plane_helper_funcs = {
 	.atomic_check	= vs_cursor_plane_atomic_check,
 	.atomic_update	= vs_cursor_plane_atomic_update,
-	.atomic_disable	= vs_cursor_plane_atomic_disable,
 };
 
 static const struct drm_plane_funcs vs_cursor_plane_funcs = {
diff --git a/drivers/gpu/drm/verisilicon/vs_primary_plane.c b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
index 5d967a1e4d8f7..bc5509d6740b7 100644
--- a/drivers/gpu/drm/verisilicon/vs_primary_plane.c
+++ b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
@@ -60,8 +60,8 @@ static void vs_primary_plane_commit(struct vs_dc *dc, unsigned int output)
 			VSDC_FB_CONFIG_EX_COMMIT);
 }
 
-static void vs_primary_plane_atomic_disable(struct drm_plane *plane,
-					    struct drm_atomic_commit *atomic_state)
+static void vs_primary_plane_disable(struct drm_plane *plane,
+				     struct drm_atomic_commit *atomic_state)
 {
 	struct drm_plane_state *state = drm_atomic_get_old_plane_state(atomic_state,
 								       plane);
@@ -97,7 +97,7 @@ static void vs_primary_plane_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 
 	if (!state->visible) {
-		vs_primary_plane_atomic_disable(plane, atomic_state);
+		vs_primary_plane_disable(plane, atomic_state);
 		return;
 	}
 
@@ -149,7 +149,6 @@ static void vs_primary_plane_atomic_update(struct drm_plane *plane,
 static const struct drm_plane_helper_funcs vs_primary_plane_helper_funcs = {
 	.atomic_check	= vs_primary_plane_atomic_check,
 	.atomic_update	= vs_primary_plane_atomic_update,
-	.atomic_disable	= vs_primary_plane_atomic_disable,
 };
 
 static const struct drm_plane_funcs vs_primary_plane_funcs = {
-- 
2.53.0



