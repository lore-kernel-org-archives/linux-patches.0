Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441768;
	b=O0oyiAM5fImu8ena3UU7WDAw9JgMNnq7NjHv0C1n5/Mh/BV1yMIsi1a7X6aRwL8nsnea
	 cbPswZRSI5geTuWxAzBN7bvjH8CJTwnRYM5ZKuqK4OCi2m+V9JtpgaBc/vZjFZ2nIAIsH
	 +10X55iPF9kXYiNtQAGUVDD2a/QXZqIyHb1YLgDOk4G7x8axWXor16VNqVWfB5Rciq2S5
	 GmGuiSvKv81dZ9HFUxO4R7PrRscme74Seu7IXsLfwdP5mAsJub/jPmd2lrKUzKHwB9eI8
	 WngDfa5WAd/6ef+NuMCPcQn/l0B/8jrt1KREGjsA7shnGsetctJFXCi4/WyWOpxeZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i51WKcG1T/a5NoekbfKe/lYhTC9bWUt95nTiZLysGNk=;
	b=Kr0uhLWFsrfbPYL0uJz9uVNjyAVhvXOJATamZPUztc/foNKLlmNoIWRWtsf82qWX+5gv
	 OLe9AWkd5ezzNdCZEPjfVVJmXzqQrjZd80OYmZdneTnfO7Wq/4YoNBfxLDK5yBIb35T2Q
	 zoOOFjSOdEJj8wMmzxQztpWOlLyBXGQy7bb8KE9N8Lw6eM0C49fpsaZDVPeoYNo3UH8ru
	 lR2+0BnJT8wxXkv1xaiMOf3zFSdvpE3e8PPZ1A5/d4QX1gXZarmqsOrPRPZcOcV6b34y7
	 e1/E6YJ5nGBPLlTYGApBhrCqUGOFV1i2pYhR6JDmNS8lDtmCLTV4T6ufX6YprWnIXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eyjja6k9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D884606A32D;
	Wed, 16 Dec 2026 17:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eyjja6k9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7053A1F01567;
	Wed, 16 Dec 2026 17:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441768;
	bh=i51WKcG1T/a5NoekbfKe/lYhTC9bWUt95nTiZLysGNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eyjja6k9AlyrxLXV/dYwg30d5Jm/NryJ64kYkvTbN+RzI4XQqGw+0OpbT9qw5/Xgq
	 0xx9zh2DYN2JCkfhfvIbI53DDwJ8kef8VSJSyGMhh0usi8aRC7jTubPnW9LbS6/wA0
	 zRVDNi048t6xCzXt6i157y/Y/MxNEGLsIJgU0sBQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 541/747] usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub
Date: Wed, 16 Dec 2026 15:50:11 +0100
Message-ID: <20261216145320.406488546@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -355,6 +355,15 @@ static const struct usb_device_id usb_qu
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


