Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917184;
	b=DsFq4p7JDo1w2C2umr+8u5EzJJod8nsAJpnn4wXFpESXrGpT+TsPGnexcd9ZtXZcbdx2
	 RQr2rltfldtVl1kbGgRPLSLLvaAIC4a/sS88dkjPqxSpx55wLPX3ySpgZUkUHVdlcRCBR
	 jF5tiWapVONELFSzjilgJjp0FKo2WJ9fjVajQvb2lT/Gi6bDgwW0UJxWzxF2InIUPjtRR
	 UOXHwqIY3KTwaoDlugQrbPsl264XWjr56eBqZLlro6kbYxOOw5LDn8fCS8SngQJU5tngA
	 r44vIexf8TVqxGHB69mx6OR6fG9gWDV2cFDZduvdlOGpmIqk2ddj1P6x6RFprW/ewEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yt/3PPq+u45Ig+GDR7NyRQVJQ9rT5qz3ocY8cZRPBDI=;
	b=IfbzX3p0+OIsu69wOk8e46Srx5ZpWJplkId0bgX5XkjKSTqMLk+G5Jyo5W7hlJVTYDJg
	 ZKWH+5Oyb1RJoyCcfWf5zxh/cpOWhANX9G0bR7VwXXxffNe3XP7ArKQZXt06t7wjqz5CC
	 fy9KStQALGaGwZC1ZzYUy4PBbVH2oeIgcxS7xbcvpwxmdOOUQTGWAEs50VidLkfNm0gZn
	 pavEY6taQ7yRmi7pjInCWvNgSEIctDQJJz3oqmm08swJcdPIq69KRVDVCWaTdHSKBJJRz
	 pnT0eBrFLPmct7fWnMaMPKNLGK/fom2dXEwKmQc9P7MqonbV/gxNXSs1n805y6NZz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PeQu6Jdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5991606A31D;
	Thu, 10 Dec 2026 15:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PeQu6Jdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159D51F0092B;
	Thu, 10 Dec 2026 15:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917184;
	bh=Yt/3PPq+u45Ig+GDR7NyRQVJQ9rT5qz3ocY8cZRPBDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PeQu6JdvBQhKywBN/AZoDm/LM34cF/G1gzr8SuxfvLipSSoKgy1jRSC+wNyDVQ3b7
	 13IO4QXfIqVpvFXFKlxC03sm8Ih7Mpw+lTcvec0DV94bUV/eNdUtvLrfpw6E5uzYrj
	 nHew7YCV5iZyI7VnKAGnfJuFEJKu0uUdezuHwkJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 139/443] pinctrl: meson: meson8: fix I2S pin group names
Date: Thu, 10 Dec 2026 14:35:42 +0100
Message-ID: <20261210134023.746918523@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

[ Upstream commit 0f85a905e756d149e65a7f0de821334145321ad5 ]

The I2S pin groups are registered without the _pins suffix, but the
i2s_groups array still references them with the _pins suffix.
Update the group names so that the I2S pin groups can be referenced.

Fixes: 64f6d07ba74c ("pinctrl: meson: meson8: add support for the I2S and SPDIF pins")
Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/meson/pinctrl-meson8.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/meson/pinctrl-meson8.c b/drivers/pinctrl/meson/pinctrl-meson8.c
index dd17100efdcfc..022165b7a3750 100644
--- a/drivers/pinctrl/meson/pinctrl-meson8.c
+++ b/drivers/pinctrl/meson/pinctrl-meson8.c
@@ -923,9 +923,9 @@ static const char * const i2c_b_groups[] = {
 };
 
 static const char * const i2s_groups[] = {
-	"i2s_out_ch45", "i2s_out_ch23_pins", "i2s_out_ch01_pins",
-	"i2s_in_ch01_pins", "i2s_lr_clk_in_pins", "i2s_ao_clk_in_pins",
-	"i2s_am_clk_pins", "i2s_out_ch78_pins"
+	"i2s_out_ch45", "i2s_out_ch23", "i2s_out_ch01",
+	"i2s_in_ch01", "i2s_lr_clk_in", "i2s_ao_clk_in",
+	"i2s_am_clk", "i2s_out_ch78"
 };
 
 static const char * const sd_c_groups[] = {
-- 
2.53.0



