Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439342;
	b=jEFeNzUrtGlEAjjrgQ+SdCOFxn/NwiL3v/0wX0F5DDDWANuUk+nr+7R5YnterG68iDhE
	 ETMN0zGoypE8EsQPoW6odoO+HD8gyBCDoSvyMlQLQ52zecq7UPHzwaNYyH22S0qiXsKk4
	 twTqcO+NTiyK7kVTpb2ug0uZKjzTec04K+g5fKzzN1IBQwqFTiuPEOHM9jJIUWmbZmz0+
	 /MZKnpo6pAbnxwabfFuUjaNHr8f/NTMETDmahWwctel+bM5oES+s4CijpUwbC///yuBXz
	 Ujjs6R7vTDYSViKXoWp/eKrkqpiT7E6K8aLphhZiboWhr+gJL8f1MggbwB6Ff025SaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8P5k+7RC/pjzAOxb0zeICgWY4TISXwwYrNCJwEGIHnM=;
	b=lbjTcx9wEMgallOPndWG6NnUH6Wkuuf6yvAcl2/uwMGyaqbNjAcjFz6F8eOTkE7DFCVc
	 oHJHpAskANC2F3alfw41eX5rPP1HZYBTBS5TtBxles7IFy6T5iR1qSH2zlYH1mQy1/ugm
	 8fUSo//qdJ0w9zM0FJd8VMjClY/llgE3a7zNbKMnbuzM/NVXtrxz6LzBcKP8jMKKqzLz+
	 Fd4SGg0GdPQ2OUeByM9ovyR9YB2+RcLyBx0DGVKLWt3HQrW2F9H07Ya+eZd8xPSU8R7Y5
	 TPmqxHF1fd2xDZQ/ye9zblsf5iXL2fSAROgvLYNaYDmYluXdH6o6zs1WGAwPEUGnv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0WnUpTcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98CB606A31D;
	Wed, 16 Dec 2026 16:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0WnUpTcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089E01F00936;
	Wed, 16 Dec 2026 16:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439342;
	bh=8P5k+7RC/pjzAOxb0zeICgWY4TISXwwYrNCJwEGIHnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0WnUpTcxkQV+lb0WoG0rde71WO9Mal5AdhL8ByTc84WLGbGTbPV4LatJBeo7Bkz80
	 hysRkIKAknHxD8ezCMbO1hKDyerUmdZWXa7YwenuyC5A1iq4xz2hGZU0qUq/aZwQ//
	 XHb8AF5BdhdVFMPbo51HXXwQybKNjBLG5UTGrmxU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.18 663/986] tty: reset ldisc to N_TTY on reopen after hangup
Date: Wed, 16 Dec 2026 15:48:42 +0100
Message-ID: <20261216145344.791479269@linuxfoundation.org>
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
@@ -1350,7 +1350,7 @@ static int tty_reopen(struct tty_struct
 			return retval;
 
 		if (!tty->ldisc)
-			retval = tty_ldisc_reinit(tty, tty->termios.c_line);
+			retval = tty_ldisc_reinit(tty, N_TTY);
 		tty_ldisc_unlock(tty);
 	}
 


