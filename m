Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443901;
	b=aU86X11YZiDxj4CgH9N991IUMcrm2o4lVQxuDhJFAfSUcHMlQs4/hmFpPYDsSXs9bxq3
	 fungdu/ffxghf3YNv4AjmT+8aw7o+ZuZD8AQco7CC0PCZB7Gtr70mnDo6APPEkQxI910P
	 QoPNo9s+YYj4ZtZ5GFPcCvEwic5/3hiu/i7KnZN1sHKz1kJVl8qtNdJTrPB45FC29OQbR
	 ZHHnnML1vttOKtUcDG/qPHm4vekL6srBgdRnZY/F5aOQkg9kz0qaFMQXRRiWVMq+u51IM
	 Wls3x5iyKZZOM/cpVaYMtNLBo3u/g2J2F8SVEX4N/rDp9wIDrZjX9F0vQA6mtfLS5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vBHbE9OUunNZ996jQTRtYjD+MF9LYY62q2GzjCjVtBs=;
	b=VVM/S65uY5LnS4Z84o1eOqr0G3ZrEJpJAiQLxJYDldz+6nRaXyYFSvGNPs0Tk6aoHHgY
	 Y2vWwRJv01YCZ5Ygxztz0jFZ9XmLUPIJ0M9w2XPU5RSgXfmFrcwnmBt13QgAJrT5XiGEl
	 SMVWOM4AkIih793Ad0vwqaoc3aiM6KKZahI6+ecrbi9qCGBcr3hHos9fX4npKRyWKyMPu
	 uz+3D49DeeHa4cMeFJTrw5mwUsbgQqS6B6eGEjZRNwmJijnqQh38KOiEXWPDZKu/vlETB
	 hSdgoqSMQYM2KzL5UTMjXYVEeTFTU0HxKX6/UnAnjivIA0Iq2fhMT9DIxWJOcywNHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Vs3fFUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BF5606A33A;
	Wed, 16 Dec 2026 17:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Vs3fFUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221881F00936;
	Wed, 16 Dec 2026 17:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443901;
	bh=vBHbE9OUunNZ996jQTRtYjD+MF9LYY62q2GzjCjVtBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Vs3fFUkmUnlR8OvJx5z8RecjiCNF528cbeXAmOP3dJomrE20bqfpY7kfBQ2a6GYy
	 1mcjLyG2p2epCSDvV7ocYf3Izj5rR2BY9Aw/xaThF7vAg74yOhBpSQSG+NkbrtVqHX
	 cIrYHA1fAIAxDeG71dh7eh7OP8fBn098Vakfjydc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 551/631] Input: wacom_w8001 - use reinit_completion() in w8001_command()
Date: Wed, 16 Dec 2026 15:52:07 +0100
Message-ID: <20261216145308.843611025@linuxfoundation.org>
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


