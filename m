Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433816;
	b=Ny8sb9bP+O/ObqzJQgsmcZd/OinNtTd69ya8b4vviQS6IeEa48eFuuSSBvuZc7U3eWAy
	 ZiZZLDNCs1O0zVMbwax3+GqcZ7iaDhN0audnuM/RXXPWYVWbbir+H/0gqt0Hd6n3XkqLY
	 eEpvSspzWoiz7My5iVxMviHA1HLic2TieaoXr1GEHxzfGuAb7JHZbLaPoN8MFB2BdhxMB
	 28LeXayWVSnfoULBCabv1GJ/SwuuCqDkoCPB8l12XSjq51Gff7vfAIOQF1s2qrwsKtJky
	 rPo/J54cQtznX2KRjgTRHqDiohjtXBfZsTzMPqXhoiTsKAcgzYWBaGxtw5DVIDx/Yjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qdgWJGxoWeqrSPf4S+6EopWaFqOBZD89QT4CZ06oZuM=;
	b=dVK7CDIQg6r6WYq9a2v2StnJm4jxVSQ59H/9ajq27ZL1n0EVY8RMEKRhrwvLlw2KgpoZ
	 g/DgtpZEC44F77wq80CRDDpLG6anj1NqZeAL1Gjzkgty7hfRV/CtVTPyvkjllOUJ0Nbsu
	 IqiWZYSPUKCK5wFxvXaMww6zZUrACXg0/dZBxgNRblVmQTiaSRy/K+rcERYgWbU+6SGEX
	 BbB62Zpy+npCV8u7AtoiJU8YL5T/2c6RGuHYZ4wnVCbMrT8k0DJ6u6yJs2PocGTl/uh5N
	 26qTfuP+hjsG8982pRO0DHz9ceLLsKj96LZRaVJGQuy7LdGBYXQQl/eX6V3FUM7/WOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6n+ukf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CFB606A31D;
	Wed, 16 Dec 2026 15:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6n+ukf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95A41F01562;
	Wed, 16 Dec 2026 15:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433816;
	bh=qdgWJGxoWeqrSPf4S+6EopWaFqOBZD89QT4CZ06oZuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N6n+ukf60NInmEtffaqZA/ADWEUp/1QHn3AlmxwtfMHFOtGy1X/dFnBjQljyRNnM6
	 0sr4YbiTsfc7+EoDNfTQvJL9yyBtrx3FGDku1ftKrRbU2VPt0Lh1VVKg29F0M4tcj7
	 MmTs6wMsk6NBPasJDz6N1f9H8z5Ua5/zWrjCwR2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Zhang <henryzhang62@gmail.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0332/1124] drm/vc4: dsi: Register the PHY clock provider with devm
Date: Wed, 16 Dec 2026 15:41:13 +0100
Message-ID: <20261216145350.757975752@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 0148f2befed14..aff50b2c5846d 100644
--- a/drivers/gpu/drm/vc4/vc4_dsi.c
+++ b/drivers/gpu/drm/vc4/vc4_dsi.c
@@ -1599,9 +1599,8 @@ vc4_dsi_init_phy_clocks(struct vc4_dsi *dsi)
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



