Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435740;
	b=QGbiAyG4Y2uH0EduE3vTuyg3tC3js4gD6iQMw++CXeWW8T3IdAV3s5EeeApruoMO7zTU
	 p+VhhuDezWzWdESrv73fNdgr5ID7byhOHWDuqcVF1wxZvWhMHVou5z6cA3xvDEp+lRw/q
	 Kyr2E25KsHTPJqvtRzJGvqaWeuy7GBXJfhHo4EwtcKwd8/oQVsGAp5h7N/LBhGXWc4szK
	 WRitpwTlNC4Y2nsuDseJO6MBnOUU0mPt0ro59TukCE2Lrfmc+TYgJwGlveCh3oB9ahhgx
	 GZL3FstC4A2Ir3hda6ixAvaFXx5IDkwS3o6m9JkeTBPBAI6ZKeEShzPDyxu5l8NgIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esrHGDkZ9pRdurdPj8xzgIcMzFjtLvHP7nxOvXqLSKg=;
	b=15BOaH4R3SxqE/trWwZ01H7vaeN7xG9ztRYZb4n4bNQDBzJuRB1GlpNW4u5bA4jI9K9Q
	 NmdWSqcGKTly3ff9mIfDkO36BKvmulNpRxXNJHWYWIE+s//qhhkwj0WarQ4TIG9j2jqNQ
	 l13mN6T5NYV4S3WbxTXlhd2uxlcygNtrkOsGhdeMq7TUfR8WD9msNp9bDTJhncxwBK8kp
	 zQmn9KI3kzZwplSp9ixMAJRa3m0iPvyk7uZlUbTdKNBeq5VUUEA/e1a2JJToe/ZUoijg8
	 W1SHSJEHYLSTSEwUKjRjK+KDDL0cNnwKO5pGBEXjI2nguJbdrEdmM+oKD66tlTJhGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdOhZ1VU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D7606A320;
	Wed, 16 Dec 2026 15:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdOhZ1VU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75751F01565;
	Wed, 16 Dec 2026 15:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435740;
	bh=esrHGDkZ9pRdurdPj8xzgIcMzFjtLvHP7nxOvXqLSKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XdOhZ1VUJaMJtN94+wWzI2q3gimJt27ilMqDEqt0IJbWzODmSz51sdk22eI1cxedl
	 QR4Ipzu+DQc83rhPY/uS0Hi13gpniK/ioCfa+ngQewfHTc3mD1lSnk/rc9U7xjPBoO
	 rHVUseWsNkDs2jV4xDRWUUy8RlzP+nzuX3uL54U8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 7.3 0780/1124] tty: reset ldisc to N_TTY on reopen after hangup
Date: Wed, 16 Dec 2026 15:48:41 +0100
Message-ID: <20261216145402.349140341@linuxfoundation.org>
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
@@ -1323,7 +1323,7 @@ static int tty_reopen(struct tty_struct
 			return retval;
 
 		if (!tty->ldisc)
-			retval = tty_ldisc_reinit(tty, tty->termios.c_line);
+			retval = tty_ldisc_reinit(tty, N_TTY);
 		tty_ldisc_unlock(tty);
 	}
 


