Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915322;
	b=W2eP2T29SFheCFezl0+XlPRSQ35d4CPXvNVb1dG7hr1qp4yBAg1PfA5sSSuU38sAA7bK
	 1xO6mUduZhFrIxP5m68EeEuYenusGALNhkbtOkCBZccXy7DLgvQ9qSPPvsWVNZ5C8kL0I
	 VHiR0Ub08xpbvraQ4R+jKNJb/XgyXwAj3n1BZ4rwzSrSFE7WxVZzZDVf2TpxvNHgBXSTh
	 C18uiV+7qG5QZxsFeIGKjroGdU+EhAF33qGNM26E5osETqCSz4ben+6ww7urZEsMr1A0S
	 zWM/BKDmHr+q/yWEEBldULV3xsmqPOYfgsRtIcT9JnGxXeTmYh8IHpvZyM4/xoOkiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1m29QprWWtnlLBylPNmSt4zdUyUzSt/C4fnthNSnUpA=;
	b=Hs0jeYR6PzD5QANqhoYak9jVhSW5GzG9euYZ0rwjc9N8sQ2UWJWsU+lloNaaXJ76N1NA
	 JfQIvPLJZcleb/WI4C2kAlwweXTWDJF4s4OAWpZb8cN+8/z5rYRs3qNrbnCILeHBMPfz5
	 C4ghpuJFc5Gd0PW4a43o54+sBqTjXNuxuvdIzZI2uXYhjBCZdTYVH7VJP9tEWv1W2VXm+
	 0llNDbvqVamUpuNyfquXDRLFY2pw1YIGttQ/fXdYTiiJrIDRAnKdDlcVIMKqLqGBY3Z/t
	 eKnpVJbr4Y4HH7d/t7/nOcBcnPul2En5r5Dt6L46G35AJUw1C39jxXblG00BI30/s6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXBprSH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3523E606A325;
	Thu, 10 Dec 2026 15:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXBprSH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928D41F00936;
	Thu, 10 Dec 2026 15:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915322;
	bh=1m29QprWWtnlLBylPNmSt4zdUyUzSt/C4fnthNSnUpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXBprSH3IZjjVgYvfj7t3l1EnPSzuYW0bBKsdLmle2krn+xu8AJ5pGaawYwRPg0GJ
	 9+ixdFhVmASK6llgwBUAhij0nafFVsW1V2QDRIsNm6SRq0gBLLEdUs2pZ73WszkNI9
	 eNiRqCByf32lYYV04j5MRnZnGXxLjMYjlGWr+1hQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Justin Chen <justin.chen@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Neill Kapron <nkapron@google.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12 582/592] usb: gadget: bdc: the resume callback is optional
Date: Thu, 10 Dec 2026 14:40:53 +0100
Message-ID: <20261210134046.885308881@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit f859addb3f88d69e2a27c7361a3178e33951a99a upstream.

handle_link_state_change() tests gadget_driver->suspend before it calls
it and sets DEVICE_SUSPENDED, but calls gadget_driver->resume untested
when the link comes back. gadgetfs has a suspend callback and no resume
callback: with it the first bus resume ends in a call of NULL.

Fixes: efed421a94e6 ("usb: gadget: Add UDC driver for Broadcom USB3.0 device controller IP BDC")
Cc: stable <stable@kernel.org>
Cc: Justin Chen <justin.chen@broadcom.com>
Cc: Al Cooper <alcooperx@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: Neill Kapron <nkapron@google.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-7-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/bdc/bdc_udc.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/udc/bdc/bdc_udc.c
+++ b/drivers/usb/gadget/udc/bdc/bdc_udc.c
@@ -218,7 +218,8 @@ static void handle_link_state_change(str
 	case BDC_LINK_STATE_RESUME:
 		dev_dbg(bdc->dev, "Resumed from Suspend\n");
 		if (bdc->devstatus & DEVICE_SUSPENDED) {
-			bdc->gadget_driver->resume(&bdc->gadget);
+			if (bdc->gadget_driver->resume)
+				bdc->gadget_driver->resume(&bdc->gadget);
 			bdc->devstatus &= ~DEVICE_SUSPENDED;
 		}
 		break;


