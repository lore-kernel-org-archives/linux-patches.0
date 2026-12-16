Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445411;
	b=4KnNmKKAPsy46gKxwKt95mGEBoPauK7Oue0PQqZsQi3ew1l07h2cxflDfpRmwoB14iOY
	 0Jm4pwQD4sey/YIGWGXmWYOqGCHFIDp6UvAOdFDn3Dn9gB7LMVFNdvNSxqNcyCKFgj+Xr
	 +3PudKh8kchhslKDsMYsm4z7GxVDt+R5ZvQOXm4zddma/OchdWvKZM3l+W7uM1as7RVfo
	 VutpByKKCtt+HyFqoEhbdd44WK+zHM5DCzHqZBpz6EKJd1W7NlNhlb1wsFwNp1/YR0z2u
	 eHEGcb1IHUM/7c279LtOHC3tMLKN9UgoOTYENHn+PWiFglbl5fmlbLSblw04R17m+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BhgjnJkcS5P/Plt5acXQ3ufZavfGIn5MqT/X6h/ZDws=;
	b=MY5p+KRm37Zs4DtqIMs1s+AWPjhoCywAHXUSkIY3G07jHm4dzONPI3ec2tEmkdt7T8vM
	 GwuMsqCwIUoPOq4yEh/bWVmSG1nxkOaYJ+UbeCuUFowM87dOMSdcTLRV/hGKlLO1J7kNa
	 mennN4Q2iYwyJ/HvQIvKiqRMMFMchkSil21glHwD825kzKn9XXxKn83Ehij8rbW99DwsX
	 4sfe2CGFiiv5YhJdHL4XZsIhmBRdImLdGSlQ2Yny+p6ZKA5fOUB4A4aG3lkEatEMu6hAH
	 Oa/JiJORKIxVQU0/6Maa2jmwYoxRD0PeVjNOZMVb02aHgXly252feQ1BHflmH2VxCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sjEwhhxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D6E606A320;
	Wed, 16 Dec 2026 18:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sjEwhhxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A431F00936;
	Wed, 16 Dec 2026 18:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445411;
	bh=BhgjnJkcS5P/Plt5acXQ3ufZavfGIn5MqT/X6h/ZDws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sjEwhhxWhRVYLbbnV/bTlohlqRtiA//uzte6AgZ0c2pYFrUSbnR9rwx1lTT0t0hea
	 YwkQy+7EJKQiRjGmqxf5ioIFvZXlNR3NxqShvjiT2v/ddqpRCXlO9mugqHGyI/1t7a
	 xg/CjzBU8CW/V8Nrx4aD2b5DIzZcUbli2Sp46NKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weiqin Zhu <zwq939681378@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 409/540] usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A
Date: Wed, 16 Dec 2026 15:51:06 +0100
Message-ID: <20261216145257.643059099@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
 


