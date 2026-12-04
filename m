Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385748;
	b=l+MEmIRTODwAV7QNDCZ+SJH5qUXWr/SDeTmtPw5T//zJzqovM5xJkLCa8gKX2UDSW3kP
	 2yuWwPlKGxzBJcbv6mwKIPJda2bXlHhRIcQFUfQaiLKippE9vbxzjTJIyvnoqZqoygARx
	 JKjaadyMThVMfm3CZaSoKFInLVXGHTW2hLtx3tsF0xFgLAaCnYz5lXHnWxAhn3+JLmkie
	 1dqzmhREnRVpZnxePR0p4H/3twzusPnZgr3u3hBV0ttFj5o0tRAAvnK1hhAEoQAdI9fI1
	 flzR2Wf+RUYtqncytI3K6+MhrP/M4IsrGZ411vZpFsAmuimSjdMTwRgHl5U0GyUe+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=miXXs5bJQP8Z4jJlQDcSavc4ydOt+tf9HiRiDwxyh1E=;
	b=ua5l20dtIYaOlWHTCg4G3FU0J91Khgyvt7gPf6kjbN/SXX2VXtR0V6sDwktYDxs5U0+B
	 2uo1mhiGVxu8XLUHiwjPMnBgGaqWezCLD1NSTA7Z/qr1BB1f9TMnlQGk3JzgiaWvVJTsS
	 8Vjz0YfyT3B4Tw5pr19WL3WGMYKGgRSM8J7vODAfThI/avKHDBOBa/Cj+NLwzOQ9IuS59
	 qrM3QMIjUcfJfaEN/xgwaWiA/hCrqfDteEQCbhe/VaVrEB2zNkdpQLdNLSz6mN1AgBkJz
	 8B+MmjowW6wam6RdXZNqe7yA4eAKGUNnLqauVZTaXdicsmENHunt/zGaDgiJh3hRcDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RxYbDtW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2553C606A330;
	Fri,  4 Dec 2026 12:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RxYbDtW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993FD1F000C2;
	Fri,  4 Dec 2026 12:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385748;
	bh=miXXs5bJQP8Z4jJlQDcSavc4ydOt+tf9HiRiDwxyh1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RxYbDtW00Eqc1uluDPZ+IR28xLDiD4wjRdjpq5MUG6svmJhqK4Z8LifTH9Zf35Q0y
	 xuo9UsECTA0/OcPp8vGeUBIZ9T7WbNc5y312xI9gFa1n+l85uKJFiQ2NSWYcLoOj+Q
	 vNA0G8CDJMPU1rjgAoEPDThDe8dhaWT+5VGBUo+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Dan Drown <dan-netdev@drown.org>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 0638/1167] USB: cdc-acm: fix NULL-deref on hangup
Date: Fri,  4 Dec 2026 19:01:05 +0900
Message-ID: <20261204100718.676758057@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Johan Hovold <johan@kernel.org>

commit bc9dd21ec61acd152d9e7c12cb07db37c63ad41a upstream.

Make sure to take a reference to the port tty when processing carrier
detect changes to avoid dereferencing a NULL pointer when the port is
being hung up.

Fixes: 3b563b901eef ("usb: cdc-acm: add PPS support")
Cc: stable <stable@kernel.org>
Cc: Dan Drown <dan-netdev@drown.org>
Signed-off-by: Johan Hovold <johan@kernel.org>
Link: https://patch.msgid.link/20261019123755.2008384-1-johan@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 489575d40bd1..666969ffd194 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -294,6 +294,7 @@ static void acm_process_notification(struct acm *acm, unsigned char *buf)
 	unsigned long flags;
 	struct usb_cdc_notification *dr = (struct usb_cdc_notification *)buf;
 	unsigned char *data = buf + sizeof(struct usb_cdc_notification);
+	struct tty_struct *tty;
 
 	switch (dr->bNotificationType) {
 	case USB_CDC_NOTIFY_NETWORK_CONNECTION:
@@ -320,12 +321,17 @@ static void acm_process_notification(struct acm *acm, unsigned char *buf)
 
 		difference = acm->ctrlin ^ newctrl;
 
-		if ((difference & USB_CDC_SERIAL_STATE_DCD) && acm->port.tty) {
-			struct tty_ldisc *ld = tty_ldisc_ref(acm->port.tty);
-			if (ld) {
-				if (ld->ops->dcd_change)
-					ld->ops->dcd_change(acm->port.tty, newctrl & USB_CDC_SERIAL_STATE_DCD);
-				tty_ldisc_deref(ld);
+		if (difference & USB_CDC_SERIAL_STATE_DCD) {
+			tty = tty_port_tty_get(&acm->port);
+			if (tty) {
+				struct tty_ldisc *ld = tty_ldisc_ref(tty);
+
+				if (ld) {
+					if (ld->ops->dcd_change)
+						ld->ops->dcd_change(tty, newctrl & USB_CDC_SERIAL_STATE_DCD);
+					tty_ldisc_deref(ld);
+				}
+				tty_kref_put(tty);
 			}
 		}
 
-- 
2.56.1



