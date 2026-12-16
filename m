Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439389;
	b=gw5Z/lxxKBfb952JaU+NvDLDiEixf9Yb3X1BE1dJqQjXy8sdysZb5xxulb9g2T7LQAHe
	 +gXv7wMpGO5W0iTVJ3H9SEPkSztQs2+2WC0aamFNopJpu9QGVhyIpSYsbEXnZKpi5X5DI
	 57zXVhKQeK0FjKl7u3hEZXCvlEzgLu8ARr+RxmvY5HSCtOjPIg4ODT/G2L47yRnIpQbXq
	 S3Xn8BvfLA9JiNFdKVqEFTDOK4lQ9/N3Ug9YhkCmGMXuGlo8YEnRRdgsuxNhReiNJL4s+
	 j7dy8VRylswaVnqmGL3+M7AYtZxyamRBk1Lv7JP8aBXLY9YTK0lvgZDJxGR2JgbLuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OuU41/6gOE9r86rRnGI5CTjlnk7aFum7SIFsTVMvseo=;
	b=5J5EpwnLLMMdzcYdiRWJLQdQHRQJx8rq+VcjO9c27lF37EyNACCnY+D0jlH1g5+wIj1X
	 dKA02x54ywmFq6ucrSeq9QKotNu6wNnIpH0SSsIfy34pWa7bJVSA/9K4PYhgP1jQ/rCUH
	 6OJl3SQhb4l5NTKLps+3gTILt/k+zsNPdyEq+IYQUuH+EQmMMidlvkNqoAxyDdQ6Xv6ty
	 vSuV/p2rUMcQ0iPnmfnpcjhHJp616RP2NCF0bpyUvaWeyJDUQ5lem+t7Eb7Vfi8dPG/o+
	 t1c6ZeOS3MG0QUjMkBhSuRAOj/6UxMFBLvRWOH4uYe5TL2aFeMHH4dH5TrhMxcpidvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05FQoVAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC680606A31D;
	Wed, 16 Dec 2026 16:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05FQoVAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBCA1F00936;
	Wed, 16 Dec 2026 16:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439389;
	bh=OuU41/6gOE9r86rRnGI5CTjlnk7aFum7SIFsTVMvseo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=05FQoVAwWWxb6P3TE5LBbzHtM2rm4YOqVa9VzyDZY2O6rwdoqlTQ6wV7b1lWKmHjS
	 +WkT0iJoOhg8u359BAXEpcHG71DKvToTNqkiZ48qmHQE4NMzz6kEhnTWmlNg+PyogE
	 V1CdxIuaOwe85EeEM8in4y97EQLWv0yhC/87RhWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.18 642/986] usb: gadget: f_printer: Fix fsync waiting for active transfers
Date: Wed, 16 Dec 2026 15:48:21 +0100
Message-ID: <20261216145344.285200853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


