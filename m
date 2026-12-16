Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435515;
	b=POuFcD8C11CAUeNt5kRv5WPMOvUpK6YxRLh7Md21JOiPNz7xKR/8iej9X4SFg0sz8wid
	 e747Wld/bbfVOQxDGV5iuOxGu3lZ67w13Wpn9AT7lW41y4bHZjikhv3Su51HNKF+NTwqO
	 S0V0l5Tw7o7VM3PyhdpPD6Ie8WrmWn4Pa0RRmwyg5qcsogA3Rpan9P64kQgbHvNOrZQeV
	 cMrlp3cqxBSvqN/ogpvMnlLVo56WII+6oXJa+RbgpDh8RTHUu6DvPN5dC8MKdiFZAyHX1
	 uVWxyot3dE9WPiVUb529eqtX2oVFANFHMdGwXcoY/JBlBbhTVYPnaaW47eRvAb/0xAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iHgkKNw2/tXVL75ZJLLvYOvGG1NR1+SqzLP+DbtfP/o=;
	b=2PSPAIs9pCYS94WBL3iYI2f7P4YLi/ivZJEyXI4j5sST9D3wMTQfVPr2XAJzo0dVymAU
	 czkVrvdHr8j7EwMXIl5vArvVBFXHpeCex5jj2la+lV2KURYy1ZWye5i5teX1SV23qvrE/
	 0SabLLTVi4fe1HW8yZFfHyoZCsCdcLzJZlCj6pYW+ztDb1szsbXZPjM/YYBapax8jrtus
	 915QBZIw3Zu4v2OAi4spsAMJbOKmYJwj3GEO0YC+dAaGVtsI0Xy3BAftJgCx/g93q00S9
	 5PxlFPlsc47sscRUYtQATEPRJfbMsRzI3LuwGej/qDv0ycMEATymEjSgi4+WoRq948A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O7xRFpZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6E6606A31D;
	Wed, 16 Dec 2026 15:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O7xRFpZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7942F1F01566;
	Wed, 16 Dec 2026 15:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435515;
	bh=iHgkKNw2/tXVL75ZJLLvYOvGG1NR1+SqzLP+DbtfP/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O7xRFpZOK43MMcLEiZ2n8SzoY+XDm4VwJWHExYbzRHKT7qgIkfHIZOKqMAkgsJfup
	 zbYzNiZvNVhCLOkFjmNbrAPvlu308Rlb/CtC7uS/hpJ78RmY4DI1n/atUfYfF8Fbl4
	 QUj5hU4XS9X1Ld83J4G/rRsC2jS0ygtABKwRS4EY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0726/1124] usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub
Date: Wed, 16 Dec 2026 15:47:47 +0100
Message-ID: <20261216145400.970356113@linuxfoundation.org>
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

From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

commit 07d35b715db577f9e75cfef337686f2757b7d185 upstream.

The Kinesis Advantage keyboard (05f3:0007) and its integrated USB hub
(05f3:0081) fail to re-enumerate after suspend/resume or warm reboot
when VBUS remains supplied, reporting "hub_ext_port_status failed
(err = 0)" until physically replugged.

Add USB_QUIRK_DISCONNECT_SUSPEND so the devices disconnect on suspend
and re-enumerate cleanly on resume, along with USB_QUIRK_DELAY_CTRL_MSG
to avoid control transfer failures during re-initialization.

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261123102950.934878-1-shivakumarmar@chromium.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -354,6 +354,15 @@ static const struct usb_device_id usb_qu
 	/* Genesys Logic hub, internally used by Moshi USB to Ethernet Adapter */
 	{ USB_DEVICE(0x05e3, 0x0616), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* Kinesis Advantage keyboard */
+	{ USB_DEVICE(0x05f3, 0x0007), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+	/* Kinesis Advantage keyboard integrated hub */
+	{ USB_DEVICE(0x05f3, 0x0081), .driver_info =
+			USB_QUIRK_DISCONNECT_SUSPEND |
+			USB_QUIRK_DELAY_CTRL_MSG },
+
 	/* Avision AV600U */
 	{ USB_DEVICE(0x0638, 0x0a13), .driver_info =
 	  USB_QUIRK_STRING_FETCH_255 },


