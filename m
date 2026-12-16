Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442693;
	b=nNO5N45US8Tvif60cEZ5u1BfbqIdXA1pvwXylR+rHiCfHXSxSfY9jUtIi5Kq3s/L8XwA
	 PyR9hrYb2xPpIzNrjyM3nCjXe4d5jX76j+z35OT/ClL3XndOpPYK9boHIhA9kRknTE5DD
	 JNSZr45ZKwAATQhhuNQMZq0VggIyqi75TCsb96uLdSQh8s7XkkOSDVHRh02A60/BzThMh
	 MjYSQWQxGEWk/FzsgpPozRJv+EegPQDh0bNSAlPjBZPAfg44NsNAzOMOacZNgZ+E0tBLT
	 HtA/pRALqolZnDwdVbZzl+xzkv+Zrz5DFUJTYrOA9CU962VqGUcYjWOGoanKSgpA1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1YH60VIQjgSbv0w2ETwXK/oEZwnyUCjQpcxiB3zayR8=;
	b=WezFqhl1VSNgLG8alaBDWR0SezYjyRIXVj3rwavjKnBCqlwc0CK9DJB0P+YrbqIfg9yx
	 eTtNEL+e4r1pQplKGJg0AitwXGmZlYMvvXgjkyVaw85ocd3ZcEnQgis+gDVym5RyYA3Jw
	 WNGUaElxVLisbyYwAuxIh2EtaqiTb8fBqt47WAEsrYM1CvlzN3L8VgRWbSJ8QpF6oSOHZ
	 YspLpDYVRRWpOl2Mjq/hgtMHfOy9/fhITyNx5epvxZEK92dIyPGxeJn+aB8XCBss75p7c
	 8cVO9V0XsnBn8HmGUVzOB1jzWQlsK7ibqOt+lyxPBBeQBkHKSPa66ZfuCCT40zLmTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bd87393x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE54606A31D;
	Wed, 16 Dec 2026 17:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bd87393x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E153A1F00936;
	Wed, 16 Dec 2026 17:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442693;
	bh=1YH60VIQjgSbv0w2ETwXK/oEZwnyUCjQpcxiB3zayR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bd87393x+iHQ1msj4yrklWWZBOsska4NfGSaSj8a0yNvswsIwRYSEnl7biM8Osg7r
	 JvstjTg4e7rzIsDUqM0pksa8CoiUXaFmqcgGSLkf5aO+8vAiet8rE2LV1oOZlFjZLf
	 3jr1NQ5ZULv+zsa5D32CAih+QpRD7w3P72lminUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 128/631] drm/stm: select REGMAP_MMIO
Date: Wed, 16 Dec 2026 15:45:04 +0100
Message-ID: <20261216145257.526292213@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index fa49cde43bb29..3592174e33ba2 100644
--- a/drivers/gpu/drm/stm/Kconfig
+++ b/drivers/gpu/drm/stm/Kconfig
@@ -7,6 +7,7 @@ config DRM_STM
 	select DRM_PANEL_BRIDGE
 	select VIDEOMODE_HELPERS
 	select FB_PROVIDE_GET_FB_UNMAPPED_AREA if FB
+	select REGMAP_MMIO
 
 	help
 	  Enable support for the on-chip display controller on
-- 
2.53.0



