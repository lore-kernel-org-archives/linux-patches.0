Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383398;
	b=fOiSC6qbDAk3TiTf7msc9cdlIqmd4N46i4AlA61MKn9gZfSBGzMkeWG2IF2beo1D8JTF
	 3lo01LVecdV52AdmFoWww0krZFtnWUp9e2XhLkg00Wa6iDbl4h3Iruc1+4KuEh/na+6Fi
	 5xc4VWflLC1qeIpP5TqduHL8U8vDK/rsgM3KwcVt7kajD5mq6P2QV4rcpYc0jBWFzQlwA
	 MQBylWK+aiDGRfOUKdBeoLWaECz1oJ6UCGFS8+d6+gBAs+iotJZHmkStGh1NiV8UqPq7j
	 8txSEU3ySjzm3WhJ68aTGNCO488M8Oy8E5gZlWBpEFZn67kmTtG2bhDarI9JrwRz98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvgRXnk9T3JffEaNGtoBwbveYmOgz+bn8KVCoRIeAIA=;
	b=K3OsiKfNYRGrRfyhDoeLNrRKFxS8Sr1DAx+4EL9mrp4zMh1IKao1gsY1sgkllozCyBUL
	 OgxPmV1mxb89om2D+p6ZfRrj/bJfa0z7MeINRcdyNhfXsnte0A91aFoKSd0n6KALaqS6N
	 puaPYrYKljwD9auoUgbPN/ZgPyHaflOD//NP66nqAEtmjTh6IOOm1nncWkGTbTA+2stwW
	 4r6zhMExuUbV7PhzjsJyjRzQnpW+1mWnfw7lxxI8eu/1vT/PmYci1T8WAxk+GxqBs8p/G
	 xd4mBSajcD/CezKQhtdFwukqDX/ZwGllwiXf1rTf/6Azjwp1ueEQvhyoOlLUsKP/+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btxKhCHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52007606A322;
	Fri,  4 Dec 2026 11:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btxKhCHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB81C1F000CE;
	Fri,  4 Dec 2026 11:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383398;
	bh=HvgRXnk9T3JffEaNGtoBwbveYmOgz+bn8KVCoRIeAIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=btxKhCHriOQbw2KAxjyJE+Zc6WAPOjSKGTL9p39cOrx6FTPPrIFM6dmAc/pMHMwVt
	 lvbXjSt+OUAY0tQ+U6z7X4fDl/f6npJVZ9RNbQdJBSKuHbOKsuhA2j0YBo5cmVkmqg
	 WpAAA7r1QU+04jkuGPZJgbZihzIiWWkrGuVQt1iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Frank Li <Frank.Li@nxp.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 209/555] dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
Date: Fri,  4 Dec 2026 19:04:12 +0900
Message-ID: <20261204100616.595089052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit 34c8c2ea213aab7b452df93e5b7547f4459a49e9 ]

stm32_mdma_pm_suspend() increments the runtime PM usage counter with
pm_runtime_resume_and_get(), but when a channel is still enabled it
returns -EBUSY directly without dropping the reference.  The matching
pm_runtime_put_sync() only runs on the success path.

Each failed suspend attempt therefore leaks one runtime PM reference,
so the device can never runtime suspend afterwards.  Drop the
reference before returning -EBUSY.

Fixes: 7cb819c856d9 ("dmaengine: stm32-mdma: add suspend/resume power management support")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://patch.msgid.link/20261102104432.873-1-laixiangwu@cmss.chinamobile.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/stm32/stm32-mdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
index 3560a6945fbfc..958a79c6e76ac 100644
--- a/drivers/dma/stm32/stm32-mdma.c
+++ b/drivers/dma/stm32/stm32-mdma.c
@@ -1785,6 +1785,7 @@ static int stm32_mdma_pm_suspend(struct device *dev)
 		ccr = stm32_mdma_read(dmadev, STM32_MDMA_CCR(id));
 		if (ccr & STM32_MDMA_CCR_EN) {
 			dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
+			pm_runtime_put_sync(dev);
 			return -EBUSY;
 		}
 	}
-- 
2.53.0



