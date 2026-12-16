Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442060;
	b=ILA8lTrxHJYWcp4qqzGEOUb10o5lqXpsdc2coL6FE/K//DZ+esaNuHWbUELmycnt4+yT
	 /fGJfrv/sOmpzWuSa2J60YD1QSiR046GoqzEsTYPE5oUlO9PZm9GJBqS1Bnv6T2FMnNW+
	 c4sgZhOpxZX9fs2+yM3cdsQJeKOublL23WsvljRAwFuWo7WpVKwyhmJ+lMp/qiQ963htF
	 Z1NfGOVLEhXgKhMbpVLMdcNE4RTqt+OHCYs0ZiUHc+L7NDmAC8FXhsCxlfJZpBykAjG4w
	 VdT3cA/Vi+vZNc7DZ2EKmcJ9LGpa2t71aLZfUBl0qZRBXBFV9rCYideyJoxbw6ef0Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I1oAW/hsxvAvxX+Ery6NaULry0Uf1XuZFj+AayOx5bE=;
	b=0+qeuupPut8ZajUBqNqoqwG4HKvAPaJKvKr/8C9GNhPoEN4YSMFK52Y/Xe5+QGlIXVXh
	 +KlGdCodE7Af87pIvcPXfzjvx/PNmYJcKKZ4zFDAWUePaThah2e6py3hPjkXQEChtLr1L
	 9zOdPD6Blyjkuh47AXOMOSWLSrb+G+ZCJtZS4VoA2czYGa/622rT+MXjOoWNFaud3vydx
	 VvqubhBR0L2sDnZq4OhaBk250r1GNJif8oIujoiFfUiL8W1VInZJ4naRctV8vk87bqV1z
	 wsf1m3iwiantV/tSJMQuqLXuCkZqSHJj00fNxHA4natEjimlWPW3Wu5zrTa4snDW+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hzHvJBJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0CE606A31D;
	Wed, 16 Dec 2026 17:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hzHvJBJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8691F00936;
	Wed, 16 Dec 2026 17:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442060;
	bh=I1oAW/hsxvAvxX+Ery6NaULry0Uf1XuZFj+AayOx5bE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hzHvJBJ2OCPi8a7j++KeJQCN5Iy3usEHyN0vrmJ+TIyP9cHg9QTMgBQpNOSXDSvcM
	 jw6rZWamGIA38F1IHN18VwClktTs/dFUPBQjpnByBXzO/Gdm+xf4ng+4pUcd9GocU0
	 aIuot87OrfQQxgEOLmwzLxqptYaidn59IWvr4TuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 647/747] Input: wacom_w8001 - use reinit_completion() in w8001_command()
Date: Wed, 16 Dec 2026 15:51:57 +0100
Message-ID: <20261216145322.913202436@linuxfoundation.org>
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


