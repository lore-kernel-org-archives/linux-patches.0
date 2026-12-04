Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379709;
	b=cN/L0s00GrYiSwYG0C27qWHt0KQ7W6LqXM2qK36C4vjp+OydLdkUnDTGDr6y3Wo9lfb0
	 94p+viLR5GHNFhaF3xroXkjwtT3x2ePceM742mGgNF5rtm3H7HbTv7zi3GW3zc8XFI/m6
	 ocoro5plwUgyo3wUkVGSSoWsvREWZ5XT5JMDybLNksYDudyAHzag8zh0lu0ErCUq0XHyJ
	 bxE81UTM7QiEglFFNgll9X17dgwq4T37EbXzcGoMaA/ruqAJ1IRogwqhSUbYVV/DcFIQi
	 iTGm11W8osjEu5SExNEOFvfFj56dg26LNEqdHXw+g+snvmK3rnZ/niyARXiss/dEfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KtXSFik/sbIQ2Yx3xzH4TmsoOBrefl/sjbKb7hpIMDg=;
	b=3acomoUwgyouSVheMKNS/cXS4qPh/xVum4m2uXVb+e+7BLlYRVfgLcP5JU8QNLRSNpYb
	 1Zvumdjq1qyMdfCCZ1KHykS0gmuN7PtOF4XSEBxi3V1CsNI0SU8UqCXt/09OQSxXGgzJj
	 bkgGNb0bR7hE935IDtpOA8nbwA37+mO1kFuNxgE/BaBrxYUL6m/xN94xW5OF3fmX4dPF9
	 ttU5UQ8gSr9ItqxJ7eE5o/0SgR8H/AVCkIop/OW938wvKuqwJi6KpWC1SLvFOeylkddA4
	 OaRQTlxOSfMTcV7IsznC/6GltYAjDnaHJUBggOOabP4vHSo8tM5lRQGyt5LrUOg4qeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y+0M7jvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF3B606A32C;
	Fri,  4 Dec 2026 10:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y+0M7jvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66C901F000C2;
	Fri,  4 Dec 2026 10:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379708;
	bh=KtXSFik/sbIQ2Yx3xzH4TmsoOBrefl/sjbKb7hpIMDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y+0M7jvDfuf8EWsmPpw94ZDxq1y2EGFA27rg/6hhxr26n3sbu2hjCunh/0xrEqWVK
	 fpH9WoYLGpHq/8RCkvVtPN4K0sAnSId1wRJ/89aojrGQ3U3cmTl3R0+rVfr8GyDrxY
	 I2xCtwydHyjR+eoR88bxGeb73U0OFJrHc47UfWYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhi-Jun You <hujy652@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0054/1167] net: ethernet: mtk_wed: fix reset condition for rx wdma
Date: Fri,  4 Dec 2026 18:51:21 +0900
Message-ID: <20261204100703.490100992@linuxfoundation.org>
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

From: Zhi-Jun You <hujy652@gmail.com>

[ Upstream commit 7180a42d8e616f919dcff4b90a13b9a5ecea665b ]

In mtk_wdma_rx_reset, currently only resets the CPU index of the rings
that doesn't have a descriptor. This is wrong because no descriptor
means the ring is not configured.

Also mtk_wed_start makes sure that all rx_wdma rings are set up this
would lead to no ring getting their CPU index reset.

Fix this by inverting the reset condition so allocated rings will be
reset.

Fixes: 4c5de09eb0d0 ("net: ethernet: mtk_wed: add configure wed wo support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260724172040.1653-1-hujy652%40gmail.com
Signed-off-by: Zhi-Jun You <hujy652@gmail.com>
Link: https://patch.msgid.link/20261026-wedfix-v6-2-a52f6b15d2fc@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mediatek/mtk_wed.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 525e2d365cd95..981292ef8f7fc 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -125,7 +125,7 @@ mtk_wdma_rx_reset(struct mtk_wed_device *dev)
 	wdma_w32(dev, MTK_WDMA_RESET_IDX, 0);
 
 	for (i = 0; i < ARRAY_SIZE(dev->rx_wdma); i++) {
-		if (dev->rx_wdma[i].desc)
+		if (!dev->rx_wdma[i].desc)
 			continue;
 
 		wdma_w32(dev,
-- 
2.53.0



