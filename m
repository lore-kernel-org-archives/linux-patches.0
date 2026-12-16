Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439579;
	b=rCKoeg3yxMoHe7V7p6umCjUuYm61jT/XHgcGgVYd6XncbnusBD8S/SPFVUYxEteY3QzL
	 6KVrfGEQriTfMJ6dICSTtJ0TSO+BxIepTJ8cDduEBDylMmunS7mFldk9Xws8iqqnvFIQg
	 W79JucIudf1dJQkHHdfRWOM79dufCkHzsDJVR61f7T+4d2C4PccRDRJHp641wSWa/WIRO
	 5jefEr2V1qTfJt59ERsuNpFLgW0/wCvUlsVX7oIakqWnPGn2aUIriR5rG+tQXqNthe8hT
	 XigQT9scK6P2bStaFYDSCCbR31VtUIuQwWYt36f2hIzIRhYHCDNg4POdPpxenHyNvYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bal/Z6NrgrtruL9em5oZYKjjqGEVEdXdMn8j4AdBBKk=;
	b=GCfpRbN7oepEcyV9aj54vgf0P5VEyjwF8zXzcQ+PELzxd9Vsm80cI8UL+LDs76afj9im
	 tb0W5qDzN0+08JqrxXKWTuAaqzkFQH55IRewBRnb7wp40FwWfF7L7ow9cE7dWv6CxkHQL
	 wQ2Q1ENkp8gJf9g7yGK/Jm4cy9nwpZG3qfeS4Kq7yhtO8zL+DP9VyP8CFAehc3X+eUSi+
	 JpOGtrvnEEDpSEYH/I370lsMMbYIuWvrPavHyQCUgfkpPktDnVFQq2316T/Rf0Ce/UY2I
	 hHMIpez2UWsNAbwg6dBaBp9qjh12kxFb3KkVJWio1dxfYKrP+G9hL3Cc37FnXEJdXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p0EHSuQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A48606A31D;
	Wed, 16 Dec 2026 16:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p0EHSuQn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773451F00936;
	Wed, 16 Dec 2026 16:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439579;
	bh=bal/Z6NrgrtruL9em5oZYKjjqGEVEdXdMn8j4AdBBKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p0EHSuQnblnPkmbvcJVSPp4w5GN/Oe864UYCqdnmRsnydaJOu8qEePrSVKD6nHx9N
	 Fr7ND75ESXT/AoRO+ALegTy+i3cBiqeeOxKmhIVoWFJ9NuRlnhR7fkgYRpotjw3G/s
	 qChBR1tdDUYn7Uw99K73KnUS2tjCAzkQuBcPEGj4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 746/986] Input: wacom_w8001 - use reinit_completion() in w8001_command()
Date: Wed, 16 Dec 2026 15:50:05 +0100
Message-ID: <20261216145346.794945701@linuxfoundation.org>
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


