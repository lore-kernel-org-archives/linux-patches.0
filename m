Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869643;
	b=M8ubmcRK4gH2hPPJG8jz/VJAZp17P3D8kgwF1A7cQWmp2ShWvVfy+rpTupDZvoznDB9+
	 499O2+XiggntYPqSD+vf+FEMQAO+1rRK+n6B6eU0f2K6pDLq4rN0MB4MjHx6RONxE3jwz
	 +uqRlpsl+UDfcw5VOi53lkuLrB+APgFOCJAzW5b7Zh/4pC1mRjR9MMsBMwVqEDAZMdLRc
	 w+BumMs9JllO26ekMy9Q+gUbL8aL1mY99IMjwPAiECJYP2h84j/u8aAiWrIHQPZdbGwAs
	 0Ss1959mdUpB2+O/yj18Upi0J+AMytah8FAFiR8BfpOOYMWYi49Th9yfbBfy6jIjQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t+hzS8BEoNcixPbnEzvHlC3PtqyVKA19wqEil2onXP0=;
	b=D/szsfVB3kU+EALJxZdK+yL7GXedoNrpnvL4UZ0Tp3JM0N0baTn8Ef8UHOfqAqIsi2I8
	 8PynH/K+tpbSgtJqviSK+SXuT1tRjItvWXr2MQYgHec8XJ1rl1IKkei9e3/pNpQscfKBv
	 5pfac9Qq8e0aD/m4ZdJD9vQQILiOoVBTHmNotx1ouIYOxsgFuf/6tH9Vihav7KVTjuzOY
	 i/p7eJIY086QBLrXyB+Ifq+ZUpUCfTuvXV09fZEuDfgtl/Gkc1Z5ZoV7s48Fx/4/Ejs99
	 5i1Vb0UBUmQDW//0tPt1MX+3XpPPVTZFqqMSO45dzwYWRxT8iUMfOXijhC67WW+du9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VZmUUuZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E537606A31A;
	Mon, 21 Dec 2026 16:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VZmUUuZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702221F000D9;
	Mon, 21 Dec 2026 16:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869642;
	bh=t+hzS8BEoNcixPbnEzvHlC3PtqyVKA19wqEil2onXP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZmUUuZLI1IA8k4vM9iIqHsqi+q9oukLAs04+WTYTEK82IS5fLJgEeqbw4cAWZJXH
	 osqWcQmLsHUcxZLFgSB/cxUwBOuLrTlFRUOwd5lIwIBRv4VBwbOdwCbZW4gCXPLvFP
	 P3sGIWMo1E1JFw0MeEx0HVILcW23ICCXT0D0E0Lc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 116/336] nvmem: retain the provider node until device release
Date: Mon, 21 Dec 2026 16:50:57 +0100
Message-ID: <20261221155106.032560985@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 9ac1ad9f9554c88ddfddb29f268387a4314575f9 ]

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted context for the original location of nvmem_release() without SRCU or NVMEM cell cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 5e2e56e7258ed..51e6c323c8e84 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -537,6 +537,7 @@ static void nvmem_release(struct device *dev)
 
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -943,9 +944,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0



