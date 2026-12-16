Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443654;
	b=4kAa3QxYn0yOugoqh/5ttyqvvS3oprLHClJ9lvP9RInffV8cOSZ55H5r6C7uXKmjlpCy
	 z6Dhrc9GUc4IgAdCE0AeoIKD31B2OCCLGRyV33GAy5B1URXY5D7gAXbJlXYoawlnocRd9
	 CEZv8ANLvr6Ve7hIWP4y+AKuXn9xEuge4v0ybyUi2yPTMWNNVXosHBOn8opXcnmD37uix
	 YqgqvznFCcclxIzttTH3TADr1/jQ/1CudtTmu2uPMRvP5MXXyNVkOrEcy/t7BmQAnAhBU
	 rThWPZyAK+v9Thgu6jDb/e/EloJEAewc/O19WjkYD2TcF6YQ6doErl3Xsat1rols07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BFS5+8ZqFNXZK3orCpGeX0M4wHGbyGW0Umi7M1x8H7I=;
	b=neqAk8zSY9Yy92H/bm3dt/7EXAoCVv0TUnwFvv9MbIZqnMoB8qeYyimBZmmQQ2fXD5rk
	 meoRwqGd+cDm7JFhdboNRC5BB/HzDeVK/dqVsIePLDuE6LQsse3S3/6Gc5SuQt4I/KVfu
	 pzSxVXwppPqzD3D602TSAyJIs63oxP6WZDKRWqrx7GgSujU+PEiKb2SmP8hBUQRlXzXB5
	 Y9BhkA+tgZk8iFZKa4ZiX3AZefgzJKW0FR8CSEXJtcSYOWo0rrU2AEmcVTBSp22J+P1gZ
	 hmvAyqHfeYMTLN3AgPbcQZ/FeC4jQWJADUjkS/m85xJoKR7Ylzz0cslSeYPdeuHC0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRJnaZKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFC4606A31D;
	Wed, 16 Dec 2026 17:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRJnaZKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D00C1F00936;
	Wed, 16 Dec 2026 17:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443654;
	bh=BFS5+8ZqFNXZK3orCpGeX0M4wHGbyGW0Umi7M1x8H7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRJnaZKqgSoId7X9GYnfoXC5GYLeFqJy4SagBhTCh8Pn4mMCK0L1cMcTfzUFi9w79
	 j4R68QNrQDVmZeXEVR3Q0uuUNHxXOqumlQK4+U5LzN9kKedsr7mqBUgs1EP3FMOILW
	 bVqoD1p9VxyQVjZbBTg6NOBh45A5wbD+4e9qlgh0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weiqin Zhu <zwq939681378@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 463/631] usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A
Date: Wed, 16 Dec 2026 15:50:39 +0100
Message-ID: <20261216145306.361894540@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Weiqin Zhu <zwq939681378@gmail.com>

commit 791019eeea1114bbe2554b2fadcac0dec4e6efe3 upstream.

The BEITONG BTP-PG01A wireless controller dongle initially enumerates as
4131:800c. Device qualifier requests fail with -EPIPE, followed by
failures to read the configuration descriptor. After port recovery,
the dongle can enumerate as 045e:028e with only two interfaces, leaving
the vendor configuration software unusable in a Windows guest.

Add USB_QUIRK_DEVICE_QUALIFIER for 4131:800c to skip device qualifier
requests. The dongle then enumerates as 20bc:5162 with five interfaces,
including three HID interfaces, and the vendor software works through
USB passthrough to a Windows VM.

Tested both usbcore.quirks=4131:800c:i and the built-in entry on an xHCI
host. The patched kernel was tested without a dynamic usbcore.quirks
entry. The configuration-request size quirk alone did not resolve the
enumeration failure.

Signed-off-by: Weiqin Zhu <zwq939681378@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261026151003.16869-1-zwq939681378@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -632,6 +632,10 @@ static const struct usb_device_id usb_qu
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
+	/* BEITONG BTP-PG01A wireless controller dongle */
+	{ USB_DEVICE(0x4131, 0x800c), .driver_info =
+			USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* DELL USB GEN2 */
 	{ USB_DEVICE(0x413c, 0xb062), .driver_info = USB_QUIRK_NO_LPM | USB_QUIRK_RESET_RESUME },
 


