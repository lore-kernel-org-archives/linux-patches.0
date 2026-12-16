Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441710;
	b=SGEpVwuhDro0Irh0mDsEhu851gCo1LG6K9PiTDuPqY4QULsbD9BBVx9PitRsC4xk7zhs
	 bvnc7/pgH+zNrM2jnL5DjMvRACZRt+XOH0hbzz0oADY7O146EH1NUssb4NUpKoi/W3oFV
	 V+yvX4IWm6/41EgRIOvqYnPew8WjFc7VUFpLeA2RE5um6ghur3vtuaeEug3L0p9Zl2GGF
	 x3dm5OYETYVjJkaozejtMavTkDn6PIj9EoHSmalLHI45w+dEInijyWMXGeG4YrZk/ua9R
	 f5J05bvL/ZeoiWmfpKjsX0uR7Z6l+li9qbYF1Cf4I26BZasrYOObvCJIVELYmRxJEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2AFrd9foAcGrYDfvMAgCCgRLyul7HXxAC+phcwSe8UA=;
	b=Jv8u6RplHbTeYz4xffSo1tVY3DNkwszJIr71IMddOV2b1COyPOoBQ7P6e+jmBb/NIHks
	 rqrVgPPi1t/1ZD4Q3GXaslD18g6jhNY7JvuJj0r/yCxpDqetUysaIaaScCHi/SswDJaL9
	 IYrHr0yFgAG+M7oE0fM1c02S77zSAh8kV0jIudUl5wnbW7jD7ZIGLTo7m0goioDFRA5lU
	 xiqB4IpmgwpCM3xhALVb5bYzd4rTmjFRu3PB+vRNgVfcWUdjQiMTNUmIh7lRKXvjQCD/C
	 Dvdh7RIJlemKij1ZJPJPUgaa+bBxvXECmH3gtmWDpnAjQnv35lb4j3EIRYqYLCsncJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8Uh5AbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2520606A320;
	Wed, 16 Dec 2026 17:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8Uh5AbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396791F01562;
	Wed, 16 Dec 2026 17:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441709;
	bh=2AFrd9foAcGrYDfvMAgCCgRLyul7HXxAC+phcwSe8UA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8Uh5AbMn6r2MaWkXEwoo/3eKpPXUP1k4yNFtTuz2lHNvEHyT7Cifnzr7y/4QXYj1
	 4hwBKg/k0gJdp7PNZ6knCvdhcwmoE5/PyrhP53QjKmvkcWatAWiF2x6NLJCAAWh5qd
	 xNUM9Av8HtwT/ZR5311EapC3foNCdZhNaH/nih7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+58b2d8b19cd6761a395b@syzkaller.appspotmail.com,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.12 522/747] USB: serial: mct_u232: fix NULL-deref on open() failure
Date: Wed, 16 Dec 2026 15:49:52 +0100
Message-ID: <20261216145319.958084333@linuxfoundation.org>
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
 


