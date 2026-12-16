Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435596;
	b=PBRlr/jsIV37+dRuv8OkFTeFIeNMQSbm296JRLTIJy3ul058uGTmSxzt3g1dIR3ToEqE
	 i0jR0gjVbaEc3Si7Ejrbw3HPwb01vNEoVYnNiNREh63S08PBDDwBqrQFgoJ96sqbfESPm
	 J5Tp8B8hGi/BZYHc038jR0U3iY0aQRP2ks3p3OIWSrGcAe9CfUroOLAKTIeaPLjJvl7KM
	 hZQ6fGxZUbvhouHDlJYINYJPzNvo7JgoWOtR+/m/CmYO1mNlzwiOvyQjccFBfdNTY1OWV
	 17ewgIpwADIz+UAB66lNs/cygcoQsAy1t24C/jeduRM10wTD2kJmMHYTLPS26WiKRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mi6Yx7oM1mfeR+/Z+6qM014yhhwjwFXS/DfSnKnzKY=;
	b=vSKNrsjH2PdNmmq+pJk1dqmXR/8nTvkWY3DR0ZsLmZ5rTpU2B+TjggwKkgRLp7WZMJp8
	 kyXqaNhzTa9QmASy7IRUpeAkiwIaC+9URXCEdIHaeUmyHSblpgded35TPUAUx6zaS5vAR
	 +Of4GA3YT3M3lEOemfPnqXvorsFycwXOw/UoLToNodYsWhR9xMn85Sq+BtUEeCWitZxyj
	 MIR8VyEFiaH9EGXJbcmYL6PGq3PcVea4X1NcJlAUikEl2BezBBhrazYvjTfVB5FmbkNSB
	 70I+D+rJr3z8ZUbFrcgIyqb1W+chpgWFyV94Xq6CJFqiEKaSRRWI5EIAPuX3slaTVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DcJmjjcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D948606A331;
	Wed, 16 Dec 2026 15:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DcJmjjcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74DC1F01569;
	Wed, 16 Dec 2026 15:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435596;
	bh=8mi6Yx7oM1mfeR+/Z+6qM014yhhwjwFXS/DfSnKnzKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DcJmjjcIMb6E7NRqj8G4RzwcNGlUbpcCv0igfUwaxUM7Xqhpls4wmccgzO/Tavz7y
	 hYzd2bWa0r1Cw/fOjv+rXDhzBYrqUzy0ICp6/FP6JdukCMQ4ypCMP0FmTaQTE3xHOo
	 +Zl+UyrpvWbhnjCo9t4wH51jyCMkO7qu3hE4KuDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0756/1124] usb: gadget: f_printer: Fix fsync waiting for active transfers
Date: Wed, 16 Dec 2026 15:48:17 +0100
Message-ID: <20261216145401.729041494@linuxfoundation.org>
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


