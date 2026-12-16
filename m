Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439135;
	b=nK2+QR+qMaiJoXYcdWm1tsCXweFaV4AeDFBCqRNPMpkGhZm11DPxCErEFISCPNyLvG9m
	 jSqrgqzaash8kOgWEvtLPv2eXcJrCb+uvl6Dgbr4DbPMgg8qHdko6Yf12Y09BrNyeDiUy
	 1+ojxDgoKjYBmR2OdlXCoYHKHdPPl5SMAJpo+h7n6zMinxT3u/C+Eg3IQJD2CrurZUVA6
	 O3weypl89HmUx1HLBNTJCCkbvJSAkYhR4rSrTcorDaYeBArZYs+PiKpnsmphxXWm3jAK8
	 ckD8ZTmfZBIGIUEyvARle8qv8+kWNM9IpQSm+LNk68r9J1JcDt8YQLvo/3fGc4EwvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oid8INWZDZLzY0nJ3LKdgZ0Rqhqis0h/i+KyuCkyF7g=;
	b=LtHRyN1O+6pICQhrRjLZwiWhlqeHH2tQxBigy9VAn3L4L6m45groqaxHFmVa7UyUZj6e
	 azDCJtqTMvuTVzIidyzb/mMaec7oejtC/wbAU0DfXRbEH4cyWtCKo1B+lEMmYLqwkICuO
	 tz9PTqtWEQN5Rm/wCO1KmJ4O4oyL6GvOBVgTR5HFN/ow98bSGGJqC1Ex4t0M3UnGGdsDA
	 WpUBuV1XkTdv0k5ZJsPKDlAcsm9KjjdHjDrLpa4095BZ1wMj7syOFxi/4nALLWKSRJL9P
	 F18hq7FkTfC0P0/I3SqMMa7KUyXVAJeimGthi19/4UTjOb+6UyrIeW4yqaxFKasAbng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVL25sZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A19606A320;
	Wed, 16 Dec 2026 16:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZVL25sZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E451F01562;
	Wed, 16 Dec 2026 16:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439135;
	bh=oid8INWZDZLzY0nJ3LKdgZ0Rqhqis0h/i+KyuCkyF7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZVL25sZaXo5z5sHOYW5znJZ5BBQOGGy6JuR8KbXAZRyjOoyve9tJynY0FEvlYj/lU
	 ay21LWtH8D5p/GskftIU2MNyzS+kAeC7ZSb4zGIrkxADaWGjIyJWoeuKgEWB2WWc88
	 NA1NB8jLS+g/LZuS6hwGnkGPiqfwuxpHKG31O2/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.18 589/986] USB: serial: mct_u232: fix NULL-deref on open() failure
Date: Wed, 16 Dec 2026 15:47:28 +0100
Message-ID: <20261216145343.023638282@linuxfoundation.org>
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

From: Johan Hovold <johan@kernel.org>

commit 748ea6c389c01af93a1d372876ab4176e3f0a916 upstream.

The driver uses a second interrupt endpoint for reading but still
dereferences the port bulk-in URB pointer, which is no longer overridden
by the driver, in an error path.

Fix the dev_err() on failure to submit the read interrupt URB to avoid
dereferencing a NULL-pointer.

Fixes: 35807187e4b3 ("USB: mct_u232: clean up read implementation")
Reported-by: syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/6aed834c.dadc8e63.45095.0003.GAE@google.com
Cc: stable@vger.kernel.org	# 3.10
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/mct_u232.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/serial/mct_u232.c
+++ b/drivers/usb/serial/mct_u232.c
@@ -459,7 +459,7 @@ static int  mct_u232_open(struct tty_str
 	if (retval) {
 		dev_err(&port->dev,
 			"usb_submit_urb(read) failed pipe 0x%x err %d\n",
-			port->read_urb->pipe, retval);
+			priv->read_urb->pipe, retval);
 		goto error;
 	}
 


