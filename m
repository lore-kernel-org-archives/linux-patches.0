Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435954;
	b=eA/GD2P2TVFytKNOX6eIwYKa6hppc41/slHRgXLBvu/lG1ir2RAGNYmGnfzKPRA8sO+H
	 7umD7l/S+L5ETBz/oM7myx+Y0G0KAiR55NWdsUAqqpzcj/O0C3TwIW7/u4yLPHH5PM3Pd
	 F/Vxb9S7NV3WBbT7KCAdOuVpwvNqA4ZeK/9DTs9Z3V6ez1soulNN5Tr6rCtnyZXNSIJAO
	 MEDmEPNM2mXXiITi+0h9toegIJVfrlw2itzD5C26gxqKYoYxx+HTXXpmJFZYgGBDw7axA
	 p/Mp2l6AvoKtHAIY3OCYRUizAVDjhvH7JqPCFRk0YAufsoIN3nOXHlfeYiB5xdwMF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks6eIwA4SRH0ckWLC4Vj/VzIEKguVg/ye5jt8n5PxAU=;
	b=1sUp344zwDjlyZL9sxpPl0Qwi8TXnZp3X+ChojBWOOtVeHam2uVxkLOrpHSLCBzHQofA
	 Sy2+maKJRyj+9OajSKG5XeDAnDXEOoO6/xO9XTiOhlw4Q/hLKwqKZAwYjVqMoy7P8clEo
	 ZOsiJnOnGTMYY0cahC4Qkr3lhYGVFfOt7T/l2mS0qrVUvQgmw8qd4y1BFH8Z1/FAjNM1J
	 ERQRrkcEw0z+hOvbSiK9QfFZPxYn8MM+fLruG8RjKnIjCm8HWFV+xK8Y7f7RJchNmC+1s
	 7IRSEppQLi9rF/nGbRE+yxKL9G0DrgqL9YxY+nGXmTSmWVwy83QbnJkq/fqyENY3BuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qhGoK1im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44492606A68D;
	Wed, 16 Dec 2026 15:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qhGoK1im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F90C1F01568;
	Wed, 16 Dec 2026 15:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435954;
	bh=Ks6eIwA4SRH0ckWLC4Vj/VzIEKguVg/ye5jt8n5PxAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qhGoK1imZ2OB9Mop9U2dHNld+6vyyINro3oN/81pVWNLO+gbFFQtmprEvMyrFroUQ
	 jP9yXDWi3nenrp9l5JulPPAeroLi3uxzE7hec1pnZc5TF46xhXdKn6hG7D5lEpYPCl
	 bIJTodK9s9i5XoCr0XRyVUiM/fgE0ibdwhrfNc34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0883/1124] Input: wacom_w8001 - use reinit_completion() in w8001_command()
Date: Wed, 16 Dec 2026 15:50:24 +0100
Message-ID: <20261216145404.921442841@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 31cd0ac1267c93c9838e596c1fb21d32db7932fa upstream.

w8001->cmd_done is already initialised in w8001_connect() before opening
the serio port, yet w8001_command() calls init_completion() again for
each command.

Calling init_completion() on an active completion reinitialises its
internal waitqueue spinlock, triggering lockdep warnings and racing with
complete() in w8001_interrupt() if a late response to a previously
timed-out command arrives concurrently.

Use reinit_completion() in w8001_command() instead.

Fixes: 3eb1aa43ef5c ("Input: add support for Wacom W8001 penabled serial touchscreen")
Closes: https://sashiko.dev/#/bug/linux-002efaac-c345-4827-8f1c-7b9d9226c713
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-11-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/wacom_w8001.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/input/touchscreen/wacom_w8001.c
+++ b/drivers/input/touchscreen/wacom_w8001.c
@@ -362,7 +362,7 @@ static int w8001_command(struct w8001 *w
 	int rc;
 
 	w8001->response_type = 0;
-	init_completion(&w8001->cmd_done);
+	reinit_completion(&w8001->cmd_done);
 
 	rc = serio_write(w8001->serio, command);
 	if (rc == 0 && wait_response) {


