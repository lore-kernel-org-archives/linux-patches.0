Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435576;
	b=E06MrQlA3wyjP9GhlLhbvCPQMWLZGnre9U9gDOKvfWSkfyKPkvguOdUmPhJMXmMXZNUT
	 UKIE54RPsaUAW1+pHdLeh2TgIItv7tGfpIQ3ga1AbRamHqM9FgtQZVT8XCdcMxgGcA340
	 zEEI7Zalhm6K5QFUM9Iw9XRFA7W2dVlJHmfSKJLEUU0mt0TufXZEERShcAToCa9yzsoHb
	 Xq5iopAgxVCtEAIU6d9DJhDO7BUmgHUSA1IoSvI1g7BFGE/X7bp1H9n+uzCYEe8Ec4voN
	 hb0EYC4v9TpTjxM8VOGO8ZiiqvasLoRzbkowFeeNMUZK8YO7qNI7h9n0ZvtW/rgNwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fNgW3grdsVIhiMXipdR5HK4dTLLviuUR05RMPZTZAiA=;
	b=0c6GXKVk1vhEifBrWVIfuoD8oIMePt97qs+kg0aPjDnN3MHRIgRV8yMjD35FaV0f2wZv
	 jJzXBrt16a0Ciyo0piNBG1Qza/6lSsa6iXq1Qtbq5Fys+zAeOJrPoYWrvjEnXeVu2Mhqb
	 m5nH4A6UREu7j1ZVIXFLwxOkQnAloUyB/G7ZNezpJLpw4p6wFSOy52Gy533KsRDcHVfKX
	 N+C7V5J8MEmOcjCYRdJPy1XePChkxvdF7ow+nnsZ7nI5igvo+1eNjPjXzGd3mGT34dqky
	 VIozYXfr6jj9hEEeBrqQEYK9FDQXHMo+tqFWEtjzpketEi0T5KWUJhQG9agI0+cFRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QY2wPrTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987BD606A32C;
	Wed, 16 Dec 2026 15:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QY2wPrTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE23E1F00936;
	Wed, 16 Dec 2026 15:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435576;
	bh=fNgW3grdsVIhiMXipdR5HK4dTLLviuUR05RMPZTZAiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QY2wPrTbeqvB4kfDEQGq8+AOwlsEq1d1rjpKJp5YIRKh/DLZmuYYREtSSvX47Z2Hr
	 UfRGL8pbitihzAbsVSycKs1j4kffqsQxRfK/C4wp2Y8tbpCg4eeGdO9bIV2OmCs1Am
	 afQaEqzTX1es40q+LHyXUkWf7/pFdSy96ugk3HqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 7.3 0750/1124] usb: gadget: f_ncm: do not notify from ncm_set_alt()
Date: Wed, 16 Dec 2026 15:48:11 +0100
Message-ID: <20261216145401.578873967@linuxfoundation.org>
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
@@ -921,10 +921,6 @@ static int ncm_set_alt(struct usb_functi
 				return PTR_ERR(net);
 			ncm->netdev = net;
 		}
-
-		spin_lock(&ncm->lock);
-		ncm_notify(ncm);
-		spin_unlock(&ncm->lock);
 	} else
 		goto fail;
 


