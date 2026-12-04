Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382773;
	b=Kem5msQAG/3KTjUKZMFKEurDmn14HuZKd8qLsOCfMyS9oyMeEL4BzQJ1sKel4vI9QClV
	 JmRPqXSoWkVo3hFFQIJQwRgQ9IiaGXZuM6z3Dvl7fGVQBWBgjGlJ4eJBWcdy77ukfWuXs
	 mtmsOMzcDTFhiGI244weQZMtVfo5aPb5RZIYa9/mMaaAgns/82LzSZc6lIf1mDAsityXB
	 p7mLVpPRIi65m9gByutpez7dQoD96I07ozPGsaBQQoo+HJ6PTskizxlcZeEhx1V/hpscW
	 aexoCIPVK3F0SFmy5WcNJM4FreyoHzkumC8XikzBbvX502LO3+1FY9MSXJkgi4++mJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWNo/mO3lW4/WrTetc7PIfuWtGmgeFTKW5cd+ikNZfI=;
	b=GXvq/RgqdS7e/JblbVflweV6CaiJVpuct+KUcguL3i5WevCvGxnpy4RcCdQslbG495CO
	 MOndUtDOpJu7HjK3ctn8IPnCNzK3Fnz0bPJQWW1N3ujFYh4yODa3e8Imuy83+SSsoUi5I
	 +Hk1pnRW719SoQ1Dm1AWBFdVNJrBXhefA6P20j1WOXucprD/teXX7fjSQK8U4eZSJaCF6
	 NsDGa0BMC2PI89PPrOvl3GLOWRGU71Cys9AODJ7cXOsgNn4mF4ZJP8eXVyyTn6bUK6UGs
	 5lV4mTqLWQiO0zFwmGoZK7+05ld7uOJGz4je8jxvpZm5bF3RlVOjJTof5bfDi42iHxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwFE77ji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4CF606A335;
	Fri,  4 Dec 2026 11:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwFE77ji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6928E1F000CE;
	Fri,  4 Dec 2026 11:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382772;
	bh=wWNo/mO3lW4/WrTetc7PIfuWtGmgeFTKW5cd+ikNZfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zwFE77jiYf7q5oWv7QtM5ZxgHXwFFkRaTpKfe0rgrrUJVLow3ilE8wPV1o5V8TNpr
	 r2R8xq0dNtKt2ejRbKU2ctpXkbSdznjD/eOQKJGHxKOig7s6LyWn39TY4sBIR0cTug
	 xK4LCZNeLWxuRkte5JffdWxEMoeTGZeJFmnUfz5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samuel Holland <samuel@sholland.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 596/703] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
Date: Fri,  4 Dec 2026 19:08:15 +0900
Message-ID: <20261204100643.603978314@linuxfoundation.org>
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

From: Samuel Holland <samuel@sholland.org>

This reverts commit 1738286ab46261bcf93dd6e1c13f73a0bb2b6e58. It was
backported without commit dcad6dd16e87 ("drm/display: bridge-connector:
attach the encoder to the created connector"), which moves the function
call to generic code. As a result, in v6.18.65, the connector is never
attached and HDMI output on RK3588 is broken.

Fixes: 1738286ab462 ("drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()")
Signed-off-by: Samuel Holland <samuel@sholland.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 0953ff8073103..f08cdd89b3ed3 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -563,7 +563,7 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 
 	platform_set_drvdata(pdev, hdmi);
 
-	return 0;
+	return drm_connector_attach_encoder(connector, encoder);
 }
 
 static void dw_hdmi_qp_rockchip_unbind(struct device *dev,
-- 
2.53.0



