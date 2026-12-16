Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445419;
	b=U3Nu1H1j3KEV1OxQBhFAcXwPZ0l/wcMqdUDInwWTKg1soAVx+RyO6Lcaksm4n+inrBOJ
	 fRtQm+jGof06jbdKNTHBMM+2Udm8LIyI+BrIi8cYPgKNqe8Y+uhPeASncUoZT2f5sAyyE
	 zUTZekt7s9cWFTmc+6AErPfvnIPzszglM9rRhQmItULhO51QpHzy4Qs2VoIetnUJhkRRA
	 QG2/1eqpl5gNEk+YEeeXh33gm6MgX5SxBccb8arkKQQDrFnov5ZqLBcRMmR2ZqSd1Rtxb
	 aLJHlpKmRAC5i87zuDOXtq/G9fNkw6i5ETeY+CzeR8E2WLIS8Qo05n1Qgdc+vQPWahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Er5h6d1Co3e9HjRJN01ZDyFDLBjbuiqXKsJzE8sMbg=;
	b=l/48mKlMIDejya58wYVQ/GRLAdSVhU27juiKK+07U07nHwIwy4eN/OcHSCGj3WRZ0lEy
	 6OPrQQxmp5nhjdO0FtqFqbPMtf8oPKIQeeraGpgDI7bTcgiSQeCgFr4n+Zp1WdmWTWtQu
	 ewNn059y5npAHGXneZ5KWbGoHmyON1cKXUmC2Muamobm+yvkH3kzi85Hr10TEm7dsKotq
	 JR/wacoLubAgl8lsiy4I3/VDvttn3CPFL7MwS/crM9HXkxvrg1FWBn/44hK2HayB/4jmD
	 l/BKYX5iItCV59740cRexWGkLtmNsbSCzSqYcc63z/a4L6sKNQJ3/2gKBIiuKDDmzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NodphSZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D663F606A327;
	Wed, 16 Dec 2026 18:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NodphSZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348081F00936;
	Wed, 16 Dec 2026 18:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445419;
	bh=5Er5h6d1Co3e9HjRJN01ZDyFDLBjbuiqXKsJzE8sMbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NodphSZBUewGwQ9bKYyMKf8TpZMXdza5Oo/KJWEtziZ8d7snJ0ufxQLrUlJtmrkgb
	 FfRUJD40k4X6SoojnytVPzAfz0ZX6mC2nU5qnbFhtdOodVJIVJGPBMz1R96Zo2jHcd
	 48D+xzsd4BKX8KXTohwio1yQM8WZPwUoGF/7N5LE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Daniel Quolke <daniel.quolke@mailbox.org>
Subject: [PATCH 6.1 412/540] USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver
Date: Wed, 16 Dec 2026 15:51:09 +0100
Message-ID: <20261216145257.717024199@linuxfoundation.org>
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

From: Daniel Quolke <daniel.quolke@mailbox.org>

commit ef03f7df332f785baa98714b0565688693ca2ab2 upstream.

The Keychron Ultra-Link 8K wireless receiver (3434:d028, firmware 1.06)
disconnects from the bus on its own a few minutes after every system
resume. No error is logged before the disconnect; the mouse freezes
briefly while the receiver re-enumerates.

Resetting the device on resume instead of resuming it normally avoids
this. Booting with usbcore.quirks=3434:d028:b has kept it stable across
suspend/resume cycles.

Cc: stable@kernel.org
Signed-off-by: Daniel Quolke <daniel.quolke@mailbox.org>
Link: https://patch.msgid.link/20261104164020.69235-1-daniel.quolke@mailbox.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -638,6 +638,9 @@ static const struct usb_device_id usb_qu
 	/* ezcap401 - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x32ed, 0x0401), .driver_info = USB_QUIRK_NO_BOS },
 
+	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
+	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 


