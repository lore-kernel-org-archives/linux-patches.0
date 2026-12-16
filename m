Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437895;
	b=taEtwTTwaY/1OY6PddQLuR6G25MiSGA9Ze0eKRyGDo4hzqQit3ZIBNYjNiNzAg/v30QH
	 KATKBkYrne5iwh8eJsYz2qYVwiu9R+PAU3mPoyV7kE54G7umKTKmL2XLhjvoJMLKJhxJr
	 FnCqVXcAec23KCDqln09IS7n7uOQ9Ha4RvE6p5adnS8/TaZTjf7geDNM6/ZGYckdwikJt
	 H+IJUtvwZbdkoklxcLImkKcCz8YxMllaBYnXBCF6lCqA1bnxr3MN/+AVka0PciRfkl/vO
	 WWIA13KpgqZnVrb90sqnd2oDROQlEC2Vf3bFETSyJCjGIb7EgVUC9dOQfMguazNRxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZQVK+TcoccE0XeIDPTCZLG7l8m2Ip1d8jlZLANBCqqo=;
	b=zhFh5DRAVJVvs0zq2pXXlYRsVXbc1u3PgirqQpctlP/aqlcXLgMBy1yoIjHKY3srfxAF
	 jm54WhGn86NgtMWmqpFA8OCSxD3hi3fxbpawLol0kmB552+5DncfvvlZTVhRcUwsk00/2
	 q5Bxwiu63wMyZgNmBTrEhFipWbkXRqkmJdmF+zS7BSUG9OCK2b1KkkFd7CpleELegMo51
	 QjUjIyCUkTmn/kHZyxIG9XyLEYpun99m3mdCFKNVXFygjz+hOYGJVr8fS+d7jzKW5ltVa
	 5VK0sv3WZIugJb6IHpRbGnn58+asYOK5WWmS0RQN2Fgzw3mw11TlZrKYDto/P3tmsCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o8HYN5pA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE20C606A327;
	Wed, 16 Dec 2026 16:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o8HYN5pA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA531F01570;
	Wed, 16 Dec 2026 16:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437895;
	bh=ZQVK+TcoccE0XeIDPTCZLG7l8m2Ip1d8jlZLANBCqqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o8HYN5pAWlBusIKPLZcBGoZ+/WRq4I9kLwZBh4PyHPJlODRZy29vj3AvQQQe88jR3
	 cOCAlC8HKsCWpBau7ovHpTCKBdqazDlyAF384iTUqSCv0j13ap93vL22yNXIRS+3S3
	 jz3EybMMNLcXOhO0rsZgHr/PzZwsISMK1y8csJes=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 142/986] drm/stm: select REGMAP_MMIO
Date: Wed, 16 Dec 2026 15:40:01 +0100
Message-ID: <20261216145332.982937219@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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



