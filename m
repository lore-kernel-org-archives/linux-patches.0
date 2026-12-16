Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435455;
	b=zNubGrEFuFq9Pe7OvAftpYqDOMlmQp6sL3WrJX0H60jC8yZuXdC1+/jjixDVixXysxlX
	 kp97O1n5EL3YMkVV3nlicoFjYOrMT79IsDUAambLsnEdBV2iPsoWBpDCj6uHNBWPnviSb
	 UgbUgFde1JQx/tqKg0HGpYKENPzIiKzLHuMJbweR2oOawOE+nlqpqILnAO2s7Pv7hA6jm
	 G31V9XKmoDAbqR8UoFnM5IV5B7Ylhbcz9V6oJvQJiyo2oeH0aYlLc4+OTAGm534IB4C4u
	 PotcNxjElwX6L1xYqxxEVQdVVJkdaHzCA79oluZYcNKgjaJxEvrwDMf+seURTt1HDtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfUKhMIUBCDadE/3A1EwzTQGMCeCVmtyECoCjaWONJs=;
	b=fKl3XuuWqqGVZVX4g+r6wLPcIhbo3ZHT5gFYibmyPJcMaLRecjkz8NYxCYRddEgHkSwU
	 39zlFLxWa2xdNlGWVHPxKeTWYZFiydFGLcmuu6f154r5udQ7hRNs6JdnpDokv3heUAVjc
	 FdqVaXBbCyhsFTHHGw9C8bujnlwx2ksFQz8tKAZpFp5WQiyfB3UYTlAdgvR8cx212/4qN
	 OrwpfAVFgk/N+a7//TlS3DozQB7VphEUp62XG6vTHs6qGNEkVVdKIsKWkTxHMwq8Q5oUS
	 35pvpd4eP9Xn4O2iPCuT1TCAij8wLH7pCEoQ2YiS0gecZ/CfJka1NsQv8ZsTOGH5NMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKWnlHdw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D49606A32E;
	Wed, 16 Dec 2026 15:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKWnlHdw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BDFB1F01565;
	Wed, 16 Dec 2026 15:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435454;
	bh=dfUKhMIUBCDadE/3A1EwzTQGMCeCVmtyECoCjaWONJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKWnlHdwicdkY8snFUGbEXPdynZZo/KGGPT+VXZvQQgg3owWxehw9wdD3N/TiyQiz
	 RWS222zlZE4qRAPDIZN7eGNFAcUXwzJWx6RHZp/5337c9t6CAcWJ5Rz/3UjLMYawmY
	 ldo/yZ1YpRZRdUmqWarHMoFwE1YCVkIv4fu1kxTM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Bram van den Heuvel <bram@vandenheuvel.online>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 7.3 0707/1124] USB: quirks: add NO_LPM for Kingston DataTraveler Duo
Date: Wed, 16 Dec 2026 15:47:28 +0100
Message-ID: <20261216145400.475599749@linuxfoundation.org>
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

From: Bram van den Heuvel <bram@vandenheuvel.online>

commit 273ff735fa91261ad3229552dfb3b9578234ca64 upstream.

The Kingston DataTraveler Duo (0951:173c) repeatedly disconnects and
reconnects when attached to a SuperSpeed root-hub port with USB 3 Link
Power Management enabled. The kernel logs only a plain "USB disconnect",
with no I/O errors or resets, and the drive re-enumerates about 0.25 s
later. On a Framework 13 (Tiger Lake TCSS xHCI, 8086:9a13) running
7.2.11, one drive re-enumerated 72 times in about 5.5 minutes. The same
drive also disconnects repeatedly on a Dell XPS from around 2016 with
older kernels, so the problem is not tied to one host controller.
Several drives of this model show the same behaviour.

The disconnects happen about 0.45 s after the host sends a command to
an idle drive, such as the first INQUIRY after enumeration or the
periodic media-change poll. Sustained reads are unaffected. This points
to the drive failing to exit U1/U2.

Disabling LPM with usbcore.quirks=0951:173c:k stops the disconnects
completely, including during a 497 MB read and accesses after idle
periods.

Another owner of this drive reported the same problem in 2021
(linked below).

The Kingston DataTraveler 3.0 (0951:1666) had the same symptom and
already has this quirk, added in commit afaa2e745a24 ("USB: Add NO_LPM
quirk for Kingston flash drive") after bugzilla #208257.

Link: https://community.frame.work/t/device-incompatibility-kingston-datatraveler-duo/11477
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222222
Cc: stable@kernel.org
Signed-off-by: Bram van den Heuvel <bram@vandenheuvel.online>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261101172944.59384-1-bram@vandenheuvel.online
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -426,6 +426,9 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
 			USB_QUIRK_DELAY_INIT },
 
+	/* Kingston DataTraveler Duo */
+	{ USB_DEVICE(0x0951, 0x173c), .driver_info = USB_QUIRK_NO_LPM },
+
 	/* TOSHIBA TransMemory-Mx */
 	{ USB_DEVICE(0x0930, 0x1408), .driver_info = USB_QUIRK_NO_LPM },
 


