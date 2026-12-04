Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382058;
	b=g2FVkkBWmBZQR2ZWelXZLiB39/h8b+1CfNhWpYjt2qI7dFhwIOFmkgILYg/DxB0lOW2+
	 Mxn6elJQkLvXbqwDXYeUV6D3bGG9RRclwy3xSgDwKRMF/ehzx14Lh+lVzYsqPm3QIC5MV
	 t/QpjOVdzlKOMTxaG1iYyAaAVNyoQtIjuEpZWNkv7gK5CsQ4170HWARIvUD591bgult8X
	 DZAVELaBDwU5bV/S4iLSZcKbO6pEu2tQPRV3cjbAOAZImaC4z/LKZ+zRG6Ep+/fb/KkPu
	 TXc3lRZ7V/e1OnZ3BXXm3yLNIya1dWXIb8wXIVC08hGwFEUZGMRWA0+oTCla7v0FhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sbeTxLbPxz7pB8tVg9Bs/BSGRV+k0DYk+3dYkTf2XJs=;
	b=ZIVM/4l5njNN3rr5emlSwHRt5RYD+V15FY/J5l48Iv6o3KZZoKPzlofIiWPXkOBB3Dkp
	 rOhS6/JCn1ezU+J5iJ3JB7k5TWNj6sXNrwPeVkd8niUm4bE9669UrZ+Qds4+783tXfkDh
	 HvNIPlPEVBJDYmMGxwhW9Y8nj/rw8dUTWRCl9D5YtdGl3H+2Nza9GKcATBvvDo5guITes
	 otYczlVCLME6KH9kuftoqACcQgiOgX/IS6v6/5MdKmECuAps/DphD6KEKZ1FRcpeD+h1O
	 8a8LoXllhamALaIKviG+7LeGV5KOhCUbfkzqEiWXVRgSZLctc/2Od02wK55TbHPJoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUyWvUQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF959606A32C;
	Fri,  4 Dec 2026 11:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUyWvUQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349221F0092C;
	Fri,  4 Dec 2026 11:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382058;
	bh=sbeTxLbPxz7pB8tVg9Bs/BSGRV+k0DYk+3dYkTf2XJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUyWvUQ9WJaBzkDwjTYUJR1CSL1GYeB4fL7NrGUCY8fIFXr4m5nNTFcBD0KOeuKM+
	 XAaEqMZm1CSwE71PxTrBlJ4GCPQnOMkyBjBTWpIUKG/Zr6UAuBD4OwYypzfxOSG2kt
	 ZLXANw+OjmAuwPHCmyDcP5wG3q4jsoBrgQ5tAV1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 291/703] net: systemport: accumulate the DIM packet and byte counters
Date: Fri,  4 Dec 2026 19:03:10 +0900
Message-ID: <20261204100635.525741207@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit 3e7e20beef4ec04f7601e92e78608333f2ab3904 ]

net_dim() computes rates from the difference between two samples and
needs running totals, but bcm_sysport_desc_rx() passes the counts of the
last poll. Adaptive coalescing then picks profiles from wrong rates.

Accumulate the counters instead.

Fixes: b6e0e875421e ("net: systemport: Implement adaptive interrupt coalescing")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcmsysport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
index 0119d360d4148..5b4e1e3853f37 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -844,8 +844,8 @@ static unsigned int bcm_sysport_desc_rx(struct bcm_sysport_priv *priv,
 			priv->rx_read_ptr = 0;
 	}
 
-	priv->dim.packets = processed;
-	priv->dim.bytes = processed_bytes;
+	priv->dim.packets += processed;
+	priv->dim.bytes += processed_bytes;
 
 	return processed;
 }
-- 
2.53.0



