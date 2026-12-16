Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445175;
	b=GoRmZoPamobToPS6HO9TL4gl+hV/c+d1QXH8ofXkUM5So0HdDJ2UMa8c3OBAH0XeIwAj
	 1mVDig0Dr5WisZjDnYdn2cQ09MJPqceb83TBXNDmILaf1Xj88H3KcqVJ9bzB8GdcrpBIn
	 Nm39sRpwuhiVu9bsVrJONEM4CZDlktn8VUcFSQ1VrPGV6hnaDh4uQ5dHNJYa7TnweJvpj
	 oit0BoAwdoX08p128lrWXTMPTxAzhi5CGb+TlVwMzdIgKrMO0m+eXe+n/0nI49+xjNLmv
	 YoZyewWWkuovyoQ5dfD8bK9mSJD78U+rbdaS/Lh5rZdcWb1AwL3kOYtavQHvqJbu3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7RGc629QM3IolEsxmoOi07A6IPWB1MKKcgwRnH+Nv1g=;
	b=Q6ErQjTwChRjeaog3j79YeQbz1CRNK/1iGBGNRAiCKCzFfHPLj2dPFbf6/PaEDRoY0sj
	 bzM9Tto2jC0eeiVBKJr44pg5hjVnuJYaQBFUN76avEN7gznMgv3slq6RPd+q/TbHOlHsX
	 SbbM59zPdPouxvQxd9NO9IN98DbsgF1Is2jnhzG9ykMnWjTPp5v/HEZXlpdSpbR9hToaS
	 99ScAeU5wJeBSgoZyqXdTNtB+v6fHoxcbxVNq8xTYPuH+HUIlTLirFjJ1xz3OP3NxoVvN
	 tMiMpTWhdO88pIH5flcx3c6Uxk4r7RctpOqY9kgjVZAzzKP2H2EKNUbhMAzafcBPhkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efQGX1xj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA5E606A31D;
	Wed, 16 Dec 2026 18:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efQGX1xj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702121F00936;
	Wed, 16 Dec 2026 18:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445175;
	bh=7RGc629QM3IolEsxmoOi07A6IPWB1MKKcgwRnH+Nv1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=efQGX1xj7+u4EWwqzuZ+EtVx07nfd0SCuJxGYK/SddWFEJyVZBS3lS6qqmTe0mqTq
	 5NS0w3Gg/UVb3ODTZG/Imn8mTsmb2muTY3EvkOjs8zg6wt6Pnu924RnIencxZhWQZu
	 ORkC/wf2B9xFhs6PWr4fYQ5ZlpQwYv4ywprPt0FQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Ying <victor.liu@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 368/540] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
Date: Wed, 16 Dec 2026 15:50:25 +0100
Message-ID: <20261216145256.497445699@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Retained the existing struct drm_bridge_state *old_bridge_state callback parameter instead of upstream’s struct drm_atomic_commit *state. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/nwl-dsi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nwl-dsi.c b/drivers/gpu/drm/bridge/nwl-dsi.c
index a9e939bc8c21b..9c21d63f0648b 100644
--- a/drivers/gpu/drm/bridge/nwl-dsi.c
+++ b/drivers/gpu/drm/bridge/nwl-dsi.c
@@ -739,8 +739,8 @@ static int nwl_dsi_disable(struct nwl_dsi *dsi)
 }
 
 static void
-nwl_dsi_bridge_atomic_disable(struct drm_bridge *bridge,
-			      struct drm_bridge_state *old_bridge_state)
+nwl_dsi_bridge_atomic_post_disable(struct drm_bridge *bridge,
+				   struct drm_bridge_state *old_bridge_state)
 {
 	struct nwl_dsi *dsi = bridge_to_dsi(bridge);
 	int ret;
@@ -969,7 +969,7 @@ static const struct drm_bridge_funcs nwl_dsi_bridge_funcs = {
 	.atomic_reset		= drm_atomic_helper_bridge_reset,
 	.atomic_check		= nwl_dsi_bridge_atomic_check,
 	.atomic_enable		= nwl_dsi_bridge_atomic_enable,
-	.atomic_disable		= nwl_dsi_bridge_atomic_disable,
+	.atomic_post_disable	= nwl_dsi_bridge_atomic_post_disable,
 	.atomic_get_input_bus_fmts = nwl_bridge_atomic_get_input_bus_fmts,
 	.mode_set		= nwl_dsi_bridge_mode_set,
 	.mode_valid		= nwl_dsi_bridge_mode_valid,
-- 
2.53.0



