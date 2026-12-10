Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913372;
	b=eLJ1kAlPMofcbknjmriMDd0NeWGxpOFK/YkWDY0exFlYevuWp9uCjitPUmaNIAO7djaB
	 65pSsiJiwGP9j7laUXB0SFvQeReN1d9lGFNVH68WvOhe6c5AAm4BYyYuR2epcgA5hw0K5
	 rg3cP1+mWiI99xiSRsgxEupUGkUaZiPoKGI+wz5UIYNBlVENUrm2NStkII+k1BYTUMJAv
	 xNp99vA1jNk4lrdmM5IaGL/NTckJYWfO5g2cltAp3qTia9tcGbrED0IW2GXTNf9L1YCJc
	 S6IZ5MJFPKlhVY6Oe2drlVIhBhlGGI664+VAq/92PI2V/k/6W+SNqQOupmKJG+YsjDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTi3zt306ptV313uiYbqoarhk04G9hO6SJg6XGBiFBk=;
	b=IMvly+51DujVQQt/+iHJ0g7ZX5wuzpUZ+qay4oI6nCihvxkeeTIvl3MSXSoMMuHnMKjz
	 d6rqAiuP5VVmxEeEBKBbweszXS6UqwwFV/QXjoVIndkcrieR5yVX6Al1t//y5oqbTNUA3
	 7jZIDAo7RZqs8pEaRAO0xpyNoF9J0Q6qSUJrpNDfZHS7nKndJGY+OcP+pJ5fpHa1h+Ol6
	 haPdmfAS4gbvsgp/k+DaOrjgAlNWfJtIkncYSiGo1KmwGl09lu/UQNMm3gh35JHlnBagh
	 crOuJxGCgU8JnhaluMWE9ljYE8aDpeyhJCDA7rli6q5NwASR5QFqSUqkXrzRvSusg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgkmcnMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42067606A32D;
	Thu, 10 Dec 2026 14:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgkmcnMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B74D1F0092B;
	Thu, 10 Dec 2026 14:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913372;
	bh=lTi3zt306ptV313uiYbqoarhk04G9hO6SJg6XGBiFBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KgkmcnMsha9KO66DeTvr7yClYxgzs3ubJVB0PGXvGirFeiIi+TlTusONUDGMGRqFj
	 FNU0A+Xxsh7FRPNPU6CEZEcjmjPRxcSiaKfEs+nNzffqwartWu7+cHv5t3/UNNRpSf
	 Y/DAr0ITAsThhqYDYT5UM9mHibIP2hx62PgThU6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+9fe3b8d9f5c64ff410a7@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 436/588] ALSA: usb-audio: fix list_add double-add in push_back_to_ready_list
Date: Thu, 10 Dec 2026 14:38:28 +0100
Message-ID: <20261210134043.019095297@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit dbd9d1cbf9700528c8595ab1fa7ef832e79821fe ]

stop_urbs() clears ep->ready_playback_urbs with a bare INIT_LIST_HEAD()
instead of unlinking each queued snd_urb_ctx. If a URB survives past
wait_clear_urbs()'s forced STOPPING->STOPPED timeout, its ctx is left
looking "linked" (stale next/prev) even though the list head has
forgotten it. When the endpoint later restarts and re-queues that same
ctx onto the (now real) ready list, and the old URB's completion
handler then calls push_back_to_ready_list() for it a second time, the
ctx is still the list's own tail and list_add's double-add check trips:

  kernel BUG at lib/list_debug.c:35 (list_add double add)

Guard push_back_to_ready_list() with a list_empty() check so a
still-linked ctx isn't re-added, and make stop_urbs() actually unlink
each ctx via list_del_init() instead of only resetting the head, so a
dropped ctx doesn't keep looking linked to that guard.

Reported-by: syzbot+9fe3b8d9f5c64ff410a7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9fe3b8d9f5c64ff410a7
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Link: https://patch.msgid.link/20260915163110.58124-1-ngocthang2710.1999@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Stable-dep-of: 5a6fcabe156e ("ALSA: usb-audio: Don't queue playback URBs after stop")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/endpoint.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index b0202ae44b967..642463669a27d 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -446,7 +446,9 @@ static void push_back_to_ready_list(struct snd_usb_endpoint *ep,
 				    struct snd_urb_ctx *ctx)
 {
 	guard(spinlock_irqsave)(&ep->lock);
-	list_add_tail(&ctx->ready_list, &ep->ready_playback_urbs);
+	/* ctx may still be linked: a stale completion racing a stop/restart. */
+	if (list_empty(&ctx->ready_list))
+		list_add_tail(&ctx->ready_list, &ep->ready_playback_urbs);
 }
 
 /*
@@ -1033,6 +1035,7 @@ void snd_usb_endpoint_sync_pending_stop(struct snd_usb_endpoint *ep)
  */
 static int stop_urbs(struct snd_usb_endpoint *ep, bool force, bool keep_pending)
 {
+	struct snd_urb_ctx *ctx, *n;
 	unsigned int i;
 
 	if (!force && atomic_read(&ep->running))
@@ -1042,7 +1045,9 @@ static int stop_urbs(struct snd_usb_endpoint *ep, bool force, bool keep_pending)
 		return 0;
 
 	scoped_guard(spinlock_irqsave, &ep->lock) {
-		INIT_LIST_HEAD(&ep->ready_playback_urbs);
+		/* Unlink each ctx; INIT_LIST_HEAD() alone would leave them looking linked. */
+		list_for_each_entry_safe(ctx, n, &ep->ready_playback_urbs, ready_list)
+			list_del_init(&ctx->ready_list);
 		ep->next_packet_head = 0;
 		ep->next_packet_queued = 0;
 	}
-- 
2.53.0



