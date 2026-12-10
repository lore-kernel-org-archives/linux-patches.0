Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913666;
	b=D8bF/Z8mvlFeaKgJY9CSgL5Vd1Kivd3kzHcQyXJ/WIIvcMSpPN5AhGd9ZNDufaA2EmBt
	 xsEvw2tJpSMZywx5WScMA34urq8hbSymLSlsjk25YziQ7g7WnkGN3UWHX5s+EO8up9Lcb
	 dKC46DzshO6wEF9YWkkJvIO4PluWuTlU2egoQwgILxAPjjIC+Ur48h0BtJfB8gjMVc2bL
	 g9jprew3ihrlCT5RRvK9EMx95oM5WP6UwsdXSJlH+24iuTHAQ4vhOZ5ILci3cEyeM0fyL
	 SM3zvfjfL7FOXsdpdLjSB8wwh8yWm82TmYiKxxXHTLFJXHM+3B7FaKpgt+34ULHvCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yc7orFMSM3+teqMIPUrS84rqFhmE+o7Jxo9j0ghLgjY=;
	b=XZnAkZJ56Cc9NRB3jeNrJM6OmHj0aWXkq6L/YFvmqWmk356aUcE0WqD2k1mzOsa89ddB
	 am16LH/Lr7GL13MjSnZH7UaR4GtnjIGgJlHWae/a6PbY9KMSgSlWOC+0KtUIdYdbgc8Eu
	 esWpOdNV9NMk+NfAL27KKG5Udt16E4lnsvpEJY9dbPwW5ppDdbMDMqKsqjZ5zcz8fWTir
	 fBPURB/wUPs7d4ZMuG2PdnDAidAVvmH9ZQUu3ySQ+KfzrKsBK0qlkzml6mwcM6GWJFNZo
	 ro5zqm72SDeledPaEaM1w7sTXo0+rXh+/pSmG1Xfjr1CFY1ie/oDkbUqqpgslinycCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j7aeXH7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00FC606A31A;
	Thu, 10 Dec 2026 14:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j7aeXH7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2ABE1F0092B;
	Thu, 10 Dec 2026 14:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913666;
	bh=Yc7orFMSM3+teqMIPUrS84rqFhmE+o7Jxo9j0ghLgjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j7aeXH7BCrIItQM8yXQ1U+HZ4WGumSx63o4F4sVOa4S9Xi41c7Lk0M4UF8voQ/Uc8
	 it/P9gCmNTVBfLw7z2z9HDTxswwyNoH/5aPf+GsxSWlcLiMkNUxo25na1xVZf/CYea
	 L2q9mbXiOfysbZjYnVeavbulVTulC+VJ+ufs72+A=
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
Subject: [PATCH 6.18 578/588] usb: gadget: bdc: the resume callback is optional
Date: Thu, 10 Dec 2026 14:40:50 +0100
Message-ID: <20261210134046.521099326@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


