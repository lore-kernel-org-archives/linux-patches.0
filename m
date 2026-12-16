Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443682;
	b=Sf/73n+g5HqnxKU/4Us01rFTJyYLzCOXWAqcdVaYzG9yZCxPOYPiyZ5zgsJfRzqGF4jk
	 2r3LfVxUk/cnGRTtaS8YYBy0h5hDv7O4NAz01o0arxWuTeRjwFcF8aCB/fjCDwKN5sxbk
	 xOyzXJvAkimfikeaEY8/QQwKzXRu4dynRLLqtuc7oXig03zuJVy4cxCv2JHLIsCwtrvoj
	 uj9mN7El6ssXUlTQrX3xOQWeflLqqBiw7281LLHVdxxk5W3OaJM2wgbdApPlJO/drJamS
	 vHIvbmKIzD/HWFmKtgC1JX20rAw0aRD7BI2Igbbf2Qn9A/jV+klqveH66AiMY9iTHRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fwz5xGoLIvpSO3rLgGBp2HPlgLvoS+WrrA9cT4A8rs0=;
	b=q6zBr6ut+2rXQEKXNkIBfcb8DS+yBVR3UdebXGYcqi+lKxhirGUgvZxFoOUo1tG2cxzx
	 qx/Vc8CTJTJZcxxZdoyc6P0WjhJBxO9EQ75QdtIU4zr79p6Y+r1aJwL3RgY+zFn4ssgUy
	 ast8b/d7iAeyA9FT+N1p/AYYFLkGpDi/9mfipEUGpPoA4riih27bdOCT9ELqkuI3ZBOia
	 Z7wRJRLDNDLqz6A94tOyLEDxF52IC/hE6nvkJn4bBMAzxc+T+PaY2S7JS3MnCBlSKHeSg
	 5Ht8I3y4uCEao6dosFv1DIvcsPODgUq92ZEghcEjbaDm/JDdCMlz+xtOMyD1ZoTU2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBpwwdpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84298606A31D;
	Wed, 16 Dec 2026 17:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBpwwdpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D121F01562;
	Wed, 16 Dec 2026 17:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443682;
	bh=fwz5xGoLIvpSO3rLgGBp2HPlgLvoS+WrrA9cT4A8rs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBpwwdpXgTp0cS4Zn0oG98dm8/2Ie+OJT6vYRW451eEJurVurTLEnSD7vZfqaNEj8
	 5orkGr7RXPg2n1yvN+VwKPj69nm7pz2u9au8NfPkCK1N1R1D9nOj42+TwePutaAu/A
	 Ua1vZRC5dAvmUuJ9W4mUJZSI6ri94LV8veJ2RPF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 446/631] USB: serial: mct_u232: fix NULL-deref on open() failure
Date: Wed, 16 Dec 2026 15:50:22 +0100
Message-ID: <20261216145305.888166038@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


