Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441888;
	b=P63xAdrD4MNQJD+DHcVLRgRyxS3cTiUcTDVYsbUcT2UY0SXs9ieguud8zqNmfxMQ3OHO
	 nE9135c9Q3DrHKgX/GOF2jEY5woTH1LKLNgUnafmL/p2x7qvRNTV94LQGAE4eUVJIBMuP
	 pBXnaSoA3Fw/ZtiPUEKe0UK2HD/4a54pVL3gStx6gVjxzfmMIcc2UH/P8tM/IOHONoRYX
	 mdxu62MyV75iKbQzyv3DMgqzFYnmeI3vor74HryMEqWmmKwRc4rJZXDIF2oqW7i+P8Sfl
	 91O9r3PvWS2Hdg7wltsXMV6gJ3TTpWEwE8qnk4+QKbMb4uMN4WBAmaHghfUZ69KCS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2j8xfhqmGmDVMHbm5dKv04WBeAI6YZvpLbAI5orC7y0=;
	b=k4ArKLAVAKFNNTbpgbAz14drkQrIrOp5guIEhW64TzeusXZ7V1GhULLbsHGF6/i3Hxy9
	 fkzgmnmFqBJ2JFJTx8Qt/1LiGQ8PvfDxp+ECD6OPmRH5jcqTd94Hqd6azT8wbmYAKRgrF
	 U40J9cwGjCAmNS4OHCfTlxdNNyOVm0n5XzkFROCEptD/FEvak4FIQH0q2hSCMeZE5p+Su
	 c7VGdtIUDC8EXgjUAlMVXt3kqrULK9lDjB7YcAhJC6xlEvBG7KlZF5OqGXA9rY7cOdPUy
	 bSoCPsSjyA0Wng4SGLKXYeE2LlyUXgN50uQoVSP5GvMeTrzS8YVCwcw4zv5FSzLlGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r1aS4ypi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD14606A31D;
	Wed, 16 Dec 2026 17:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r1aS4ypi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7871F01562;
	Wed, 16 Dec 2026 17:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441888;
	bh=2j8xfhqmGmDVMHbm5dKv04WBeAI6YZvpLbAI5orC7y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r1aS4ypiJPTxFxT6xKBRnB5wrySdLJO8QHo6y7xKX9ZoY2ZZ8ouFYfkMPK5misUgb
	 W8buc96/GOjcjqEq1XJ0VP/BPRVZyq2OzIztYYRTKX4YfOeS4vD1Wky22PFdvjKXo/
	 kDO92y6L8XSJm6pahxiaWvYx2fqJNLuyx3/lZ2U4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.12 584/747] tty: reset ldisc to N_TTY on reopen after hangup
Date: Wed, 16 Dec 2026 15:50:54 +0100
Message-ID: <20261216145321.408775232@linuxfoundation.org>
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
@@ -1359,7 +1359,7 @@ static int tty_reopen(struct tty_struct
 			return retval;
 
 		if (!tty->ldisc)
-			retval = tty_ldisc_reinit(tty, tty->termios.c_line);
+			retval = tty_ldisc_reinit(tty, N_TTY);
 		tty_ldisc_unlock(tty);
 	}
 


