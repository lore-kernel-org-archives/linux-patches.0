Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917204;
	b=ryPQmhg2MTzybY5qv/q9ZvWzM6RotKJFqspGJE876fYRzdeDR5zlc5ZvaPMtTVA9HZgh
	 dkAXD3NQDQeYWbV2u9AvKduTaYuOVqiOeuWDPtw5ZW2sS/sJaAMqWHRcMn0KR/VSthqIz
	 VB2ELWxHNK/RYin5AfGp6rTces+tUBcxjLVDIKe8gVWSTXmUGC4RMuxULnTOeJN4gVnk/
	 9QFOWfA1GZ+bQXjpQf/PH4NjkGo8YTnJDaHgi3WlCXtigytp52b6EQ1/PsuOf72Ux/jvG
	 qgFOXSJFPkXE83BSM0oPCH5C3nqLxfiWYwEb8rPxwqxZsd7hD4Q3Jv8CkSP7yeYYPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPKiy6TIZ2YQjuxMN1zU8JpC7rXlt06p14FpNqdYgV8=;
	b=VFsRT6PscnPzmQ9iVo7wLcDhAmFZuvYITn9kDrSuSZgB0UBIi9yv+wfusAjJGUukddE9
	 12v4wx+0WqybKU8bZQydzjiVsu1ZMJDCUqvtm+sx42wG+QdKWa/Xe+ur6SRq5mVcA7umS
	 o41Fkvkdjv3ioaiYrPWjT5qwSIkp/XGCPVoJ8SMyb0s0LNf8RCmrqD/IJ4rCuaqPdeIet
	 CMKv32s0b3bPFbqXv9t0QT19crZNZk2gx5h3zz7lCnCFKNoWgOwZVKIYyAFCy3JJZEVMD
	 qaY/irhwe3pbyHl8PywMS9N2nb01xa2891J8loTEXarhXVn6BcpeOw8yHIS317RMXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8bR7RDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3C3606A335;
	Thu, 10 Dec 2026 15:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r8bR7RDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC5E1F0092B;
	Thu, 10 Dec 2026 15:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917204;
	bh=IPKiy6TIZ2YQjuxMN1zU8JpC7rXlt06p14FpNqdYgV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r8bR7RDEPFxpJ7PyVtAEaowCyJ0P0dXi4YXKqU/im6APTzp4rrGKzfW/7zUZ0bU6o
	 oBxtAnHQQ8ThcdyIF7466yJroIx0mh1DM6KUuwNzgKGSu+SKEQkWQ20T846BPHeDwW
	 /6DiQhtnlQdWlhPeQo6S++YZOd8uco8ydy4dQFgU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 108/443] usbip: vudc: free the unlink item if the send fails
Date: Thu, 10 Dec 2026 14:35:11 +0100
Message-ID: <20261210134022.898842437@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


