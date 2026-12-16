Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439582;
	b=jDfTXbhJweeCE1yvbDI2ndljEAC8kEC00jldhN1b3C/kpfQrBcXeRoTcU0Kf1blKi50A
	 UzeDbjx/UC1L+U+8k8n0jz24OY4AYS2eP5z7h8YESP/ToXDsh7KNPfup8+mw2PFsXUX0R
	 ukfiftyepcb7PWwrmsc045aXsQ2ih4j1MljP5z5WzhxlUAvY0obvCESlYyDWsYwlr6D5U
	 97DjIHiNvJUczSygfN5Hl0ztXS8QMzMp32qE7GyE3TuwqqQo0TP4BOXOuQ7Jfs6JUBEUJ
	 j64RbcSLSClokv4zFBlSZkF8EB0uoEziqBuCrdkMYDr8vXhCAwy+M5aiOHoCgsM+xWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fYxEheEw/a78zqQJ58zNf6oRYJDumnqhQI+IHnzIARQ=;
	b=WxRAMIO8ejy3RMx3d+gCtSauVBaFcXi+utDmaiPC89rGv0RUsvf/PKhSNHq9A61EEWWM
	 SCC+rGL+rQZa3SfZLUV5mvFFfz/A7Hb78G7zOHowcI1LxE6thvyEtsFCtvp6zg326Hyrr
	 v9WueSdODl/c5Gr3/gSMQL43iOiw7SXg5uz/AUcDdqhf+sNkClh7QZF1Ms0m03bg8mR+z
	 ibhtZB3deoBJatOaZ0Yzs3lFUaGwwQMPG8zFrFaVySSVxp3a5SdIQZS1yrQDoT5eHwaGb
	 xYcLEbcEYJVz/Um/Ey7teC1oFvxKdG/oKt/FFuPwv/Kmnk6k17HuJJh62CsODiOLc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Qn/fas2n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36164606A327;
	Wed, 16 Dec 2026 16:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qn/fas2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2E71F00936;
	Wed, 16 Dec 2026 16:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439581;
	bh=fYxEheEw/a78zqQJ58zNf6oRYJDumnqhQI+IHnzIARQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qn/fas2nFVibYh0oub7nvhV9uFd0vkBhoxbgAaUGnxUzgSMvoxLUbLPq0vm3OtKDO
	 SIIkmEELvDL7F6kHmuvnIuSOfqmjMzTL5oBZLBZXkO1WzToC4UtuDjZT+o2uL4RpPi
	 XyoBIAIF9flBbFGyhSUdOGaJdORDSQUO4puz5VlI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antoni Marzec <amarzec@outlook.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 747/986] Input: xpad - add 8BitDo Ultimate 3-mode PID 201b
Date: Wed, 16 Dec 2026 15:50:06 +0100
Message-ID: <20261216145346.818634499@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Antoni Marzec <amarzec@outlook.com>

commit 8d10f234c04e86a30d75ce3d965a6c339cb88dd4 upstream.

The 8BitDo Ultimate 3-mode Controller for Xbox presents USB ID
2dc8:201b during normal 2.4 GHz operation.

There is currently no device-specific entry for this PID, so xpad
falls back to the "Generic X-Box pad" entry without MAP_SHARE_BUTTON.
As a result, pressing the Share button produces no evdev event.

The receiver transiently enumerates as 2dc8:200f while the wireless
connection is being established or has been lost. This PID already
has a device-specific xpad entry with MAP_SHARE_BUTTON. Once the
controller connects, the device re-enumerates as 2dc8:201b.

Add a device entry for 2dc8:201b with MAP_SHARE_BUTTON to expose the
Share button during normal operation.

Signed-off-by: Antoni Marzec <amarzec@outlook.com>
Link: https://patch.msgid.link/MI0P293MB04383ABCF65F9CF75E8C98C0BF572@MI0P293MB0438.ITAP293.PROD.OUTLOOK.COM
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/joystick/xpad.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -418,6 +418,7 @@ static const struct xpad_device {
 	{ 0x2dc8, 0x2000, "8BitDo Pro 2 Wired Controller fox Xbox", 0, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x200a, "8BitDo M30 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x200f, "8BitDo Ultimate 3-mode Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
+	{ 0x2dc8, 0x201b, "8BitDo Ultimate 3-mode Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x201e, "8BitDo Pro 2 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x3106, "8BitDo Ultimate Wireless / Pro 2 Wired Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x3109, "8BitDo Ultimate Wireless Bluetooth", 0, XTYPE_XBOX360 },


