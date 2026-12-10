Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910566;
	b=qtXdkwfH/KWHJOp52fvNlVVS2wPuvhuo/XD5eQmYY7BdFIsPl1l0TrDlrKgYsv6f+kp7
	 PAEXbIg4sjK1jVbE7IT6xoWGiFWrcxfSp9DwYfRe/+MWTh72yIOjLOb5E2USe9beJtweE
	 Ff6JgLudk0sMjQSEOSkE7lotPCT2a35af0+ugaUeGkDNrPh1a1qVj/lIDnZUbtTyyrIDG
	 ytvpjQMTWcA3Wb9810zqEXqaZPPGeuKXWYIpNERoM6EvDL7MXuR80GlFcdPJ7IRyMfzwL
	 xUbo+6i7M98EcQHc9PLU43e82k/jrlJJudwTD73THE+jV2G2UfHd7iacsJXCp14HOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJZoVrpJ0rznQoYYcvN0lwx6cugSoAyc4PucFdFA2kQ=;
	b=WKwSnCRwIZrG9lPTHNeasCEgylq8qcD3TGLOYbduiluVAyI1F4nbDDdZuE29E1zPkazt
	 0jc6mqLvdvFPNiHVnSckp8PuXToFah2TfVcrotqmEX0FpxN9jIEYN9sNjq3YFgJtNZvus
	 El2nr4RTAk1mz3II09p25GUistqcGGRwlcSq23NPUuo84FWhEGH+X4X69xRUnHcthfLWt
	 9OluO6loeDDuorRLjEHqqH0iVabBFkOTPBrPaZD1wcqyIjRLm0NOviSWsKj+EA/rM/3dv
	 kuaBxm+4VaqN0tZyOKsGGgS8FlWRPhbq8aKUgHuQSvhHACeJaGcI8VqNOmzWl6DpiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egz2Mtzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A553B606A31D;
	Thu, 10 Dec 2026 13:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egz2Mtzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FA51F0092B;
	Thu, 10 Dec 2026 13:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910566;
	bh=GJZoVrpJ0rznQoYYcvN0lwx6cugSoAyc4PucFdFA2kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=egz2MtztLjsIzsJ+omVz5WM9zNReSaaZSN4rfWjpVX2MZ0g4r6qDDwZxsKhkcmCUZ
	 fd34QYYr04hjH1dLSEAR4gv8zb8QNhwjeyJknLR5tTLWNI5gTM3XYifdddjKO+keCI
	 QfkhZY/BSBH35/YCuB4WLiu/C4pLIugWGwtckGO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 7.3 120/509] usbip: clear actual_length after a failed receive
Date: Thu, 10 Dec 2026 14:34:27 +0100
Message-ID: <20261210134026.551492683@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
 


