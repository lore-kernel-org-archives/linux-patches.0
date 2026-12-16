Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441726;
	b=fNt+z0joQPXBcRcmuOAn/GoHwOBXStWp/i9wb2o3evhT8sKbABUsyOS3bE1NMxxPKeQT
	 bHlZBVKfglVxvoPdFAC61BX92AwrdvB0md0fXF+7sAZFZIXhQe/rc4x3EPyalLG8f4DCy
	 Zt0wCZCFMy+v4YD8UFmSIJfhCOs6dsw3uxDa3tLrsSt4WUJjnsl5n8yWTpG6LXdqPCDid
	 zvD51UP1demQC4+kXfKLZjyXRvUAvq5uy2Jpsjx/WgZW6wFbK61AHHvzOVEJVYPa6G+9/
	 MawB07Q/dzgCGWY4NF4YL5jYtLXPcat+zWPqJ/UAr4Jhh9QnLvONjqp7a9JA7bsHNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U3PPySjeA4TEXnQETwIfFBkFwPmpfatx1uWJDhVqmQI=;
	b=ZPWIKn1l1vmfprJnU2f4sR98qeGRFfSGnE82rJ26dCthQY4oMYQq+za+owSuVOkAQ6dN
	 aRbC1pwJKviNn6l4UeNBa0WDEiY6sVungkDZV5MvFEtu/QdV/MhOM5I/0pmyV6y1zFluv
	 0+mNMU5h2q7SyOAL52FyAowop7q7Z27BVlUWZo/CZmUEI+MO+S3/mVWkWhfG20OqesPM4
	 f93h6u3SZepeudDYIrQZePtpp9NOz/44lRLChdLvVtJ8zGlVl8BcpwNUkAhuoQ+369kBr
	 JDcaiOkqLWVWMmEKTQzkAIf3IMkuZ1JkiXyalk1QhygIbTPitBFfN1YEiGBBrXKAXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EgEhzdM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9378B606A31D;
	Wed, 16 Dec 2026 17:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EgEhzdM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82361F00936;
	Wed, 16 Dec 2026 17:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441726;
	bh=U3PPySjeA4TEXnQETwIfFBkFwPmpfatx1uWJDhVqmQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgEhzdM0EhdHaqcWBstfzbNP4spQHP3qcfYY4ahLnm9e7n4mm+YJ60q8Ke007wpAQ
	 LWdBVDMa3mC8fWIJo2lrL0zbHuvKNdu2zB81t/KhjVSw961zRUDDTlz8y3o1LVQmBX
	 AWl7lH/FZAvEWngq3HiL+PLWCkRUq1PD2jKnNUNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Pieters <davidpieters1978@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 527/747] USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall
Date: Wed, 16 Dec 2026 15:49:57 +0100
Message-ID: <20261216145320.079447778@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Pieters <davidpieters1978@gmail.com>

commit 4b47b2c660a698c8b4982bd883d4d0cf81760184 upstream.

The 2.4GHz wireless USB receiver of the ELECOM DEFT Pro TrackBall
(056e:0132) and its wired counterpart (056e:0131) fail to handle USB
Link Power Management (LPM / USB 2.0 L1 sleep states) during initial
enumeration on modern USB host controllers. When LPM negotiation occurs
at boot, the device stalls and fails to register any input events until
it is physically unplugged and replugged.

Applying USB_QUIRK_NO_LPM prevents LPM negotiation and allows the device
to initialize properly at system boot.

Signed-off-by: David Pieters <davidpieters1978@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/CAJ3h-bPBQf20naK5VNOMkTR_5opJO9oKg9QvGMiGDvjOtH55XA@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -330,6 +330,10 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x04f3, 0x21b8), .driver_info =
 			USB_QUIRK_DEVICE_QUALIFIER },
 
+	/* ELECOM DEFT Pro TrackBall */
+	{ USB_DEVICE(0x056e, 0x0131), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x056e, 0x0132), .driver_info = USB_QUIRK_NO_LPM },
+
 	/* Roland SC-8820 */
 	{ USB_DEVICE(0x0582, 0x0007), .driver_info = USB_QUIRK_RESET_RESUME },
 


