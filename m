Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443236;
	b=qxm+PmJth83Xgh9sTTKJC7CtiJFrQLLTQQ6UN75ronlM+AjyhlXDLNWsgUb4ofwmZ2lV
	 l/nWQUa+9/wS2TDpRkzYSPiR1tb3HJ6wR7jdlht3LMfnMSprnDu0ZE5zY9ByUMLaznuTZ
	 gt/oCY0UdYEBiU5Ulp7Cir284HZux5+5xWFZsRyIQF2Gnwjtsx3t0ypRV0YzmG1Z/k+59
	 iSUegKu+ArDJyw95NnAf/I6AhcvyQxthV+k5gV8/Dt+FC28GBMs1q8Dqz9j/XuEMfKYTD
	 gGt93aD1BRQZVM2mpBj8v9CGkea4UIcCOzRqZw6Y2b4+7XD35aDkXTO7wecuWCCq77Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxZeTGeZ5iUFnoPe7cUcroS6GIdbJZwEGF7jmGuq/HI=;
	b=egTcHoUoG/wH8GjSqENBpvXc14Dwzzb15xyIVAAscR1/xLssHWk56NWiqCVLdJm82AZ3
	 6u/n3Q8IkOMFZPmKKqMsBX6vTYjDijNTzZSpyahs9k8It6KifMM+n5LlrIG/AZ5WjHhrY
	 RMvEyhdYF07Lh2F1I8wVA68gGn2LR3esfxNmMICrWJA/7XXL2XIc5dpN43/BjYwI9iRbS
	 ZY4DcwliyU4z/13/oY0Mq92GrTGcr5v0gpxLtf7c0edZ5uJEE8atvw3Zyfuf3fuLnSJaa
	 96wyHdK7R4OwlQknj45tNmJiXbKYtRMgpIl9GeDPRcBpW7DQt4sZBKLzUpqoeeyLaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EGJzauZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87EC606A32D;
	Wed, 16 Dec 2026 17:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EGJzauZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3A11F00936;
	Wed, 16 Dec 2026 17:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443236;
	bh=ZxZeTGeZ5iUFnoPe7cUcroS6GIdbJZwEGF7jmGuq/HI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGJzauZ7x3Z+7Ik6PFbw9Dw9dbyo7DOkMoXcEZtz3Ch+6OX7I3Kv9Fsop6WvV2mLR
	 NRMCnTxTFpPRO+3v82Ezwo3iXL4shDMSCSH15W9ZFxq+29/Zq6xZlRacfFwEhwSuYJ
	 xRk67GNqvrRkFgZL4NPvmL40JzvxoUP9FMaAl0AE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.6 313/631] can: gs_usb: gs_can_start_xmit(): dont leak uninitialized memory over USB
Date: Wed, 16 Dec 2026 15:48:09 +0100
Message-ID: <20261216145302.372234009@linuxfoundation.org>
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

From: Marc Kleine-Budde <mkl@pengutronix.de>

commit 4dfaa1160683505334c7c1ea5959099679d7dc42 upstream.

The driver allocates the transmission buffer using kmalloc(), which means
the memory remains uninitialized. Then various headers are filled and, but
only the actual CAN frame data payload (of length cfd->len or cf->len) is
copied into the buffer, leaving the remaining buffer uninitialized.

Fix this information leak, allocate the buffer with kzalloc().

Closes: https://sashiko.dev/#/bug/linux-0a8c0e8a-c623-426a-8db3-f55111f6cd84
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/usb/gs_usb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -858,7 +858,7 @@ static netdev_tx_t gs_can_start_xmit(str
 	if (!urb)
 		goto nomem_urb;
 
-	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
+	hf = kzalloc(dev->hf_size_tx, GFP_ATOMIC);
 	if (!hf)
 		goto nomem_hf;
 


