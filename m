Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438458;
	b=gBuGnY/Wc7DNNkfeUZqqzcJP9+fuuMeJMfME+Ve7v/Ej5G+f1qAN1yEviRzThlxf6ij/
	 yWCcYFtckj39HEfvwxt4F+YsD73BNJYpvWOBlXtd6bXs2AsnKQKnGArUZ7up2B+eg0xpv
	 T45sA1kKsoPJSNYe9nTyWRTDxzZc8pBuHi0EniugasdIO1qqY0tzwR8kg6AJodXMkeJnd
	 1Q55HYMuFdsKty3S92U776jKdLTUMdVl+znX0MopmeIFNda8T758wa/WRMa488Ssrth35
	 NF24agY2dsCx78FdoYie2fUkDQcCU3lYkTPU2xbqK2BlnoBmqBFNS8rqmNKu44atG5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xx0oSMiY1s7Txi+kpzI97C58vxpyyoYqO4hZ7XIsn9A=;
	b=lVlO9MOgJCH5b4F2sxKdXTh9vwM+D0n/vRCRxe7/oHvghL93FMQ/IEwCm6B+y0CBTIKY
	 zQ7JqLuK6Fo35o0IxJvCWDGHJfzNDhc/6VH29McDXbeYOadFwP7JL9jqTv14RrtD7MhcT
	 ONiYANKxO/fCL+aYRnybCU21mmaw3Usl6ZRPHS7zZjxiBUW81/iutUDU+LXZyy9g9KQhH
	 /lR5DmAJHzCYfVTZyuZetHyuep5GSrbiZSiPiKhwE7/dzfT5Y+qFUXzixhNHQl6rXCeKP
	 2+RJ/zsMMJIsL6qEh2zXuDiOsJupIfJJWDRbRZyFZ3M7Cff58/DsVBiUzLLVgnPpXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rODeHXpb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735BE606A320;
	Wed, 16 Dec 2026 16:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rODeHXpb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D0D1F00936;
	Wed, 16 Dec 2026 16:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438458;
	bh=xx0oSMiY1s7Txi+kpzI97C58vxpyyoYqO4hZ7XIsn9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rODeHXpbOg+MHhcQcl1hQ7QOGeyCm5Tz8dwpWOdfGfKvpE6xQIqWRbrZf0iPJVsGy
	 B4Hxn+4CIwHG24CI44cNdsl1kPl4263FpTFfEnSzVOS1KkYU6rkooYAY96/L9B0qJk
	 SrhAT2Pr3nSg+UYxrADxyLROl+1Evvz3mLRHqU4k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 311/986] drm/vc4: dsi: Register the PHY clock provider with devm
Date: Wed, 16 Dec 2026 15:42:50 +0100
Message-ID: <20261216145336.801416720@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 458e5d9879645..7397b702ddd7e 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1598,9 +1598,8 @@ vc4_dsi_init_phy_clocks(struct vc4_dsi *dsi)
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



