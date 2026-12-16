Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441082;
	b=L7tfShu793Y06Np8WTxLKlDJYk4z+p91HiNzGEwE3HHpJ7CiMdt2/KouJ9k6lEfDY1a9
	 8FRoS/RPaLbId341h5xTDMzQqV4xeTd51ePSYtMqdl5kRcKALkZ+gtJWMO+7KV/GDnr8M
	 3/zbUah+8GyVcWl99waflMsbCrVX+R8N5Hmqw3EsBCdjjFBzvvIAgGE3Wcem1cV9JyBbI
	 gX/161KSzJAyYQLDRG9ZgrxZnO6fKxVsmEz9djDYZeaGOAIH4Pyg6CpJmWumZtOduyzNm
	 lfmi8zFOgxmZ72kvGL0HxTQ0jk/2mUcdpk+H5gF42FJHKE9ZYRvTRTaHl64NrwHcBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bFDDBmKLXF1M/3yg1DPjsNMcAIE3sjio/f++5WYhRrY=;
	b=F85IGMh/ruF7Wpw+kT8wXE4o6zJR5lDE7mZpXVKTYMpkl6cEEPXEBgBfme07Nc7y+bgn
	 UiELhassSzKXtJFGbyUf02fBRMXMY+MCS8Cm7RXQJZRujX9WX68g+iuJer6qCVpSXEmXd
	 VftSWR+QZ98C0Omyl8+QNjBYznMCkne3eUlBi6tCxIkhUwdKvkq2yT/PAfTuq+K8TSjx+
	 Edh4VYO5NEl1ZLuK5bwjrZUQ0N+oWsLTdDose/lGRX/KoH7mdI9W26QwIqx7Nfee6CFCd
	 pkzobEU/lDhZxTMLsI5rk9jBbxK+cKUXKW0oVY7VhmDzGxkNg/ZjjI00KU539dOGTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOSHBIIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188FE606A31D;
	Wed, 16 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOSHBIIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E831F00936;
	Wed, 16 Dec 2026 17:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441081;
	bh=bFDDBmKLXF1M/3yg1DPjsNMcAIE3sjio/f++5WYhRrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FOSHBIIUkr/7UlDZ9XzNGfvQ1r8Z6i/LIaQEgATi6diLC7Xr/mltyk894V96B5/3W
	 gfxhYeLskpP6qhBLU9iTmF2q1Cm1dDQySdtzdFYftq/aZBj1T0V9gbDv/LDv1DCwbs
	 xp5P6sD3UdQ7V9Q4Urr1Hd0/f7GNcrDL95dImZ4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 296/747] drm/vc4: dsi: Register the PHY clock provider with devm
Date: Wed, 16 Dec 2026 15:46:06 +0100
Message-ID: <20261216145313.921653893@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Henry Zhang <henryzhang62@gmail.com>

[ Upstream commit db9a489077cbe9217b7bc2b47ebf0fabc5f1a56f ]

vc4_dsi_init_phy_clocks() is called from the component bind. It
allocates the clock data with devm_kzalloc() and registers the clocks
with devm_clk_hw_register(), so both are released with the devres group
that the component framework opens for the bind, when the bind fails
later or the component is unbound. The OF clock provider that points at
that data is added with of_clk_add_hw_provider() and never removed:
after an unbind it stays registered with the freed data, and each new
bind adds another provider for the same node. A later lookup of one of
these clocks, such as <&dsi1 0>, would call of_clk_hw_onecell_get() on
freed memory.

Use devm_of_clk_add_hw_provider(), so that the provider is removed with
the same devres group, before the clocks and their data.

Fixes: 4078f5757144 ("drm/vc4: Add DSI driver")
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
Reviewed-by: Maíra Canal <mcanal@igalia.com>
Link: https://patch.msgid.link/20261117234107.1298575-1-henryzhang62@gmail.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_dsi.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
index f5ccc1bf7a637..f02c453acc865 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1600,9 +1600,8 @@ vc4_dsi_init_phy_clocks(struct vc4_dsi *dsi)
 		dsi->clk_onecell->hws[i] = &fix->hw;
 	}
 
-	return of_clk_add_hw_provider(dev->of_node,
-				      of_clk_hw_onecell_get,
-				      dsi->clk_onecell);
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
+					   dsi->clk_onecell);
 }
 
 static void vc4_dsi_dma_mem_release(void *ptr)
-- 
2.53.0



