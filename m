Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914152;
	b=EjGV2kmCBhPdBH0coOIcJbtgJ+h4/Bp3wajDGvxuIbY9cD0QwqhGqZy2xqO8BhK1jR79
	 q6poqVr+KTahhx7+gcKwrrLAd3d25xECf2Ya6/0QDN3tTW+Qu8KoaMVJhrE6d3RisTIc/
	 FQtKJQ18MCXln/eQkAqlRLKwVhjbqRGqv9WTYXcOnWUO6Qcxq4YrCXSld6Pt+hzr7JDKP
	 OQpanAZvDRO3AhiMiix2n2Gc07X+hMliSIiew8LvDn2J1pP57hYTBBLgEIAgSq5SD1gM3
	 nXXapOwwpb3AWwEsu2A6c43k9mxeyzjD7e/JiSYtvslc8hzWGroy9SwDvqiAK4HFlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lIs9R4Lf/6PMSg6FdC+SQhJdyBNPcxGsCWBsUzj6k54=;
	b=cZWmEkRX6mp5W0tis6bEsdL+j9nHMoBzEGhFbyxox4egWE+GdUV1lnRrMmzYnb0BufV+
	 Ra/vj8zgFcUhaH/quJ5xWSl4yQSWBwFcuPXBvSdPN/gCC/ENqwq+Yokg+5yZdGyAZ+phR
	 EI5/D0ut6JOqJNU+EY/cG0C5SS5M8jn5i/yH/DK7qjmjJurwNUgJmLVA4G6+y6FIjmbkn
	 iKRgvuy8eIamsNTKdpMq2TC0PKeAmQsRSxHwwsmLYpRCb4w3NS6Yiufwm4KzCC+YicVLn
	 8+KxJ1h4WexeByJg3Cj29acFcCzJbGiZ/jia52D85NOqyA60Z8Ep3sHm2T8Buk5Rakw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Zj/rvZGS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D35E606A33B;
	Thu, 10 Dec 2026 14:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zj/rvZGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5641F0092B;
	Thu, 10 Dec 2026 14:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914152;
	bh=lIs9R4Lf/6PMSg6FdC+SQhJdyBNPcxGsCWBsUzj6k54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zj/rvZGSbOqvlIDs1VKpi6sXkC/5TrT/alE3Ph+2t81Chw+VbsnfsMpwYSh5aDDuY
	 zxEUkS58vYsMkDsK/GjzXE8W9fJgnAflgHNxRMIsV9rETt449GvVcv/3QOLVK0wnmr
	 d/+LxW2pkuZo9BKRDFDCn4Kjl1kTtHz/hU8dxXLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12 166/592] usbip: vudc: free the unlink item if the send fails
Date: Thu, 10 Dec 2026 14:33:57 +0100
Message-ID: <20261210134036.690231256@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


