Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380990;
	b=eMOPhV9Sxnic0mLghoqO7JkzGnBOB33xu8dqL6tF9AohP5k5tUODVXoK1J79pF33RO3P
	 TllV9T5p7tdMwO99cNHz7LYRKH512HARyUS9J/6B9OdNLtBQyCRVsRpxnuxoWfPtORN6h
	 nNi/2J5c2jFa0OxwB7yWeFnquzHO9CpY0Yv68WTRS0/FmbTWdn1a+cPf1odS3U9TLdrv5
	 yZx5S02fDwYBT3vGaLNKVy/HFe98cUqgVS/p+W2eKxaZIkNeG1PrEwGdWk6dYSQSkU2nL
	 gDTebLfXYHzozwpFEfKL7KMU6tdim17BV4juOQWKoUtSsyGjDQ/Jxdnbtw7RwzgC+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EIFrAmrsFI4fhjUKK1sooGhuEyf2Ry4fFmt3gB9SD+o=;
	b=nM7Mmaaos1shwkT/OYi/lbBJSBH5+C7J6XH168XFMOJ7mMO11GF2EOr6CkspzKu2DX3q
	 Yir+sHoolxN77MLpolrtbf4gHkBu+9G6Dn4aKnK5QT3zMb4+IeGgPFDAt1KldC96vVBqG
	 Q/qE1unMJS/5hlrc9ojsAvwe27pMqhQvZrcwE3nUS1PMHeoW9ITDie+RXSOxuEzHgPIbt
	 43N6la3emm8wCHZXUxtD0E9PwSZOCphKm2IS/Y19Xm9EQSB1zERq+2rS/qo2FgJeNfR4j
	 UgyqycfasJWmytb61WrkeAxiVu6+/17eDsS4SpHIEzxlcrbK2cjMNbNaqX1tVMY74gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQ2THMlF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DCA606A322;
	Fri,  4 Dec 2026 10:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQ2THMlF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71AC41F000C2;
	Fri,  4 Dec 2026 10:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380989;
	bh=EIFrAmrsFI4fhjUKK1sooGhuEyf2Ry4fFmt3gB9SD+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tQ2THMlFF8v61vH0PxCeGBTcY1z9En1D76iWkrAABKY/RidLT9MYX6TFf7xCubXO3
	 maZhZestce6MU41dKMcLN1REh2bV0ME3f5NDoD9XXhOTGPINTGmoL1zGzvbVT2Bn05
	 /gppyXVH2Xhk/+eEQokrN2FlIKmpC94wEFSm+uzc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado.1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 510/742] Input: xpad - add support to Hori Real Arcade Pro 4
Date: Fri,  4 Dec 2026 19:06:14 +0900
Message-ID: <20261204100648.688349581@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Juan Parrado <jparrado.1817@gmail.com>

commit 9cfed185db8f1c12bf2629fb37c77d85bf93b193 upstream.

The HORI Real Arcade Pro 4 in PC mode is currently recognized by xpad.c as
a 'Generic X-Box pad' and works out of the box. However, this generic name
does not match the actual device name, making it difficult for users to
distinguish this controller when multiple devices are connected.

Tested on physical hardware. The proposed change works perfectly as is.
The MAP_TRIGGERS_TO_BUTTONS parameter does not work here. Other arcade
sticks use an identical configuration, such as the 'Street Fighter IV
FightPad' and the 'Hori Real Arcade Pro.EX Premium VLX'.

Signed-off-by: Juan Parrado <jparrado.1817@gmail.com>
Link: https://patch.msgid.link/20261109194118.18127-1-jparrado1817@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/joystick/xpad.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -255,6 +255,7 @@ static const struct xpad_device {
 	{ 0x0f0d, 0x0063, "Hori Real Arcade Pro Hayabusa (USA) Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0067, "HORIPAD ONE", 0, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0078, "Hori Real Arcade Pro V Kai Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
+	{ 0x0f0d, 0x008c, "Real Arcade Pro 4", 0, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x00c5, "Hori Fighting Commander ONE", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x00dc, "HORIPAD FPS for Nintendo Switch", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x0151, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },


