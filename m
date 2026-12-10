Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916541;
	b=x7UwL4kc04vamhWtT0gAYpSdJ6JnOHoAzDqCUFA5JE8IOOBYnKCxOEPu9esKmqfK/zwk
	 r7pVTA52Yb+aHh6IDRXCGmL3/8qUEKc5ciRHlZ9XyzxBhBhHFbRZgPYfNlSLcVmKEtASm
	 jlMijxUYUhL6iZ9G/87JJSAaPZ2a9dBlF3PJelwRNK1/PoNIIsr3YiHLsJ1ZzEtuQQia4
	 ZLdjyoXYa575oRokFY/cdzJTOL4kY/E1bGZEGv4Yryq4HrkrBYDaTpcGwMEvuuq3vZ0e8
	 d4rM9t19H/Pr5YCcvmA3cuVYS1HXEeb+zTOob/N4lVRVBcnooGm3mbc2b7pSKon144Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eLcVQtG4z+jPixiYhVl6VfJpI94yAQOsnMbNE2Qji6w=;
	b=zKPTqkcAsRasJ2w1llDf5vNt/DbSsnfAJ9zjHJzU0oTfvqEvLGbr+YbNZxRU2XnXub6M
	 a4eX5pEwZ6/DRKLVMyInfc5gOIW+5EAGvgRmu1kAGNDzIiR75VAHn3lA3gheOqEuRuBN4
	 00lmS4WM/lWv7uOFOrLgAnnYFcNR480i19McLfptdWFkleWvKTYA4iVv3I7375K2YL0iK
	 nLxU9Jg/n7tXlBrNyjPbXqxk3dSL4HuM0NSLaWVGJwmFE1au7D5ptuPunNtzZOw5NUU44
	 u9bBC709aHyNwwNCprRIcoppxUkUw3IvQmc5SQ5O28XIDWVYXhU9bVgLAGSC8Gu7kOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1emKbZch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8A3606A31A;
	Thu, 10 Dec 2026 15:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1emKbZch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B33E1F00A04;
	Thu, 10 Dec 2026 15:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916541;
	bh=eLcVQtG4z+jPixiYhVl6VfJpI94yAQOsnMbNE2Qji6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1emKbZchtiX57zoBRErtFXcH9bYEXod0INdBTEqllsN+sfknJlgTH0XLsVts3YNER
	 bo8U+W90jaTq5M8jh1aAnYgi1bdK3/rps3I4zwMjHtH5WF8JuQAzMZne2z1wqyCBOE
	 H4UDF8NNauWiCyc3VKUKjfMl9nj1mxD3tWuPck9g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rongen Wang <security@nitrohex.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 412/502] ALSA: timer: Protect the slave instance flags with the timer lock
Date: Thu, 10 Dec 2026 14:39:20 +0100
Message-ID: <20261210134034.094707427@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Rongen Wang <security@nitrohex.com>

[ Upstream commit 8e324d767bdc5ab38b0e1e921e786ff9ea514188 ]

snd_timer_start_slave() and snd_timer_stop_slave() set and clear
SNDRV_TIMER_IFLG_RUNNING in timeri->flags while holding only
timeri_lock.  For a slave that is linked to a master, the interrupt
path updates the same word under timer->lock:
snd_timer_process_callbacks() sets SNDRV_TIMER_IFLG_CALLBACK before it
calls the instance callback and clears it afterwards.  Both sides do a
plain read-modify-write, so when they overlap one of the two updates is
lost.

If the set of SNDRV_TIMER_IFLG_CALLBACK is lost,
snd_timer_close_locked() does not wait for the callback that is still
running, the owner frees the instance, and the interrupt path clears
the flag in the freed object:

  BUG: KASAN: slab-use-after-free in snd_timer_process_callbacks+0x269/0x2b0
  Read of size 4 at addr ffff888007e5cc10 by task poc/90
   snd_timer_process_callbacks+0x269/0x2b0
   snd_timer_interrupt+0x7b8/0x1100
   snd_utimer_ioctl+0x7c/0xb0
  Freed by task 91:
   kfree+0x127/0x3b0
   __snd_timer_user_ioctl.isra.0+0xe93/0x28f0

If the clear is lost instead, the flag stays set: the instance gets no
further callbacks, and closing it spins in the drain loop of
snd_timer_close_locked() with register_mutex held, which blocks every
other open and close of an ALSA timer.

Take timer->lock around the whole flag update of a linked slave, as
snd_timer_start1() and snd_timer_stop1() do for master instances.  The
callers hold timeri_lock, so timeri->timer is stable, and the lock
order is the one these functions already use.  A slave that is not
linked to a master cannot be reached from any timer and needs no
additional protection.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Rongen Wang <security@nitrohex.com>
Link: https://patch.msgid.link/20261126-alsa-timer-slave-flags-v2-1-8e07a536fea3@nitrohex.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ sashal: Used explicit locking in snd_timer_start_slave() and snd_timer_stop_slave() instead of upstream's scoped lock guards and helper functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/timer.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index e7cf47104257f..ebb0850e4dab3 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -596,10 +596,15 @@ static int snd_timer_start1(struct snd_timer_instance *timeri,
 static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 				 bool start)
 {
+	struct snd_timer *timer;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&slave_active_lock, flags);
+	timer = timeri->timer;
+	/* The timer interrupt also updates timeri->flags under timer->lock. */
+	if (timer)
+		spin_lock(&timer->lock);
 	if (timeri->flags & SNDRV_TIMER_IFLG_DEAD) {
 		err = -EINVAL;
 		goto unlock;
@@ -609,16 +614,16 @@ static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 		goto unlock;
 	}
 	timeri->flags |= SNDRV_TIMER_IFLG_RUNNING;
-	if (timeri->master && timeri->timer) {
-		spin_lock(&timeri->timer->lock);
+	if (timeri->master && timer) {
 		list_add_tail(&timeri->active_list,
 			      &timeri->master->slave_active_head);
 		snd_timer_notify1(timeri, start ? SNDRV_TIMER_EVENT_START :
 				  SNDRV_TIMER_EVENT_CONTINUE);
-		spin_unlock(&timeri->timer->lock);
 	}
 	err = 1; /* delayed start */
  unlock:
+	if (timer)
+		spin_unlock(&timer->lock);
 	spin_unlock_irqrestore(&slave_active_lock, flags);
 	return err;
 }
@@ -674,20 +679,23 @@ static int snd_timer_stop1(struct snd_timer_instance *timeri, bool stop)
 /* stop/pause a slave timer */
 static int snd_timer_stop_slave(struct snd_timer_instance *timeri, bool stop)
 {
+	struct snd_timer *timer;
 	unsigned long flags;
 	bool running;
 
 	spin_lock_irqsave(&slave_active_lock, flags);
+	timer = timeri->timer;
+	if (timer)
+		spin_lock(&timer->lock);
 	running = timeri->flags & SNDRV_TIMER_IFLG_RUNNING;
 	timeri->flags &= ~SNDRV_TIMER_IFLG_RUNNING;
-	if (timeri->timer) {
-		spin_lock(&timeri->timer->lock);
+	if (timer) {
 		list_del_init(&timeri->ack_list);
 		list_del_init(&timeri->active_list);
 		if (running)
 			snd_timer_notify1(timeri, stop ? SNDRV_TIMER_EVENT_STOP :
 					  SNDRV_TIMER_EVENT_PAUSE);
-		spin_unlock(&timeri->timer->lock);
+		spin_unlock(&timer->lock);
 	}
 	spin_unlock_irqrestore(&slave_active_lock, flags);
 	return running ? 0 : -EBUSY;
-- 
2.53.0



