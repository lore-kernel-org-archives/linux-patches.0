Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388452;
	b=gCKrbO0lbVxN0mWfLs74nXriZH5woGwGrt9boDSyMd8qIELbnR5bXhz2wdKfmBzpiZIZ
	 G4+byXzH2Du8LShI+GYbCUm7fYFlhcDerUUgvogDFrb8+NetKooXMHAGEGnn8XUVN6W+H
	 vFtfiu6ViczmTFFWSrXBzKbUwGwji/QRaS/hsnAjmZa+dAd81OiC5FJzfBW1OFt2iD4bA
	 OS3iBCpuowspwAulQzv6L4F0s/rz0RLfKLFpN082lNvX5euDLFRQHq233EInuxRkllRYU
	 4aLP3ySwPP0qkFbCdmfLr+4QBbY21Eas8dRDlHp+cxhP8h6lrL0FTO4McYgA90BRA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DhuQYToqs38ZiQF4d2GUsfHOCYipEnNGQmf+SNaYf+s=;
	b=SmpiHA/dA6m9ZcdH475/4gTmACXCKFwfiwaqB0RtMiss+vKnyv7a7iIvFdAfzf8Rij5J
	 xI4pMIhtMBg8GmVbA21xEojKGGvlZrHOIfrEJrz6nJZmIyDppW7X/3u9V7rr5332/0Son
	 m6mYmK1e4/34L2ujA1axhlqIQr4sXU2ZBb16XGw9lqqr5Sp6WscXEV8BUvQpQzEU2kdxh
	 tirh0oVEZVNnM8YIwSiOWCDIFQ4F27z0U1QZl3lLgiJMbGVSKKWab9V7xd3iF51uJwZMM
	 2jwjXnh+DRXr+BofPKDFJNDa02pItg5OzV0dSKO+XjEaTqV2uzLaCwo6Fo5jjqUF6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2jRFnBmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCBE606A32D;
	Fri,  4 Dec 2026 12:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2jRFnBmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF1C1F0092C;
	Fri,  4 Dec 2026 12:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388452;
	bh=DhuQYToqs38ZiQF4d2GUsfHOCYipEnNGQmf+SNaYf+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2jRFnBmVFeM+l7JBG49/E6nq7rFdf9YLN2bEp4E8t0f2GBOx1MuYlsCbSiuTrePT4
	 qXsiq24UQ/Bfk7mWrMfpZKjfCBzm8v7NYteMbWr4ZL16c3JMsiLGoepWlNUc4TJ7Cs
	 Q9RIM+tr8IMu89eqwVZEIi9RtW+TTmIZksDzxrsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maksim Salau <maksim.salau@gmail.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 0618/1059] USB: serial: upd78f0730: fix NULL-deref on hangup
Date: Fri,  4 Dec 2026 19:02:29 +0900
Message-ID: <20261204100700.117919451@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Johan Hovold <johan@kernel.org>

commit 0e0b1fcfb80c0490bda7f7eb633ebb5e431c2e16 upstream.

The port tty pointer is cleared on hangup before deasserting the modem
control signals and should not be used in the dtr_rts() callback.

Factor out a new upd78f0730_port_tiocmset() helper that can be used in
upd78f0730_dtr_rts() to avoid dereferencing a NULL-pointer on hangup
(e.g. on disconnect).

This issue was flagged by an LLM.

Fixes: ea534e0b4047 ("USB: serial: add uPD78F0730 USB to Serial Adaptor Driver")
Cc: stable@vger.kernel.org	# 4.11
Cc: Maksim Salau <maksim.salau@gmail.com>
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/upd78f0730.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/drivers/usb/serial/upd78f0730.c
+++ b/drivers/usb/serial/upd78f0730.c
@@ -201,10 +201,9 @@ static int upd78f0730_tiocmget(struct tt
 	return res;
 }
 
-static int upd78f0730_tiocmset(struct tty_struct *tty,
+static int upd78f0730_port_tiocmset(struct usb_serial_port *port,
 			unsigned int set, unsigned int clear)
 {
-	struct usb_serial_port *port = tty->driver_data;
 	struct upd78f0730_port_private *private;
 	struct upd78f0730_set_dtr_rts request;
 	struct device *dev = &port->dev;
@@ -238,6 +237,13 @@ static int upd78f0730_tiocmset(struct tt
 	return res;
 }
 
+static int upd78f0730_tiocmset(struct tty_struct *tty, unsigned int set, unsigned int clear)
+{
+	struct usb_serial_port *port = tty->driver_data;
+
+	return upd78f0730_port_tiocmset(port, set, clear);
+}
+
 static int upd78f0730_break_ctl(struct tty_struct *tty, int break_state)
 {
 	struct upd78f0730_port_private *private;
@@ -267,7 +273,6 @@ static int upd78f0730_break_ctl(struct t
 
 static void upd78f0730_dtr_rts(struct usb_serial_port *port, int on)
 {
-	struct tty_struct *tty = port->port.tty;
 	unsigned int set = 0;
 	unsigned int clear = 0;
 
@@ -276,7 +281,7 @@ static void upd78f0730_dtr_rts(struct us
 	else
 		clear = TIOCM_DTR | TIOCM_RTS;
 
-	upd78f0730_tiocmset(tty, set, clear);
+	upd78f0730_port_tiocmset(port, set, clear);
 }
 
 static speed_t upd78f0730_get_baud_rate(struct tty_struct *tty)


