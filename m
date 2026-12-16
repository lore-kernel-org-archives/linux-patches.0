Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440722;
	b=sjaMzibY2FwkvbP0qkiH1L/J020AZYIZpIYugKuhnIJGTuynBAW+G+zg2VXHhvFgsT2A
	 cwEwlc7+WhTKBa38UXRB8hRZHb3e9Ue6FSZuvBoAgN5+69Z/jPlISNKF0VzsNI5skzxIH
	 wUHM85ye3BcKG3kY+tSlda3jkb49DFslxHnc+uN/8lPx2tqxBsn3Uy/TCmwam/yAWlRi4
	 Tsqk+1nhR7dak+wBWrbPxxH9QWd8uB4PHCgS7jzALgc8uszm+iMLPSTAtl6quIla/4ePd
	 d3F1AzzBo7f7Piww2PKoGjlizacB+wN5djkx7Z5UGt0J77NCRQp7dzR8CP12/e+KS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YZLuYhiOkCUjNNGbKI4B+nJeMPEK1AkLVQT8grBtdKk=;
	b=itkg11o7vzyoQO95hQkVap4VT4RhiUQ54JS+fZe7K8HhRGkJIXwpq35qyhbdX4cYx93A
	 /jqNLxywYafnTo5HX5beFmQBVGmQ3GkNyt5zIlzFcN9Nd+xf2eCc8pa4hZdbTs/GKNavP
	 TGYt0tPieXE/2GOJKRnOqQ6ysw5wZsFAlg8Ci88BgRfMGJcWlghC0MCf0Zc0wjKinlrrn
	 AyAIfSeHkjINE6DbBQJ7al70euPaDRxlUxHsX6P19IpiyRrDPk3JoWoCLIMpztNrc9mCJ
	 DYGI33BdPdSkU8UPeQIFjoO2h/QX3xSKuvSTvJqFDE/0UN05LVmgoyg4BJkzykHFo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qBYtBED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41741606A31D;
	Wed, 16 Dec 2026 17:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qBYtBED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54FAC1F01565;
	Wed, 16 Dec 2026 17:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440721;
	bh=YZLuYhiOkCUjNNGbKI4B+nJeMPEK1AkLVQT8grBtdKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0qBYtBED1CRsiseumoqenkQOKkK0IJtnxt47eRk656Z6PIRfgst4kb/RgWQ/PQUqP
	 JMf90D0awKt172BArds5TWE1tDhjMb3PihH0Q1gVG5ypvzosWZiFwOQDv3Dyj7o4jM
	 82KaHvjVzTMfmEz1C3GQWWIm/uZ/L2GFEzTcvhE8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 168/747] drm/stm: select REGMAP_MMIO
Date: Wed, 16 Dec 2026 15:43:58 +0100
Message-ID: <20261216145310.215612041@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index d7f41a87808e8..c380ce2ff5a00 100644
--- a/drivers/gpu/drm/stm/Kconfig
+++ b/drivers/gpu/drm/stm/Kconfig
@@ -8,6 +8,7 @@ config DRM_STM
 	select DRM_PANEL_BRIDGE
 	select VIDEOMODE_HELPERS
 	select FB_PROVIDE_GET_FB_UNMAPPED_AREA if FB
+	select REGMAP_MMIO
 
 	help
 	  Enable support for the on-chip display controller on
-- 
2.53.0



