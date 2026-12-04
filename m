Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386652;
	b=ZgBM/L08cX6dGB2izYhSEa5VTBTOzbb40pT1SHie4om1sY7WIB0pnROfMz7ODfYyx7Z0
	 io37B4+3IO7wyM8hkr9ImQgI72q5WQmCWd49VWIXr5lxT9wPATU1YyORduY///UAShMhQ
	 RRKBHmepfv/SC/NonAAAu/3bWjjCPq6AxOKODKhgiz09lpHn1CDW0/Qyp3N3sCqtfkEI2
	 viJREezcRUrRtaye2Dgg7SBTknlk2Zv6uvbEW3AXlVe4u5v217WgSR2+h3Qxp6f3p4GSO
	 oQquZeJGAgC4uz1KXwVndAvZh4i8Uvu0OXhXZlQYesXeVy54xurxYsFG8A5bO0CmDwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6FORPUmrW+NVyXS9aYCz9RyzSrkZQePGrq04uWazn6k=;
	b=xO08lptrJ5gvjNn0Wrvg0ZMnAsSB6KhgScgNlrkQZLd5Qzs0PHXjV/RWLFXLBYhbG3KG
	 vllrYFfDVA0UqIFhqEhzaU3hQnSNPN+aSOLsqhra5M7652ccs8WoxWKr6EnK5wefQ2CWF
	 4Zhv3dtg/MCyVzULQpaAbMXVwIetmTUzmmUaPyvtL1FUOxKkjn3HtU5PGBt5/OlV3ed7P
	 av/SwaozA5bSdOo13TcEgX7YOZN+X3ataDfJ/0quRmwgG9vmPr1nxH+bJkpNOj7l4HSML
	 hnSvCYr5/M6Vi7DdLN2H/AqqtHQaqP53ca0f+MNZVeYsEjxlP9YYX/tmLeeyy1ycQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="E/ayqaPv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45FA606A334;
	Fri,  4 Dec 2026 12:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E/ayqaPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5461F00A08;
	Fri,  4 Dec 2026 12:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386652;
	bh=6FORPUmrW+NVyXS9aYCz9RyzSrkZQePGrq04uWazn6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E/ayqaPvQvSJPpXbNnqIpjDHfoH39SslbGAUr2JXJsL/Vx/O7S+8og0N8ZnkHLsW7
	 2KVGCwq5ZVfJ5zsqZ4VJYkWU+vrVoI6JU/W2JN5JldtXvCzGOM6RboifnGBM6W0dV6
	 3CsLgR92PHdSvD60AD6UJJ3Cv5nYISn1HIdeNSCs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Parrado <jparrado.1817@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 1054/1167] Input: xpad - add support to Hori Real Arcade Pro 4
Date: Fri,  4 Dec 2026 19:08:01 +0900
Message-ID: <20261204100729.648869803@linuxfoundation.org>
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


