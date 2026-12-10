Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911877;
	b=sNUceZW1W1N1EpbJteN6+grUIJKljijFAYOHBL15HYVx2C9Q2TPuRF/iAwyvD6uID2HV
	 EkpvLvB+Pnc3VPCFIc6loHSq6UWWCNFcgz/a9KhwbYMcDY8iP0d9ku7S3tbg2zgAUbmZe
	 t1ipem3+k3WVLzb5bmtTGc6FX0OTSleCrvgvgy7AoaSxP4F+QqJZ1s+FO+kQ/PodBftUM
	 n/W/O+RhNJYvJc/SZN7yM7cfo39CFmv87MLhgX6zPydriNVtcMa6F+igjQ10KaNpiTuOc
	 0lptZ5uT2r29fl9f6o39RJ9tEjkX0xSdrLNEXXGnNR/CV1tk2xGr0c9f6WU2NU9DgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YaxCl8JcJXTiJ7Rmu2pPwfbDWiEtBI/VLtY+7CVyMWI=;
	b=wSxmSQ8INyxO7v00FbYe7ZGFJXrKuIfIzCF2swvCvW64vGONPj2oWJGzspJBZCVwQLqA
	 s1y7qAwmqJiWFSewTztmHr7nXt35mno8rCUfex7Y0fyy3MERNYTItGdUBS0CnAc9EhrUp
	 8jA/XHX1txYS5MlEJ9b4gPRVHyR6bwmQtIHAteQNNSld7JAxOHq/+c8iumNHUnBboF7tH
	 XflUh3WIuvJfmOhmgULAPk7eYotpyjE2Rpg1ejFQl9grd2nt1YYTAG7KEE4Jgy8wSHT05
	 MLoS3ll7eFWnt4D3gWjvNu1SyXT7JQygxPhye+wQsZpzlU7Tyj2m4FbeuyGfqBkY5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uULW0aDc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC04F606A31D;
	Thu, 10 Dec 2026 14:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uULW0aDc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BAD1F0092B;
	Thu, 10 Dec 2026 14:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911877;
	bh=YaxCl8JcJXTiJ7Rmu2pPwfbDWiEtBI/VLtY+7CVyMWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uULW0aDcFI2jUeHuCRvl1iWTqgdC/hDOZJAHhhpvRed8oeAkVA1wU+z2jyevPA4vt
	 AW6uSlZSdDo+yo9LeYjXGWqSjpiuDpI2T2DiH/FiHfE+uEcAe7+mwo8OW83bi/GDIP
	 ELlr7tByWCml1QieebM2cDzYiQ+YPMCGbKj91JqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.18 116/588] usbip: vudc: free the unlink item if the send fails
Date: Thu, 10 Dec 2026 14:33:08 +0100
Message-ID: <20261210134035.042300288@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


