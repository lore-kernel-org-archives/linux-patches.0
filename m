Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388385;
	b=MuNuYxb0Tfo5Z9b8+ftpzGcHATxZj6svamRNXvrRpufe8/alwu4XPIVt1QrrfYevj3IS
	 0u/Un4ccPgdV/aYNjLiQHOxcpXntfoDRRDPb9O/AdQYfD/o9mp8RtDX+Vj781dW3yfxCn
	 nXO5Hu7qND/Z0ioa6YmzK40YKiUN2/MOaOQDKUfYQ1zHQSFLJYeDlo92SrhIACbcbW1Z7
	 RqnAfh/wpFdXPWZSZotLrVxnRRFPbE/6jZ4Plpl6w1uiPH9kKdKrftPfGDBW6XlwDw1P5
	 icS1B6lFSWW6mTY/E3l3IcCnRdKJNOU+IBhLgXFNnDjFJjpwqoGggAKnhQJiNFBHE/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R99ijylQGycG5v8dVksp5n7vn4hScztDO87rvDDSPyU=;
	b=RKWOStQOZaN/bMeXwhSeo90XW0sN4xCi6ZUTO6PSf/0cTVMT5ihr6Cnt3UrZWOuvhe5G
	 d+FoUX4r3ZBxqyPBw/qm6vnmHZnEM5KvdZ5JNSkmGw66kEqPhBFgznsM2Vwq+Fv5m1Hv6
	 NNw268C2x0HWKewKg+P2FTgjsKYk8S+iaLkKJBiPM2pedZBhk94RnogfLjqLcnRoEnWoi
	 quG6ix+9RF/0YMCKk+LlDKaCGX1b3p344lC7pmpg4mmYsAw4iFInqBZC73UZaST+XRWPk
	 NMCw/F1sG8EwQYNOlQJmW5HRe8euGyGLDdtfRx66t0RazMRrhtxJ3i491ETkd72pPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pAwu0TAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FAF606A322;
	Fri,  4 Dec 2026 12:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pAwu0TAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB101F000CE;
	Fri,  4 Dec 2026 12:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388384;
	bh=R99ijylQGycG5v8dVksp5n7vn4hScztDO87rvDDSPyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pAwu0TAeCoDBlC+GiXoOG/gsnQVmPJaA8CsctU13QhpdGy53iZzYtgnSW+lmaxv/D
	 sZfYyr9cmu42rgtZ9Bct1WRECOFsR6x0EhslTWLwNjdRWygcsPigxPWSdxGaC51vr/
	 LQTAyszvgd4HyT7dYbtVxjGbeHyGMm3zXyO3RCZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 0593/1059] USB: serial: garmin_gps: fix deadlock on reset request
Date: Fri,  4 Dec 2026 19:02:04 +0900
Message-ID: <20261204100659.502240428@linuxfoundation.org>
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

commit ab89a9dab02d9553eb0cc27fd3e4a4998acbc8e9 upstream.

The garmin_gps driver has a reset feature that is supposed to reset the
device when writing a private reset request packet. The reset is however
done synchronously from the write() callback (and without holding the
required device lock) which leads to a deadlock in the line discipline
when hanging up the port as part of disconnect.

Switch to using the asynchronous reset interface while dropping the
redundant and synchronous stopping of the interrupt urb (write()
callbacks are supposed to be atomic and USB core, USB serial core and
the driver itself will unlink and kill all URBs during disconnect).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Josef Bacik <josef@toxicpanda.com>
Link: https://lore.kernel.org/2026102733-prayer-drainer-56f3@gregkh
Cc: stable@vger.kernel.org
Reviewed-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/garmin_gps.c |   12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

--- a/drivers/usb/serial/garmin_gps.c
+++ b/drivers/usb/serial/garmin_gps.c
@@ -822,10 +822,9 @@ static void priv_status_resp(struct usb_
  * Garmin specific driver functions
  ******************************************************************************/
 
-static int process_resetdev_request(struct usb_serial_port *port)
+static void process_resetdev_request(struct usb_serial_port *port)
 {
 	unsigned long flags;
-	int status;
 	struct garmin_data *garmin_data_p = usb_get_serial_port_data(port);
 
 	spin_lock_irqsave(&garmin_data_p->lock, flags);
@@ -834,13 +833,8 @@ static int process_resetdev_request(stru
 	garmin_data_p->serial_num = 0;
 	spin_unlock_irqrestore(&garmin_data_p->lock, flags);
 
-	usb_kill_urb(port->interrupt_in_urb);
-	dev_dbg(&port->dev, "%s - usb_reset_device\n", __func__);
-	status = usb_reset_device(port->serial->dev);
-	if (status)
-		dev_dbg(&port->dev, "%s - usb_reset_device failed: %d\n",
-			__func__, status);
-	return status;
+	dev_dbg(&port->dev, "%s - usb_queue_reset_device\n", __func__);
+	usb_queue_reset_device(port->serial->interface);
 }
 
 


