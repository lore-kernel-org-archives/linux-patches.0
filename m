Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435956;
	b=zQEf0mpcA5uSn42ykRnSrMjUNMer/dWRga0C+FsM37eAYzw801+WCzVyYXDTJyJjwR3U
	 UXeZNuQ7DaAS3MlJ5BKqVbBFWJwO2yhu4CvIRGk8+bI/7hyNYxcf+hQebUMvNCqFzP4Ta
	 bZMu581bLdItpZh2xs5ZhWjjDbOa4Nu7oqoymbEM+hojm+BlGqwZclWrrmhF6YIw1Ewrm
	 rI4LXZ8P/ibXjLpTmIGAlGsN00y1A8CYfO2NPXbR6bpn3ZGkHJ1q3t87PbV43xpi50nxs
	 hvBvug3RhBB6qzPBUfCRIr8QbniLz+BEF41kUMpDk/vrS3iZ7x518l08U7uoHCHYxhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WO2JLKuFYNZxWTTQEgdoyUJSbyTWy7Peqoma0P952sw=;
	b=adA8TVLTK2BibkuYunl4wq56/5R9W8HEUeZPkDaoiSslnuRCG8FQyvq33wPshea3wv78
	 VoggLmSDzWufcr07F8BOue6CXWdDokXhRFzghXXfhaPLFNDg0uvG4OYDViErOvGqsr6E3
	 cIKZ3Pj/4wwIR3ihMcU1k/2vjeC7PsZT4+DhJkww0lzLRHPrlGwHLB+sMnJDVNwGXm4zl
	 USslO9aqb65ljEY15UUK12oXEYTxuLyGTccT2RoHyDGAmoEJ3LaHeUR0aATmhkKolKK+e
	 52Id/7gu02MJ3RNHindjnLy1rqPk92S52CVmmGafKMk8y/zjtmMG0kGcx9s8dAOmL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="z/FYk8bP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E2D606A322;
	Wed, 16 Dec 2026 15:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z/FYk8bP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C821F01562;
	Wed, 16 Dec 2026 15:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435956;
	bh=WO2JLKuFYNZxWTTQEgdoyUJSbyTWy7Peqoma0P952sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z/FYk8bP3hSG3LDV3HJbIpwcx1IucIgUZj2WIza1H58EeAyZm5yafG4xS9sGkdk/w
	 8s1l/hO/zVZdoYElmVrr8IWLGCVOtrWLToHxwbxNUp4VmPrWxnI1s4PmpYcFaDN8KG
	 PWTBhyWtXi8T7NV/MQaWCKcrvQkPcqhnAat2o74Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antoni Marzec <amarzec@outlook.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0884/1124] Input: xpad - add 8BitDo Ultimate 3-mode PID 201b
Date: Wed, 16 Dec 2026 15:50:25 +0100
Message-ID: <20261216145404.943251877@linuxfoundation.org>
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
@@ -384,6 +384,7 @@ static const struct xpad_device {
 	{ 0x2dc8, 0x2000, "8BitDo Pro 2 Wired Controller fox Xbox", 0, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x200a, "8BitDo M30 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x200f, "8BitDo Ultimate 3-mode Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
+	{ 0x2dc8, 0x201b, "8BitDo Ultimate 3-mode Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x201e, "8BitDo Pro 2 Wired Controller for Xbox", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x2dc8, 0x3106, "8BitDo Ultimate Wireless / Pro 2 Wired Controller", 0, XTYPE_XBOX360 },
 	{ 0x2dc8, 0x3109, "8BitDo Ultimate Wireless Bluetooth", 0, XTYPE_XBOX360 },


