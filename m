Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444590;
	b=JMCGfRnuyWxSzop1AhONnqFl7fFtKT/FkMIO/TzyE6TvilbFsU4Dm5Nautq6NifG6fFK
	 Qd4ci1wq/XaQGZj5VR3WtHOCNc+02pj3dd36WvGk1TbFXa3lqiDePkJFHWQTjYzFXCx7I
	 hChwU5LnGsyuS1QOWXkjPOK2ENdAz59FNWaBoQcv8Q/nSLAMtYrjIdTTM03XLbi2Jwcyh
	 a0BGQM1R22ZYfuTUOwHR7o9Zwd75Fjy584DIt3Bt6jUQoJ5ifIGcjYrLVfSPNUflImnRQ
	 P1c8s5FHM/l9Bd+lWALDGA/1SItbSjdGQuRZda/6N/cSM3yasIaBSGspUjCiMPGcwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9+GvzDLNPZHdWZsNY3Kuio/RMgWddGm7fb0DmywdMHg=;
	b=ZWf5/RI23rN7qLqW11XpDWIV22m5fjpU93KFI9gYoN7Dh604DyVk54PL2tEAr5iaDRv1
	 eXEXQ79roTUPRAxEe2QhoFEM+IgnTFtbgugW6bHyiggUjeMsF+TXfVBJhhvw2M6Ju2RUM
	 iMw+YCjSmcN+F54tfztvADdZrxn20a6OK+MkuLhaJtUckLYwfidBV5cu/rAjWbOpYX+e8
	 PIhRwWnulbmwrUhDGLaLQROizTs3xKWqwWlhEcp9v69MzKK+aE8EIoalvbwwSIhQf1ZR3
	 cCmyxxqN1xZ7i+0+GMJwAB6WwlLOH87QAercLTV7smTdm86JHNa/NNZUhi+udn2GXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mSYe6cCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297F8606A696;
	Wed, 16 Dec 2026 18:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mSYe6cCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC541F00936;
	Wed, 16 Dec 2026 18:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444589;
	bh=9+GvzDLNPZHdWZsNY3Kuio/RMgWddGm7fb0DmywdMHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mSYe6cCZqSADLnG4RFd7ysMw6yTXDKQxvIHI6QYUKpTv1hTIRC8gJjR9YYUT6sbDV
	 2rheUiJDw9hmODcSApOHp0gCJOvvhqxVzmAD6n57siiZinD837Py1bsXlE9rurAq2e
	 8DKHOyDpUcN+cY+s5XcjUrD8gzHJXUGFWJE6slKA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>,
	=?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 124/540] drm/stm: select REGMAP_MMIO
Date: Wed, 16 Dec 2026 15:46:21 +0100
Message-ID: <20261216145249.437719357@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index ded72f8794820..0ce93caecfdd6 100644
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



