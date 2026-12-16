Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445389;
	b=e7uQGFAoRKAFFKVqIvbjHpuU1POlZ7LQmhFqjKs1+kgDADHUEXX7BCzK5KoCT07Fvpt5
	 KOhEle4cF9luBTIHBwDHcJpf+ki3wxmguIwpkr8oqqMKq+pdTTkQWpcyx6E/vXxyjGkAZ
	 mgVjbaLS1TtkSXdQ1VRluvNIc/ZUW/BynSIGsZjkdFHfBx/1GopxdcpXmMxaLfLYPTQSr
	 QD+PNQDTFHGsBx/Qq7UsCgRYosSpCZtmP70WRJBJ5AYPYQIgQnGef2o5UygnhDRvgbtH7
	 6KYV5fUZPJCMlXT3Lxo6hl474D3wXh7TE1p5OoPBDbE+5AyCbr4Kp2Frs4HihcL/isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AiDHNKYWEtUDLY8UBBDQkc8RXK9M15q94elcw4zNiuQ=;
	b=I1qN/KjSRBHLOF6aPBi0orNSGBTzEPbw20sRNVy/PqKIoWc15lQ/NURz3286Ak6U9TvV
	 MXT+s9px33v7FqbVUCb6oMXG/Pi1PhuohEA+pi0egJE911YOxWj2nR8cHinlY2sMHIuqX
	 URqJ26T4ToqXcUkSTC5VbUgXvKOp2IlsrSZlw4mXj1oD2D+2VzjbtRJus0jsKLJJoWTbO
	 CpP/YMWnH5KdgpEkeGN23zHzOhKR6AZvnt/OBUjIF9JmTF7talm6c1eMvg2lh5aLWmmrr
	 zS8gAUvzZaHfs7GM/nr7EaTusfJIKh54Q1PuweGLvQBIBvNcncaDYTP06Jj/A1JXY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="2To/Tol3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB4F606A31D;
	Wed, 16 Dec 2026 18:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2To/Tol3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A004F1F00936;
	Wed, 16 Dec 2026 18:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445389;
	bh=AiDHNKYWEtUDLY8UBBDQkc8RXK9M15q94elcw4zNiuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2To/Tol32m5M9bzxhnMn7SH36yZLEeMAtsslajbuMSjogCqgPqxRvs1ofuQ/h2KRX
	 xv8B0dzuoyl1/u7ppWOLUai3vwEbuCjx6JG00qAMPGL18sdAf2RroQ+0kcN+zvcPSK
	 rqamiJUwsNkaIJbyl6qHSVryaPbDx1xcftWg/bQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 442/540] tty: reset ldisc to N_TTY on reopen after hangup
Date: Wed, 16 Dec 2026 15:51:39 +0100
Message-ID: <20261216145258.500310080@linuxfoundation.org>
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
@@ -1358,7 +1358,7 @@ static int tty_reopen(struct tty_struct
 			return retval;
 
 		if (!tty->ldisc)
-			retval = tty_ldisc_reinit(tty, tty->termios.c_line);
+			retval = tty_ldisc_reinit(tty, N_TTY);
 		tty_ldisc_unlock(tty);
 	}
 


