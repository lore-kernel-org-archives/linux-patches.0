Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445255;
	b=exXuUi5UvjZbzyczWYOQn9wSBRFi3hGH5xACcV87UmpD0npL5Bl0P4hJVASSch7UQLBn
	 LtvPIXMHoB+R8g8mZcrgdYOOs3hrjj16kwx2nQN/8vRALwENmg8hxFyZ7vMVBprm9lbjW
	 T87/Ip2AU8dRegP2icwQFBF5XF2iehTSistoYaiJxWjKWseqp+cxOYPKFapxTsc+YkRaG
	 UL6sdKJGrKNf8/6u40nMzEjjwSEYXbKAUCjUb+gq84yaluqfyfLJJbaiU5cfx26MOiGCT
	 h6FyKj6E2kOllJ6508cUBt5HmcdmJe4q+GIEYi7SED1PPDFm3DQ0CQusI8Xpy5fiPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r6IWh+fFI79DumW9w3epoeDLK+eZUYT3olAGeS3lQiI=;
	b=qOhjJcYbIUIrlbw1yE6MolAawJwIEUbhf32+6TWUAHAA9u5X01aFs5ibWZRVTOyqA1bD
	 pgxRrxRMCv/bzLhaIQ3168LB+HZXVzuzTS+DB/wM+Th5FxY2mmSJmkXVbajq0XgMeEvtB
	 oHBwOXnQ6zO5kMHr+RPszIARuCMe59qo2Rubks8L/Vuj75zX/nS2IKrygScbnrBmAmFB0
	 U0F+/35jSGW4Bm+HzmLcjPbel2T4vHbXGNANjICCAbxw3DcUEOkUqCesE8t186ETCQznY
	 oFcGCjc2N3vfyI6eG/CnIlaht14bGWdhjfZ0a3vSdMwcmSjeEMtiIWwABOdzADFQ8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBBmzkss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9801606A31D;
	Wed, 16 Dec 2026 18:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBBmzkss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BED61F00936;
	Wed, 16 Dec 2026 18:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445255;
	bh=r6IWh+fFI79DumW9w3epoeDLK+eZUYT3olAGeS3lQiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBBmzkssRTmnXIifzVLbNis57ljKKlb40puZEHm3dlLd1fYdxDOun3gkCak5tdzxO
	 4PwMPzZIF9fPP31BTypFowu2N8m4refXJtle1DVvPyMVLR09FG47BjutpXyUFPSN/Q
	 Q3QDzcGWBrPCMM6bbEq0NsdQkY+4ycmgRRFIyxYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 394/540] USB: serial: mct_u232: fix NULL-deref on open() failure
Date: Wed, 16 Dec 2026 15:50:51 +0100
Message-ID: <20261216145257.179667904@linuxfoundation.org>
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
@@ -460,7 +460,7 @@ static int  mct_u232_open(struct tty_str
 	if (retval) {
 		dev_err(&port->dev,
 			"usb_submit_urb(read) failed pipe 0x%x err %d\n",
-			port->read_urb->pipe, retval);
+			priv->read_urb->pipe, retval);
 		goto error;
 	}
 


