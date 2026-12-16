Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442988;
	b=a2AUbxc4O2lujgs+XPzr9CdDgEc0X9lWJH0t+N+qEfNXcrsNzYD7sBhhW/Pg1RrbgjAy
	 AT4ZfZUDWSyW4MrH5+3gwIQYBDGE08tXE9fQRaWBoTxunnhqPW6F1wCCsBLtYxtV9gXI9
	 d+npgC1JpbbB1gb9JwVipLuel5DBVMyyXot3eQfzSe2XPfi5+3EtZoB/dDHo0v6Zxl2TJ
	 9DabdnWtIYABT+fRHbWRi6FUNKiu7SnYmUNgNtw6aOXdFzvHOqpuk3SNKNTxD5kn+lxBZ
	 EHNvSBsOqDmJehL+C7Cp5GxPAqasApTUXO3laGnj4bxAT9q3+UZaUuqg8K/wTFZZJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cGY8D4xv1X71RcJ6iYm6NB0Gz7sPcE3ij8fF7Ew6It8=;
	b=PDucIr2+ylkL1x+Th6KJ12IyPCfIVm1DVc/MK8d9c6uu6QwMhLDzQ4Cq4pY3CcLCEQoc
	 Qt1GNgIrwt1oc1d0Rgid5qitSo9YvOP66bs0cNUeFunYWUqICCaN8sp8I9erfSuIQnk+B
	 tKGLI5kehARdSez78QV1nCSfAy5uAkx2CqbOyeNTblV9uLsRaGh0uG5O48CUmmVLaVdGD
	 XhhYJyU270EkUNd7l+sMGfIvxdivIslJOX6ueSm/qddPO6KQYS2tWSi7E6WfX+uiaxV8e
	 wm4yQkh3GfsyuQ3SOrCaRg4MfUFTPPMoyRY5vahWQTtqvXkGUd2FI1ZcQJiezyvwBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ft9LuWo6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36040606A31D;
	Wed, 16 Dec 2026 17:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ft9LuWo6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6191F00936;
	Wed, 16 Dec 2026 17:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442988;
	bh=cGY8D4xv1X71RcJ6iYm6NB0Gz7sPcE3ij8fF7Ew6It8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ft9LuWo68S0nUgitH4sYbDqLiPrSCgwVa316+5VUPJg0iP3BX41YU34460YzeS35Y
	 BEEEc7cD7D9BbPG4FUNFc6prdF4CC59n3hH+NZ3c/1uqJhn8DsZyafczTG9rcVYL8q
	 H5C2c81ieKGCiCSAHD5Feii4ptUY4AViyy8LWJXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 231/631] drm/vc4: dsi: Register the PHY clock provider with devm
Date: Wed, 16 Dec 2026 15:46:47 +0100
Message-ID: <20261216145300.273834361@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 46f6c4ce61c52..0bfa1ffdcf20f 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1596,9 +1596,8 @@ vc4_dsi_init_phy_clocks(struct vc4_dsi *dsi)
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



