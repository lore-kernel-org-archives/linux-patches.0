Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435460;
	b=rpK7lP5b3z0nJco8oxVfr1epWFJiGoAT4b8tkphI9pZjVBQ+OI59ieGolm5PCOb5hfze
	 UOYRmqotmzirRRWuwsLaScNl/iGld1OYOEDeKHosdXmWbxhpgjpBUbz9Pd0MclOarGwUz
	 xHhvGEf0IU3NdZKYFxqbp/3C0Yf6iQLxJIhVJiT4NiqIrw0UreapjTWLIU54Jutdy1N0d
	 FW1L+ScZ5EV+abxyJI54GjowW+nMbll2937k8M8URc98f3Dew8/swrBEzeMrpzxOfpJhn
	 w2fbE+7ks4iLIqZSMxsSam7r6YXjrmzK17Q3VVJwvs1DVW2Bbm/evuvPz8S8++SjCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15PcDqF5L4Qrf0CeGW8612xOLeMIJKF1exHwgY5f+do=;
	b=sfdbo1TPdkdVr2RmAji64bxjzlA2/foPmmYMkVg/q+PqNASQZNdIo/R0CcubYWtbiPq5
	 /YXXIBey9hIX3EqEkbhaX5eadMGHg24e69iWJfcE8JQx9Wd0puwvpBHLAZbRA5hn6Rug9
	 e0MhS9yGUieXuE6HkBW9yNjoBSLuVkRDK/HrjSUv7OFpCkZyRpyHBxzO5bHYer5A41OpV
	 Fri1DFPwZVLW4npfKMrbWAwTiveSUpD33/3N1c3hDIzmwdEz4nZJcLamSSpJuXHdQjx7Z
	 a85kVKpWSFf498BeEvE6ey18dzb5nncMRSdMO5BmA8UFGX6G11MD0KFBVJhebf9sp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uBFou5zh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD67606A31D;
	Wed, 16 Dec 2026 15:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uBFou5zh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96DFA1F01562;
	Wed, 16 Dec 2026 15:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435460;
	bh=15PcDqF5L4Qrf0CeGW8612xOLeMIJKF1exHwgY5f+do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uBFou5zh1a0PIt0BbUG0a2DantJdwCJmHkznd72Y4CHu7QbnBnO7Q0LteXlELNKNP
	 XSWk7qVtzzqkTU7Dlo8Ok1BAe6kIznx6rE0IqHoHlYCEEJv/KQp6aR0+aXHX7yuup1
	 GWlZfzLtuLnhO3N1TjsarW3nSVOW3KjAw0DhkU+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0709/1124] usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
Date: Wed, 16 Dec 2026 15:47:30 +0100
Message-ID: <20261216145400.526633816@linuxfoundation.org>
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

From: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>

commit 37e473bce2c908ad276cd1d3ce0e2aba42db2f3a upstream.

The Razer BlackShark V3 and V3 Pro wireless dongles fingerprint the
USB host by its configuration-descriptor read pattern during
enumeration. Unless they see a single full-length (wLength=255)
request like Windows sends, they refuse to bring up the wireless
telemetry relay and battery, charging and EQ state all read back as
zero.

USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE already implements exactly this
behaviour, so just register it for the four BlackShark V3 PIDs:

  0x0576  V3 Pro (wired USB-C)
  0x0577  V3 Pro (2.4GHz dongle)
  0x0579  V3     (wired USB-C)
  0x057a  V3     (2.4GHz dongle)

Both the dongle and the wired transport enumerate the same firmware
and need the quirk. Verified on 0x057a and 0x0577: with the quirk the
vendor channel answers and battery/charging/EQ read correctly;
without it every vendor GET returns zero.

Tested-by: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
Signed-off-by: Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261128061910.742824-1-memobayoglu2007@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -508,6 +508,11 @@ static const struct usb_device_id usb_qu
 	/* Razer - Razer Blade Keyboard */
 	{ USB_DEVICE(0x1532, 0x0116), .driver_info =
 			USB_QUIRK_LINEAR_UFRAME_INTR_BINTERVAL },
+	/* Razer - Razer BlackShark V3 / V3 Pro (wired and dongle) */
+	{ USB_DEVICE(0x1532, 0x0576), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0577), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0579), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x057a), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	/* Razer - Razer Kiyo Pro Webcam */
 	{ USB_DEVICE(0x1532, 0x0e05), .driver_info = USB_QUIRK_NO_LPM },
 


