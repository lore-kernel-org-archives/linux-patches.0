Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438737;
	b=ANAf4vfmsOsti5LfwU2cuPOu5LZbnppVul9SIzZ86m6Bglvo7dTJ+dVEwRFhWVitvLYr
	 czkqqKYizW8AYAJtmlSux7qYjVChcfEoKGBhLgHt5a7i9ws24EfoYKQncfU067Yd1f6PS
	 DJEdgd4R8BrvkjJB1cSEU8jtGSiaSCAlgtzMruXYmbboFrA7w5Vg1yQdPMLctvpDXkgEw
	 GIogAHMiOn/eIRHThUgmljKe3m7lpJbHkQqwr1KPPOFxbHm+HsnTeTTC8otkgv1K4S5fr
	 fZbbM5rvWhUg+kHBe7yhxlO/C588nIDc+pEfZnCTLpfySYALDXM1GpDOmc7Z395xbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QM5W3zFWjgj9tMc029tzbKFfHdf7uIvBeNqRIK7n8ek=;
	b=flGyq/mVgWjmX2Dzs/ER50aitHwMyGbq7mTvXTPKlLAEeVxg77cvkGz+Qp6Y84CDbKHj
	 OiagXUv/Xyb8eyReSn7fOFCs7c5aIn9tCeNlYON12kY47a2ZL4ZIEUGBJTNOjCw4QyvxQ
	 GEV254ux4KkNTvsxiOdHBWe5KljHdXEjCSphPk/XeDotQqcx3pYyK9LmfB1muQu+k8y3l
	 ZslgAnV/Y2IYg0ORc71GsgIAwcenM45HmV0gPRbFUBbC1rWV3YUo/sF6XIi7/5HwVjtCy
	 nMfYBgkMfbUtc+ke1StflL4W2f0V6uHqpyUCCFUaNyJLNzw1KCQA6FaUXQGX7DcE6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVdvDhfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BCE606A31D;
	Wed, 16 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVdvDhfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E26A1F00936;
	Wed, 16 Dec 2026 16:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438736;
	bh=QM5W3zFWjgj9tMc029tzbKFfHdf7uIvBeNqRIK7n8ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vVdvDhflqeySoLbaLVSt/YWUKVT4lc27QVpDGbdSUcl2U253bEh/EEe7BZx3WKeaX
	 VHPv3HTmctK1iVuVkY0GP4632KM49AQAyNmHpkBpP5SYZ+6BhzWNSVQKSdD5B9uSUX
	 SRNqoosIIW+XVE2Wo/DuMpyhXpL7+LPqnZg9aZ4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.18 432/986] can: gs_usb: gs_can_start_xmit(): dont leak uninitialized memory over USB
Date: Wed, 16 Dec 2026 15:44:51 +0100
Message-ID: <20261216145339.471809095@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
 


