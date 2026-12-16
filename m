Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443767;
	b=XTjWz6OjUACQrNXGJidynlOzg/8hknGL0bZBIejuGcjUK2M0ta2RSaLcvxvUAeHs9jA8
	 X0SWMNcla5Uq9/CuIN5DSOnQ2ZYrpXx1+5bBTquRzc2p//AxEoP50uuZJlqTrMMomroLB
	 blopITWsC05UFtq3ZAcYt6ipUDwbmdhUmm1Ghj5smFmXNWOhDq6A48bQTmYICvI+Q85V1
	 UESGli1ICXJmiykx/+DBokZQD3eEw/WtGaNvwUlYMv3vo791yDzRNNs6/4TZevYiA15ob
	 Q5C1g9OrXr66sEAS8NSMcswFhXKkunmsylOCUMltrPsWidwAMJuo+2/8e3UyW2o6F1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qb+boiohUed3LlBlZSsO3WhD7jiVUVUaAwIKz9r+UVk=;
	b=Adzx2w0DXim6x0q6SPBRQtO/mHK3/ahg/P4XwG5/JYyHpquaejqff6gHWu9OZX66016b
	 PdTRWsmPES7mnigBEu2uPtviBDYZHVG6vml7h1mhQElBwDW21lpcGpTQE5sJRc6qI+EgV
	 crH1rNr6ZDKyncpC778NUiGHwNL2dcAZRGEhf0//zHwCI4RvFmLGh+DjC/Vo3oLxl/6Sx
	 VAQj5/hWTmpUbeVrPr14yTORu/2ePb9kf944NLMfTh13lq+lm8FMkRib2OwTcQJ/vy8pB
	 gDjf5j/CE3RXKFMA37qyvpPO2aAwCZWYt8i9cAx7nw2nwKdwlGsUHPkmy7kkOTlAO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="K+nfn//1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA285606A33A;
	Wed, 16 Dec 2026 17:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K+nfn//1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24961F00936;
	Wed, 16 Dec 2026 17:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443767;
	bh=Qb+boiohUed3LlBlZSsO3WhD7jiVUVUaAwIKz9r+UVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+nfn//1cySWzpeO47m10DGO/EEC14EbLBlOMT2et0Y6ikpV/MRPmGvWstrQztlwn
	 XOdKmzlo+Yd3gCxcyCthz0ovNxCudG4G76jiniXsM00GUJHQV/3F4Dy4epNFrgq/jn
	 etBuj/7pJBBoH575w0pJqvQnT95o44MgQitw7AcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 486/631] usb: gadget: f_printer: Fix fsync waiting for active transfers
Date: Wed, 16 Dec 2026 15:51:02 +0100
Message-ID: <20261216145307.001498245@linuxfoundation.org>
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

From: Xu Rao <raoxu@uniontech.com>

commit da946f52ce0f548db158e9863cdd2c1cca8fc218 upstream.

printer_fsync() checks the list of free TX requests before deciding
whether to wait for all data to be sent. Once a write queues a request,
it is removed from the free list and placed on tx_reqs_active, so the
free list can be empty while a USB transfer is still in progress.

This allows fsync() to return before the queued data has completed.
Check tx_reqs_active instead, matching the wait condition and the
completion callback that wakes tx_flush_wait.

Signed-off-by: Xu Rao <raoxu@uniontech.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/09D38BF2C904A309+20261110031832.219431-1-raoxu@uniontech.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_printer.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -736,7 +736,7 @@ printer_fsync(struct file *fd, loff_t st
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs)));
+	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (!tx_list_empty) {


