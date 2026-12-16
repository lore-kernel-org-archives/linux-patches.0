Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435551;
	b=KJ5aLIrGTVwygpgecfpi0Ylf1/8bnZ2jhdiQ83wtV3GttJzFRBNJSepHAs355SS+3Xln
	 qmjksJpgjIQrX4fItZZ5nyt0ERQCZe4/Yq/fZ0KDPmlxg3h128X12YUNWXIpjJcykMqNV
	 +XUNdcXXS0UnGXLSXTqr5wBV8c4v+J3PXL0RueX55GKmrvXQHMQ3i+dDHo7MzDuxWRNHE
	 x9QcK770lozE6jPqXIurGMFue7KbXvpJsosIi1ZUbx38tY3buvm2KjhVq+2dPUyGScxdK
	 N51jX3tQCmppU7bQkTdK/XoKGAL9C+NLEtcTXAgLrpiM3Kp74Lp4ziskIVXgZDWk6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w20dV1kltuXZpbG+BGZyHi2NWQlo1E3bergxm62bo8o=;
	b=AN4Mi6RnlbbE7zBlbGuR6JrODr3XG2ZUeQsRjGPQvqo4cu9lB5C6j5WhWquGGe9mkTTC
	 F0FgYfD8Rl0b3YDDkFlCECYpzdcHXYclDxtQnZuW7HRUMEcTWkyGtaobrkQpEewsWde1i
	 eR0z8jmf/h3cP/RqYCD3jsPIRgVIU19OnUndQYB720/ebVQtxHav/+W1Zmml0vjxFjgDX
	 xVnqLy9LLVrA2nSMY+iMPQza110V9QPESER6VGGz5JBD+4L8GOFljiZP6KlW2q3PzAQtB
	 xkyArK8DrOz1wUFvmqN4Xr7SLd4gWwtyMoFeXP3kM0oe+uoWnZwjYJVMO3GeJSuqe6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bi7QWehX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775A7606A31D;
	Wed, 16 Dec 2026 15:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bi7QWehX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF601F00936;
	Wed, 16 Dec 2026 15:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435551;
	bh=w20dV1kltuXZpbG+BGZyHi2NWQlo1E3bergxm62bo8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bi7QWehX43Gc6XV+e6vJrIK4gcOM+z/IoaYGTm2bJUrFPGw62SyvoLwtQk0F2hpjU
	 OWAO6eZAD21yXGFZ1L76TlND3xphiUrS3sTq0TCqerN+JvlYcRcxshz6Cxm63ZDoS9
	 t4eCRh9DswtTxgbk/5RGOT0uSpKANOnFtDJXoyXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 7.3 0702/1124] USB: serial: mct_u232: fix NULL-deref on open() failure
Date: Wed, 16 Dec 2026 15:47:23 +0100
Message-ID: <20261216145400.343369562@linuxfoundation.org>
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
@@ -457,7 +457,7 @@ static int  mct_u232_open(struct tty_str
 	if (retval) {
 		dev_err(&port->dev,
 			"usb_submit_urb(read) failed pipe 0x%x err %d\n",
-			port->read_urb->pipe, retval);
+			priv->read_urb->pipe, retval);
 		goto error;
 	}
 


