Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918042;
	b=F8DnFkatbsxcAXGDEKWcTOnhl1wzU/SGHjw3kkcTJZKtVwakMaRMpfk2Yyp1L0B6fIX3
	 4dlLPq4WPOALzQS1M015vIIOvTEC1jdgTX3YQnRFVgHh+/QMZtzC3upY/22kUVJXJJf6t
	 q++GDTkp7aMgKNrWCd4FDZXjRr5o/1+NVTwnSrhWdJ5X5ETa3Zr9j82EppCw1zkAEjyIg
	 cPukMz25CJzYwaKLBDIFowe1trhYyEej1rnJPziphO9vBFJjkdG2W2Mduicv5s2pQ3Nf9
	 LLAsvNOffj0an2PPAyjWL/27FPeI8fe1wmP/8wSxKcs/wbqeTzisKpgRZT+8EV1Xk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xUH1DjSZiLQGVcp5txgZqoEzVH6p7KzV5T+8boG76sE=;
	b=CP6DQOZaivxxogYnA5zaoVndKJtVto4KtPzn3T4NH80iT39g3KqYBUVtk3EEbtuxn2I3
	 tyxDR6IvuI7sh8h24k43XAb0CrwxNDt/oipSNOK9TpO+rBJmqkdhZXHmjW068Ad9eI1IV
	 cACSTYdh4NBPCryF5z03BXFDdTq6SLj9FsjDrj/RQcKl3AXU1GCW2c1RluILG61Rgk6S6
	 0Z+Sqqu+B2juWECSa1WNUhfGfoKG7CXYxOf+SgtoEGTifgn7Z1HiUMOY2PtYOM0jKIVEh
	 uI8XrtzaKiFaE7TGatqDNoHqKGZ21q1h3VM8mJV+ulXTstI0nt68u+TKs5BevZ0X5sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBTYcsSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576D6606A325;
	Thu, 10 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBTYcsSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B8F1F0092B;
	Thu, 10 Dec 2026 15:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918042;
	bh=xUH1DjSZiLQGVcp5txgZqoEzVH6p7KzV5T+8boG76sE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBTYcsSaXiyZGRzum5rhZxbG886ROSml7z7NiZTq4muGmhMUFZGRU6sM95iWiIim3
	 QCOBe7ZJ9I8ACrA7AGlI61DAA3CJm8mrNjJljTsHL8Z+zfG163C2xtfwpRwGe2hYX0
	 3QwB2zC3Hh4ON6nTdxsLCNbYQzklx5Fs3byt7Z6M=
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
Subject: [PATCH 6.1 437/443] usb: gadget: bdc: the resume callback is optional
Date: Thu, 10 Dec 2026 14:40:40 +0100
Message-ID: <20261210134031.693254898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


