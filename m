Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383873;
	b=PqNLIKLCgE+GThMiEbD0mvmNdtTNs0AE5A2qDC3PRHsyPG/7pPdDU4tCw1pF2AxiJbEO
	 Jm4mdYgHviuoRwiE4LJwxAxR95A0l+PtnwVVIpQX2MI/KN8dxvaU2w4D/j2Ojmw7INQbl
	 9DN6nR1FZmCUSE73TIEnJ9jdRJvWCdvJOqzS4bnv5Afr3H86zyHNwo63fMjW8KGbyDrnI
	 INhz2NUtrkWGq7ixcw1FnIvNoGIXyOrmNehaIQ8PPRkP0VVL3Jkw9snfermvhhq0lcKZW
	 nCD6TLukQrUun5DYEEqRTNysF0QYee0E1w1aoJING3+JS9+SVFUUlIdwhmjV/kRBD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1cFS9OREiLcN3No0hsnHMXuLOpkOKtMW/t5iVvLysZ4=;
	b=u6WysWoHo7yExxGp2CaNzuDeRJgzueHLfyfyh6UQxAfEcEuGyxNbtk/so9e51awsjqXo
	 39WwtzMM5uS+ess9iEOe4AuzztwGm5Yz0bBiJFrKZJiDvdO6kfFcJLgdnzgNkKX3phP3h
	 aSqQ+bZaPqIGqNBg+292YE+cJoiq7WKP6/UQ02xt8LFqEbPRnDFOBrCLuif8ci08lAXo1
	 ECBLHt6jFsmQIzwBzTynH0xUdQjPKbOcId96V/m44xpW364PzpKTD/NOJ2Vx1cQlnAZnQ
	 +zi7Ixdn/V1TINh++a7+OoM4aBLZTEqrNUtbHLX0mS3/nR2dYKl7IfUpFSzadUvG2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FXBPDcN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6EB606A32C;
	Fri,  4 Dec 2026 11:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FXBPDcN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76B61F000C2;
	Fri,  4 Dec 2026 11:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383873;
	bh=1cFS9OREiLcN3No0hsnHMXuLOpkOKtMW/t5iVvLysZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FXBPDcN5U+nFaDenRyTt7uaLYfi56R5P6HOjkc8lr++75xa1cgItwddmMR/gVHiTU
	 gszeDZuolRh3fQzDps/ZaFsYCF7ATN6IkYXUz/H5bGLADQX28oQZ/UY8ajYmTpV2Ru
	 D4FviyiO3O64lrodyCwv+EG8AXvI6X/15f5vcK0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado.1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 403/555] Input: xpad - add support to Hori Real Arcade Pro 4
Date: Fri,  4 Dec 2026 19:07:26 +0900
Message-ID: <20261204100624.933969901@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -284,6 +284,7 @@ static const struct xpad_device {
 	{ 0x0f0d, 0x0063, "Hori Real Arcade Pro Hayabusa (USA) Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0067, "HORIPAD ONE", 0, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x0078, "Hori Real Arcade Pro V Kai Xbox One", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
+	{ 0x0f0d, 0x008c, "Real Arcade Pro 4", 0, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x00c5, "Hori Fighting Commander ONE", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOXONE },
 	{ 0x0f0d, 0x00dc, "HORIPAD FPS for Nintendo Switch", MAP_TRIGGERS_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x0f0d, 0x0151, "Hori Racing Wheel Overdrive for Xbox Series X", 0, XTYPE_XBOXONE },


