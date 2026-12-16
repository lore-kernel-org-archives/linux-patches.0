Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445308;
	b=wxkFP9kRzY6eoai3/+4s9kWmGvDi+MDaIE8ysBv9bLC8eiOSrukIsQ9lVZZ2n0TPGtJT
	 dLNg1OuE4BjVjZ4bFNFXVEeZ6qPBsqpi7vQ08PtGE72LRX7NZYUNMO8+oOExGS6zN6tc4
	 9FigV3WNakEXTjCO91dpDGYcm1AHBOL9mz3N54ym1pUCBlN3Lge6g0gx7K2L9iQuIUk+I
	 KkUlWVawSRcqlhcKSE/5Q0XB3hYYbgjE3Ogcf+QnHXxHV++U0CzMGF8dd+kegha04SnFZ
	 Pc7aUviO6rrUujejNPXc80Hf/Ry4QXTPJ+QFce0TS8d5f2mfeSrQTURr2TrNLacO9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YRFvGWw36Ldd0mH+OEuXsffkOJ8X+yn2wajjXJmAtiU=;
	b=v7MNCZHyrr1L2CrethsrszNwXgDC1jDbwvdG1JJaRrXjx4V9AX0qxmDMTzGm7mCtWKWw
	 MFcMs7ugG/bbaKIivod+ToPvu00VYGZUnQuZAfzjP/ysznEEw4DYr3KF7c2sOJXGXzuVM
	 Rt4xXs5smHMoxXrVKjTMGsM+L1nXZYaP17DjysYL2yRSv5Mg+1xeth89bstHZIiHa3nhe
	 o56wOT+ZtKerc/ZjwKXWoXkTI+nSXO1U2EmUIAjGhaDMCXoilT7aXgM2FleVeos+altb8
	 WczjMFnjeuVBk3K8lqUQs6NGJeAwmlkg2Wcbcioqf+4nI9hnPaiJ23KEG0m7sSMFdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Elh1Z4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EE6606A31D;
	Wed, 16 Dec 2026 18:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Elh1Z4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE971F00936;
	Wed, 16 Dec 2026 18:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445307;
	bh=YRFvGWw36Ldd0mH+OEuXsffkOJ8X+yn2wajjXJmAtiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1Elh1Z4xzShCkqZ95JkW7rSFTx05SuZPOIZ86iQ9J4bCXDR8y3DMnvnf51ZXKM2mB
	 aakcIrd2kJ+msET9jcNWi380OdRshnI9Vy1XMYVhoHubsRKE1aTw0v8mxjNXnJDz92
	 lsaPRO8NeqUlOJuIdQ9S4Y7ozMay81Z4x/acVVow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?Petr=20Krac=C3=ADk?= <petrkr@petrkr.net>
Subject: [PATCH 6.1 415/540] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Date: Wed, 16 Dec 2026 15:51:12 +0100
Message-ID: <20261216145257.794011208@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2047,8 +2047,9 @@ static const struct usb_device_id acm_id
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 	/* CH347F likewise; not its vendor interface */
 	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
 	  .driver_info = MISSING_CAP_BRK, },


