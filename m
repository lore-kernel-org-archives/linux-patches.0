Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388581;
	b=inhD0X+u+3g6qa3XE3ARWOerj3pZgup/TdIZTa5uKB2myTEa6MOiFGw/SmPicNMDowAm
	 fbqBMVKZRo3h8Bp6JfhqrDclpDdhSmreWon1YvWipgZLtIK/5gE6/zno1L0lX85yDS8co
	 PQfJlSroqhBX3cF5Q4mGV+g80bfUee8f66qgboUhgTwxIUTP++FY5Ky4PQbhDN5yRvnbY
	 REDhJc3mLiuRZVUp5AdJNJ3RvvEa4CIYiXL0E3IEkMTVPdAWBUOWyFIw8o/hU7KIXkfY5
	 ku+fhdop1gJiSL0c8VKzL08xKp7Ybmzoc8B/G04I4QiUWtKgK1+oKVMdE56Ngi6GQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fCl7IkktLIQwmlR4nnPiww236MK4Pwj1bb02s96WXeU=;
	b=xdbyGvIt5xlNjFkcrnAUnIy25+yzmVuiydYb4bKz+cdS7AOKk/P6s5gAP+rpGioar3iF
	 7f6I144gmxtZfcEyEn3/8s7qQ/UBDN3FLmYqTnfdb7jgWP382JU0OGmLnGa0dFtXVolBf
	 trCRK2MFt05SDe4tPiexx0ifMyUwDf1G+fM2OhdlirsSH9EO+KgkhRLi41sWXauuXBVFi
	 tI3wpiwLfxNHxronegHobB4NeFMN8iLKovwMltBJg2xkzX21t66dVQmdHcnry9JvHHdyc
	 Pz4irUk7VeZLkX9sSRTErnC8EYosBdW0AxLxOdt8tN7MNh61jfuB98vr1IJUF80IJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2BkkGAup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C50606A33F;
	Fri,  4 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2BkkGAup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F2E1F00933;
	Fri,  4 Dec 2026 12:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388581;
	bh=fCl7IkktLIQwmlR4nnPiww236MK4Pwj1bb02s96WXeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2BkkGAupinVJkT2LDxJ4qxwwNvhggqEnxA6bLI/Zr9Fq8gPLLNbXvfCU6xeIHoEHq
	 qmj38o9krWVUGPUrbrxn8KoEXkSFIL0+mU9j6T6LAGKYeQDP57trAw9GKPYKlRXRIF
	 SrWoqNTJWLzcPFH9vlG1zJBGMLWZum2H9qRYUP8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 0623/1059] USB: serial: io_edgeport: fix potential fifo corruption
Date: Fri,  4 Dec 2026 19:02:34 +0900
Message-ID: <20261204100700.240216940@linuxfoundation.org>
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

commit 270f76c3b88c9cc3d6ca58c5c0c0f34c2373b27c upstream.

The device buffer size is determined during open() and the driver
allocates a TX FIFO of corresponding size.

Add the missing sanity check to prevent memory corruption in case a
malicious device sends a second open response with a different buffer
size.

This issue was flagged by Sashiko when reviewing a related fix.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/patchset/20260714101316.823942-1-shpark061104%40gmail.com?part=1
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/io_edgeport.c |   15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

--- a/drivers/usb/serial/io_edgeport.c
+++ b/drivers/usb/serial/io_edgeport.c
@@ -877,13 +877,17 @@ static int edge_open(struct tty_struct *
 	}
 
 	/* initialize our port settings */
+	spin_lock_irq(&edge_port->ep_lock);
 	edge_port->txCredits = 0;	/* Can't send any data yet */
+	edge_port->maxTxCredits = 0;
+	edge_port->openPending = true;
+	spin_unlock_irq(&edge_port->ep_lock);
+
 	/* Must always set this bit to enable ints! */
 	edge_port->shadowMCR = MCR_MASTER_IE;
 	edge_port->chaseResponsePending = false;
 
 	/* send a open port command */
-	edge_port->openPending = true;
 	response = send_iosp_ext_cmd(edge_port, IOSP_CMD_OPEN_PORT, 0);
 	if (response < 0) {
 		dev_err(dev, "%s - error sending open port command\n", __func__);
@@ -1736,6 +1740,7 @@ static void process_rcvd_status(struct e
 	struct edgeport_port *edge_port;
 	struct device *dev;
 	__u8 code = edge_serial->rxStatusCode;
+	unsigned long flags;
 
 	/* switch the port pointer to the one being currently talked about */
 	if (edge_serial->rxPort >= edge_serial->serial->num_ports)
@@ -1779,6 +1784,12 @@ static void process_rcvd_status(struct e
 	}
 
 	if (code == IOSP_STATUS_OPEN_RSP) {
+		spin_lock_irqsave(&edge_port->ep_lock, flags);
+		/* reject stray open responses to avoid FIFO corruption */
+		if (!edge_port->openPending) {
+			spin_unlock_irqrestore(&edge_port->ep_lock, flags);
+			return;
+		}
 		edge_port->txCredits = GET_TX_BUFFER_SIZE(byte3);
 		edge_port->maxTxCredits = edge_port->txCredits;
 		dev_dbg(dev, "%s - Port %u Open Response Initial MSR = %02x TxBufferSize = %d\n",
@@ -1787,6 +1798,8 @@ static void process_rcvd_status(struct e
 
 		/* we have completed the open */
 		edge_port->openPending = false;
+		spin_unlock_irqrestore(&edge_port->ep_lock, flags);
+
 		wake_up(&edge_port->wait_open);
 		return;
 	}


