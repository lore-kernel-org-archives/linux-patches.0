Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389336;
	b=SKmhOKtVgizjvjx8cQpw+dJDFAaiOk0zB4Owq4FNlNE2CEq8y+Tnh2Gx+fkqCWvjzE0G
	 1VacwO3B5xkJZw/x88aieNoVRu8DxZW01MgrPX7NJB0Zf+o+grsqzHoRzLrjK78x8oDA7
	 Omc2VizKyK863jx0cZ7z25z1+JGz+aL9unUJZkYWnOpBBt7J9P8vzepLEOXASSO7XbQ9C
	 7xfsYluN5Kpw53CST95+lDYa9OZXABbf1LzVcB+SIqGSP9T3IYsE4iF7KSxgoAZINEiwu
	 8+mg3IMNQMfqNGrN5fC6D/aeiFORP7mClaoFYDxD+2KTlMTe9NJS5RCAEjXjV6N82fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ypmVuOtdY+rcB/QUh5ySQlamMnjHdx8yUOeHRc1FV4=;
	b=lB1gj2tXnPiokSU2LmFRQwidLffgVu//MEyjIPHUvPM8euvtG7xqfNohSpCWMThAuBXx
	 5doQ6ogyfaeCKVmb5JgYb0Y+Ad6e5JHaDQJao/SSEw7OF6PeCkykEY27gWtuIFodEPlyp
	 +YBzVU0n41Q83sQprkagm1PGSd0A3yjZREruBnBIKDbEXB9EPmAcb8hFWMoFcnhzXDSBg
	 IQyeDaYQ/MuJ6rEMiJ6SS+dRSWt1ADJIASXTd6uIJOqreOva5P/CEtfkb0enZqPdJSZBu
	 PIqicsQpSQRiLKy/GQWy53G/7AJWCWSKrJnSgy/wFJ1KlRMN3q49aJxYHtMiZKdZJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AwWaWeJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463E2606A32D;
	Fri,  4 Dec 2026 13:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AwWaWeJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80CC1F0093A;
	Fri,  4 Dec 2026 13:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389336;
	bh=+ypmVuOtdY+rcB/QUh5ySQlamMnjHdx8yUOeHRc1FV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AwWaWeJ0wl5pyeonXRLs05ay6Yepa/629mZL7/bXVyEneyAUZlORZs7tUz+XesQoh
	 pVT87FHU9+wM2tSXQtNqW7mzUlqlsCVUoR53Yl6DwQbo6ccl26TFreuEx1DS49kill
	 3Dqmj9VTDdQEqrrFw1z/lW4FL8UpTGDIg5Ag8Mfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado.1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 0954/1059] Input: xpad - add support to Hori Real Arcade Pro 4
Date: Fri,  4 Dec 2026 19:08:05 +0900
Message-ID: <20261204100708.732312037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -268,6 +268,7 @@ static const struct xpad_device {
 	{ 0x0f0d, 0x0063, "Hori Real Arcade Pro Hayabusa (USA) Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0067, "HORIPAD ONE", 0, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0078, "Hori Real Arcade Pro V Kai Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
+	{ 0x0f0d, 0x008c, "Real Arcade Pro 4", 0, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x00c5, "Hori Fighting Commander ONE", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f30, 0x010b, "Philips Recoil", 0, XTYPE_XBOX },
 	{ 0x0f30, 0x0202, "Joytech Advanced Controller", 0, XTYPE_XBOX },


