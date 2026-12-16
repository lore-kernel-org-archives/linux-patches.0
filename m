Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443756;
	b=OkFOX4O0Fkcvpwm9dn9zrKqd88+9ePjjpkJ0YkZQY6JUzQwnXRTg9k4RPHIITqxaS7Wv
	 yAd0tk+G6B41J+fWt/8cEAD7tMz8TyPLYTEaPgkLKfAZ/6O9VRGqvPKQkjJHvnMVAwX6O
	 pJ+9bXzbspyFdbghmhzSf36+/oTTaC7RoQcYb1tVKBh/t06DzRK6FONGTKL4K1sInNDcL
	 t9CmBb5V58N3zdmxvXLbJItz0o0Rwe8+uSEPFzvqpUUBew8BWdSUmtEowYLloSNAezFQE
	 LBBKcQhQyhmfwuvLWv83eW0dlo75IeMd8/40FHlf8eg8KhndyAyTiCtreu6sEDNkBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcVDOlmAgdbZ1Y4EApWnZw5sMbbDZl6yMtaoNoGIa/8=;
	b=45O6U3NtFB1abJFfTcKvTYx2w5AS/v2KyuoBtYxzGnX6n4E8kjq8PTFWZt0FCv+w7XOW
	 1pB7reyWbsXXpMEpW1vhYZaOnMU9dzHNTtvmoLAgy51IqXlp8tN74Fa25J5pWAbVEToQ1
	 G8QORKSOkDZ0OsMcWzLDM24t84VPiYiuv0iNS0jHW01GHTIqSec21uaFvr2oCYNaw0tQF
	 iM5FfyJyU0Yq/vfKruvd6DzmhamqvoBu/Xj9nXatCZt5DklaUlMbQnaX9yyshIFRhTU6N
	 zz9f9+2a60fov/c0k7KbetJrrq8DJyIaVv2bc6kw8bzwH6JA8/+h5kqAZPNArUw7YQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2kF9DMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6EA606A68A;
	Wed, 16 Dec 2026 17:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2kF9DMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937141F00936;
	Wed, 16 Dec 2026 17:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443756;
	bh=kcVDOlmAgdbZ1Y4EApWnZw5sMbbDZl6yMtaoNoGIa/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B2kF9DMxpv2a5aUTdTstaDPc+d8TfrcMCWw9k3560n/YB4jN2i51A/HVemItNIdIr
	 AOjaQV41GP7hanIqbvnW8p+wJF//H/79vR927n7pY9SavU/GlM86Z2QHjGDX7vktGB
	 1/py6TCgd/EwpvJZlBNriqdqa3OoM3fdfhd3QjhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 500/631] tty: reset ldisc to N_TTY on reopen after hangup
Date: Wed, 16 Dec 2026 15:51:16 +0100
Message-ID: <20261216145307.477066474@linuxfoundation.org>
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

commit 699fe2b4c55beea9c9a1e98cd429212eeee1fc36 upstream.

Line disciplines should not call into a TTY driver for a device that has
been hung up as the underlying hardware may have been powered down or
resources may have been freed.

Since commit 638b9648ab51 ("tty: Fix the ldisc hangup race") the line
discipline is however reinitialised on hangup which means that ldiscs
that register class devices on initialisation (e.g. N_SLIP) can call
back into a TTY driver after hangup.

Commit 892d1fa7eaae ("tty: Destroy ldisc instance on hangup") later
moved reinitialisation to open() but that still leaves a small window
where an ldisc could call into the TTY driver before the device has been
opened.

For hotpluggable devices, open() can also race with disconnect,
reinitialise the ldisc and leave a class device registered indefinitely
after the underlying device and its resources are gone.

Fix this by restoring the pre-2004 behaviour of always resetting the
ldisc to N_TTY when a tty is reopened after hangup.

Note that console ldiscs are still reinitialised on hangup but consoles
are special in that they are not shut down on hangup.

Also note the line disciplines currently affected by this require
CAP_NET_ADMIN.

Fixes: 638b9648ab51 ("tty: Fix the ldisc hangup race")
Reported-by: William A. Kennington III <william@wkennington.com>
Link: https://lore.kernel.org/20261118145636.3534234-1-william@wkennington.com
Cc: stable@vger.kernel.org
Signed-off-by: Johan Hovold <johan@kernel.org>
Link: https://patch.msgid.link/20261120112455.1353962-1-johan@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/tty_io.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1357,7 +1357,7 @@ static int tty_reopen(struct tty_struct
 			return retval;
 
 		if (!tty->ldisc)
-			retval = tty_ldisc_reinit(tty, tty->termios.c_line);
+			retval = tty_ldisc_reinit(tty, N_TTY);
 		tty_ldisc_unlock(tty);
 	}
 


