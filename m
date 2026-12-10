Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915134;
	b=hL0sUlHGRVxD4AhMbMBZw9jglOJya7C/lFY6fRLKM8JvKs8ZjAVDL/UohXHS1Jizk++u
	 2zdkgvhh0jEES0fF1MXabkyILIdzISAtZiS8rwNW/15VcjRMSQIKPKaE0V4L96TbQ1xHW
	 +QWXHy+OqGhEIxGBuFuwKev+HRgOm0vEJyPv5m/rhROrJ3P9XULRbrrmfHCgrhwWasYLP
	 fHHymb/rWKSTIGsm4MAAN3PFBgdT5lTT+XPV7Foj1jSF81VS+ayoWHfClEEMD1dnFdYDb
	 LuVKzzblWh9qP8rOz2+vsQL+fiVkbWdbZqqrFSPKCJSHqZaxmXwuhXwclBNYthvIkmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Anly41eKycP9EwLnaYqNXtzn3gHdlSPgKShNvSVHpvw=;
	b=l62fXhLEA7uoDGU4k93j+NCdTkqQaE8Zw6IFQqLOBlmM/nXPZeeYoQG13XzHY0z2ioeq
	 9MpLFSL2Qm0AOhYRJBieBcQ0Sj+UTLGJ12QqVJn4y8OjDXM9NDVE0fP5FlPpjxzCeRX0L
	 at2cAz5hPu+XrQSz2Ks+tGdBVU/qCvoGCDw8Wa2NJEEr2LM/B70sETQbFSTzF7lOtGMxV
	 OeqXP0p+eJeIxA83sZ9V6/ZA3PZen+Pxs/oIM+CNqFzEGsQPWybGCKfjg0fFIY/fCbcOW
	 /eEO6yY8VuE1rR+SrSG9kTxQE0VSdvw9X4JMnrVK8U6G1yNpPHO5Zw3Vt5AYRPR2ykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CgW6KXIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35BA606A31A;
	Thu, 10 Dec 2026 15:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CgW6KXIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6FC1F0092B;
	Thu, 10 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915134;
	bh=Anly41eKycP9EwLnaYqNXtzn3gHdlSPgKShNvSVHpvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CgW6KXINo77ZcU+LhZR4lP75B+KF7Y1CCOrbBF2YlLqY4Dw7bsaKa13D/1N6cK5fG
	 NE9JKZMSaHURNITR3JaY+tBZM+fX/A4PP04rVwBxJpXWC8Pnnz5Zr9vjw5PuvPay5R
	 u+mFjzDONl0t+EMUG8O2dptY2VYeVgW4AvdfJ1Aw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Kuznetsov <kernel@phnx47.net>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 476/592] Input: xpad - add GameSir G7 Pro support
Date: Thu, 10 Dec 2026 14:39:07 +0100
Message-ID: <20261210134044.330846417@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Sergei Kuznetsov <kernel@phnx47.net>

[ Upstream commit d1eb0afa9140c740ff29985f9b89b1926b1b502d ]

Add the GameSir G7 Pro (0x3537:0x109c) in Xbox mode, connected through
its 2.4G dongle. The controller uses the GIP protocol and was already
bound through the GameSir vendor match, but showed up as "Generic X-Box
pad" and its Share button was not reported.

Set MAP_SHARE_BUTTON so the Share button is reported as KEY_RECORD.

Signed-off-by: Sergei Kuznetsov <kernel@phnx47.net>
Link: https://patch.msgid.link/20261023121314.8024-1-kernel@phnx47.net
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Adjusted the trailing context because the CRKD SG and ByoWave Proteus entries were absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/xpad.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 4ab33abe7b7b5..7262fe02e7cf0 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -434,6 +434,7 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3767, 0x0101, "Fanatec Speedster 3 Forceshock Wheel", 0, XTYPE_XBOX },
 	{ 0x413d, 0x2104, "Black Shark Green Ghost Gamepad", 0, XTYPE_XBOX360 },
 	{ 0xffff, 0xffff, "Chinese-made Xbox Controller", 0, XTYPE_XBOX },
-- 
2.53.0



