Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381683;
	b=bhNCE0RlmHRVrDbLOopQoKSOZtpARSHWs0c8vR7tn42Q1KcEMq34pgyw0zpogKvbfHqs
	 28kFXuZ7WQ1m+mClabJFnlggZxJs9JCIsxpFhBOw8FDDQ/gNZByYr8VQhE6nemuFpc7G2
	 NO1kv3z80N2hyoeBLoIHx24Vop/tfTjDDBLRLXr0Iss79uyEmz20PYk+PH3C5IShLLaAY
	 vBlXGPj3WZayAwJr/B4mP5BAnipP2E6evihJ8oqmLvpQjfUsZpc+EIOUv7YUknOvX2m5J
	 BkgexmaQQef/hW2Sutl03o9fDomKV0A++KmPOqYHVYJGNPKqbYEYyaTeWEj9NGI71MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zM//91ksFhIPpSjysT5vCMs439pK/36jUH3av2whaA=;
	b=i9Lj/1YeZ/WsU6PLd9GVRl9fnElPO0R134H8Baqk1fGbPpEmUVXGWyX5vBrSJlIOVID7
	 vAUANY3rAeZNklB56DHRUbbZFaTDDMs94g6+y1LrMgBB0h6N4jsLF09q3NzG4Vl8O+bcZ
	 adhdaluy8PBsS8H1xyYix9camPkSJcSM3/8zMGwwFP8H0TkUx3LaoaZcOVuJVAjHuCexw
	 Rk82qXTMKwfYH7TF/0ZtfQ0f316ixjiJu+fhhXAbbaEjP+1t5rpTb6fkWUv3IsS3Qzm9p
	 rCVUG9OyyxMPTZLgX8tQKnp2emnzmqCSGHHiueQUrS5o200RC6yS02Qo++1SbGa7UGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULPDajyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06397606A32D;
	Fri,  4 Dec 2026 10:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULPDajyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717BB1F000C2;
	Fri,  4 Dec 2026 10:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381682;
	bh=7zM//91ksFhIPpSjysT5vCMs439pK/36jUH3av2whaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULPDajyRLi2IU4A27BodbCHH/Br33w6D6MMWAbjztKVBNSsJDnFk87ARdZxDCzADf
	 ZRrBd+haMeOjt0tK+z3nNzEfQqG/zLhu157Hfeiwjznqd09kx/etMMjdgAb751albK
	 5O4VkLiXC0J7VK7pjnr3C6JMsW3gR/g2cYhuyfEo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 128/703] reset: scmi: Set the device for the reset controller
Date: Fri,  4 Dec 2026 19:00:27 +0900
Message-ID: <20261204100631.202299074@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

[ Upstream commit e3e068a457cebe2e475535685c325d5ca305f44a ]

SCMI reset driver does not set rcdev.dev when registering its reset
controller.

If rcdev.of_node is not available, the reset core tries to obtain
the firmware node from rcdev.dev. However, rcdev.dev is also NULL,
causing a NULL pointer dereference.

Set rcdev.dev to the SCMI device.

Signed-off-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>
Fixes: c8ae9c2da1cc ("reset: Add support for resets provided by SCMI")
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/reset/reset-scmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/reset-scmi.c b/drivers/reset/reset-scmi.c
index 4335811e0cfaa..0fdf593b09e24 100644
--- a/drivers/reset/reset-scmi.c
+++ b/drivers/reset/reset-scmi.c
@@ -107,6 +107,7 @@ static int scmi_reset_probe(struct scmi_device *sdev)
 
 	data->rcdev.ops = &scmi_reset_ops;
 	data->rcdev.owner = THIS_MODULE;
+	data->rcdev.dev = dev;
 	data->rcdev.of_node = np;
 	data->rcdev.nr_resets = reset_ops->num_domains_get(ph);
 	data->ph = ph;
-- 
2.53.0



