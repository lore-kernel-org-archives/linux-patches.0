Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385657;
	b=mEsLQwNbeBMTKrp6ywNk/R33t1nom1o/dqkP8LmpFjngYY7A1WWPzMSglBh/H+BgglSG
	 gqMEoS3r0pVmDILaExYPsYoapwr088qPCcqZuLQ/pYtRNbSI5oQEeG30XCTY/hQf/WIJb
	 B4r3dolglPWCePgFao0iveCi2eWbUDOrKrMX877mbtSfNybSOOuGHt3T6d2TanZNDKA8p
	 0n/JoOflLbz+FDPV9m6PT3izCa4iypqCl5f70ib8sODhvyLIroNvO/ldYtuSzXzNgdFDz
	 IU08whIvldFPw4g4i+UpdGbL/c8ww5KbYCDQ3+85r2qypT6y4U4Aon1YEu2BXCfRTww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5pHmrpBxVBOcw5heaYkWHGROQ4RqFl4YsL9hRgMRyfg=;
	b=frb3UmK6RbJmAcLXxu4yjzL1shGA/KSvwThX0YIvtIZiAEWmo49sUF9w9y7PADLeGKu/
	 vgeokPzRgZ1pK/qLZcKibkKLvM3M7r2sU3bE5M3SDtGZRPtMyiNLYHppBJW5w8M+Tl5ne
	 WmLWFtl7I553VOl+g54nqEvzng3uNggkGvn3tDxY92eSSpr5De7y7YVeG87h2b0qw9VUb
	 XH72RVg6oA14Apg5jmigTbXN6jT/UBSyqcZ+lezbN0eVaw/pV9NUsojRe5pmfptL6w21S
	 Z2qM83XLIAQBCKX+upMdyq9rgKQQ4/YOLXuKvJuTL6/wwyz2nXANRsZfcii5s/CXrzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=je4rMrdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CB3606A322;
	Fri,  4 Dec 2026 12:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=je4rMrdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFB31F00931;
	Fri,  4 Dec 2026 12:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385656;
	bh=5pHmrpBxVBOcw5heaYkWHGROQ4RqFl4YsL9hRgMRyfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=je4rMrdN2imVPk7AsJpEDqfqeFVKnRZ/zRK4hmX7cP1KelqOUa/xRSOxScV5ZXdkU
	 9RtTBQvosnkDA04XvuX4tuOf0ZQhbcEXwRNIPFDLTsqPUM8vEGkHSm3KaQZd8Yc0dg
	 o8BJg3hOQ/dDrEQ+TOXnEzIWh5n9SXfvUcl/4wps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 0640/1167] USB: serial: garmin_gps: fix deadlock on reset request
Date: Fri,  4 Dec 2026 19:01:07 +0900
Message-ID: <20261204100718.727705592@linuxfoundation.org>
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
 
 


