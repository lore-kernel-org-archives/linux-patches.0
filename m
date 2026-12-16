Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445264;
	b=c8VQB7U0wky2TcOlJePVQX7Iet26DeBByulhq3IEY6WMy5HYRf/ESkvqUjemJg/vfztF
	 0ywUmgvenb75v3Z9lo264a9OhKwt0ldWoNEdyTpzzKf5vU2Sa703GUfgvPIwN9GAK1Syw
	 EBSS+V9txR9C51X0aQneBKutaJiOsF7yoz/d/4cP/fJJ0Dh7fwdcjNtwaeKyXurLK9x2i
	 kGXL/luGyp6YS/WYmfRcW9Wi/t3dE0GHmu3gwLDZ2TNVcoLvzM2sw9Z4zaSASNFvCJkza
	 JqCi5SgiAk0+4npNHE/+V6ewBga7lnhjahcjN2Fp2yoVTkcLY8otF51/tYWAc6D1noA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVnfCDTx8Rz41iNu3ME4dkExlt/w4Yrkh3ve4QABRxw=;
	b=cbV2mrWhJLg7Uk23b2VMOo8ieBDehA4+tkUCjwO/WBJkCCMWsw/NeeWwnKF1b86awO70
	 oWi4V3MCqiGOaMFs8TfLy8pcXn61fDNHPPe1CJJRr/FDcHgAWn66rXaBnMxd+5R17JN4v
	 VTYMueHTYuQvqKgMeW1MKr6XJQ1tPWT2ZhIr2ksrFad2PGsvPf83mrrbWHGwkA/M9hhon
	 G/1KzAXkaGOygSmr5cldlSP7hBgucR55mCsqio7m+1glWyHzPST1TcvyvJjElJAtIG4rB
	 eaCAFRJ68SCOH+ByeuFrho7GZgImqCrTaLEtwPth3i3kXzqypzaU2Lzj9qdPQYq/R9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kJEk2qi3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BFA606A31D;
	Wed, 16 Dec 2026 18:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kJEk2qi3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CCE1F00936;
	Wed, 16 Dec 2026 18:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445264;
	bh=fVnfCDTx8Rz41iNu3ME4dkExlt/w4Yrkh3ve4QABRxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJEk2qi39H4w9u0yyI04ERTwkFxxbmXKysHvxb8c6Fsayy0ttancAh182xzRlVs2x
	 V52CY5CRXSwEz7tIF8G6PalIv1V+qy7j6aUep9c/gzgZ8OtJWSBtmFE+SvKphzL24+
	 taN1sMces4tJ7/WU78mkatrUTDZDajZZ4i+F3WYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miao Li <limiao@kylinos.cn>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 397/540] usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0
Date: Wed, 16 Dec 2026 15:50:54 +0100
Message-ID: <20261216145257.256498189@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Miao Li <limiao@kylinos.cn>

commit 5bb5661e5317decdefc728431c2d46d1924a8ef8 upstream.

The Kingston DataTraveler 3.0 flash drive fails to initialize randomly
during reboot stress tests on the Huawei HiSilicon platform.
Adding the USB_QUIRK_DELAY_INIT quirk resolves the initialization failure,
this has been verified to survive over 1000 reboot cycles without error.

Signed-off-by: Miao Li <limiao@kylinos.cn>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20260728020500.94492-1-limiao870622@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -424,7 +424,8 @@ static const struct usb_device_id usb_qu
 			USB_QUIRK_CONFIG_INTF_STRINGS },
 
 	/* Kingston DataTraveler 3.0 */
-	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM },
+	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
+			USB_QUIRK_DELAY_INIT },
 
 	/* NVIDIA Jetson devices in Force Recovery mode */
 	{ USB_DEVICE(0x0955, 0x7018), .driver_info = USB_QUIRK_RESET_RESUME },


