Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914155;
	b=ryBJcaurNO+VCpkLo2p46QD5qRK1O8OKgeCy9rb+Z3IN0lt5oITGhrowuRwPhRpDXWzB
	 q8Z2SrOTQrg43olVsehVQLB1ukDsOvT7fH5VerT0cdeDebZmLbY+YAm6Ja0M0QykHPIjU
	 3lGmu+rk6TxlWzjQwDUW72wUPFaSZ49B3Gc/dxxZrGmJU09Rh673GKeKO0xG91QXiDwZG
	 6K2IkKE8CQ796DDd4VOMlA0wHw3cUOfaLElX3TWzLsfXTkmnLmO8lMBFiP+xgr5KTFwR8
	 elzPJTRQ6JHpMaJqvfovm0EpBa5Hk3IsF7UW9JU9oRCNV2mF7uTvkS5vRso0RZflXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x2JHd7ILOnHsap+uEMDkHTFhIFTrGzmqkejn3+Yi+Es=;
	b=jLYPEyJRKDnMyJq8INfdhmceBY13DY6ULJ6/YvG/WsiizW5Wl5d7vUqnyQeclqJQEsbw
	 BqpdVvBlOu2veaRoW5bH9GvzCTtVpHDordUA6/9SVc+jKumk1s4UFQUc2LOCsxZrqU4dK
	 bPU61bzQMkrPngZrXkF9yzxNvsMDi5ABD9p5OD9wGrj/1YryC/WBOHGElLc2D8x/gAwDA
	 0Cp8vie877jcsfQb2e0R1goHghd5o+ewh7ycFz3QmGisyGFFO6ltsJkffWXhYZPcoOz3r
	 oW46ccxfH/keuKfYioZSZoRLcudM8+Th4GsINAiPum93llj4Tzljf/WpjTfrx0zWqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HoK/9wuP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E40606A33F;
	Thu, 10 Dec 2026 14:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HoK/9wuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776751F0092B;
	Thu, 10 Dec 2026 14:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914155;
	bh=x2JHd7ILOnHsap+uEMDkHTFhIFTrGzmqkejn3+Yi+Es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HoK/9wuPqOUwYs93HWT7R1dfP9fHuZV8vd/2vJG8+DyovLa/4ZOvut5UR9UNsPmgn
	 hH3c29s1ixXdruVj/cQSWKtFxREFOF8gBP+WZVF0dyP/1yBaq5GmIta92e6XP2/3Z0
	 qUT2slNIRwDoLxV7vAcpEnphu+tZWh7pqDf/Z26A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Cheng Yongkang <teel4res@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.12 167/592] usbip: clear actual_length after a failed receive
Date: Thu, 10 Dec 2026 14:33:58 +0100
Message-ID: <20261210134036.716896086@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 


