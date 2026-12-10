Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917207;
	b=yPoxtM4nCqCKCGVpIoMPdcv5pegAdvI9vq3kTOBMG/kwurksjMeCrYRyRTwd3wRkopzq
	 Dvrsb+3sie7tPHARgSe3LpbLKLclaktiqQ0qfXCbK6YOy2IBQKY6QY3f6AFY8KMoD4vLn
	 1yQAG9SPQWg2K0FwKcAeg/jIW2AvN7ylsZT/VY6iVn/FByCydbkplKgks51JPAKD3ddQR
	 RxYBAUdLXCuEFwrZGW9zDtJ5Ba0RghLTnWjliYGNvLnwRx0RrJ9MkVbWvSSRcqrXblP7O
	 232zWjoxbJ5nwY64DzXCVcJgItrH70U3Fp4CzorwlJsHVn41GdA+5f4oRdvekyAjMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VjTp3/ijr3fhze5IQ09TJ20+YxXqoRYOSOUbP+jfozw=;
	b=wyTk4+pA4zxSR+vEPaGDu8CqF7bxmXINF1ZDPHUmbYM3n8Z4HtyAmyoyx0DZXU/QrRIB
	 AhQKAB2TFnqSYq8ci2M6FEEEdUkEqlTL/TJzqCaRrngnZCdLeLVAR5ytz7Zki/k2wLba8
	 GOVp0yOltYNWg5Rs0eznI2Bow/vBcgjFdHj2fMKIemMh8bdcxOrEXHZ5l7CLqejCZh8C9
	 b2JnL7rV7v9HrqnFC2rDwdmqG3sD74Bsn+IyNuAL0yAwqytGEt/uM4porvRexhm0ukSsG
	 YSOYsR9+TMAeOOfVB4RSm6V136QXoaQzm8Gip6kJskY9EtZNGZAXq2LIq83rCunr4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qj7Ml/cf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14C9606A329;
	Thu, 10 Dec 2026 15:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qj7Ml/cf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF981F0092B;
	Thu, 10 Dec 2026 15:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917206;
	bh=VjTp3/ijr3fhze5IQ09TJ20+YxXqoRYOSOUbP+jfozw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qj7Ml/cf0VKk8+g71hIrbvb4BrJw5XMvjiVwXeUp9l8Jii4RdpJFz9tbZ+NSGG34N
	 JJMP4tQcW9frmijt9xWae9/43fxkriEwqAcoGOwcq0+manuvAzKzzXaviKzw18ko57
	 bAi0iYhHy5BemYWyvlV1bSGfHHzpn5jytPQJPyoc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.1 109/443] usbip: clear actual_length after a failed receive
Date: Thu, 10 Dec 2026 14:35:12 +0100
Message-ID: <20261210134022.926565085@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

commit f55a3f02ab4162121d275125a96d74e6e96d721c upstream.

vhci_recv_ret_submit() receives the transfer buffer for an IN URB.  When
usbip_recv_xbuff() fails, it sets urb->status to -EPROTO and gives the URB
back, but leaves urb->actual_length at the value supplied by the usbip
peer.  A malicious peer can set actual_length larger than
transfer_buffer_length; usbfs then copies that many bytes from the
kmalloc(transfer_buffer_length) buffer to userspace:

  BUG: KASAN: slab-out-of-bounds in _copy_to_user+0x79/0xb0
  Read of size 88 at addr ...
  copy_urb_data_to_user+0x36f/0x480

Clear actual_length on the failure path so the failed URB never carries a
peer-controlled length.  The URB is completed with -EPROTO and userspace
observes a zero-length, failed transfer.

Fixes: aabb5b833872 ("usbip: Fix error path of vhci_recv_ret_submit()")
Cc: stable <stable@kernel.org>
Assisted-by: LLM
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Reviewed-by: Shuah Khan <skhan@linuxfoundation.org>
Link: https://patch.msgid.link/179328314074.648427.388274461758949120@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/usbip/vhci_rx.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -79,6 +79,7 @@ static void vhci_recv_ret_submit(struct
 	/* recv transfer buffer */
 	if (usbip_recv_xbuff(ud, urb) < 0) {
 		urb->status = -EPROTO;
+		urb->actual_length = 0;
 		goto error;
 	}
 


