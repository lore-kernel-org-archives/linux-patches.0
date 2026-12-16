Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435535;
	b=tI1QfZDJepKl5dMqGFogl+PbQqA2GgYB7vi1+mXju0JVvCOK1ixf688jLkWCi20xzhgB
	 sqTJqpiubqPs3kJEZgw/pTb5wFvF1l/q7BqEWC82mF2Pa5dQtc9LZWtigG5nhdef4LCjd
	 vMFN43iE75qGi7GGS+hRjxeJhb3f91ezPcc9IznEPj6Tx8Zn9W/rP+SumbQ7ALReqE9Si
	 cih09oeh00NpcZfngq5VgW30/5IxZqF4t/who0c4Gpuj9UbPs79fLUFzHcKnqmpA1oRQ2
	 Kqe0meoOoRKiWpspmwIZ4ad8ObQ1dxQhGytpOywk57fAh/5neP5XvcPgjGMjHb6Ob/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=61dKmesQryvy1fo+ZayDtGY/REh/RF1YTYQnAIrXH8c=;
	b=VVrBeUQh4QwIiVOmW0oP0Sk5fpewEZ7jRp7l2cPUcqHS/l5CXKcjEjjvJ+M7k+mhbZvi
	 RuGUaTXE1PjswibuPxOCE9QqZD6/RQXtfr2FaVWoPpyE+0FvlGSYioGe/env2/A7oMGgf
	 rUkicyLBd9faaMcbyewRj88BDM0zGeoquVWTGnoB/bV/Tg9oxKtV7NVIlmpAztj0/3YVP
	 h8ABg77ilC1kaC36JYctNzQklOfSstarPbWcflfP5k+MDhxilh9GOZgpFZVsBNiozM/0R
	 MBXHxz8FK/VjHElIJt9Je3YgMvEDOrJVgv6/QJe0fndJSASZkEx3Mf7kdM0gvGs0LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lbc5erSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F0B606A327;
	Wed, 16 Dec 2026 15:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lbc5erSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4487C1F00936;
	Wed, 16 Dec 2026 15:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435534;
	bh=61dKmesQryvy1fo+ZayDtGY/REh/RF1YTYQnAIrXH8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lbc5erSOrmY/snMWAO2plLbjx2PRKLGMinpNaUNRTChyHXGge2iGoe1yetQi4MJzf
	 ++DdqydpJy0G3LWd5tHAu+3b3gBiwjT7SW+TFeEihfTEfBn91a0vsuHyS6LvZH6FhP
	 W9NVYpviQC+x5Il25xzBUEKhcpZ+BiCr/95aIlBQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?Petr=20Krac=C3=ADk?= <petrkr@petrkr.net>
Subject: [PATCH 7.3 0733/1124] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Date: Wed, 16 Dec 2026 15:47:54 +0100
Message-ID: <20261216145401.140261333@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Petr Kracík <petrkr@petrkr.net>

commit 9479d2eba502d4fe3d895a155bde5cec2ee783fb upstream.

Like the CH343, the CH9102 (1a86:55d4) does not advertise
CAP_BRK. Apply the existing MISSING_CAP_BRK quirk to restore
communication with DS2480B 1-Wire adapters.

Tested successfully with DigiTemp and OWServer on Linux 6.12.117.

Fixes: 66aad7d8d3ec5 ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@kernel.org
Signed-off-by: Petr Kracík <petrkr@petrkr.net>
Link: https://patch.msgid.link/20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2072,8 +2072,9 @@ static const struct usb_device_id acm_id
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 	/* CH347F likewise; not its vendor interface */
 	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
 	  .driver_info = MISSING_CAP_BRK, },


