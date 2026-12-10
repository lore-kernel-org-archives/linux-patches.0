Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915892;
	b=TGHo2vsoJXAiRN26boEgcgbyldi1qrHowGTtSDOfqc4prFj44pAJdMh/03IO8IFwI1t3
	 ht7/7YJNhvEbbRk7Atkkv+Ih/pqmKxt9Wh7UXfz7KD35Nx+f/gz+7KrjizOZrXuEIjRAX
	 vphdlvwGT7ypdmE9XQ+pidEH+PT3dn54mX5Hi/92tS4qp0IoZwxHUWFCy4BmmXFSmmXrC
	 ecggTgbk2zsf/vDvGKKmCR+JGDUez4k3/vcplGvBA9/A1RNmO5WtTRqs6F1/H4QDqw5Js
	 +xlDsqveEdL2gJccRPQbjCGtuAWDm2B6+yT6sqUyWgPOF++X29a/neYHjA5vABIMZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikaxo4a1lWXJcmQ2Ritl5UorzAcmqamhITqL+lrhQ4U=;
	b=DGnYvnja2/XbpwsWum9DrO8gkIwPoUi8TOTCGmNJmaWaGQf8ijm7HfU5/X86bapyRcb2
	 hI9LcEawT84ywgovRX8yJyNqVUA6fDyyKS6/ATGNRq9oIeLh2zgdR02vbWuUGuGJ9NxfR
	 Ye+8y9s8nHhRZF+izsRsbQ4higR9B5WuaBtNf1+2JgJ+u9QamUHZQj4SD2WK8TM29tQNy
	 pz7WDuNr71a8tHltqneLr9kB9wNfQCayH9rZJAuu3a+4NGca7nxDb1LGuQ2a/+ZJtTs0c
	 gHhPCnCZwLefTc6miDQToGm2Vo+dnJe3dy1XC3RqpZftBkAE/dW3eeleLvqoz6YqENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jARMwR6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092B6606A31D;
	Thu, 10 Dec 2026 15:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jARMwR6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD821F0092B;
	Thu, 10 Dec 2026 15:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915891;
	bh=ikaxo4a1lWXJcmQ2Ritl5UorzAcmqamhITqL+lrhQ4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jARMwR6r2Gn5ZfJ0p8KvbvEzp36FRLYHlzMBpy5dEixP5FUhf7y4RObkljYpxXyA9
	 zdIrXMrmBGxwnvYyYtTwzxAN9Dmr9pTFAdRpwhLKbz9j+u95hVnqhCCG8Svd3xfvFN
	 xGnEUsucAqLEzcQkFJ3oi3E2M9Bc3FYh8x9wpfMw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 141/502] usbip: vudc: free the unlink item if the send fails
Date: Thu, 10 Dec 2026 14:34:49 +0100
Message-ID: <20261210134026.946532666@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


