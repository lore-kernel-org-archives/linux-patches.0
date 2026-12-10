Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916779;
	b=gEPuzFjWYScSnV5kRi7zCIsJuUjVkH2sih7OrxnwbM5Ra2N31yt8y910PEcmQcfwXerD
	 HInIdiZnU9+EQoZNIgP9XRiwv9C1VQl/BOoBbZB20rVtRIQiHS06NTF2Oel3HL0lSWHnc
	 UJ4n99vLUBgND77xcc1pxl6yPO+evOzQnP6DgsMJ23xH1O2NJJ7jA1Px01rti2ANgwoxk
	 KnczXsiZwDRDDq11rALtTopRv0XLpvaVaFnLRuEytLKV+Pah6+01sIbfNBrAv2AFXVZFP
	 hvQgjdx4mIZg1QrZB9p/P9rO4ZheWSEb3uhsvW/xLLho0PjF00EZIUPrhqGYn87Cvvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vGtx4oyhcRZgxRAJreyaP2x4c5wx4BOS9gZ+kHuACZ8=;
	b=IgscT5xfNca1WpigcHHaMrnUU6OlTDlZt0NZJbJkUZBrgeSyxL7qTUjtM+8zxB9ZRIG/
	 SJQgsEiGdIPcHkXrgb9+X6pEk1Oq0s09VB5SAErU3QdO5dSUJGaIB+3PCW/4a5GKfdFWh
	 FM+IhxDDP2JMMV+ZkiR8eTDV7CtAYYe8v0hr0luMTZdiRKeECTWJlBkWzBDfzMXLF6OmL
	 z7bfBVCeYmsLIW84/Blzn0ZvwI3XtdAw8l+kS+pGtUc0aLeB0nSbLv1Hh75Q9Rf9rrH6i
	 Bjl6IdkeaNAc2JWWm7MOYFsY3IZhjztMuzigaY2aGF4nvNfok0lNw+bv1rH0GZ+LEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tNOFE1kO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48526606A31D;
	Thu, 10 Dec 2026 15:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tNOFE1kO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EE61F0092B;
	Thu, 10 Dec 2026 15:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916779;
	bh=vGtx4oyhcRZgxRAJreyaP2x4c5wx4BOS9gZ+kHuACZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tNOFE1kOYXARCqDczv7mSl8idREYT+KcealO4EnRe236/BF4MdCbG68V1YCmMh0sH
	 +nLbYnGbph6gpc7pWsjmwQDwJg+m2FyIHekzFlWO8s6RwOeuadyhl/MT6o8roNSGXd
	 s8RORkCTkesnN7pRvucqcUa5tBQ++KdhghEViDYw=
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
Subject: [PATCH 6.6 496/502] usb: gadget: bdc: the resume callback is optional
Date: Thu, 10 Dec 2026 14:40:44 +0100
Message-ID: <20261210134036.267214186@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


