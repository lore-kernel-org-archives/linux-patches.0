Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384297;
	b=MSFfLQLL2WLWCmiQ6xvTyMr24DBnWdnCowjc0Z3xoWY5wJt1GotlwBt5U4RmsOSZv/xE
	 PY5n8lALZOc6czba1GLBPR870I+v9deohMWd2IBQUzsHBL1BMr0jHThDEUaxkBQ8cp/n1
	 deI7FPH9WxuF35ShdjWyRUwMokYzk6Q1JzwhnAEzrN+XLk2lgavKq5oPPt0GaN9mN/Jf2
	 1LlpaoZ8/lt1TGEpeRrnfKI1K8J9VdHgIUTUvE0z7TviRGsBqe1h3CKt8j3qwEWqSNEM4
	 VMhPuWQ+98e/1gl6qroEOhUBpgLDjNNrvH4TBI4o6pncy2W52zEDFWli/5yphO3HP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmRfcIUT2k+huGxGAmrpdmwPb9IAd/ikrbdHRuKKlKU=;
	b=vTRL4dwQ/xt5NaY22Kr0G41+rf5W/Ll81vsf1y4b/vmrfun6KLKe7gNeRF6VRrSYkJuc
	 yNX4/aCIL36B+G/6zGc9xV2w+6DSwVUMcpahBhw+tYCXpI7KB42HRjzO8jnx/NAnWL4At
	 Dtis+aNL+SYTeYKCtp4umN3xo9Mgx6iU/IlWB8JIzfqzq18KJ/D/Gn+L1d6QU8hfV9a9B
	 W+FkxpzfyWkzbZrhWOoBB1SndwQxYiodzLIlL0X/c6gJPUp+GZuXIDKsNgMOxvmqxJzwd
	 5tlabNtM2Ha/Ni7yXYmM40gQg9REInDACzi8IgwDy4ZEWcbKH4N63aqD6QxEG9otRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Pa/Qs23w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0DB606A322;
	Fri,  4 Dec 2026 11:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pa/Qs23w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C071F000C2;
	Fri,  4 Dec 2026 11:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384297;
	bh=tmRfcIUT2k+huGxGAmrpdmwPb9IAd/ikrbdHRuKKlKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pa/Qs23wfO3kyKiaBY4DYJ+rmAXcSq4rF1DsY5xKmavFdMijoji0lYuUYwBSwjIha
	 PoQreOxVgkujuv5aEgv6JtGuG1NsP33yPplzvpt+cf7L143thSH/4VO/uD7iEbJ1pg
	 XQZ64T2sXR4lEXD55VXMlxK94LKzJ6VgC4FbbXsE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vladimir Zapolskiy <vz@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0091/1167] drm/panel: visionox-r66451: Wait longer after the panel reset
Date: Fri,  4 Dec 2026 18:51:58 +0900
Message-ID: <20261204100704.467889293@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Vladimir Zapolskiy <vz@kernel.org>

[ Upstream commit b4b2778d5e175b166e4a27e5df5d61da468ad004 ]

The initialization sequence is sent 10ms after the panel reset is
deasserted, however on the SM8350-HDK display card the panel does not
answer a DCS read at that time, as a result the panel initialization
commands are lost, and the panel does not exit sleep mode and the display
stays black. With the first command sent about 15ms after the reset
the panel comes up reliably, so wait 20ms after deasserting the reset.

Fixes: a6dfab2738fc ("drm/panel: Add driver for Visionox r66451 panel")
Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20261101212458.2431191-3-vz@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/panel/panel-visionox-r66451.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-visionox-r66451.c b/drivers/gpu/drm/panel/panel-visionox-r66451.c
index 5df24372d510c..9f1900d6c8587 100644
--- a/drivers/gpu/drm/panel/panel-visionox-r66451.c
+++ b/drivers/gpu/drm/panel/panel-visionox-r66451.c
@@ -37,7 +37,7 @@ static void visionox_r66451_reset(struct visionox_r66451 *ctx)
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 	usleep_range(10000, 10100);
 	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
-	usleep_range(10000, 10100);
+	usleep_range(20000, 21000);
 }
 
 static int visionox_r66451_on(struct visionox_r66451 *ctx)
-- 
2.53.0



