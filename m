Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441866;
	b=MtN3j1Nj0b/4AAy2/p0Mg0Q+JPvasq15buZ5FsZ83fYisTi5Dx1N9xesV0AtRtxJK6Q5
	 eKAAfvHoHDEM23J91g6O2sa0Mb/NhFiAzD3mVbl23BWyRkQwWnL1qke4fgkuttDZih6Zg
	 s8pOmavXlndRgsJ13L1EdlNUtWdR2DA41qiEwZlse7YgLXZlz55p9c5/bPTzpwm1kct41
	 DObv+EbapSFMqAN9MGCVZRaoBuoTRJ5wb3VGrgPCh21dE/l9d2Jmg0lcQeP0BM5+oqnAr
	 FUPf3Sh9OwLlVLkg1sIUrwVeRwd1eKpq1vuwHD0aWpgqeWL+bdGNR445V/2e13A2hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfiRJl/5WkisYcSudOS8M8vV27IpxwCbweD0lkMBUHg=;
	b=0QptejBDovQPn2stSlw456Aa+aoncoQlxMfZ24nu29ua1ttO1Kaf1yJaai5qxljDTheJ
	 EeqBE4xggNURNgOEQ2Jmj6D2Khbp/TJNrrQ5i+tZyhWCMHeXpyk/XvrofJ4wfHYJqhz8V
	 4N2KrCSxesoCvZwd9kZkooyBH2UqWxh8ki0AMxed2KjA5bbPbRucsY/KOr+v3M4oy4sBt
	 LB1rEgHd+AX9NE29KsZx05JiS1+nT/Wblk3VjyEynKuPw96K+BuNRaAB18rUh9scDkqVc
	 1NVzj6MIQPtDJzCuWRrgX7niKfuw1rNceYOF3n4W5k44fVxKc4T+B6Qhgs9Nabu0p2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7PNZaoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6BD606A31D;
	Wed, 16 Dec 2026 17:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E7PNZaoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81ED61F01562;
	Wed, 16 Dec 2026 17:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441866;
	bh=jfiRJl/5WkisYcSudOS8M8vV27IpxwCbweD0lkMBUHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7PNZaoC+mCnu5Owb3pbq2s+BoXmW0m7SdiIll90hc/W4gMQLsnk4gtxBKhFDvpQ4
	 q4FHf08zAyl16OzXubYPoZ3fzRIpgcBX9WmvUNZ2NmI/rhXOF2j0VLkjjkbpaCSGZJ
	 fhGWHSn9CxwlEBtEA/1ZIuEryWfXlC5UQYRwkNhQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 550/747] usb: gadget: f_ecm: do not notify from ecm_set_alt()
Date: Wed, 16 Dec 2026 15:50:20 +0100
Message-ID: <20261216145320.613092720@linuxfoundation.org>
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

commit dd6b7ab9efa052ee67feb660c98e0c5e9545cfbc upstream.

ecm_set_alt() calls ecm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, the device never enters L1.

For altsetting 1 the call is not needed: gether_connect() already
calls ecm_open() or ecm_close(), and both notify. The extra call only
restarts the sequence while the first notification is in flight, so
the host gets two connection notifications before the speed one. The
removed comment calls this a minor disagreement with the ECM spec.

Remove the call and the comment.

Fixes: da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
Cc: stable <stable@kernel.org>
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-2-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ecm.c |    8 --------
 1 file changed, 8 deletions(-)

--- a/drivers/usb/gadget/function/f_ecm.c
+++ b/drivers/usb/gadget/function/f_ecm.c
@@ -581,14 +581,6 @@ static int ecm_set_alt(struct usb_functi
 			if (IS_ERR(net))
 				return PTR_ERR(net);
 		}
-
-		/* NOTE this can be a minor disagreement with the ECM spec,
-		 * which says speed notifications will "always" follow
-		 * connection notifications.  But we allow one connect to
-		 * follow another (if the first is in flight), and instead
-		 * just guarantee that a speed notification is always sent.
-		 */
-		ecm_notify(ecm);
 	} else
 		goto fail;
 


