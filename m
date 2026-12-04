Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380992;
	b=c90d8oH0UUHC7Xzs7Fij24KE9APqk4Wm7r55zN+JKytEaMXhL/FPFafBJ0ujwKgzyH9F
	 hkrnVMThVSY5i9+atxaOhSl64VJ9D5FuiRQ/wS6jVJDAvR9+hzVlTDTsPVLeITPv2XvoW
	 i9vYjXh3JLE/8NcO43TRLfvS+2SVdjQtfSDz7RnNBfFIDKDParYcO24k5NbRoQktE6wL/
	 cg9wymz/7HuOndhPe7EhGAdhkSf2/ndW2qVRIjw3vosyw+FxLGZWSjR1jar0W35pdwElv
	 pFnwWaxoKFUDVkA8ON5bIf01gcKLlGfppImt0ogadcwBDkh+v5X+B+GkGPCj1FzHbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yZ8SZ3ccK7I0/ZZTYFc2eGLvhdcEuxcCS3e9ZmTyQ9c=;
	b=NyphrZe9kz3bKLvEvGxrcwte6YMYOD5psRWfbWV6PHP/v/HeKgYFySbocCTZBhOd7gvu
	 juhONhpWntZr7Infu5gDyc/GPZpEMERoEcosXRnQb2sQqkvYVXxdI3Ikg3Yc3cr2EeqrF
	 2Yma6HY7lKUOqtBRA7FDoAjnX+Q6N4eN8xiftmT0wS5wMW2+Q/338tuF6EdbBxKPQRzYS
	 HO+tJrkfa+acptJsM9gIs1Z6xAZzWXouNRAPhxgUz4WkzWNx2oHSgQovsJcQyXyRm9GkA
	 e5jMcVZFQ0IYo8NhajCMb58M6OzO7ESbiO0cNB59v8H1IPv3H+8griA1pgbuo5CG2sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Grdmipla;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48151606A322;
	Fri,  4 Dec 2026 10:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Grdmipla
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62801F000C2;
	Fri,  4 Dec 2026 10:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380992;
	bh=yZ8SZ3ccK7I0/ZZTYFc2eGLvhdcEuxcCS3e9ZmTyQ9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrdmiplaOgKXby0aLe52CSCoRwBayZkexk8HAJHzyY4ReIdaV5gJhF7NaShP6Btn0
	 HpYblQlU1rAfX5JBD6hE6L1LZTtVkiLoSPe7BCWXTwgtI7xQbAgnf/tZUFv66LitEy
	 lPkQ3WH+0o6zDAH7ANRKJgP/sMF5pFDMmc+SKRnA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 511/742] Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30
Date: Fri,  4 Dec 2026 19:06:15 +0900
Message-ID: <20261204100648.716849100@linuxfoundation.org>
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

commit 9def7caa2e55d0c5708385ae0d0039e9eaa26c47 upstream.

Add specific support to various controllers:
- HORI Taiko Controller DX
- 8BitDo M30 Wired Controller for Xbox
- Hyperkin Xenon Controller

Signed-off-by: Juan Parrado <jparrado1817@gmail.com>
Link: https://patch.msgid.link/20261109102127.9417-1-jparrado1817@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/joystick/xpad.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -260,6 +260,7 @@ static const struct xpad_device {
 	{ 0x0f0d, 0x00dc, "HORIPAD FPS for Nintendo Switch", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x0151, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0152, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },
+	{ 0x0f0d, 0x01b1, "HORI Taiko Controller DX", 0, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x01b2, "HORI Taiko No Tatsujin Drum Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x0f30, 0x010b, "Philips Recoil", 0, XTYPE_XBOX },
 	{ 0x0f30, 0x0202, "Joytech Advanced Controller", 0, XTYPE_XBOX },
@@ -381,6 +382,7 @@ static const struct xpad_device {
 	{ 0x294b, 0x3404, "Snakebyte GAMEPAD RGB X", 0, XTYPE_XBOXONE },
 	{ 0x2993, 0x2001, "TECNO Pocket Go", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x2000, "8BitDo Pro 2 Wired Controller fox Xbox", 0, XTYPE_XBOXONE },
+	{ 0x2dc8, 0x200a, "8BitDo M30 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x200f, "8BitDo Ultimate 3-mode Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x201e, "8BitDo Pro 2 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x3106, "8BitDo Ultimate Wireless / Pro 2 Wired Controller", 0, XTYPE_XBOX360 },
@@ -390,6 +392,7 @@ static const struct xpad_device {
 	{ 0x2dc8, 0x6001, "8BitDo SN30 Pro", 0, XTYPE_XBOX360 },
 	{ 0x2e24, 0x0423, "Hyperkin DuchesS Xbox One pad", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2e24, 0x0652, "Hyperkin Duke X-Box One pad", 0, XTYPE_XBOXONE },
+	{ 0x2e24, 0x072e, "Hyperkin Xenon Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2e24, 0x1688, "Hyperkin X91 X-Box One pad", 0, XTYPE_XBOXONE },
 	{ 0x2e95, 0x0504, "SCUF Gaming Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x31e3, 0x1100, "Wooting One", 0, XTYPE_XBOX360 },


