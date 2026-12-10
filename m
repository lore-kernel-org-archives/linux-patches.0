Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910564;
	b=jdc+qtbWTR+vMZWN1jj9QaSZP+Wd2eoxMkjfyGMJbwjpvlFUIMPcKqDkhv4UtzLXmdkc
	 w6aQeLsrsHs0N03/LXKU0L/qAF7b0zACbSm9D9aBsk290g6Nb/mzliOJeScNGAVCHtDkm
	 eBQWdpXPyEF3voA8syz8DqStaUwyqq56U2R9yBWF9aLesCOJ/7iJ9JJVo2gLKZmSenab8
	 yKxgbMR5jvdLVrjf0yUNs405AyKHc+lNAHIiGokVuAnpzydZiRVaIo8dC/S6jc9TBO9f4
	 6vA7gXg5CeG902PeUlHf9K0fyUYcTIXIfKERwjkWdYkhZOcT/FfuBZyPCh746rY9wzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sHCvZ+XxNavvlcc1hAbYpHvxbLtsmJRNoUEFGHQGuBk=;
	b=jLcZkm4cxTz1VX888aDivi0cBm6eiCh40OtnTfPSTz1hMjZ8ks1Ah2PQrV0OtaqPOGdL
	 NFRfa33hRRC0PQFJZfsVY8Y7U/3gFswkGvJHq6sXiAGQebL/adK6bbRh+nWwNqxLITGf7
	 FE0sHZd67cFZjKwTATsB0lncZ/1T1GcuXsK0Zg8n4OGm1dPN7aDvOb1N11KaAWGzu97l6
	 OydayOSgyIs8a+tAs0FZKxpgN22zdzxFoq4z1NmhWte8O27VuKwWg91AfPCsfrDDklbRF
	 M6CuPU5RlBk2VHIA1RgDP8xPu6jE5y2FwhlQeBr6I/HI1YRKhhJvsYsaqp3X0kXXudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWvnvf0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E289D606A31D;
	Thu, 10 Dec 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWvnvf0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382251F00936;
	Thu, 10 Dec 2026 13:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910563;
	bh=sHCvZ+XxNavvlcc1hAbYpHvxbLtsmJRNoUEFGHQGuBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWvnvf0AI7ZdMkUik0A6GY5BaXJPYhbMOQnpYaaU5bg12erKa9SohEKwhnhCBqLrp
	 hdzEY7ce8QllF5BbKjhQQWhmjBxJwHR95I6w5xi4mi97bWZNs+YzKMS8f7C4Hhtfm9
	 axzBJFA8fGqrD/vMRxXgMAw7b6WFZ0xgvKN0BftQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 119/509] usbip: vudc: free the unlink item if the send fails
Date: Thu, 10 Dec 2026 14:34:26 +0100
Message-ID: <20261210134026.525635180@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 12b2057f6e6f5d7887cb9c3b3d2466514fee0f61 upstream.

v_send_ret() takes an item off udc->tx_queue, hands what it carries to
v_send_ret_submit() or v_send_ret_unlink(), and frees only the item
itself. v_send_ret_submit() releases its urbp on all paths behind the
first check; v_send_ret_unlink() frees the struct v_unlink only after a
complete send. When the connection breaks while a RET_UNLINK is being
sent, the v_unlink is leaked.

The reply has been built from it before the send: free it right after
kernel_sendmsg().

Fixes: d62ba981a9de ("usbip: vudc: Add vudc_tx")
Cc: stable <stable@kernel.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Hongren Zheng <i@zenithal.me>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-3-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/usbip/vudc_tx.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/usbip/vudc_tx.c
+++ b/drivers/usb/usbip/vudc_tx.c
@@ -59,13 +59,13 @@ static int v_send_ret_unlink(struct vudc
 
 	ret = kernel_sendmsg(udc->ud.tcp_socket, &msg, iov,
 			     1, txsize);
+	kfree(unlink);
 	if (ret != txsize) {
 		usbip_event_add(&udc->ud, VUDC_EVENT_ERROR_TCP);
 		if (ret >= 0)
 			return -EPIPE;
 		return ret;
 	}
-	kfree(unlink);
 
 	return txsize;
 }


