Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917841;
	b=o16aCnn9vnJz46UMmvwuCAZoq/vFYF5Luoh5ZiojvBmgMoSYLaJI5rA9J7CAoeLCWIeG
	 4R0mTRTuP5eYoTti1EZXotH1Ew0p0Hmj+0e4E++Y0vvLe3dbjNsU7qAl36Nl3QOsYpH4V
	 TyDyFmhn673jKEkxlzuKAaP0CuCfHhHvbMHSMXQf1z7zWZWA5MqfAdzSsT3V0UO6tGMP8
	 FUGaW2xt97GPBe1b1i2J8zUk47vd7ADEaIIRfbsWDiY74AwHcD05KVN0qu2AcPh9BOiCZ
	 RqJJDp/Yd8af85ahWMavBlmf0s1gFtTcdiEXionpDz9sXwvocMevhr4iBT8N9+jY7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jgd6WZwvZXTxjkDa/gpuflItb8bTrVO0nMZMhf4y32w=;
	b=xhhXcD4AZ7AYqaO92ulCcfJ6GyRkykHV8xk5A5a1X4XOpDsF9CBuNYvu0JdDUoGnCuT+
	 ykonuWItr9E/9y1UscjfOQY0o2TNrZ14DaDEP/5buG34iahWsCkIklEltVRreUyVUrCAA
	 J4UY+4ugq4kL5ravWs1ZHdNH0r0GfytMQzLHjsNzGOcuId7iDbdFx5ZOBshS0XcjESIff
	 gAHaIuL6rsUb4Mwny4WuY9Bm4Dp8rP2GnTaI2Tu6RssrpovxjZ+QMvbNRcdics6A+eulo
	 kGYHwzXjrkN95NzBcm/u4evPyUVi90FUKNrSQ0jC5qn2YwCzT9k/39SVeCVZDI27wHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rMeWzpdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E75606A31A;
	Thu, 10 Dec 2026 15:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rMeWzpdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317051F0092B;
	Thu, 10 Dec 2026 15:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917841;
	bh=Jgd6WZwvZXTxjkDa/gpuflItb8bTrVO0nMZMhf4y32w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rMeWzpdHJGv5BfPVq6iCikHImxXtpjrrtoAbKu0jyZh3bITVbl0bHF5EHNsU3vgzq
	 Wx0qwQn03F9qJt1zwRLZbL/ObrTbYuNWdWcv+dmnv9YrfjJKOl2Vv9sr7/lvLOp7Ck
	 GCIgoZCRzmG+K1gOTwqV4UaczyDlv+E7srz39v8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rongen Wang <security@nitrohex.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 373/443] ALSA: timer: Protect the slave instance flags with the timer lock
Date: Thu, 10 Dec 2026 14:39:36 +0100
Message-ID: <20261210134030.008115914@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Widened the existing timer->lock critical sections under slave_active_lock in the slave start and stop functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/timer.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/sound/core/timer.c b/sound/core/timer.c
index 4abcecdf771b6..1bdc52e6ffa4e 100644
--- a/sound/core/timer.c
+++ b/sound/core/timer.c
@@ -592,14 +592,23 @@ static int snd_timer_start1(struct snd_timer_instance *timeri,
 	return result;
 }
 
-/* start/continue a slave timer */
+/*
+ * start/continue a slave timer
+ *
+ * slave_active_lock stabilizes timeri->timer.  For a linked slave, hold
+ * timer->lock across flag updates as snd_timer_process_callbacks() does.
+ */
 static int snd_timer_start_slave(struct snd_timer_instance *timeri,
 				 bool start)
 {
+	struct snd_timer *timer;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&slave_active_lock, flags);
+	timer = timeri->timer;
+	if (timer)
+		spin_lock(&timer->lock);
 	if (timeri->flags & SNDRV_TIMER_IFLG_DEAD) {
 		err = -EINVAL;
 		goto unlock;
@@ -609,16 +618,16 @@ static int snd_timer_start_slave(struct snd_timer_instance *timeri,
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
@@ -671,23 +680,26 @@ static int snd_timer_stop1(struct snd_timer_instance *timeri, bool stop)
 	return result;
 }
 
-/* stop/pause a slave timer */
+/* stop/pause a slave timer; see snd_timer_start_slave() for the locking */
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



