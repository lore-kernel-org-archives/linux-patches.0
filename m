Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911986;
	b=tV95KO2MlbCy5/8LmUlh6lzNhJG2E6OkV8NsmbYJwsW0ii95l8a+g93i1qzXHxFhJOUw
	 QJogKcyd1j/5/FdVq/B+TsMp8q2ekZtQekvJfdTjkR0Hx4+giZUdGrzMkASQ27Gj3cnnP
	 jY5VzNTnls8lOI0S9r/8RPka/q6zsgn2tqUHDE/HL+/O7XkjS5FZ8udCsbvr0fg/qaIk6
	 v5RbAs6FodBxJXs1AIBj5JkxqQKKwCGp5fQC11LdR7UVNpMyfj4VP56KFw/CMZdVGxdXV
	 2UZMDyREmv4TwUGaHsMctqCGu/0hinBi19PBNPtdIXVHfRPmURYIyQ06ZXL0+4NDScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L1AZEbLj2LpcFHQ8LFVNP7ac+Ne80CS+Mq7qJK2IwAM=;
	b=z4EZ0QPV/kQPdpWyp9e9hUN2y6y/hmi7xMYB6s0Od5AGk61LRegPf0LZddW6HantFbte
	 /LlkkNUgOBDxwViyN1Vu+on90akv7Bt13qJXS53xHzohsgypu/CLE1yh/shNY6yhSnxJ4
	 28TrfVGgWfNqk2h2M0OwCHbF2Ntf+kv6LVQuRxd1qnIEwiP5RACnmaBzSb7JNlt4Wyong
	 bjzd1seoIZRpWPzJ674hBLEDh2vVv3wyuc0YV2gw3PTlz6zHJUFDcd5Ul2gSbYnSHtf1j
	 47tp00VD7W1sDodlDU5+ZpCoI07f5fTqPulhQju0WGF8KI3Z3bcPqFTeycAuNXRKdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zggwO9h1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8707606A31A;
	Thu, 10 Dec 2026 14:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zggwO9h1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11341F0092B;
	Thu, 10 Dec 2026 14:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911986;
	bh=L1AZEbLj2LpcFHQ8LFVNP7ac+Ne80CS+Mq7qJK2IwAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zggwO9h1lYmgFwUbFE8bYcW7PVE28wAihYbuI15m7dfcFyHamMaMflc9R1d6hQy8m
	 N0uvrjSHMvMP5nsI/Y8fKvf1V1Jf1J2vofMxWRdmytCQkHpR3XLvALTJZfaHyE/a7r
	 xfF66MSzM3RF63ojNVtY59WC2qtvcwKP8NGNUs2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 155/588] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
Date: Thu, 10 Dec 2026 14:33:47 +0100
Message-ID: <20261210134036.085434590@linuxfoundation.org>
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

From: Luca Leonardo Scorcia <l.scorcia@gmail.com>

[ Upstream commit 1685620b70ec7a25b16602ae75faa2f1cd6c1760 ]

Just like mt2701, MediaTek mt8167 does not require an ARM supervisor mode
call to toggle HDMI output.

Fixes: 511cf7d12331 ("drm/mediatek: hdmi: Add MT8167 configuration")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-6-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 190ff177465a7..26712f1cb249d 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1758,6 +1758,7 @@ static const struct mtk_hdmi_conf mtk_hdmi_conf_mt2701 = {
 };
 
 static const struct mtk_hdmi_conf mtk_hdmi_conf_mt8167 = {
+	.tz_disabled = true,
 	.cea_modes_only = true,
 	.max_mode_clock = 148500,
 	.ver_conf = &mtk_hdmi_v1_ver_conf
-- 
2.53.0



