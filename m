Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435523;
	b=qhPimILTfI+HBWIJ8ojkHNBwZ9isLPw13gva1+maNZ85QLHgFDCuw5lkTy6RuLl+BhpJ
	 LTvJ77kPZzHnQkM70s3sfDcnKcOChIRg6C1ufM19CMta3NIAPVTqpeRa+RrN0IsknqOtb
	 S0vg26YLFxN/yaWAfMEeJAvnFOdQDMo+V/JG6trlptFSf+QwjOfcLLgpOQbzLDuFZmO3i
	 K64SrovqxO8xP/SRCPqqRsvLyYf9LbHan+TOBtSlJ6Skk1JfZlbCGvZnVTZXFKec4pAnt
	 RoNq0VlfeavYEWS9otlUQPZaSsESlpDHDfC0grGiLKo59F/gEvrj1h7rTA1S0d0BrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DzzvU0KfoJgjZHOYd/Y8lLfaL0QT0nFydbRpkooCfAE=;
	b=Y4JP49Qb0ss4fILLzQbTshgk1TOCiS1UeSb5UIf1RsURmMDSNxXq07yqAD3o4mprtmG6
	 ejcwx/64gyUo5QcJewLRrgV0FHj9K0Q2BEh/FtsuuN9lAHDvnyZBm9lqcf56VzmV3OA2N
	 /ktt2dKyA585H1albWE9uafu772kUnebAePl2/Sn5NgvZ9oJIUTzOj4UdfDAwT3VHVNtU
	 n5UhUjVvXv8cKr6xjtqb8Go0OJQEpGb0VR83p+tgMfOpjW9d6m3x0L686S2H1g6nmbbbs
	 kZixs/sI4MA0QxRQ+thSac/nIwZRtt/ej8b5hmmQqoeTcMY12qn5ySSdhhfwrhnrx9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jvca/I9B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872E2606A31D;
	Wed, 16 Dec 2026 15:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jvca/I9B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19821F00936;
	Wed, 16 Dec 2026 15:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435523;
	bh=DzzvU0KfoJgjZHOYd/Y8lLfaL0QT0nFydbRpkooCfAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvca/I9BwZ+sVekXRXF8CzSwkunp9LL+8oStw5Jpd6WTpO0+77zRCipcf0icP+eS7
	 6w/J4vL6LDurGkSUfpujC+EQwlcH7PBqa/WqT7dvhPDDrG3HPvhUmlOPJtEdMsEsD2
	 MdXZnWMbuUxIrb5+M2Xos/GTdIaYnA2PJgue2gHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Lennard Kittner <lennard@kittner.dev>
Subject: [PATCH 7.3 0729/1124] usb: core: Add quirk for HyperX Cloud III S Wireless dongle
Date: Wed, 16 Dec 2026 15:47:50 +0100
Message-ID: <20261216145401.043715205@linuxfoundation.org>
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

From: Lennard Kittner <lennard@kittner.dev>

commit bccbcbf4de77fc35b4aed0ff2740d1be24b5d79a upstream.

Add USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE for the HyperX Cloud III S
Wireless dongle (03f0:02cc, 03f0:06be). The quirk was introduced in
commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial
config read"). It makes the dongle see the same initial request as
on Windows.

The dongle changes its firmware mode depending on the wLength of
the first GET_DESCRIPTOR(CONFIGURATION) request after power-up.
Windows requests 255 bytes, while Linux requests 9 bytes.

With 9 bytes, everything coming from the headset (replies to state
queries and state change notifications) is dropped until the next
power cycle. Audio and commands to the headset still work, but
userspace tools are unable to query information such as the battery
level.

A Windows ETW/xHCI trace shows the 255-byte request. USBPcap starts
recording too late to see it.

Tested with 03f0:02cc on 7.2.9, using a kernel built with this
patch: after power-cycling the dongle (unplug, wait 5 s, replug),
and when the dongle is already plugged in at boot, the headset
reports battery state and link notifications.

Tested with 03f0:06be by a user on 7.3 using the equivalent
usbcore.quirks=03f0:06be:r parameter: without it the headset did
not respond to queries, with it the headset responds. A second user
with 03f0:06be confirmed that it works with the quirk on 7.3.

Cc: stable@kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lennard Kittner <lennard@kittner.dev>
Link: https://patch.msgid.link/20261129132659.1193398-1-lennard@kittner.dev
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -206,6 +206,12 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x0218, 0x0401), .driver_info =
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
+	/* HyperX Cloud III S Wireless dongle */
+	{ USB_DEVICE(0x03f0, 0x02cc), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x03f0, 0x06be), .driver_info =
+			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
 	/* HP 5300/5370C scanner */
 	{ USB_DEVICE(0x03f0, 0x0701), .driver_info =
 			USB_QUIRK_STRING_FETCH_255 },


