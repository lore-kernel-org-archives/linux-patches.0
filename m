Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916614;
	b=1kcvJPYVjGfpTzJLjQSHEcQG4/m9p8GxJMwfkBr2JDUoIX2Fk/i1rM1zcqt1krj+IrYM
	 1Hyna6qLebl2np78T5wLkVThf3sc4kz0NptZb8zhmLfmtQdQ/kkuPDcfivjt79dXP/WLy
	 XsB23KSPpZjroXaLtb/R0SwIgYHtX4KuUZbc7YZJeieuDCO5LfSd1NNb/wlYCOX6yCSq/
	 dG3B1xVTXScbqZ6Ua+DOx0q8AjPbi9+amodglWfBFBDeEITis4+wQpnsBx0k8QEFG66OS
	 TP8zmI3Z+lAWj+kNPOUBmi+D5pw6tS6y9AeCwCuZMAtAqKpV9wcKolhpGwD0xU9Tupg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gzLbpJbH7dl1ujt0tM0ZUVVPIkzg4W6ltHqSDXMSs9A=;
	b=x24Lt8VJR5u5WqfG+d3Wy+qeNaCfZZiLRzLDXBib4HvLJHmNSwYIIgrhi4WUUHt2JhHd
	 M/KK3KICcHCzVQCIhYORYkMi7CER8gB9kdo/ud8eKxaX2JjgzN1XSISvJbWHDRYidAxJg
	 JSN78rJa0ouHWE13UlSeHlXNyMz0Vra3kJcqt4ZPn8vOSd54RYVc2owpQMfUJVBRcr0xs
	 zWodNjYYgaE7dA9XNSNaWpFEV2UM1UwlcrAmi63JxHLs7Ce0MicKYCbi+r4paaRjRiy7f
	 2gHCRqJ8BJ9otzndiqmRTy2PbRPco3K8idyi8l1AvYJJXm5mUgdNYa4XP+skrCKGgMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pqxYEkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768E9606A32E;
	Thu, 10 Dec 2026 15:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pqxYEkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C542B1F00936;
	Thu, 10 Dec 2026 15:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916614;
	bh=gzLbpJbH7dl1ujt0tM0ZUVVPIkzg4W6ltHqSDXMSs9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1pqxYEkm+rOKzGvPxnXaw4pqpYdaWJGnN3kJDjsn/XqcWQPpCfnZNr2HbgrrQGdVc
	 qcdg616Wk6S+hrrBs9WPAJB9uwMRwnVDGUHRasC7+hliXL3ltoEA1JnB0CBfPtg9Tp
	 7bgxg7eGpF8IPF69KEfCYImxhzYplXSSrAC6MADA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 400/502] Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30
Date: Thu, 10 Dec 2026 14:39:08 +0100
Message-ID: <20261210134033.755312945@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Adjusted the insertion context because three neighboring device IDs were absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/joystick/xpad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 1f0fa308051f1..ae965f91b5d99 100644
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
@@ -406,6 +407,7 @@ static const struct xpad_device {
 	{ 0x294b, 0x3404, "Snakebyte GAMEPAD RGB X", 0, XTYPE_XBOXONE },
 	{ 0x2993, 0x2001, "TECNO Pocket Go", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x2000, "8BitDo Pro 2 Wired Controller fox Xbox", 0, XTYPE_XBOXONE },
+	{ 0x2dc8, 0x200a, "8BitDo M30 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x201e, "8BitDo Pro 2 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x3106, "8BitDo Ultimate Wireless / Pro 2 Wired Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x3109, "8BitDo Ultimate Wireless Bluetooth", 0, XTYPE_XBOX360 },
@@ -413,6 +415,7 @@ static const struct xpad_device {
 	{ 0x2dc8, 0x310b, "8BitDo Ultimate 2 Wireless Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x6001, "8BitDo SN30 Pro", 0, XTYPE_XBOX360 },
 	{ 0x2e24, 0x0652, "Hyperkin Duke X-Box One pad", 0, XTYPE_XBOXONE },
+	{ 0x2e24, 0x072e, "Hyperkin Xenon Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2e24, 0x1688, "Hyperkin X91 X-Box One pad", 0, XTYPE_XBOXONE },
 	{ 0x2e95, 0x0504, "SCUF Gaming Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x31e3, 0x1100, "Wooting One", 0, XTYPE_XBOX360 },
-- 
2.53.0



