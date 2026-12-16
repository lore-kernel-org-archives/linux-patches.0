Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435909;
	b=BEVIaTEoypC6oC0iTJKWVRsiWjh6aZndEnrb1bR2rJucTWRprN3iNY4Bcr+CRYswn322
	 052OTBk3DnVLAzTJx4ddjY79/+eBycO8DNpjcvsjFpRMNn4aeD+DAWkrUWvFZC6V89ODV
	 eE8qkFDMXiQRnhpd8LSMwyyTzNu3fwrV8qgi/kEcxe8DvO+Y5IMqNMT4y4EKBqp0g7OAw
	 ToShsG8rea7Rv3kgShZqgaREDbZvjJpWBaeAc+m8PFCOqZUHlsyt9262hh3xVSNptuRkL
	 bFFl0oMCrWe6Dfktw57HawRgoBPxTiGtiL9Fevme9rTu+ptgodGpjEKcOl5HQDURjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6DEw90tCrPY1wnWa+zQB64tVJX+pTgaX3ZJ5RO93DtY=;
	b=x03+Vvtsyg5YEXknFobG+vFfNALHcoO+WX+5JaQpODis/GmPlBgjCJqM3dZzNuOgRPCT
	 z/TEo7ihr1dSjB/zts+i/jUt30uo6HW169DKh9Noh6SkERv3iomz2GoSCH0XWzXovmgAL
	 G7n7A3UCkgrR8ngo60GP4xEb9OlMwveM6580oEQ7+ShcsjEl+3g1ouIEOHWxDvdq/Mwdq
	 Md1THiaen43t4rJ83OkmUslMEnj0ZB5DyfBoCD6Q9FqxN1BpeUWkPdFejHzrIY1gpOg9s
	 fYzQljpWsMdztRSNoVBj/SwmMqV6+o9J/FAvSQAx71pi1TISYro36PP5B5yxY2AwT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNhL6OBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7661606A322;
	Wed, 16 Dec 2026 15:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNhL6OBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26501F01562;
	Wed, 16 Dec 2026 15:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435909;
	bh=6DEw90tCrPY1wnWa+zQB64tVJX+pTgaX3ZJ5RO93DtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wNhL6OBtA/ablRzFLfjfggEtbTzxqCmQ1utjKSpSEq40mi8GfyztvZqh2PhtvZb/r
	 3bRaqEqyyy814ZT7TDC1dnL2BBfrWzNrZuOPJoZddU6QSwvqB0oNAMyFUlQ62O2XJq
	 LOLl6oZrbC18n32DpbcIRQnccp8VGXskfv2+R/Hk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Sousa <contato@igorsousa.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0868/1124] Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)
Date: Wed, 16 Dec 2026 15:50:09 +0100
Message-ID: <20261216145404.577255147@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Igor Sousa <contato@igorsousa.com>

commit b4700c019394f0fbd37cf638fd1a945de1e97d14 upstream.

The Lenovo IdeaPad Slim 3 15IWC11 (DMI code 83WA) requires skipping
keyboard deactivation in atkbd, similar to the existing "83RR" variant,
otherwise the internal keyboard won't work unless the
i8042.dumbkbd=1 option is passed.

Added a DMI quirk for the "83WA" variant using atkbd_deactivate_fixup.
Tested on the hardware without i8042.dumbkbd=1.
Fixes typing and keyboard LEDs even after suspend/resume.

Cc: stable@vger.kernel.org
Signed-off-by: Igor Sousa <contato@igorsousa.com>
Link: https://patch.msgid.link/20261118013902.10467-1-contato@igorsousa.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/atkbd.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1947,6 +1947,14 @@ static const struct dmi_system_id atkbd_
 		.callback = atkbd_deactivate_fixup,
 	},
 	{
+		/* Lenovo IdeaPad Slim 3 15IWC11 (83WA) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83WA"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
+	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "XIAOMI"),


