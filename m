Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914226;
	b=fn0SOslmiNedkliHYU6/j14ss+NKr86ysYTQFsdt52OU2HuoWxNMeOC6iOzuK2OIW1zu
	 lcSKqcvTMa6p70Ofgw4E7qCSSmA32z9VzCp8uuuUqrhi+qGQSp/N/rHRo46cLS4g8HcQJ
	 0/UkSdBa/dKdZZeAgR0qLWN98cfO/HMA/0jL/n72Eft/OMoSRBSJwUodfHxaHwQwGIlpB
	 ALdWtb+h06bMAmSL+UU6J6P0Bs3O/LEwuCVKljHgAuycea4nIKhXOkYgXhgHQ5I8e23P2
	 oxrnNMzFElc0mX9iw51jizqO1ybgZ97FwcXJMJ62HTP8L93HBplK1sDl1oOMV2Z31Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmBQB+7IGaLnKStrSg8/waJ3txTv62Wo4nIiWlCUP7Q=;
	b=C54Gb77/WJGNUvXNUcm158yWVNxFiS3GWf0lVgmFXcOOEFkWw2zPNIMTX3Wj1yBq0dMf
	 QS3qBBTx1rn1HYv9r2/uzCIHT/j4BNQlqMGV81ZzBNvA/bPuN6wwQ7IK1QrW6fnPt4RBV
	 mVO0xy6/h4V8yxW+dI4LQKxqy/BDEiFlMSUtMJZAlshxfHKP5BG5krD7GG4+zjgaVM0jt
	 v6FqYMpmaKcwq2Nwb+5+TtxE8Rz4LAAwmTF/DHWageudVIQn9/JuL7Hqq6ZppPYY/n7h+
	 cb5jOMVEYRn//MmMLXrZdP6NnitV0gkYjXzKMI9umyn/3i5hGY1PQt6CbR1nBGRMSgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O9T6DKHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5D5606A31D;
	Thu, 10 Dec 2026 14:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O9T6DKHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6CA1F00936;
	Thu, 10 Dec 2026 14:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914226;
	bh=VmBQB+7IGaLnKStrSg8/waJ3txTv62Wo4nIiWlCUP7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O9T6DKHMUwm/XPfwXt5C//wWi2zQzXY9K2TrhLDQVEBoHhICslvROne6q6MPO3BGR
	 x7SbP20NZnRPRV99SvrIiqNok9C/4Lo81goRKdLJgwcqYd2JWuWLPguyrkYvEqF8TW
	 CSNQ8tlS/kuzW4bOv49d3zog2K4SQG/MKNk/DwC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 193/592] drm/mediatek: mtk_hdmi: Improve the secure output bit toggle
Date: Thu, 10 Dec 2026 14:34:24 +0100
Message-ID: <20261210134037.403634180@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit 0a4563eb3437035095ab01f07dff1c1a7c553e85 ]

The secure output control bit toggle for mt2701/mt8167 currently sets
bit 0 (DEEP_COLOR_EN), 1-2 (DEEP_COLOR_MODE), 15 (HDMI_PSECUR_EN) and 31
(HDMI_PCLK_FREE_RUN_EN) in the same operation, but only bit 15 is actually
controlling the HDMI_PSECUR_EN bit, the rest of them are already being set
in separate operations later. Add a define for bit 15 and clean up the bit
update operation.

Fixes: 0fc721b2968e ("drm/mediatek: add hdmi driver for MT2701 and MT7623")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-7-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c      | 2 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 1aad8e6cf52e7..e9c4d80e6f9f9 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -247,7 +247,7 @@ static void mtk_hdmi_hw_make_reg_writable(struct mtk_hdmi *hdmi, bool enable)
 	if (hdmi->conf && hdmi->conf->tz_disabled)
 		regmap_update_bits(hdmi->sys_regmap,
 				   hdmi->sys_offset + HDMI_SYS_CFG20,
-				   0x80008005, enable ? 0x80000005 : 0x8000);
+				   HDMI_PSECUR_EN, enable ? 0 : HDMI_PSECUR_EN);
 	else
 		arm_smccc_smc(MTK_SIP_SET_AUTHORIZED_SECURE_REG, 0x14000904,
 			      0x80000000, 0, 0, 0, 0, 0, &res);
diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_regs.h b/drivers/gpu/drm/mediatek/mtk_hdmi_regs.h
index 2050ba45b23aa..e0c35277c5534 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_regs.h
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_regs.h
@@ -219,6 +219,7 @@
 #define DEEP_COLOR_EN			BIT(0)
 #define HDMI_AUDIO_TEST_SEL		BIT(8)
 #define HDMI2P0_EN			BIT(11)
+#define HDMI_PSECUR_EN			BIT(15)
 #define HDMI_OUT_FIFO_EN		BIT(16)
 #define HDMI_OUT_FIFO_CLK_INV		BIT(17)
 #define MHL_MODE_ON			BIT(28)
-- 
2.53.0



