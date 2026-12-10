Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915772;
	b=AncW8QTWQIhB1mQmLVn+Xb9OvF2+GrikUpieT/riHGS/8sQjZWuGsShkvM4LSILtpfQI
	 Sho8fCTzEYtLWtu0KjKnNiZSbpXl6da3xJp1nod6GU0LqzSlPISvpNKlrEPqXKsJFbZld
	 1fdhyjGDyxtkOiIN93DbILtjYY16+rpXMaMh5LkqnIepn0J7GAI0DwHtCv2j3bSKdiQZO
	 uqCA7DDw9FbeIu1xFFiqHlgWLAKL8h4d0Kz9Nk0U6C907zOo4eL1HMHBcozIWkGAWXYyD
	 8u76pLzfslXAJEAGYjOs4DR2eC8B4F+2+rJ+WY6i9Y7kPvfRdsSJgvBMHi/R7TgUXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qLKu/okgO55PLF6kUsag5U8nBcXZAiaEUfgpvEU6VTs=;
	b=wWK/PQeX6lvcthfnvmhNGiq9dPJlH6ZQ7/Y9aERUAOGeqw5ZttLacwhbqk95rjofKQrk
	 b4R3/neTzexU1mG1fVEdtUIkwYsRwb/KFTKQPV3+sCoQt9/7PNEwGDzXCj3nLSNNORbxl
	 B18NHZfERbynKY/dlH+9+za7xcfs6dD1LvU08wkMnxGbElPX9/g4WOdkWLr2JqAyPBaVF
	 MQsJZv9DbAZGfUnW/qWIxVCkdCfkaJFEUMi8Ny0T24IW0eiDrGkgo8seRzJFm6mqycnT1
	 Kig0w/CCatRTuRkRRvf47P6JKwvFVdA7OQKr4hWk66wsvALODweRrDPH1q73BHEZXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A1BZbOGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D15D606A325;
	Thu, 10 Dec 2026 15:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A1BZbOGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6193C1F00936;
	Thu, 10 Dec 2026 15:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915772;
	bh=qLKu/okgO55PLF6kUsag5U8nBcXZAiaEUfgpvEU6VTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A1BZbOGmH3npUk5cfpMCTpLcV5rbMPUOljFp2H/MCV1C5QBe+888tQwLzzT2mpdaX
	 N2m4xk1vEaZdePoeZQK3fr+A4kZJa0WKh0iRry/Krn1XXxqPvdRfMlOWyfUXYS3Gfj
	 qrVUhXGRXPczuHZlJDNZobwoaywQxmG1T1+62CYI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.6 142/502] usbip: clear actual_length after a failed receive
Date: Thu, 10 Dec 2026 14:34:50 +0100
Message-ID: <20261210134026.975936894@linuxfoundation.org>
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
 


