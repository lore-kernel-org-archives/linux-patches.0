Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386390;
	b=4j4NB1LQTFlZaOMJ1RfZnaeBY+sIsptsToi9GXW+OrvQznj0qbl69S+DQjI7jVF2lRzB
	 T79OOuwpB1X709T23g8ddFs0Sjvdk/9TM1CfL+8nArJ+XLsONxZOyx9UfHCeZCU8lWmEC
	 PRK5UU6MG7/fZlfG3AGD91VShpRQ8JXZ1zy/amX8zEJ6Zn5nRb49KiV1Z/9psDNwqOPbC
	 Mmw3MoF16dYSESZATSRVUFNBFwkDJ83U0GBsdrBT8Ke8KiadP+WercBqBxPzHId+wCRp6
	 vhDgAfWps7/bSZy5nOuijnleonmLLzdkDUyZDXBE/JsGki55d/SdACDKyNdFrn50H1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g7R21dD79LaeL6NxPgWve/lia9dDwb1vezBaMSzf1Q8=;
	b=G+fDSbduxNZkLhAS6xiHk4BkoWGo9TZjSyMbKjyi9HCrmHHhYLrKfizKgdfUVOaeAb6z
	 5/OaLjnTC22JkD328XCg/0EzunvQ7yJ448aeB4zYAkOfcHEf8OwEh+7pSi+a/gl9TIVke
	 35BIFgg2Z8YV19+yvSVrr3HL8j+8nDk68dgyZg1pFW17AngMYi9/M6lOqalN8GpdH3oHd
	 MJn+agZGJLLgnpCEs9npoIVNstaJ17Ir2CIVyYxQEG4skTjNom1+74Vg+cw+Np5ZaoCQw
	 i99YN8OqGOmCH5v1H0rnxPgC6c15uWfpUNZk+QW9hiBcFQjtw7sjKPGy9WWwZOZfBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P4NV8lY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBCC606A322;
	Fri,  4 Dec 2026 12:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P4NV8lY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDD91F000C2;
	Fri,  4 Dec 2026 12:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386389;
	bh=g7R21dD79LaeL6NxPgWve/lia9dDwb1vezBaMSzf1Q8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P4NV8lY+WPgk+wuLUSmg3SkLUVMTpnwy/F6jaMjlR6hZKDG5asQdyu8XnkiV09wCC
	 9dKNL3YNI1Sz9kH1drLp4EJksP5TSaPrsP6WsfXo5j+vVsL2WmZSthMBHZI46Spxkq
	 ktnh4UYI69JFc24lnIgo9gx7yAFf4KqD1s8ksz6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Frank Li <Frank.Li@nxp.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0901/1167] dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
Date: Fri,  4 Dec 2026 19:05:28 +0900
Message-ID: <20261204100725.673637191@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 drivers/dma/stm32-mdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/stm32-mdma.c b/drivers/dma/stm32-mdma.c
index 87956563cb1d3..d07c6801aaf33 100644
--- a/drivers/dma/stm32-mdma.c
+++ b/drivers/dma/stm32-mdma.c
@@ -1786,6 +1786,7 @@ static int stm32_mdma_pm_suspend(struct device *dev)
 		ccr = stm32_mdma_read(dmadev, STM32_MDMA_CCR(id));
 		if (ccr & STM32_MDMA_CCR_EN) {
 			dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
+			pm_runtime_put_sync(dev);
 			return -EBUSY;
 		}
 	}
-- 
2.53.0



