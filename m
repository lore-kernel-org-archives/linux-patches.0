Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433307;
	b=bSEjMiKJjLT459/UFSeWKjAmWqCkp/DO80GogmEZ6XZ95F7GbyvnAhTnea0n7M4JDdoo
	 HlX/nEwWs1aGlJ+q6EPXwaxVmPSby7BpsLlV34kCCVtfZTZLPiFwHVzYHiRn/J4CTgsx8
	 ihMjAa2i+UziAXSlTRC3Zc6RHDMtZPmnH975meuzQVrIOrXQtLC8JuX3WBAts+OxxcdVI
	 vPCGBPd4QALp727w5H/peMqEuaqC+rgpwCK0pJZ3LcL2ohsmnlYX0xxodyvcwAnIVqHGg
	 +WptadcZxHQv31DkMpbV2PJoqvV+CB6MZtGhqeqNDsD8huhRTH3w7dWvnwlz0IMlaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+gPkBkwgxc2iSe+QTCxD9rbYqFY49tDr1FV5vJjZ/k=;
	b=W33dpZZbkYvoCXJc4RSHD4LrETlC6M5qseOHokCFigILB3gLdyOS3K3pXZBsjPlCUS+0
	 g1+wjkZI/WkPqPBO9TK/30VaFpj0UfWrCpLusAFhStlYc3pkreis5ocA0wzlUxsUhUoVs
	 qypyim9ESVX/YY9F08Uz0I80bf29xNXBZS301Ag+2DlJRR5VqJEK+ASW0H/8IL3O0Bm6+
	 I6uCBb7BddSn1eGx9mowFnQaiAiNmkTnIvW1MVEabUopj1SmfU/UtOhvcrjoVKCHGMwqk
	 eQDHORUoVCeHJ6MME/5GhAjbVlejfrT0PAzO6rXCoca56aIg391Dt0b+UYWZAvXMeww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OduSxvth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FC9606A31D;
	Wed, 16 Dec 2026 15:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OduSxvth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0AD1F00936;
	Wed, 16 Dec 2026 15:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433307;
	bh=v+gPkBkwgxc2iSe+QTCxD9rbYqFY49tDr1FV5vJjZ/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OduSxvthcUhDwjSpGMd+d5k4Ht2MRZQfKnTH0wFIRyp07bUVc3lwO56JsY8ag2L2c
	 0JocPssR4Ecy2AhoSJo34dF5Xm7AsLBLXVlGvcuj0on8Khj3XagwgZTRaNWDHub0z2
	 VlGiuzNav8NP8eIYFM6AxphAXVBQYiMGWfGDoX0g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0119/1124] i2c: sh_mobile: Disable runtime PM on probe failure
Date: Wed, 16 Dec 2026 15:37:40 +0100
Message-ID: <20261216145345.592769653@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index dae8967f87490..55ade8666bc28 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -911,8 +911,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -939,6 +941,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 
-- 
2.53.0



