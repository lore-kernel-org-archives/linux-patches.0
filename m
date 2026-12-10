Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911577;
	b=sVwGhixaFuCjqhJ7HQyimcWp+MuX3zMd3Y+GEnrHLO1yFGtDmqoNZY69PPyU1iuiRBUF
	 awcnSExuohpH2qyD4EEfnxUCot1RVChhKVHuYCJfv9z0k36D8eeZ36uZ69MgrPvnfgyAy
	 dIbuu9Jqbwq3/XO5x+jRoTSGPOyXLZgRS+Z5RAoPSXuU3ZwLP46XZwH5zP9xoJRnd5Udb
	 VXvnHKSFALPSTro7CJ82R8MOZhsMpONYWFy0lbs68zST0Z3CeCwwzqBeGoBOfmRG2Q+kH
	 dOAT7O3ySxGo4GprH3G7lVxdpOMzprwkfaS8eqjnF+AJwHBwyrhDBtNipdihq/41DXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OkYMgBOuSBUvdY6W54fuIAIHBlgSGMSHvJfAhnkSYvY=;
	b=ExrqMag4Zfq0vLYbzmkeVzzgF4IQNfabt9pKvbTVL5zSR68ZEgfEnQJQzoAzF1YT2Pwy
	 Zu5M/vEXT/5T+ui7+gDjH/KFTQJHO5/oq/nD6RuB6RxpRP0ppH5iMg/AplZwrDFmKMI1U
	 KCXS4Xaswsk9MSQYffkTgRRrCcAVW/z0FJ1VfaMkA6/F1v4csiuVjlcC0qVSbB9EhAGir
	 ytBNMehkVE9UhfnW4PpbirFwhykzIUHcpdfSQCXKlM/xGcOhfyI6duArfW5nTFv6+kDV0
	 aM3sK0deAmAdBnHjZa7IjygncwDiaYVwrWlpgnsbu9CdnlYuL8nPrae5YUauiLrLn0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7wJXENp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9471606A32E;
	Thu, 10 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7wJXENp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA6F1F00936;
	Thu, 10 Dec 2026 14:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911576;
	bh=OkYMgBOuSBUvdY6W54fuIAIHBlgSGMSHvJfAhnkSYvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N7wJXENpq1fkAN8IgMRyymBvy+elQ0eKhHvcAErKXjRf4qzo8x3mLAD0C92MAt1kg
	 PgvNWONr9jr+JymPsptD2ok1Zl7fH+l9EA+BK2MCQWlvFQxShkozbJdp0HCHwBOk7a
	 OiH3Xcy0aukL+QCZLLnTdImklaNTEJO61H/wSAnY=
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
Subject: [PATCH 7.3 497/509] usb: gadget: bdc: the resume callback is optional
Date: Thu, 10 Dec 2026 14:40:44 +0100
Message-ID: <20261210134036.529482360@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


