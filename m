Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441707;
	b=CU+gXTtWLlE43fLkBY6w5kiAhskBo0SyuPRld5y3R9LMGIG+YVseorzIUGjya2GAaN0p
	 /wrKbCx3Zmn+lCW6kepAgMp3fJ9QwRJ/3JgDE/R9U8Ljke+YRYtuqSuWHGX/ahcvkL9Hx
	 hSVPR0C5o/gMY8KEwahqNNpNmom84MLVa14dNDEa5gDe640aJNydrguHzYAiNzjVxQCiA
	 YeLWl5k6yRJ4vydX+LfEIlScWD40Xb3B/hbK/l3l1ucvdW9JxfwWKBL1lLTaEWZzgS/oO
	 bWAea2QUhyFFmX9NXADfLCACk70qhbcEYK4+3BB7LdpzDGC7+iRz1jyBJ2xAaptQdxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fXdRWeEwRa5qnQbNgAf8IzxJZOPd6QvY0IGsSmGqQH4=;
	b=JRp+zXeP0DWdXg/FuPDeREWP7byHsb6h0m93Fe0hE7/DP/bUyJ/F4guidJ3Mp7eHTiwV
	 QKTrwTbUTMXzKFiQrTd8t2DdeV/Waj08tF6Zk45/LQA0P3iEZpTduhCVrZfVlgjrfClh0
	 /MO1gfnVPnvRNLpjfyi/LPBkmceDhKVJef28LFRTAD/on8mRPcElvOnKmz+xUU1w5x2PJ
	 dStiWX6rObCYR0K1BOW3gMZcVEZA6rCSoKmkPyPJbhHAlDW0+YyxFvu/TwJu/48qZkOEN
	 rXzoYboL/iL3wgVP2JlL7DS95Y90ax4tztPDB0fowZ240VAAdlLzQN31qCbjE5mGkRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U7TRopvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22B1606A31D;
	Wed, 16 Dec 2026 17:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U7TRopvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54BDE1F00936;
	Wed, 16 Dec 2026 17:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441706;
	bh=fXdRWeEwRa5qnQbNgAf8IzxJZOPd6QvY0IGsSmGqQH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U7TRopvDiV+3Jjvy1hYG+3qOcOMUsP7Prm9+VcrQk/1OkISwcBqzBpgSwXB8o9kDe
	 SYDXxqplyeiuYaWaioVm319W9VKGcvRRLe9LXsxVCLK1R/9HGyeT3baBuG3TnSeTQe
	 wq1YtBDkmUteuO3nH++mpB7K02Quz9PoQRoS3dgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haowen Tu <tuhaowen@uniontech.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.12 521/747] USB: serial: f81232: drain work on failed open
Date: Wed, 16 Dec 2026 15:49:51 +0100
Message-ID: <20261216145319.935689277@linuxfoundation.org>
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
 


