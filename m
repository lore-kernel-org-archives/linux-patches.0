Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441824;
	b=HswF88fhGfT7X4t1IGsti39y54wMDph603QH50Tr5GRuK98vrGHqrSkvpteWiIj2ZOVx
	 lDvuJ+OnwOxigP9xbd5OBJ53zqtOW78RS8LBb5KiM3QjvhEuLyiB4NM2nWo3bZTWJ3qUs
	 +8kWIjWmryG5JWRkzdl7MywkdL+L8lQT/dQ3ipuzV2hY87C7078xcUzV4+GQ30Or8VNs7
	 HsygI6JwfbMy6GZHnMRV0psOgq09lydwjqvZVQyQkwu3z6DSGjjb24Cq4K7Hl1MJznSu7
	 wRTGj8j6nyYMATLnN6ScuS1AjLuPFowRS3s+FsTWiJi2WAdzyKUyYbo4EHIowXRpwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qmn/HYB0Rh3/y9wwR2UDS/YpdnkPaIFOJuiRqEG34zE=;
	b=guA9661pxxO9rD/a2zY89EinHH+Jo600Y2zibkbb1yY5C/ODja6BWTLPebm/4aIlYEdz
	 P6SM6+1wCKnQb49X+kdSyPhj6KwdZfyDmBYkU1t6QklbFo5Ti8i3UlaGDWLFmjW2IFfzd
	 d+7e2dwv9JC87qXzqMU4g8/YCkN6qL9Md63pKmkinxI5fwIqC7XMEONOrhz9uoVuvp2UR
	 r2Fbr09EeLYi8yDFpqTTZPDSseyyZs4WVb6Ep7YHzKc+aDlOeE6bA1ptdzzNQUa/LzMeF
	 wIkdE4cSSWgYDf2MGW67kxGVR6fy67VrS6Jci5buWc/E5mmc5NCktj7lbXj4GntkYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hYnS1g8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F94606A31D;
	Wed, 16 Dec 2026 17:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hYnS1g8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7F01F01562;
	Wed, 16 Dec 2026 17:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441823;
	bh=Qmn/HYB0Rh3/y9wwR2UDS/YpdnkPaIFOJuiRqEG34zE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYnS1g8qSR5YwlldO2OAVzQuTzeKhNXddhV4GW8qZnrAcMB9Pj8Tk4G3z/gdIRfQE
	 NPrnvGqhfI6+BvY0Y9LNjwp19Msxtc3tfR2nIcyI4vUWTuiPP8V6nkAC8UkI6MYuPy
	 Lio1CL/C7rJgo+BENWmtwSW5tg8cLGgY8J3Ci7Pw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 563/747] usb: gadget: f_ncm: do not notify from ncm_set_alt()
Date: Wed, 16 Dec 2026 15:50:33 +0100
Message-ID: <20261216145320.925375514@linuxfoundation.org>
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
 


