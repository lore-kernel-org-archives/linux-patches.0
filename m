Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434882;
	b=A9JR1xJv6xTVAFq6zc0DQt8+3ohjrFtSqm2n2uk36fF3LGuJcLiSOpduih3No2evK2UL
	 5geDvWx4+PLZP/KVWqasID5Ga2kq7LwZs5ZaKXK40nU48DIrs7NUdcg49+ndrsVt5eqBK
	 +o3L+tlsSNaMnfsPnZVQv6B6oltAXS+DTDUnfuzuQ2iUM130eDoA57w5EH8HwmEH6b1iH
	 FIWl7eyjzxYl9UyxIMFt9ga2dS+JcAJoshs4O9OZv0DUXBjTvyDn5d2AoTPRpDze0Z/en
	 WudGo3czPVrTD3gm+/VpFA36/Co8V6EVCCx0P1r/CtQzcpmzTxgka3ziKHfR2e/IOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PNBedjpDIKjanfaHm7hZY8EuFQiOKO2TNQvlQK27rBM=;
	b=grS2HVCQwPwEhDmDz2AFegerRZI/2eL4UFCVrQDeD0LgAW/Y5LgqvSUdZbFB1AoRluQT
	 64NAW/+0ByexDK9OfQGskkMIcHITZUT1m0zOWYR7TpfbMPbqGKhO3xxKpO20YqLeIIBQ4
	 Nn91kDUet+Sz36DJUhZjcJWe3Dk0xwLkjuctH79VDwLSi+EZN4xpwjixL2qqbq3csDDlh
	 TCxw/BwLFYLLTzo7n9ZYMnfzi5hcCAF0J61A1pXNglDEC+eBu2MWCYJcJRoscPo1nYX71
	 kQNxdr9TPhAnGPA28oDDgGrnG5WwwfPzFbh1e9fMAtEsZHuq1jcJoz6gWpywF+VEl9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UuFOnoMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D5D606A31D;
	Wed, 16 Dec 2026 15:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UuFOnoMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578681F00936;
	Wed, 16 Dec 2026 15:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434881;
	bh=PNBedjpDIKjanfaHm7hZY8EuFQiOKO2TNQvlQK27rBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UuFOnoMfIqKSpNJdBIXOnvHAov647Vk5UwlfqHjYWjhxlf7retXHjcI0BtGb26eA8
	 gqkQ2RKLvkn2bR06KNXgUimwgYRXqll2xw4RCLm33+1/kNwpHHBCjpgp1Go4r2D1Dx
	 JV0QDahpD80Pn3hRzNdYxMOZCECw9DlV7eQMZixQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 7.3 0503/1124] can: gs_usb: gs_can_start_xmit(): dont leak uninitialized memory over USB
Date: Wed, 16 Dec 2026 15:44:04 +0100
Message-ID: <20261216145355.079795612@linuxfoundation.org>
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
@@ -861,7 +861,7 @@ static netdev_tx_t gs_can_start_xmit(str
 	if (!urb)
 		goto nomem_urb;
 
-	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
+	hf = kzalloc(dev->hf_size_tx, GFP_ATOMIC);
 	if (!hf)
 		goto nomem_hf;
 


