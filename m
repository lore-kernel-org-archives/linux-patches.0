Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912393;
	b=iOXNFjz4NJCqV+v3f9K1G3vaAC4YNRtvEGWOeP/TZpoTijx9r9YOF6bx0giNapmgGjLW
	 0ULnSsHx1m6njARgMj3IweDuzT2Sn+bpJIVTCScmGrAs3ia3vq2DI44ZCyrA1B37cVvgC
	 e2iqu3eAq7Vs1itSl2X+dj3mE3eY4ztc0/btv+zZw7DmYPsL6VxcBZJP/4xHnSUY77t69
	 Xsp7RVRt1l/97LxvizsJEW77sl74EV3btkxjDPx4UDVWzcucl5kjX7qjCEjkVkRoORxIm
	 b235f1x7CSSkgUhL3dmsSfOlO7qA8zKnGEncaSa4QW7u9D/kn1eREp46ppR0aT17z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4eXvNdTe2NJKjJ/6KrsZw4ok/cIvdUrtIoMEQiojxw=;
	b=ddD5RmUMBR/NbJ1ANDkYdGOLTwH2nFRfiCp41HNasyHEnMh5uyR7XixpXOXO+1W5qiG0
	 QbN3Pr+NK+YNMPSSYpSyOTeBUTd2QjA2Zbfv4nEDg45CWLFSk9E2TviHZ8B1rqByztlxC
	 JD7XDmmEjKK8KM35MWUPuXEhm6VxQlURymKFdTWh9dH7SeEB8pRcEyxFEp7T2NMzDeivp
	 eWfjf2Tk6HZQbDi7+Id71mqWCtIXNieWs5UVzseSUXXcMZTJaGlSDDfORHsQB1++mWMlQ
	 fF59i0gFcMeHkZ1/rq7qJBrdwdaKwi2HnxyZySO9799rqylUc4F3MyNjD1DRVTzTgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wVDI3MRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BACE606A31A;
	Thu, 10 Dec 2026 14:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wVDI3MRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82B61F0092B;
	Thu, 10 Dec 2026 14:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912393;
	bh=w4eXvNdTe2NJKjJ/6KrsZw4ok/cIvdUrtIoMEQiojxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wVDI3MRfZFbk+0GdbUbaneI4oLQ2bxg5J+FcBqmB/wDJwk9zFSc/IO7L5htJXDu5E
	 3OLNE0ZvdGUNYkmf/5BrAkmvyXE8jJuSRUiclLPdHiezfj7PVQq+dKmx9hvoZQO1DQ
	 EeVj/V/tg6qzbdV/s4na6HzxvN9zxCSEhQqXsdLw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 297/588] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
Date: Thu, 10 Dec 2026 14:36:09 +0100
Message-ID: <20261210134039.680884639@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ilia Snezhkov <iasnezhkov@gmail.com>

[ Upstream commit 9f2c6b69cb73d3317f89b53a62dd0a9d7414be4f ]

Per struct mipi_dsi_host_ops .transfer() documentation in
include/drm/drm_mipi_dsi.h, on success .transfer() must return the
number of bytes transmitted for write packets or the number of bytes
received for read packets.

mtk_dsi_host_transfer() currently sets recv_cnt = 0 for non-read
messages, returning 0 instead of msg->tx_len. Callers checking for short
writes against msg->tx_len observe a spurious 0-byte transfer.

Return msg->tx_len on successful write transfers.

Found and drafted with an AI coding assistant.

Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261126003311.49008-1-iasnezhkov@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
index a37c64b7df0d1..0abbe0d37944c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -1141,7 +1141,7 @@ static ssize_t mtk_dsi_host_transfer(struct mipi_dsi_host *host,
 		goto restore_dsi_mode;
 
 	if (!MTK_DSI_HOST_IS_READ(msg->type)) {
-		recv_cnt = 0;
+		recv_cnt = msg->tx_len;
 		goto restore_dsi_mode;
 	}
 
-- 
2.53.0



