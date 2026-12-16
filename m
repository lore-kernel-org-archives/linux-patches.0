Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443652;
	b=AOgE7XOJAcMCPfSdhwAp68ZvSonfdHOCLBu3M0BNFNvyR3vY7GILz3yFDaUpPnEX3FCN
	 f5QRR40ZUaaG3K7ClgNc6jgGSP44EfK8cr9InFTO9Pmxc/lYijNwH5Jfan1unFOkegiWV
	 4qIFZ772swbkdOj0pdE2rw5rJtDtvdCMypYemOSTq0++xclwMML8lPZk6WCDbdBRBtEs4
	 bBpXG8kCTfYjt5MTIGrLHlCBi5ZsI4q7T0KV7xndtRWGXr5aaJqkpPX/fL+AqefZSJgF2
	 ReA+6FlNmHDU4FJjydYm6lWtcJMN0KgOhXID+dkQtYmaDal8r9uwLKWth3DHyfactOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=douT9+b86d7mrJt52awkhzpw5R7sJJgfb59m/El7rxo=;
	b=YqTzYg7n33ACMPjKf8m88CHIg+FiJpo4KzVsYUwV/3GY37slFIZDlE4E5106tW8Z/FLa
	 jm2dsK+jTXjABK2xiVIqZ/QDG0rXZtjBXA/gfZlAZIT4tjFnGP6KDmJPg7UHPlZzrHo5k
	 2KkQiWR4vRWYQ5ZCUCKM2mU903dYyJarMwMeZzLG8pEvKq1xQd41+bPJCR6sfnxz4dlH4
	 aAhbliky1ZfZ1th8DDCs07ynELISAIIxIbuYvdTtvQV7e7nkFVXMjK8gSv0ETwgF+tGXC
	 5tlTSphwLNTMJfK4/Z/+1Cq6W/TFyyTbbx7J2ljT/QlE3CepQdMfWYKofIUgVvYRrQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDWftGT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0144B606A320;
	Wed, 16 Dec 2026 17:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDWftGT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540081F01562;
	Wed, 16 Dec 2026 17:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443651;
	bh=douT9+b86d7mrJt52awkhzpw5R7sJJgfb59m/El7rxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nDWftGT3Tum4Nl6ObU03RPjWcDxUvTR/DD08Bjcxrn9ll9Bim67ctzavGtvHh4Exr
	 jzPSbsrAQudd0vE2laneoEJYg1yVWBIzCG3ekngOrISOt705U62tT16I7xMB4V+TdS
	 fXPt/Cl6PkQnM0bsdS9koKEKHn9f6lhf5vTL/SQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haowen Tu <tuhaowen@uniontech.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 445/631] USB: serial: f81232: drain work on failed open
Date: Wed, 16 Dec 2026 15:50:21 +0100
Message-ID: <20261216145305.839229232@linuxfoundation.org>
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

From: Haowen Tu <tuhaowen@uniontech.com>

commit d091d9a05f78af9332785f1767467a0a88d24233 upstream.

The interrupt URB is submitted before usb_serial_generic_open() starts
the bulk read URBs. A modem-status notification can therefore queue
interrupt_work before a bulk read submission fails. A bulk read that
completes before a later submission fails can also queue lsr_work.

The error path kills the interrupt URB but does not drain either work
item. The tty port is not initialized after a failed open, so the close
callback, which normally flushes this work, is not called. If the device
is then disconnected, the work can outlive the port private data it uses.

Flush both work items after killing the interrupt URB. The generic open
error path has already killed any submitted bulk read URBs, so neither
source can queue more work at this point.

Fixes: 87fe5adcd8de ("USB: f81232: implement read IIR/MSR with endpoint")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
Cc: stable@vger.kernel.org	# 4.1
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/f81232.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/serial/f81232.c
+++ b/drivers/usb/serial/f81232.c
@@ -698,6 +698,7 @@ static int f81232_tiocmset(struct tty_st
 
 static int f81232_open(struct tty_struct *tty, struct usb_serial_port *port)
 {
+	struct f81232_private *priv = usb_get_serial_port_data(port);
 	int result;
 
 	result = f81232_port_enable(port);
@@ -718,6 +719,8 @@ static int f81232_open(struct tty_struct
 	result = usb_serial_generic_open(tty, port);
 	if (result) {
 		usb_kill_urb(port->interrupt_in_urb);
+		flush_work(&priv->interrupt_work);
+		flush_work(&priv->lsr_work);
 		return result;
 	}
 


