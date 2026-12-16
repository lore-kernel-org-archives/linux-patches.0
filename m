Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445509;
	b=h1JqJSxX9S5DgdoyHZopP4Nj6xHN62amXebJlrgExzm4TTdKwHffLYGZGGZSmbCtimez
	 +NNwlWjO/RIzuoCdpGYK3ijWXURtiDx6Uoq1YezO7cb02rV3L99dRijn84/n96mre959B
	 yI0lHyfp7V3Vi/kgCRrsUa475Q1AjGJyJ2gszffmon5f0/Pajfx8MjmXXF4/Mg0IhEOtf
	 6Mq88UB2XcqdiI+R+1+CHcJA1m0Ge/qgbCZ0ztey2iK8kGJOVXpFP2X8xZ3OAEproFcfF
	 RiXXhyQXDNGw/rTrJONRiLkMwSfc8d3JHZ6J6bfWL+TwwkASlNdvEYFu0VmiiUkka8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SxQduWPt+o7lQtaWGjrkPWRqmBeHwaZvZnA9FRuIb3E=;
	b=rQNMzVqvlaL4qEZXf1TyYZ0XgcbluSEN7S+rtCY03e7KDFrw9JLYVzRc0w9zd73Yn86p
	 Xieo22j1tJJGlCESfdVhzs4cPyEw+c5sfFxAg8JDZrxs9H2Sn7W3BjggVKhOwUd5VC/jm
	 kKLrA21vIXByH1OltJ71LNBeBGEN3q45uV5F5jC9KNMXT6hlIuRVjfF712cGiUZDYFVC9
	 dMrhOETnjUL86ECLx+Qj0KRDVo3Rn43wInDcdT0u5lOOJVMo1cRF+1CiFYWuoQCXCqshF
	 2xNTLoihFSCvltPJ8epdvokJI0LGe4pg5CppVgWYxE15C+vHKHhNEZbpOKy6CECsGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D9KhQVDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83004606A31D;
	Wed, 16 Dec 2026 18:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D9KhQVDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63951F00936;
	Wed, 16 Dec 2026 18:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445509;
	bh=SxQduWPt+o7lQtaWGjrkPWRqmBeHwaZvZnA9FRuIb3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D9KhQVDDsft/y7y8W+NzlgjiA823MZcFIex87RJTNhYspC3E70I7/Fm1QyZqLpHF8
	 Fw7JB1HicIf/Frs7pZtueECjHpCKeetbyQ6NNnO3wBfVDAKMsvmj0h1l9jWYDqz58q
	 h+gTkdXU+iCVXbZYKOugHSQLqs0MaHDXjz7bd/z0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 485/540] Input: wacom_w8001 - use reinit_completion() in w8001_command()
Date: Wed, 16 Dec 2026 15:52:22 +0100
Message-ID: <20261216145259.632216581@linuxfoundation.org>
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


