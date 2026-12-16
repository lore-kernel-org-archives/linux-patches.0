Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443707;
	b=gEdzB/qOfDOTiXdkZmDRzJ9uxwGmN4GrDUHl3hJrMvADanxiogrq2ecL0u+pzu5jFsxl
	 zC139ZRuRolQTUuGcAC+G455wsIELRwCkmEVC0X8HXrJWnN7RFarVjU2F981Hh3hfeWDP
	 T8PY/lVP6S9/c9uruTQrSM0dZJ4xxGugXXJiaM234jzyylGJwqVt6UGU+RNqB3PRZcbS7
	 Ykej1HdQq+06HxDaV5Plloa/hK0/rlkFByld2Mp1/QhogM2xxgDZffSd7dkzcC1KBDlwk
	 m781kKHRFiqvLh6jCT9lsCmgD5eFoLm8B7eVXYJF3GWQYXicic1z64YoK3/llZcyzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kICOHeYUX5OmO48Tca8h0TdekG3qn5ZpSYtrSTQThw4=;
	b=fUqR3IlittfUwucR5Vhj5qHnbgnSwRplSQX0KWXsRfc0sowqGaQFQeWKT5UKZx8e2jCT
	 O62pQ0PgKVTzlSdGe8PN8jiR5MaYo6115jQD7MBSsO1U9ZFaSki4Ygt2TqLQdtF0X4QZp
	 x1tz5oKth4D/f5pRo2OxCSPli1nSjg9W4ev3BN1GBE5tnoJuc0kkf0uv7z4tTV4Aa2CHK
	 k6jIkwiL/3hS2ugqMLwG1vtFd8Q294ql6KkPsvxXg4SbuWJOYh45dPJA0FbaZyXySOC/H
	 61Am1Ewg/ZPtS6DdnwRSZYILSXvOUwFS3qkxwjEtrQp/waNuUYFiPxQrRrZoPL2/lKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iu1d/44g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E2C606A31D;
	Wed, 16 Dec 2026 17:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iu1d/44g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1504A1F00936;
	Wed, 16 Dec 2026 17:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443707;
	bh=kICOHeYUX5OmO48Tca8h0TdekG3qn5ZpSYtrSTQThw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iu1d/44gdPgByHvaMkJFiBtt/fh9upkf8FHhPVrBLDE8mQw1mvruBPuwowCNyfm49
	 +kdbm9sttYhMtE0oBWsuS+bhTeoNFL+DnCIHyqMNj8DYjh00SM+SgOW6i8ua086YCN
	 q59K2g+rUmoRi5GvxfXyPahV73iLvbmAAGBohiD4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.6 481/631] usb: gadget: f_ncm: do not notify from ncm_set_alt()
Date: Wed, 16 Dec 2026 15:50:57 +0100
Message-ID: <20261216145306.863415221@linuxfoundation.org>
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

From: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>

commit 597d3babb58720a2fe231138f33808e3aae6597f upstream.

ncm_set_alt() calls ncm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, like the USB-IF test tool, the
device never enters L1 and the LPM L1 test fails.

The CDC NCM spec (version 1.1, section 9.2) [1] asks for the
notifications only when the host selects altsetting 1. There the call
is not needed: gether_connect() already calls ncm_open() or
ncm_close(), and both notify. The extra call only restarts the
sequence while the first notification is in flight, so the host gets
two connection notifications before the speed one.

The old ether.c also notified only for altsetting 1, until commit
da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
moved the call out of that branch in f_ecm. f_ncm copied that
pattern.

Remove the call.

Fixes: 9f6ce4240a2b ("usb: gadget: f_ncm.c added")
Cc: stable <stable@kernel.org>
Link: https://www.usb.org/sites/default/files/NCM11.pdf # [1]
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-1-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ncm.c |    4 ----
 1 file changed, 4 deletions(-)

--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -911,10 +911,6 @@ static int ncm_set_alt(struct usb_functi
 				return PTR_ERR(net);
 			ncm->netdev = net;
 		}
-
-		spin_lock(&ncm->lock);
-		ncm_notify(ncm);
-		spin_unlock(&ncm->lock);
 	} else
 		goto fail;
 


