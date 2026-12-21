Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869377;
	b=sK8mJ/sbAbCRnQnmjbNcP4/GPnPANfUnpzz7kCZP5+Sh20INbOJEpqhRXu5Ihq+MBqLn
	 MwjJFEQICH8KPUWlSbHqA4z1ZmIJKcnPgHOgKZRdgjbIBHTQRbXx3EAfTmz8/f86TQnfW
	 31XOZjXXI7gZbi3gCQYvgkraw/KbOBl9M61bHH6crNXa4Q+99MQs+x8GBAyosYp/WPU86
	 gQJkC5DDV90aXp6i+SJtj5qiN/BiICKnmXJAKTbkoZ5+Y4TTzwet/O0n1BZF0mumwYLVf
	 oCZF6AsuwBpZ052sVJkkpg5sKfG818tt7f1PrJT+smlk4LxHn+95GZeHaCJY6inQEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlQ8Pudejm9CPDao0MTQBlgFo5U7sJX/U639jVy2mgo=;
	b=CezIQaZTjBh60/vewTBF8TohdCkTWmViPBe5/v1XV6L8s6E8/88ZCfIjI/nUaeRNFief
	 XTZGSFXvC8xqrC5i4jhH0uLGBSeZ0v+jSCbUhNyFfyxZjp/q8+j8XPo/EOW9XDd38U3pR
	 21UeYMox03IsTTYJ9ccn/pc9UVgqxhU9nkzrn20NkzrKOMCbfhu/5Wbvxy6wI+xiLMwV+
	 G8bthCLTz2ZySAGJcPUF6o7/5+WRB5Z/wNetQaOF4KJ9xeqPPbSJw21Ze3hlzkBEWbVTx
	 KGlmYrNNf1JwARUCuesi4rdgdYsyxz0SbcMQS+rGmcq5LucmbiSbMsaK6ISHSEyN7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvN4lIE7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD3F606A680;
	Mon, 21 Dec 2026 16:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvN4lIE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E67C1F000DA;
	Mon, 21 Dec 2026 16:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869377;
	bh=OlQ8Pudejm9CPDao0MTQBlgFo5U7sJX/U639jVy2mgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wvN4lIE742uMlgtTNj8o1vXqfYY+DGc5en0AT3iCF0kyx1HzHCZGbwdSwL0WHi94P
	 5UiYDo2hp68n52XYXqqIGIfz9wjk2hNpH7cIqrEhwdg+G6F4i3/87EHbMS0u/d1EB9
	 1c4zewZHW7YJ9TFKPK/ElCRHK+7JMH4iiTjySnUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.18 013/336] can: j1939: fix "struct j1939_ecu" refcount leak
Date: Mon, 21 Dec 2026 16:49:14 +0100
Message-ID: <20261221155103.628389798@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

commit 9b66149381ebe95f37deb294b55002d0ed241321 upstream.

syzbot is reporting "struct j1939_ecu" refcount leak, for

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed.

Fix this problem by making j1939_ecu_map_locked() no-op
when __j1939_rx_release() was already called (indicated by
ecu->priv->rx_kref == 0).

This hung up problem was reproduced using a reproducer [1]. Oleksij Rempel
has confirmed using this reproducer that making j1939_ecu_map_locked()
no-op can cause UAF on "struct j1939_priv" at write_unlock(&priv->lock)
which follows j1939_ecu_put(ecu) in j1939_ecu_timer_handler(), for
kfree(priv) is synchronously called from __j1939_priv_release() from
j1939_priv_put() from __j1939_ecu_release() from j1939_ecu_put(ecu) from
j1939_ecu_timer_handler(). Fix this UAF problem by holding a temporary ref
on this priv.

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-love.SAKURA.ne.jp/2-repro.c [1]
Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Reported-by: Oleksij Rempel <o.rempel@pengutronix.de>
Closes: https://lkml.kernel.org/r/axE0Dt6YtYYgDsUx@pengutronix.de
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Link: https://patch.msgid.link/96026392-ab88-4dd2-9623-f3e3bef35cec@I-love.SAKURA.ne.jp
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/can/j1939/bus.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -61,6 +61,8 @@ static void j1939_ecu_map_locked(struct
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -167,11 +169,13 @@ static enum hrtimer_restart j1939_ecu_ti
 	 */
 	j1939_ecu_map_locked(ecu);
 
+	j1939_priv_get(priv);
 	/* The corresponding j1939_ecu_get() is in
 	 * j1939_ecu_timer_start().
 	 */
 	j1939_ecu_put(ecu);
 	write_unlock(&priv->lock);
+	j1939_priv_put(priv);
 
 	return HRTIMER_NORESTART;
 }


