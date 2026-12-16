Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441804;
	b=SkxsHMHd+LEqfh7WEtQa3OFoFnRN2LHiJ+gVS8yayHWqhxF2vvW1qSKy7S2GoJbe1A/t
	 ezl/MkeQ1ZR9rM7E57dHsSuEZHSuwqPzX6urjLxWLBmfVgn/1o5ds5lMPdhvSciFAOvPT
	 qGI3I/kXCUiv+iZxJJ2GX6ke+td+dsyVeAZHoYSUsrmW08bPQLr5jxUS1HdUNY5ROOGrk
	 GOUj3FywsCGhodknBB8APGo3cD4uxn4L+34RyUG7DNl0l3234mzIYDjRtVPxPPsEHJVz2
	 qxrqXCHqF5KX7xmLlQtGT/ewhBxxwLibPZhn50e7/W+OSHYSVxtxTE4NlVqwIpO1Mxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bM4W19ihWp7dcvMQFTcreQXxutwO+dA9zLqHXKCZKdo=;
	b=T9+XqwS/Q5sBxlKlPSGZGOZEOFK8nm+U29nH3sTqC9t3rbfF+mCWt5E7bKe96dlRnFGW
	 0y76T4FGDLH7AZ+0OlNhWvXuskISBT6GVMrvUk8sXgItJoUtfuWF5ij3ja7/3pAgZQOxG
	 IxwIB6WEfboa1v7+ybV7rUSrDhbe3A3RJnlwYWfHOEUqeFTDIr86xyfDmcPbQDnmGtpr2
	 8wutjl+Qcl8X34d4WGqnl6a8IDd8cZUPy3yqjQyck9yYvgdwuPG2/td7Q0l6dJ7nhC5Lb
	 huiS4yRIgvLZW48iNGpXW8I1A1RS2htb1l1n/roADU88O+tSwZp95pgiAZzw0Nwd/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xy7RZVgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2AF606A31D;
	Wed, 16 Dec 2026 17:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xy7RZVgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C201F01562;
	Wed, 16 Dec 2026 17:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441804;
	bh=bM4W19ihWp7dcvMQFTcreQXxutwO+dA9zLqHXKCZKdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xy7RZVgWa6gdjKZsOzK4zYnKUrjdjg951WckzgQlZVz93wJ411QI/BUMfdpOPqyDn
	 DITUg6lvAQHrOSSYhJU6Iq0nxbo2OOWCAmATeUuHyC8C2xeOZ0Oh4PctJgSJX9BYf+
	 pirLhEpZ2xj+DgN+2UQza7BhUswvFr8/bTpg6vF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?Petr=20Krac=C3=ADk?= <petrkr@petrkr.net>
Subject: [PATCH 6.12 548/747] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Date: Wed, 16 Dec 2026 15:50:18 +0100
Message-ID: <20261216145320.569365385@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2078,8 +2078,9 @@ static const struct usb_device_id acm_id
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 	/* CH347F likewise; not its vendor interface */
 	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
 	  .driver_info = MISSING_CAP_BRK, },


