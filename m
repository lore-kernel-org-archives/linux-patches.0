Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438955;
	b=I4y9LLDTSuAwbbGMubM0L/DocD2WcduarFOqeFZRzIrHrWj0VpzShu0kiS893v6jBFAm
	 iJ9nxLG7aGxdbQ5EbNIOO7aS5Nh6qLGJNKylhyGbwJHr1zwexJl/anyMiZu8k8EDnjE4A
	 mDGSSkPWXAFpeLCcOs3VbcCN8D0spvuka/SFeMTwKhut2at04+Rh9BoprJAZBd692EYdL
	 j+Ty6J+pMk7OLLryRQUimNNftW4sywnqB1/tMdG2IsFKjCycba3BljyJ/y4G22FbtcCRs
	 9aalkUePYfJAWlxMK8xrRb2lbq9moTUFp3Ox03WW5dyA/TOv6qK0Fe9cH87J1jCw5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0G+RWNSYwrYr07u4XJ4xxzEOeeGlusRYqub+6xe95s=;
	b=hId2hWN18fN6JDJ9PPct6QXiUagJemCDW88WTcOuZUWOFfsRpOH/us8iXB9XW0aIjG6b
	 ef3YQSvLZHr7tRiOMUOpd5juUa7R7ZZIUv8odemLwp1kNbe1q0UiyG9nG9jBbM4q1QQDX
	 LrbV3yqhuV/56/hJcaCOGrK25IMUpuGiToxWFYw8ZVURaj+imPAxmN241rqIJKw741Lmm
	 MOp+dLR6okIMxX+Bqu6IWRp2Ngm2IzpagghbfZe30depCqtOQw6Q34q5+DM8CC3m4Bbvx
	 BynMB92jU/HxEHattAoAd6xEhyZnN4xf6INZ4L7g7MI1TgnKIkEGQABiD+HPHsTuHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x4WcmbmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9666F606A33C;
	Wed, 16 Dec 2026 16:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x4WcmbmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9FF1F01566;
	Wed, 16 Dec 2026 16:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438955;
	bh=V0G+RWNSYwrYr07u4XJ4xxzEOeeGlusRYqub+6xe95s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x4WcmbmTXPxzF0XYJd7uhogGCyXYBD0GKkQEO1r4pW4f03s+JVa6QJg/pz7m2WnLC
	 uJm21dKN6O+X3zpcfZTj1ZVKacvIZgRTboeCr56NKNtF/zpOGbp+cNsq66/JfnqWk0
	 aUctU7j7eYS6Ppj/LeMhZV7YGxeZBYm1plFXj/IA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Ying <victor.liu@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 527/986] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
Date: Wed, 16 Dec 2026 15:46:26 +0100
Message-ID: <20261216145341.608190268@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
[ sashal: Retained struct drm_atomic_state instead of struct drm_atomic_commit for the callback parameter. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/nwl-dsi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nwl-dsi.c b/drivers/gpu/drm/bridge/nwl-dsi.c
index 38bc83e7af475..e3728ecc1b5f1 100644
--- a/drivers/gpu/drm/bridge/nwl-dsi.c
+++ b/drivers/gpu/drm/bridge/nwl-dsi.c
@@ -738,8 +738,8 @@ static int nwl_dsi_disable(struct nwl_dsi *dsi)
 	return 0;
 }
 
-static void nwl_dsi_bridge_atomic_disable(struct drm_bridge *bridge,
-					  struct drm_atomic_state *state)
+static void nwl_dsi_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					       struct drm_atomic_state *state)
 {
 	struct nwl_dsi *dsi = bridge_to_dsi(bridge);
 	int ret;
@@ -968,7 +968,7 @@ static const struct drm_bridge_funcs nwl_dsi_bridge_funcs = {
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



