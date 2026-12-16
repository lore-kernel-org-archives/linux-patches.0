Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441682;
	b=j1itgHpQt84UpdHlj8m1K397UZFr06YjwHJ98WpKa9pxrGgWVWd9X1xkMsjUM1MlF3bP
	 GjkrjLLRtZFGEd5xdWWLsQp3cSehVearVwZ/eVWDwzKEOz8xGf3ba7cgdGvY+W2vYfdhD
	 fYOIlTxVL2DDqthqSBcdFduHZvwFBd40wbDkOc2VsrXUeWhS7yz/8Hv0J3xKc/bsdFRd5
	 4ZUWQYpIk9gx3hXRf2FoFK5sv+QT7NJuhuQuPS6AZnHv4HUaq6/5kJn/0EBH5dX+CFwnl
	 FwAFFoo66ljpurHtNXERemSaWOahrzT2IqSrXLi3XZ8UnbkEjUGyh+rTzFsLhqKwYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LF+ppCW7TelZzV0Is0+4dJ20yzTSBmFU39eLxvUyUoE=;
	b=bLHkVLekRVfnupUO1pYp5Bi9q/drDZCrd5BW01yBldbl4qcWLsv6T4iZetpZDHj+YuqV
	 FPlaeeJQuNOhHY+qgXt8G+6952HlJoz3F6W3gEUqU+8OEm3oGW4k9Av9bSVnrv5q6SU6/
	 PUxeOn1jrm3rhFbZU9U5R9sC1mmZ7X61NUmZX7mQAQhV5HoWKclRWvYpFzgZmFRQaHjJ9
	 DYM83E6cFrJfA7j5lcd4bUcrN3fUoSwt4x8yhnBn1TLmVEYJFCXC1QEHpUfxCYJ5ezEfj
	 qbALwQy+BbLLexC+O0eXJnxQxxFFQXcpoesCOx/+Tq4pL7z4QbTp6HJv+BrnG6rZVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HuEFQt8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBE0606A31D;
	Wed, 16 Dec 2026 17:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HuEFQt8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CF11F00936;
	Wed, 16 Dec 2026 17:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441682;
	bh=LF+ppCW7TelZzV0Is0+4dJ20yzTSBmFU39eLxvUyUoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HuEFQt8W6LLOegZG3XYg9ItpwruxUzQkbnXxdnjzPazARP3NtEbDQg8yVwDwwS1Dh
	 0hLHhRobmqmXSaf0TyrSttUPQyN8K0UJB9VNmRlNX1m/vrhB77eoEygawStSI957Sk
	 Zd+qYf4ecu3xJJXMxpkHJGr6dwrOZHmRgwuwIzkA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Ying <victor.liu@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 473/747] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
Date: Wed, 16 Dec 2026 15:49:03 +0100
Message-ID: <20261216145318.814013778@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Changed the callback parameter from struct drm_atomic_commit *state to struct drm_bridge_state *old_bridge_state. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/nwl-dsi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nwl-dsi.c b/drivers/gpu/drm/bridge/nwl-dsi.c
index 00622febf01c6..90406f36bd8b0 100644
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



