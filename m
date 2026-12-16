Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444739;
	b=wLLYzN52gGwKD98t0B8X4mLATG866SvhjcAm+s8ee/tGdtc3ZTzR9RWMojP/LqX5Xpk0
	 MV9MtHZdscd7VpqdhDkUsCKsuWqE1BkbozqwDEA3M4EXFm328znLLqYdqf7N6ZFwd96ia
	 wVeGOMsCa2Olz5nc9MOa2Kg+vPwSCW0VMPTM6rVO/1jpfoW/bXMr4fwjzqMkYfSk9wJvR
	 1E+ZFYs1AnC8n4rJAX1eTPaEeP1vhOUGMm4mgZ45hqnCpZQ0srdkrN1i7e/ry/WJHWkGc
	 UV5BGA3y1oc13Ims4R90TbEtrOePUCO7VWr9O8YKWvZoHV5cwq2CJ0dgkCs4mgmeLnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AGR+lRBxHSaLCae6WECdMEB64JkkBwBZZma3tYNI6SY=;
	b=whiSpGJzWDYsje22TwCQKQgo4UhjBOunAjavx2rWF5qqpJkJ4cPE80osaqKFptBP2F3+
	 PzondQaxepCvxG+T4gLQYgC46WomYpr/Cl4OhvSa4jIeD09iMlJF3t3VySTJAgeMdPBHe
	 WPuAfEvRerWYvu41ivdGfcbd2/bRg72MsWXtpYysB6pZBUNzP9UQ6K9RZmI8Qby+Poztm
	 81pfoMBrN6SYLy+/XsJ9O2MfjcCCQ0mssoX5SCcvyWViX008SSWXcY94XRxDbLCzTBt4u
	 nvjDrA+I2qectwK5js5pnIBYFxbN9LzDr7JaIWb7pXnb+P+E/QED0WuwfnQ7TsPwm9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuE6Pqpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF0E606A6A1;
	Wed, 16 Dec 2026 18:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuE6Pqpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C57D1F00936;
	Wed, 16 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444739;
	bh=AGR+lRBxHSaLCae6WECdMEB64JkkBwBZZma3tYNI6SY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FuE6PqpwZaNmpNOIRmeD9VUvnREj72A1/Q4LFOJsFCeHqoK+JewmLmK264fO+7g/5
	 5a730ydkVRa+RgnRIY2XXKN99gLkSAO4PRh9eET3Uj8pAeRi9N7/qRT78x9tgAPfFR
	 83pF2IFc9txwtq7Ev6eHOvvbcprrc3Q+DmXbQsJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 215/540] drm/vc4: dsi: Register the PHY clock provider with devm
Date: Wed, 16 Dec 2026 15:47:52 +0100
Message-ID: <20261216145252.127375948@linuxfoundation.org>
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
index 878e05d79e81c..32a631ebacab8 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1554,9 +1554,8 @@ vc4_dsi_init_phy_clocks(struct vc4_dsi *dsi)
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



