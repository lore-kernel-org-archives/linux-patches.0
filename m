Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439205;
	b=dclz00y656wPx2p6Na96NK1ldnSJCDvcU+davvzCasAy1bBOjfNcT3Pvxe4OMQcjPXhN
	 3zKIxCimzNJ3yjOUYl+8zffUlRqK1uyqHecKEujilGUSy6EaK0gwJwELIgF1P8dTj61Cx
	 aEje0+GhVu9Tjff9T7o0+AgkF1wQfqLLsMImj9q5OOtCkvXYJpXPCzJMhpFjwn48FVWzu
	 elM5r1CJZjvjgvjHU0gJcE9kko98U6x2fxegl4vkTnUXnAXOqU8i6OfS9LaVNADVMMyye
	 By/821kGme3BAhRvHC48GIFpkz1b0LEY7/sjYWNRlfM3+t5e8PVB5rL6n5ryKWdBhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPLm7V923inp8/L0BwyiSijlq/8y5oiR4l614AgpaK4=;
	b=liTl+P0RWVND8A082O0geb2MmDk4/FL6vVZnK9pPwWXnGoO2BOzusW1pjnOeNwYHXNF/
	 n5eUFw+cirnH+5DPlJVfOnc/KoRTLhkk9daE66LNbTszhz+ktp/uS/HH7AB69OYB9gKaX
	 a7Q44jWNFU52OJK1PyAftrA0CL7I5+QAbhcmEUOvXUQJEXWUeTsdqpf7wAU56mkIC+2Eb
	 NQ9yF1Mf1KnxA/FXfsFY9yzmnCcBiW42pk1qQEGj/A8o2wI/ylHN3KU0rMMtDQ144YYpU
	 FNIpeDfITR3tIj+giFvvwpnp3l+t9fDGFw6ibxjWsE6i3W/4cUfTN3mjosR07dqIuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mfgqWHHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC37606A31D;
	Wed, 16 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mfgqWHHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87EB1F00936;
	Wed, 16 Dec 2026 16:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439205;
	bh=YPLm7V923inp8/L0BwyiSijlq/8y5oiR4l614AgpaK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfgqWHHJR/b94PV1YTDEAFhzBdaEH62zGFCHGNSaOROCpBoYcFu0aVlMqHO1DwSdt
	 tKI/j6+4aAe2o+IVr5j5uTJMzIdw3PGIfX2E6by+YVu2lf/PXODE0Xri3udSxFOhcq
	 ZsJJL4audD8d1bzkZyWimbgHSatdD1KKqQGF6BuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weiqin Zhu <zwq939681378@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 614/986] usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A
Date: Wed, 16 Dec 2026 15:47:53 +0100
Message-ID: <20261216145343.625774731@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -641,6 +641,10 @@ static const struct usb_device_id usb_qu
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
+	/* BEITONG BTP-PG01A wireless controller dongle */
+	{ USB_DEVICE(0x4131, 0x800c), .driver_info =
+			USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* DELL USB GEN2 */
 	{ USB_DEVICE(0x413c, 0xb062), .driver_info = USB_QUIRK_NO_LPM | USB_QUIRK_RESET_RESUME },
 


