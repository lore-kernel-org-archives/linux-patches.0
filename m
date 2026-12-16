Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440675;
	b=aKdtnuPjm8YZ266NrkP6kJJajOYiGCF3Xc2jn0uD2/iuCjHpgPmrpnCMyrqCosNXQTJ5
	 p25x1da+CFGYX7QQJG1sa1DsFfNkG9/PVbuGrnp9IecSUD5DRztUGhrUM7H54y79P2wHc
	 NfYu/7TSCMsdpOi/pqpwsIlEI6WNv+xCeyen7y8XZv0e5QG+QK0U/Hra9uOPTMyu2TkRW
	 4sgEaNMapCCcX+BX1lmDfWKYWf0YER8r3506hvh57jTeiGIYmHwFV54dxUpYenGTxip+W
	 VNio5r0xq6iExqF5/XKWkwu63I1xo0VQfZgqEDhLXoTYjKdDTB82X+EdG9CkqE/EpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RUBOHxJUZXJI+dFmCovChxKyQ20UpoDQmWy+tccsHl4=;
	b=RxkU7+kS6th8XE8gxUuBRNcGq7SzrYA4JIuGYWjlnYKjS8KvR2fM/bHsfG3yIGZCjNEy
	 IuUOtWTxWdVfB6SyBZuRr5h0oj5sOUGULdITANWyGP5L58/kmeUckziaaIIMANjiRIgt0
	 eQqwousiIp57c4+vJEYbstKTz1SJUJcLEw43jq8ndg4wiUEvDH1DHROWF6VbOOU8AwF69
	 YJbeq68GqL+WKGB9+FIPdt9XN3uQMHe+zOeUNqAv4WkiieWvbwOYnO2eLVEYVaCS1LCOv
	 m54HH+t6qfco7XK8huGL4JJjB/k1NmphIZVaNv2V7MxiTXkOD6ip/ATj0RTGfHkAG8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EtKv119j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B66F606A31D;
	Wed, 16 Dec 2026 17:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EtKv119j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905D41F01566;
	Wed, 16 Dec 2026 17:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440675;
	bh=RUBOHxJUZXJI+dFmCovChxKyQ20UpoDQmWy+tccsHl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EtKv119jFAcBkGo2ZAfAYuzpWqAgLrrqa0WN9j1Z8MZ3fgo5k6UGy3Knczfya6rng
	 R/CprWdSbluIDzA6UEcei3WhojPrIRvdtdRUlxoXKp3nRPsQZOUz64Re4i7eCOSiyK
	 KABijdnOoeiyMyTW1dEIVX09W71YiXZ3oRvFElAo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 154/747] i2c: sh_mobile: Disable runtime PM on probe failure
Date: Wed, 16 Dec 2026 15:43:44 +0100
Message-ID: <20261216145309.835900431@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit e8cd356c55387d0713f613c906e535fe7fcdda5e ]

sh_mobile_i2c_probe() calls pm_runtime_enable() before the hardware
setup and before i2c_add_numbered_adapter(). Both can fail, for example
the setup returns -EINVAL when the timing can't be met. These error paths
return without pm_runtime_disable(). This leaves runtime PM enabled
after the failed probe. If the device is probed again,
pm_runtime_enable() warns that it is unbalanced.

Call pm_runtime_disable() on both error paths, as remove() does.

Found with a static analysis tool and checked by hand.

Fixes: f1a3b994f9df ("i2c: Runtime PM for SuperH Mobile I2C")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index f86c29737df12..9c0d7b3c19c91 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -910,8 +910,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -938,6 +940,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 
-- 
2.53.0



