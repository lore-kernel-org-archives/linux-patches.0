Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441527;
	b=h/QF2nQVdIPtGPHB38W3Noo28rcDxQotKqGesh2kSizCSGFqqxYjs1dsMro7B9+H9Fgc
	 YMFZxmeXalRpZJMF+ws7AqZ+3YVOhOPFqBBKoryYWz4nQF6OYGtp6E480Fu/QqQIYPtok
	 4LgwmS9s2bqITDb7ZJvDHBPG5IpTgd1tATkxMQqHIJOx47AeC6PT+GUZ5p5wGacgiBCuD
	 tnCvksn1w2LBJNTiPYZkDBRGCU1fmF/J/nOJOcJrAI1Y0cXbBfMP8RObIi8OYt/tN4g9e
	 e1rEHDKoawlMge4vqJLjXv1JjpgMUxtnEZ9BPRjtffOSJ3Z4i8XpVmbOpN2PnOwVNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nsu6ZymCTbzkmDZBiZyEkP4RHF1QU12Z8/g3KL0/rG0=;
	b=j77KxhyZqGlvgbHuQj4HkVu8vRnl1TJKx7MLc8eZJgm+rUEfDm9Rm0GjFvWYSoPmBnAz
	 H9iYumZ4oMl8GGXqrwT14Cw06jp25bvB9gCPGWp4pggMZbNKEeaYIf8X5TRlIS0FqGo8I
	 RKpmiI362DtVjX/ulnnbs04iMyYCHppMWvvtWW5rJaUR11qYByjSPmVdMWBWmp2zFuIsU
	 S5zgc61fvwC4sjiKybbCnPq3hWR/G+BnNsXiKGWaAg0RejckwDpcgCbF+fm9zSO8ssc6J
	 G/TFjRIWWgzvrpp+QkGZ7qjGqAx5Y9vNDrwRjwKV9Wui1rruZOqsn3qYgCxv7DJxv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LYcJtW+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8585E606A320;
	Wed, 16 Dec 2026 17:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LYcJtW+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BC91F00936;
	Wed, 16 Dec 2026 17:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441527;
	bh=nsu6ZymCTbzkmDZBiZyEkP4RHF1QU12Z8/g3KL0/rG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYcJtW+tvbjOT6kCYywJJqjIx2GRcCCbARgEEGdUENfw3rcL/FCLWcPOWi09QNy9T
	 HObAqh4EEHKVnZB8KLyOTfYWqCHZjEV5oD1tkZ7qHBMgWA5kBlsadPiCz4c60noKCW
	 2362IbU0/3gG2Hy8+SfkcOnpzeAv/99Gi6CY7Ftk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 455/747] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
Date: Wed, 16 Dec 2026 15:48:45 +0100
Message-ID: <20261216145318.392206559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

[ Upstream commit 1685620b70ec7a25b16602ae75faa2f1cd6c1760 ]

Just like mt2701, MediaTek mt8167 does not require an ARM supervisor mode
call to toggle HDMI output.

Fixes: 511cf7d12331 ("drm/mediatek: hdmi: Add MT8167 configuration")
Signed-off-by: Luca Leonardo Scorcia <l.scorcia@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261010115539.9237-6-l.scorcia@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
[ sashal: Adjusted context to match the MT8167 field order without .ver_conf. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index e9c4d80e6f9f9..93ec81d088a75 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1789,6 +1789,7 @@ static const struct mtk_hdmi_conf mtk_hdmi_conf_mt2701 = {
 };
 
 static const struct mtk_hdmi_conf mtk_hdmi_conf_mt8167 = {
+	.tz_disabled = true,
 	.max_mode_clock = 148500,
 	.cea_modes_only = true,
 };
-- 
2.53.0



