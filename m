Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910879;
	b=JsvnIxGvcsviqhZrrQS2BlxjZOzZd+HaOrBMmFfRzGtuE8b9uZjaPjD5pxp7l4jeDBgT
	 /5TbK/wIFtVoVjSMOctWfiebyvJACkvGvMvpkoIzmQJ+1ig3pC7MCiBfDUc3HnVnFqnye
	 KVJiIEeJFN8UhyvBXwUVLrnO+Te0lhFTKkQDCeYeeD1efdonUCU8AGnEKyzdga0VwGtG7
	 hG71fSLZjjVf/BdI04vxlOnKh0FRSwJroDbiuUau+vPnZFOoaUiv6oYQKSQ1ZbtRu973c
	 bwFiF2tsxrp62cOx/kS8ZZxv+YnmX+EKHjOl5bKpxsFX3IK9UP6K7p63KxtJbVCDNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=otq+3rmOST/96NImr2Fsd92fb2dCuoHEp3Y5vyZo9EA=;
	b=27Na03RTSWAcIbDombk092sXTftwp4/w+BsFLTXzfM+ok4drE664oqW/EFgufif1pxgV
	 QySF9YDv7rFfyD3kfSU8tRq5LOWTL/dMfVvQ5dLsZwb/cVZkRjg+WbN70CFTj8IEA9cDX
	 5hqSJ/wm5akzN0r7DlIXewpTC1IJKwa4hrpImFHQV2zJSu3Y3sEy7AbrZOwRoqbDYhucz
	 s3jWLXJgpFVmvQjr+Z0eNFFAkMPoSya6xgoQ08dlUzhI/jDG+KOgV5fLuwL0SJuXmRZ8x
	 xopinWJQAnyt06zRLBLEyChQwJ8UgZzI6Qhf5dtS/LgOpB94/2Hou5zWz6rbQrB0/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GKWN6F5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2F4606A31A;
	Thu, 10 Dec 2026 13:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GKWN6F5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92A0A1F00A07;
	Thu, 10 Dec 2026 13:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910879;
	bh=otq+3rmOST/96NImr2Fsd92fb2dCuoHEp3Y5vyZo9EA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GKWN6F5yvAimTv25YedcKQXRlz1Cgq5w+8xaqb6vSxA/Xw6LIByp1it/BVVt76ld0
	 ZV+Ry1FtZrr1SqJrdsD6lILo+AiATA2F9rDExSbwMqyW/Rp8AaYyuSGJ6j8Kq5EHrh
	 z+g9uSA3bm3L4gm7D2zTUCPMkYQBltpSr5Fa7SC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jisheng Zhang <jszhang@kernel.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 242/509] net: stmmac: fix uninitialized axi_blen array
Date: Thu, 10 Dec 2026 14:36:29 +0100
Message-ID: <20261210134029.785545588@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Jisheng Zhang <jszhang@kernel.org>

[ Upstream commit 771beab0f220755adbbfc1a62971ba946c234b8c ]

If platform doesn't provide "snps,blen" property, the axi_blen[] array
will contain random value from stack, then the array will be converted
to mask which will be written to DMA_AXI_BUS_MODE reg later. Fix it by
initializing the array.

Fixes: efd3c8cc52bb ("net: stmmac: remove axi_blen array")
Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261124150144.7505-1-jszhang@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index 19d4815544990..4c81c5f6477d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -95,7 +95,7 @@ static struct stmmac_axi *stmmac_axi_setup(struct platform_device *pdev)
 {
 	struct device_node *np;
 	struct stmmac_axi *axi;
-	u32 axi_blen[AXI_BLEN];
+	u32 axi_blen[AXI_BLEN] = {};
 
 	np = of_parse_phandle(pdev->dev.of_node, "snps,axi-config", 0);
 	if (!np)
-- 
2.53.0



