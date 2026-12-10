Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911018;
	b=gHgUGRgI77JqbrvNFzT+dfaeN6pEKOSfpPUzNuDq6o62k+pOf7GNaem+1rTBLPtD9U3Q
	 rQjwW6onEwBOn7cSzbSmtyS43IeVrwfTbZa5+BV81/8KSxU6mrmc/vv32rid6GCGh107J
	 89HOzsJYmJ53e0SYLI0nNPRs/IdpqeVXsz2sxOaImrUOXpqpe7gbACyLIB5J4upFDvGwb
	 piRu5AlhLnxhPZ93ZWBoUIk2iB6dRzu8TDR92LkLexesBd40sScqbn4wC4c4FyTKI6oJy
	 rIUcpRjIaB5kyNNG0sN+ttEDK49ucX8QVPp3dECaR30X1yTT9VfMw1lt4qkqit1mD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0wWVqC0EqZY86Hbg25dFKuAQUG7RgpiDSFO12cXlic=;
	b=BDvzTtLRezV8HVv/zbqCuBuq+ufx3ig1UDBr6Y44Qsle17RpR357poYkyo7YcsNPdPQM
	 3/1KvDAYCG4I+ENhju87/yPfORTiXEmZ6UbZMU+2CsBerh9dZ9p8uxVh0su/ZrHJA9c0h
	 sE0ZMJ8TW5y55gKTK9Wd4Yiq/BNmH5H8gF1WsYYa7YiJbMUQpsh54cLOR6u6GSj1dloWL
	 co1wCBHiXSNOUV7Fs+GsW68QOcnbGvWU1lxLt+VRDlz4JkNBSHUNPq/TB1R+KX0VobBqr
	 WTeQLSBa3W/YbD3uOEqYIvnDxCkrK3EatCuC8uJBiiZQwKmyfqs4pwvdrqdMZmqgMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pS6OUnWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F32606A325;
	Thu, 10 Dec 2026 13:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pS6OUnWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87EEC1F00A04;
	Thu, 10 Dec 2026 13:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911018;
	bh=e0wWVqC0EqZY86Hbg25dFKuAQUG7RgpiDSFO12cXlic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pS6OUnWFE3dUuv9VZQNByBshQmASVEbJcIaejwMrBoH88lxMskPm5Q2LYVW0CnU5N
	 QJbmGao+s1NqDOAkcEkXdy/E17Ms+jySKc46zsoxoI5APg0JOi1d+CmHdMLiSfhhe1
	 V7TA6t2raiafxVEF3rOTsu8YbNX+oHBKnAegTy9k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Ying <victor.liu@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 317/509] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
Date: Thu, 10 Dec 2026 14:37:44 +0100
Message-ID: <20261210134031.756926857@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Liu Ying <victor.liu@nxp.com>

[ Upstream commit 5bc8032bca8f4a39c458674a3ee1210514ae7f06 ]

Some MIPI DSI panels, like the Raydium RM68200, send DCS commands such
as MIPI_DCS_SET_DISPLAY_OFF and MIPI_DCS_ENTER_SLEEP_MODE from their
drm_panel_funcs::unprepare() callback. For those commands to reach the
panel, the DSI host controller and its PHY must still be running.

The panel bridge calls drm_panel_unprepare() from its post_disable
hook, while nwl-dsi currently shuts down the controller, the PHY and
the clocks from ->atomic_disable(). Since all ->atomic_disable() hooks
in a bridge chain run before any ->atomic_post_disable() hook, the DSI
link is already down by the time the panel tries to talk to it.

Move the disablement to ->atomic_post_disable(), so that a downstream
panel bridge that sets pre_enable_prev_first gets a chance to send its
shutdown commands first. The enable side is unaffected: the controller
is brought out of reset in ->mode_set(), which runs before any
pre_enable hook.

Fixes: 44cfc6233447 ("drm/bridge: Add NWL MIPI DSI host controller support")
Signed-off-by: Liu Ying <victor.liu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261125075455.772826-2-stefan.ghetu@nxp.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/nwl-dsi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nwl-dsi.c b/drivers/gpu/drm/bridge/nwl-dsi.c
index 1aab46e1a1687..2b1af6d1d58b0 100644
--- a/drivers/gpu/drm/bridge/nwl-dsi.c
+++ b/drivers/gpu/drm/bridge/nwl-dsi.c
@@ -738,8 +738,8 @@ static int nwl_dsi_disable(struct nwl_dsi *dsi)
 	return 0;
 }
 
-static void nwl_dsi_bridge_atomic_disable(struct drm_bridge *bridge,
-					  struct drm_atomic_commit *state)
+static void nwl_dsi_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					       struct drm_atomic_commit *state)
 {
 	struct nwl_dsi *dsi = bridge_to_dsi(bridge);
 	int ret;
@@ -968,7 +968,7 @@ static const struct drm_bridge_funcs nwl_dsi_bridge_funcs = {
 	.atomic_create_state		= drm_atomic_helper_bridge_create_state,
 	.atomic_check		= nwl_dsi_bridge_atomic_check,
 	.atomic_enable		= nwl_dsi_bridge_atomic_enable,
-	.atomic_disable		= nwl_dsi_bridge_atomic_disable,
+	.atomic_post_disable	= nwl_dsi_bridge_atomic_post_disable,
 	.atomic_get_input_bus_fmts = nwl_bridge_atomic_get_input_bus_fmts,
 	.mode_set		= nwl_dsi_bridge_mode_set,
 	.mode_valid		= nwl_dsi_bridge_mode_valid,
-- 
2.53.0



