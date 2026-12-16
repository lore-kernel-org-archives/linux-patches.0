Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435554;
	b=1MZSy4aW3mHiVV1giGNRWdLW7jnEDgJMt92a4JcdTjbN9bXl1lGT5KxxuQWrk62YxY/M
	 Y5Lwo2HCofX2U4lTDObdvsI2qOkJOtmxsPQkg1W2lizByURCQp50l5TNahOAGYOaBKtLY
	 IAR7pBRXu2Tcncx72++QFZ4M2y4acAC/Vg0GBWhFLevQb+lqTVCx6gMtwI63kwaYambfg
	 RkNt+3kgiiZdNle6N15uXd+YbBHppAyU3fNJFTw/3GDLruFW3jYTN+tV+X0b7odFRGz6s
	 lZ05XhowuM+bBZPVjgJA67mZRKXFf109yFNZlZwxVB7gFYsm4oMq5BWgV70Sb6lC/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygNo8QjbEAcTHhMvQcN1o7tuei+lAYxa3ejhm1F6TK8=;
	b=PlVB0zNjkiC6GrBDVf8kndRgX6X0Ec34yWEAXI+TEh8zTmd0mW/8ydTk3pxjkWszdC9v
	 SCBDxvc1dbWbjxS070bdsQ1Yv1Efiy6Jg6OIcmA8S+HaZ6+Qhid8na4IfBBjGJasJFpbr
	 iQrsyJVSmKtXJgMBrhLGoBxGlSfAMlNB+DhddZXqL54TWgluSbfl53P21proIOLHT6QRb
	 3Fk6S3ugv4+b60Owy2Iqu75huvEm8RxUclTyq8CVMkStScUqG7mYUdr6vLEzNLdJtFwDl
	 Q4zvgzNlJrpzqAbHarmBIpWgp0XOAvsAOWofoV01ggijDdncbRSYr8zLUkoNFdR2Nfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wyRgiAds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA5B606A320;
	Wed, 16 Dec 2026 15:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wyRgiAds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1D81F01562;
	Wed, 16 Dec 2026 15:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435554;
	bh=ygNo8QjbEAcTHhMvQcN1o7tuei+lAYxa3ejhm1F6TK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wyRgiAds/7g4piwUS7Hq132oaCo4MDqC6tGvQguk/qxLsUfkMbrB6Dxw24chBwjS3
	 jxvyfpYnDtWYZl3Q2gRq8uGDIRaP2/qw/L+hIUir3onXTqcofi0mqugcKJnI1k9JDt
	 PCt2oOUxkN/onplUyZBy81qCZl+TYswqNUQqtU6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thomas Touhey <thomas@touhey.fr>,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH 7.3 0703/1124] usb: storage: add quirks for CASIO calculators
Date: Wed, 16 Dec 2026 15:47:24 +0100
Message-ID: <20261216145400.367998086@linuxfoundation.org>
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

From: Thomas Touhey <thomas@touhey.fr>

commit 04aed9e674be821274b78d8a9c42ecba8ddd9471 upstream.

CASIO calculators using USB Mass Storage, bearing
product IDs 6102 and 6103, always report non-zero
dCSWDataResidue for requested transfer length
>4096 bytes while bCSWStatus == 0.

Information about an fx-CG50 (OS 3.11):
T:  Bus=03 Lev=01 Prnt=01 Port=06 Cnt=03 Dev#= 24 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
P:  Vendor=07cf ProdID=6102 Rev= 1.00
S:  Manufacturer=CASIO MassStorage Device
S:  Product=CASIO MassStorage Device
S:  SerialNumber=0000xdPUBVUq
C:* #Ifs= 1 Cfg#= 1 Atr=c0 MxPwr=100mA
I:* If#= 0 Alt= 0 #EPs= 2 Cls=08(stor.) Sub=06 Prot=50 Driver=usb-storage
E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Information about an fx-9750GIII (OS 3.71):
T:  Bus=03 Lev=01 Prnt=01 Port=06 Cnt=03 Dev#= 25 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
P:  Vendor=07cf ProdID=6103 Rev= 1.00
S:  Manufacturer=CASIO MassStorage Device
S:  Product=CASIO MassStorage Device
S:  SerialNumber=000000000001
C:* #Ifs= 1 Cfg#= 1 Atr=c0 MxPwr=100mA
I:* If#= 0 Alt= 0 #EPs= 2 Cls=08(stor.) Sub=06 Prot=50 Driver=usb-storage
E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Cc: stable <stable@kernel.org>
Signed-off-by: Thomas Touhey <thomas@touhey.fr>
Tested-by: Artem Novak <artem122novak@gmail.com>
Link: https://patch.msgid.link/20261105151348.19009-1-thomas@touhey.fr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/unusual_devs.h |   19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

--- a/drivers/usb/storage/unusual_devs.h
+++ b/drivers/usb/storage/unusual_devs.h
@@ -1168,6 +1168,25 @@ UNUSUAL_DEV( 0x07cf, 0x1167, 0x0100, 0x0
 		"EX-N1 DigitalCamera",
 		USB_SC_8070, USB_PR_DEVICE, NULL, 0),
 
+/*
+ * CASIO calculators using UMS for "USB Key" mode always
+ * reports non-zero residue when the transfer length is larger
+ * than 4096 bytes.
+ *
+ * Reported by Thomas Touhey <thomas@touhey.fr>
+ * and augmented by 0v0katai <0v0katai@gmail.com>
+ */
+UNUSUAL_DEV( 0x07cf, 0x6102, 0x0100, 0x0100,
+	     "Casio",
+	     "fx-CP400",
+	     USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+	     US_FL_IGNORE_RESIDUE ),
+UNUSUAL_DEV( 0x07cf, 0x6103, 0x0100, 0x0100,
+	     "Casio",
+	     "fx-CG50",
+	     USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+	     US_FL_IGNORE_RESIDUE ),
+
 /* Submitted by Hartmut Wahl <hwahl@hwahl.de>*/
 UNUSUAL_DEV( 0x0839, 0x000a, 0x0001, 0x0001,
 		"Samsung",


