Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433243;
	b=kR39A0v8IILbiI0b4V7415CJ5P+4C+2HqH+HDqZbA/76Rg0I4upNngKMmAIx/nsLjNgP
	 kjVat5qUAr0/JElSIYe96KkqdEX5GUNI1UhUefPZBa+SZadD/WwToU5CdCSxOCoDHQNZk
	 OygbenCmaNlKJVbfoMP9ZaR4QZULO03kLsXXx2AwvQ1HC+ZbzE4Sv0fVFBUyuvBZABtNZ
	 sZtB4PkNBd9m147/3bdkeKTmGzbsDI99IDKYF04CXaPV4lE1UA4lD2riCsaVROZj03ywk
	 jvbdMgb/Oym1t6WLspodCI5KoBdN2IeDjnKAXvb6rfue52SP+lRSGCMYV2FpaIjcb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q3nX00CW9ih0J1IpzbjqhnPZDiBWvwNw0N1YCn/JeEw=;
	b=Yzv5OKezjeg6jC/J2DtxaMOpbqFsrmAcObSPJIwo68Eih1eB7i+CYM4x7xO0BlpIaqwo
	 EkOZnNk7yTkXxzYNY8YTS/USovYrZPQPFxItLhjc8NrnUH7XeX2c0HqFwMhBKZWb61Op9
	 Fb+TbAwWq37y9buHvCevVDU8rEGM3+v3OGeV62J5Mus7juulAAjSYbhuvfJ035PPVcJA8
	 bYnPrDXzKsEkFA3qOmXIEOgp6oCf/kdOtBRN3a0M5DJlUFjdKaGHqX3ToJlc8O0/ArQPu
	 5/yOkWD5QMxrW3FWjdqRFJYHnlGtpVQMUrlY08SBgU5zoprdfOy/jyC31ZElnJ2ogZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=miCXvIeS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C5606A32C;
	Wed, 16 Dec 2026 15:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=miCXvIeS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98E91F01565;
	Wed, 16 Dec 2026 15:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433243;
	bh=q3nX00CW9ih0J1IpzbjqhnPZDiBWvwNw0N1YCn/JeEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=miCXvIeS3ZuZdUz/fxP++PtBXIRuuKl2Uydt68hOYqnosBeaUy1M3cKerrqLNXahQ
	 82QKARCdilyePM1OS01yj669iltZQjnpUGZklMV5/XOL7gCApW5McUMZ8sK1kAuir+
	 qrKh2xvEKkWc3O3frdJgamm5NnuIUueOAsn3uB0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0135/1124] drm/stm: select REGMAP_MMIO
Date: Wed, 16 Dec 2026 15:37:56 +0100
Message-ID: <20261216145345.974516269@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 35501a67cc2390291ecff8f0e5cfbbd9010720a8 ]

ltdc.c initializes an MMIO regmap using devm_regmap_init_mmio(), but
DRM_STM does not select REGMAP_MMIO. The driver can therefore be
enabled without the required register-transport implementation and
fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 734c26450aef ("drm/stm: ltdc: switch to regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>
Link: https://patch.msgid.link/20261130130601.79220-1-hppiscas@163.com
Signed-off-by: Raphaël Gallais-Pou <raphael.gallais-pou@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/stm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/stm/Kconfig b/drivers/gpu/drm/stm/Kconfig
index 635be0ac00afa..25afa6a96046d 100644
--- a/drivers/gpu/drm/stm/Kconfig
+++ b/drivers/gpu/drm/stm/Kconfig
@@ -9,6 +9,7 @@ config DRM_STM
 	select DRM_PANEL_BRIDGE
 	select VIDEOMODE_HELPERS
 	select FB_PROVIDE_GET_FB_UNMAPPED_AREA if FB
+	select REGMAP_MMIO
 
 	help
 	  Enable support for the on-chip display controller on
-- 
2.53.0



