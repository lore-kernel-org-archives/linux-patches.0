Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911880;
	b=K9Bro9BNAu+C+i5bAVfhhRtaZH9uWUw8FWoUnEmSNDjAxOpdsZvpVHKZ1s7BvApmlfdy
	 9WCEVy+n+AR+4tfqjihbYVb7h6hnvujYRC1yDCEC/pzMWFU3GBmd1NZXM2W0YsUsfdHRi
	 Orlfm6Y65+QFTT3TsCTO9fDtLpKqZhE0v3Lesf8hwPoiD1ka2uqk7RBtJGqtmuBet5O46
	 F20VxjnvTrliBI/R8IWimUfh1nfHp5Q0W+G/t5BiuK5eaw19r7ApAvafyGTgTMkMlDRir
	 yuaOv1IY/NgFslgfXUt8jBpgH0hV+8/EZYYq6tq7Llime32m+/aX9PHl95tHqNavYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8YjV/weOwHklR4iiaVmg4ltsqYtYFbG1m10SuUMppI=;
	b=x3sqTiIOFl6qaBM2jPj2g+evvAf5sFakGCFIs0Cm/i8QSbhjylWJnLBW5adIOGuot/OA
	 sGfdgKzhJ6GjL5UdU+9Ewphxq5VMPQKIXppo+S/IcK13zv6JRGMeAAad5UZ4D8Tu1Qqeo
	 3WRyh72nCufqvTOR4kNliGPsm24+4ha3dIbxzgHlhq8dh/twIjmbXbnS1zZTYLYOD34xt
	 IC2v2bh2nUrRnB0Rf1ij7ZPsWvv4zevXpFM8XlSFHT9Cftxaxw/wfK8tcxRggWILTdJxO
	 /MoFV8LpXFhb0Sjk/iOUPgA/Z/QFgioaANpIja3qBYSAZSbiOU8AOlOa2NMmSNn3/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=isbvuQub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC0D606A31D;
	Thu, 10 Dec 2026 14:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=isbvuQub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B37B1F0092B;
	Thu, 10 Dec 2026 14:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911880;
	bh=J8YjV/weOwHklR4iiaVmg4ltsqYtYFbG1m10SuUMppI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=isbvuQubLAWeZc/OBRmbI6o7J+mNbsbP8wxBP3OD7y7Bt0oSfN7p3Gb3qDVHUm6Dq
	 c0Zfwid0PACPnlc05Yg+jkWlZ7LenyMYqM569oQAEIlFCBMkp3scacxW1s4XWTSYp7
	 O6yUT8x8v0e0orWoMcLTPowoWY369FKonaWB54c4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.18 117/588] usbip: clear actual_length after a failed receive
Date: Thu, 10 Dec 2026 14:33:09 +0100
Message-ID: <20261210134035.067473203@linuxfoundation.org>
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
 


