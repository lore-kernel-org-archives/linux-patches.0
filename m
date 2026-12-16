Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445272;
	b=A+ouD9aEBY7js98uZr4lPED5FYx3SfKw2kNQYMZIbA3YS2n6Kb/uLjC9K5JV7E/GEPpY
	 XnQvhcbsgAhmVFuk27gOVuj+yI0vfycSO4pqPlFKrM37/jD8RB13DqFcgjrHGIy5CsbIw
	 NqI+FAW98+SxbNzq8ZyLwIPvJI5cEJiGl/cSwLq/kCHATGhrXesfeqipIje82iCdcO4Ho
	 G4RXT9fUCzCIRFhcBFYHKfWzWEKgfCW8hpJFvWJxLRbhntrWAvx/aUEaeXmKHEonad5RO
	 9XcAY/HwmB1FbDSWnRZs80eiigW3jQiyswCazsFw9vX0zd3Oof0DX69ebpe0yNn6vbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCM95/AC9jnCBy4I2QZ800L8L+/b1ZDUMt3PyO++NJE=;
	b=1sQnfjVxpRVr7W7PCNeNGR/edb51QQcm1q0tv84BHfV9vA0fmwXJj69sqMKC3ReU7VFp
	 I7N9jRWoZEedTYzkMGKXtV0GmfwpnRPTpYKEBVlyL0dx8s0PIbmsKhNoew5qtrqaH1qMN
	 GdMIFidHOTADEx0G1wjmon3fm7A+K3rOa9EonQTH2jPkKRScajyS5ktUf8zzjJBhjJH3u
	 kVc5f9iBb7nfRLzRHlGHautufhuX1BB1WUXeaJ45HyyGgt9T23Y+Pvf5SEOh7bu5fk8lI
	 MWm481Hy8jdiSYjksX9UxYJvpa5YIUBsLP8K+scjgiK3ru5Hz3hCNAJnd0gOiEFNjgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVgfPqOL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC09606A31D;
	Wed, 16 Dec 2026 18:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVgfPqOL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB88C1F00936;
	Wed, 16 Dec 2026 18:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445272;
	bh=RCM95/AC9jnCBy4I2QZ800L8L+/b1ZDUMt3PyO++NJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVgfPqOL/qRZI2Ee00M5Xzpgl1rMjUPkoqhKZeDt1Kzz2q/HsRI8n9JbvrsSa3mLj
	 lx7FKLaB1uALL8vX6s/ik9tTIgd2SPdutwgfIBkpq5TG4mjcSm/VfTfy9FuqtUFjy0
	 TxrZkqZgJldBURWb9li1lwIzuBSlmygy9iy67GHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 400/540] usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
Date: Wed, 16 Dec 2026 15:50:57 +0100
Message-ID: <20261216145257.354641647@linuxfoundation.org>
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
@@ -503,6 +503,11 @@ static const struct usb_device_id usb_qu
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
 


