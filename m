Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915137;
	b=d9yUU4f06N12eMt3Z7QKryVNS2wfoATlMdTcAT7DFHYiElFysYHyDoBTDtvMIyNkmMim
	 p0xyw5hig0fI7Zgxucmhk/Iqcm+fRS5fZUpEj5Kvfe2qzwqFuzOZEZQo0fp/6IxZ7P8eC
	 jDwZVDKgIplz9FRjdEsExWXXnrnUPx5dbH1Bm9LrjXB2TL13ETX/TMtR5F5zpE3ppUw2h
	 KXU/1sIRLPNbvhc1wcDts6nhHAvshLRsw60jpUiMX6yAeOx4ht3ywXLUkzYYuEttqO4Tx
	 LPBgCx+D7eY3ql3I3o569AfrrABpA5pLieKT1fx4awH91wodbx0AxWv+ZDzzwKIH8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VIKRc/rF9uEupkyYSgFtCJyr4zy+I2C6iV41dFdZ7zM=;
	b=LAP0jrce3pU/bavTef036wDfplD/2LGXMLEnmmE+O4yLExnhm6U8ZVbWUtJGDm3sLU4+
	 cK6wR4KJsS2t5FuzQuq6zyc8BJTMyChPK+RsnVT/FVb0Pxgf8LgEFvlDIjckWqECEz11q
	 cwZfzbkmJeZ6FELDobQCaA3MNFe3zuNmJQcRhQ8mS/O2LoZGwIdP0sAgth+BF0uOaQ+bl
	 vwvNSYogEEVk18akQkOipcT9Qr2WIfphgFF5prSLh4wfmG4bk/9cYhjwpA+GympPZ4jyI
	 tIwIjGd+WAkXgBx5Hugrd99qmFW9xaWS59ouacxkg1rkAgoDx7KRcF5d2hMxusnJIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cV31b3V2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC39606A327;
	Thu, 10 Dec 2026 15:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cV31b3V2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0891F0092B;
	Thu, 10 Dec 2026 15:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915137;
	bh=VIKRc/rF9uEupkyYSgFtCJyr4zy+I2C6iV41dFdZ7zM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cV31b3V2d6lYIp69qkeMU1Ww7TwpNLvsjtRAj68lUWe/f+Ao4dNureITLsxt6imy6
	 41PAqMFLRKpIajWmwfhBl7DA+xYJ2+/Of4StXwMDEScP8ywKWQkscvVSc4QZB6JWIr
	 ZRsCe/OqCjuvQ4JaJiZ5MewJVSMwp+4MIE0Sf32w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 477/592] Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30
Date: Thu, 10 Dec 2026 14:39:08 +0100
Message-ID: <20261210134044.355320640@linuxfoundation.org>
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

From: Juan Parrado <jparrado.1817@gmail.com>

[ Upstream commit 9def7caa2e55d0c5708385ae0d0039e9eaa26c47 ]

Add specific support to various controllers:
- HORI Taiko Controller DX
- 8BitDo M30 Wired Controller for Xbox
- Hyperkin Xenon Controller

Signed-off-by: Juan Parrado <jparrado1817@gmail.com>
Link: https://patch.msgid.link/20261109102127.9417-1-jparrado1817@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Adjusted the insertion points for the HORI Taiko Controller DX and 8BitDo M30 to preserve sort order because neighboring upstream entries were missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/xpad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 7262fe02e7cf0..9239d7ae43b8f 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -289,6 +289,7 @@ static const struct xpad_device {
 	{ 0x0f0d, 0x00dc, "HORIPAD FPS for Nintendo Switch", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x0151, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0152, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },
+	{ 0x0f0d, 0x01b1, "HORI Taiko Controller DX", 0, XTYPE_XBOX360 },
 	{ 0x0f30, 0x010b, "Philips Recoil", 0, XTYPE_XBOX },
 	{ 0x0f30, 0x0202, "Joytech Advanced Controller", 0, XTYPE_XBOX },
 	{ 0x0f30, 0x8888, "BigBen XBMiniPad Controller", 0, XTYPE_XBOX },
@@ -407,6 +408,7 @@ static const struct xpad_device {
 	{ 0x294b, 0x3404, "Snakebyte GAMEPAD RGB X", 0, XTYPE_XBOXONE },
 	{ 0x2993, 0x2001, "TECNO Pocket Go", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x2000, "8BitDo Pro 2 Wired Controller fox Xbox", 0, XTYPE_XBOXONE },
+	{ 0x2dc8, 0x200a, "8BitDo M30 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x201e, "8BitDo Pro 2 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x3106, "8BitDo Ultimate Wireless / Pro 2 Wired Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x3109, "8BitDo Ultimate Wireless Bluetooth", 0, XTYPE_XBOX360 },
@@ -414,6 +416,7 @@ static const struct xpad_device {
 	{ 0x2dc8, 0x310b, "8BitDo Ultimate 2 Wireless Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x6001, "8BitDo SN30 Pro", 0, XTYPE_XBOX360 },
 	{ 0x2e24, 0x0652, "Hyperkin Duke X-Box One pad", 0, XTYPE_XBOXONE },
+	{ 0x2e24, 0x072e, "Hyperkin Xenon Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2e24, 0x1688, "Hyperkin X91 X-Box One pad", 0, XTYPE_XBOXONE },
 	{ 0x2e95, 0x0504, "SCUF Gaming Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x31e3, 0x1100, "Wooting One", 0, XTYPE_XBOX360 },
-- 
2.53.0



