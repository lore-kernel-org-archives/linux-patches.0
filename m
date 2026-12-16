Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443721;
	b=cL/xje8SmZlFk+iEOkl4KIaOInL2A8xhQuAjPf+ivhMk+UuoT/yQW87h802NGfo5hvWd
	 IsjmrGJpjy8jDI0bpfwIusHyIhQFgzbh4mjwz2U/AKAcFynFwn07gta4ipIT6WmP4jiGX
	 qlSRpI8zAaB9pLUzgr4TCqcSc7nHKfkp6oWU/F6OJDWWy4aDgHotNi+lD8aBHh0EwHdN6
	 LpgZwZwTOwBVORZuRt11kI1pNZ8/d7aenwBXznUNMrJFh7zrAhMKr8hBxZ7uGbaPlnTXf
	 mlhHmJLXCwaWn3rgZFOWBe6ZMGRp1FeA4AuIr5BUW4Vr5Ic6qzcaQ/bGhSXYY49gV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbC+QrkwZz5HQV0ME1uJ+duklzHGjI+/TXaSEDhk1Uk=;
	b=wP6fo0UQA+pJdggtgZf8+9XediwKmc02L/LNu/NGxBge/Ih089I3cLJX4IUnM0QaBH8m
	 ExXqlhJDBIVW681NwNyA26wy1sEiz49AailevHV7uwH2GPO9wUGT2aU7PT3zkOH0JTTpY
	 9Nkk+sOStSUfgWUX+iJO4d7QoP/q6PaqqgVis2GA4HexfwbdCAgvF8ACMGdzshwoj+Mau
	 fMOFvzAiY5VLS4k2auH/2XkFmkxKfhZp4eJkeCpfOt8rInWIh8QE+hQfUgfm/T/G8zQQH
	 wb+s6/CytVfkNS1XURNYLreUjLp2UfBIdvgUEr74+jfpkSo/VAVq4R7ITZBvRSoDOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMO1SDGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938BD606A332;
	Wed, 16 Dec 2026 17:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMO1SDGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E919D1F01565;
	Wed, 16 Dec 2026 17:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443721;
	bh=cbC+QrkwZz5HQV0ME1uJ+duklzHGjI+/TXaSEDhk1Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sMO1SDGIVk5gW0+N/Auo/gkqVemD+vQ7U5nDtW356IBzJPEhENmZN10xM85rF4Xlv
	 ND64By1yoQhi1KKD4MjJzoXd3wLWty/ZITxOzCJ6zde6vqGNV98KsrNdeHNRZ3NP5t
	 A0TEKAZX4K9uXBfI7XEP/XWD+Aq+Gozr81DHdgTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miao Li <limiao@kylinos.cn>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 449/631] usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0
Date: Wed, 16 Dec 2026 15:50:25 +0100
Message-ID: <20261216145305.980344426@linuxfoundation.org>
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

From: Miao Li <limiao@kylinos.cn>

commit 5bb5661e5317decdefc728431c2d46d1924a8ef8 upstream.

The Kingston DataTraveler 3.0 flash drive fails to initialize randomly
during reboot stress tests on the Huawei HiSilicon platform.
Adding the USB_QUIRK_DELAY_INIT quirk resolves the initialization failure,
this has been verified to survive over 1000 reboot cycles without error.

Signed-off-by: Miao Li <limiao@kylinos.cn>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260728020500.94492-1-limiao870622@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -424,7 +424,8 @@ static const struct usb_device_id usb_qu
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
 	/* Kingston DataTraveler 3.0 */
-	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
+			USB_QUIRK_DELAY_INIT },
 
 	/* NVIDIA Jetson devices in Force Recovery mode */
 	{ USB_DEVICE(0x0955, 0x7018), .driver_info = USB_QUIRK_RESET_RESUME },


