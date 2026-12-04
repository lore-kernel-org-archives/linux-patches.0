Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384992;
	b=TJW2mmf1Jrx0JWOn31U7sKepbFYXNWlwCCWINlh0Af7pbFiIo2mC71WXPKCZjnrXS3i9
	 hsURVjNr0vMCmxBNif256/eIi/DXfulKHPhoau5z9wcFV+YPfp9REJ0RkRTMb2SKaq5b0
	 rTcN4Qul+OtYDh2GNpR7WaVi61elD76+dMwWli5gPSF3YRbjiY4hAK3m3twUDp6RdOkyF
	 OCDWOZV3N0gGBZuOcEJFTvdTawG3k1D+vZ/psQjblpWWnt1b0ZXi8GeJi464b5Stdwtkh
	 cI0M549VQQNDBUnfNgQC2W89sZtfsteRVqUSmF07Bgak/G17/3iWYyRDMsv7QRAa9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdgfNq5rVFyjUcw+3a7wgTcGiKsFFl4OhTCcNH9xZCs=;
	b=tSRosnPOqwXbQs+srReX8AkGx3/Ne1Xxl09lNeaXVXY75eHiKEibyp++vl8ezyMdBBCk
	 nFWQKJU+OeT2LViS0jp+p01CVKqXUHfF/B7G8oZEAEQ7/g+B501012L4h9pwUmUSe+SrN
	 1rBUq32caJXKpZBdRMgAnWuUZIxYZj1W82yB11CSorelsrxlEc60hyVJ+eWL9AkJI763c
	 fyJpOogmPhomRO05R8p6TP5ICvioXUAzshS0uCNsk7S5tdIpjZjPqx6sNBDovXtqUgsWZ
	 DybAudYVB8Oy4jsbdRE/JqZSbHcV1bixCfdtBVgAmA2Hic8NaAnuGkmxPKARIsac2HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="b/DDlQJ9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BCB606A322;
	Fri,  4 Dec 2026 11:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b/DDlQJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A074A1F000C2;
	Fri,  4 Dec 2026 11:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384992;
	bh=mdgfNq5rVFyjUcw+3a7wgTcGiKsFFl4OhTCcNH9xZCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b/DDlQJ9pxeZe+dd098Ureo8mC8r5MerkGFDFoey9eUWtfaQPrM2/GeFkC2GTI44j
	 cXg9PvQ8bT0zuStMqPhis8Ef5PfZ53iYfIiuG20oxt+M//MMFA6pdrFBzC/wXf3LRc
	 UBpvX7+wocNjhiMKkZmEKMAQk4bVLKq8jUA14pCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0368/1167] soc: qcom: pmic_glink: Avoid losing early rpmsg probe
Date: Fri,  4 Dec 2026 18:56:35 +0900
Message-ID: <20261204100711.571702291@linuxfoundation.org>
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

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[ Upstream commit 0c79a829af36a94143c747a0ab8f0a8563b17cfa ]

The PMIC GLINK rpmsg device can appear before the platform device has
finished probing. In that case pmic_glink_rpmsg_probe() sees
__pmic_glink as NULL and returns -ENODEV, which is treated as a fatal
probe failure for the rpmsg endpoint.

If this race is hit, pg->ept is never installed and PMIC GLINK clients
never receive the service-up notification. This may leave the system
with no Type-C functionality and without battery/power supply
management.

Return -EPROBE_DEFER when the rpmsg endpoint arrives before the platform
device is ready.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Assisted-by: Codex:GPT-5.5
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Link: https://patch.msgid.link/20260720-topic-pmic_glink_defer-v1-1-94c0f233f2f7@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
[ sashal: Adapted to the older locking style: the error is assigned with ret = dev_err_probe(..., -EPROBE_DEFER, ...) and goto out_unlock, instead of upstream's return dev_err_probe(...) under a scoped guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/qcom/pmic_glink.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index ae8bf1f4116a8..c23ee5cc4813c 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -230,7 +230,8 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 
 	mutex_lock(&__pmic_glink_lock);
 	if (!pg) {
-		ret = dev_err_probe(&rpdev->dev, -ENODEV, "no pmic_glink device to attach to\n");
+		ret = dev_err_probe(&rpdev->dev, -EPROBE_DEFER,
+				    "no pmic_glink device to attach to\n");
 		goto out_unlock;
 	}
 
-- 
2.53.0



