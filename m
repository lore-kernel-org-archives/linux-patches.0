Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445126;
	b=tYRomR3z1pup9JDJd9AxEMc6dikYRprlwPyRFUDtyUlRVlYV+BeeT3LGK6sucYo8h1tH
	 UdMFYdRrgm0nASxPg1A4U+ysHg4ZEKM9eg3F70z5PSmxM7x46oUoejsgGKJposU31ztmh
	 QzERx7XZvgChbFhrMl1MC1voRywRvNZuaAW9ZExdFI0hy29QWQdm/Jjhvj60bnCww+DL/
	 HvkY5nDsbFZbvjbStf+E6ZwWdBsXFyW/HlQxGxDYTXLOvERy10SN/4bLcNuTypFVtjAfx
	 10xShvjtcFWnyy0WVffL4vJTfMt159BJoUeMGlpHdJGwirZDwKV4s2+NGJlVH5+0kuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l/RLU8NB/prJNwfDKaLifXg4GloivzaXjaKqStAIbVc=;
	b=G21tK9fsq5ALPeqeXXIpJxnKwQUtXSCkowlcYwRd+hHzrXWV0jwpDR3KXqvR4VvrmDW6
	 dux0uyB5bqnHp5nWYm5dyA9dDD+HIAcPliaimEGZagLUHbvCQ0dr67hxb04mevSBHpZIl
	 ro0osAC53dh5inLU1YV1V/ySOB+UnquRf/Nh067FU0YfFETHYvY+sHUXTKmbnZqjjAUeq
	 FyHOwYAZhHKBPNlbNHrjx5nRYe7ZMzxVvrYJ/YoV33eL3vlinWVlcc7bxo1foy43xrwPj
	 TC8nUvcI0Dp47vf2KUWcn7NBK/3E0nv2brYB9zWjOI+SZvkSYS8Wh4tbSsgb+q30CpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pQOSF2nf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E5F606A31D;
	Wed, 16 Dec 2026 18:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pQOSF2nf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6F81F00936;
	Wed, 16 Dec 2026 18:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445126;
	bh=l/RLU8NB/prJNwfDKaLifXg4GloivzaXjaKqStAIbVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pQOSF2nfFQsAXZRcK8NQsybuOybwI1ysEiq79qrGWd8y8UsvBG7bUGHBrVY3BL462
	 mAuG5sWKIk5YR1OwS01H0kakoAij87AfcbCttKm3XZ8YK29HMV/jNKni6qDFfIiLKU
	 wCctNceCAL16qvMWkteIekY7leChqRzfqEKXNdiw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 348/540] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
Date: Wed, 16 Dec 2026 15:50:05 +0100
Message-ID: <20261216145255.940400975@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit 1685620b70ec7a25b16602ae75faa2f1cd6c1760 ]

Just like mt2701, MediaTek mt8167 does not require an ARM supervisor mode
call to toggle HDMI output.

Fixes: 511cf7d12331 ("drm/mediatek: hdmi: Add MT8167 configuration")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-6-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
[ sashal: Adjusted the patch context to match the existing MT8167 configuration field order. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 6e9c4502f7802..7997ce0ba763f 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1800,6 +1800,7 @@ static const struct mtk_hdmi_conf mtk_hdmi_conf_mt2701 = {
 };
 
 static const struct mtk_hdmi_conf mtk_hdmi_conf_mt8167 = {
+	.tz_disabled = true,
 	.max_mode_clock = 148500,
 	.cea_modes_only = true,
 };
-- 
2.53.0



