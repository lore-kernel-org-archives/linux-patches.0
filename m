Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435549;
	b=gCruKlzQcagYJO6/m6VEFF17GlS7fonVwMXxjo4oSWdvk7odwbVt2+rEh3VOrNi9Q55f
	 vumocVe7PTilaNrGrUv8GLLeyRAv1KLpUoSRD2ORVultoRodw5fS4bh6UzT1UUJYFMHrb
	 ukQKfx+03wPoeiqwZszoABTqnKtdCtIE2EpHYWKEebxt5icgyBNnGonOlCnYppmKB2gNk
	 PLwJnWJ68MAHDiWaWktEajMC0/y/pf4a904MB9TNQyBWqTPxVfsHwuhVZy42vUV1nfwmj
	 vHYJLXiBAYlQvKLogt/OZQk5qCUBlkgQvVcfDAuAI5gG6Cnmn9/OeJpscXIMbmEf9SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Try3d+ZmviNaE0e4Gzhec1izgMPryG4g+AI5SEp58I=;
	b=wIdfh4+UHjv0EKZDDtDbHx31QDJEDOpYjZO4NBAE4SDLRyR6ZXvlXOul2zcS56SsgdZZ
	 D3JNE5DjxPiwZDV4BjNfLPhVCm9T2E56GvzB5MrALcSQsPBU+FrutffTydtphnNxkcF7P
	 BN2fc/F1AOL2tr7uHpBk1hxJfAzurxjlIUV+AA3pcKO9mXumec49WUrLRbG7LsVqqVNhd
	 v7sZjnQf6Esc6jC0LcKETABtQCRdQhCt4J8XpOUvEmGsx4VlHN4YrRoI0hWyQQ32MJDuZ
	 IoKB+uVEE05bIDpxgyxVy71LNMc3gzLUhhqi3OeH8Dfwt7CkL1JqmHYVb84MCtQiCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rGjRpvGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F48606A31D;
	Wed, 16 Dec 2026 15:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rGjRpvGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DE101F00936;
	Wed, 16 Dec 2026 15:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435548;
	bh=/Try3d+ZmviNaE0e4Gzhec1izgMPryG4g+AI5SEp58I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rGjRpvGNidMN8clYj/CG2raZERXUTb2/74qrdprVHMa3BDoQ+zKffZOV2IWgbSZJY
	 Xv0aYJwv3YnjptvGXtHjkT1xePxhrGbmnGf70wfksLV0qixpyF+CpxrlV4YOtjeL/R
	 Nkn4+y12xItlDc/zE4Dy46NAYWoMGP660GPblSRY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haowen Tu <tuhaowen@uniontech.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 7.3 0701/1124] USB: serial: f81232: drain work on failed open
Date: Wed, 16 Dec 2026 15:47:22 +0100
Message-ID: <20261216145400.318413393@linuxfoundation.org>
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
@@ -695,6 +695,7 @@ static int f81232_tiocmset(struct tty_st
 
 static int f81232_open(struct tty_struct *tty, struct usb_serial_port *port)
 {
+	struct f81232_private *priv = usb_get_serial_port_data(port);
 	int result;
 
 	result = f81232_port_enable(port);
@@ -715,6 +716,8 @@ static int f81232_open(struct tty_struct
 	result = usb_serial_generic_open(tty, port);
 	if (result) {
 		usb_kill_urb(port->interrupt_in_urb);
+		flush_work(&priv->interrupt_work);
+		flush_work(&priv->lsr_work);
 		return result;
 	}
 


