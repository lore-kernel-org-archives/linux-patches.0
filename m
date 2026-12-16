Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434975;
	b=Z4VGDN0rNWH782wv8pNgep8lQzE9NcG59jQtXTbdRWKngSWmDzk6bA2R/hvW4VcJxhmj
	 BFJxtjqgZTQKrDsP0ijcaaXjko4nzH2Q7C/qecU4Pr1fauJYPN1FxDKsmivmjkpq5eV9P
	 xpmZtRcqtutDrJup7GfJrSsiAuA7wGNCCt/JmK2FzrZ+jPuhDyYJKXyAXB6FYLu62CitS
	 O3/qAF3hFJfHttsQQHFR/H9m98vnYkdjbhmzt4aSdkdG+b+vLAuZyjNYnuql4Jgn2qyGy
	 9GXA0OTj16R2ENFp74E9W6Y19As9C6m6XZL1POUz3uqkWoj8GUgyJ77HkizbX8bIpEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hPNSEBnWGBc9XRCM2qruOE0VlOF68TkbWPKnpSRvh4g=;
	b=vX4wCJGlq7gNFKeRRpOu9Nn1dHqAFOOi6U44XC/O0c3Ud9/lvlJKal/IchYPCSYNojox
	 rhOEqCRa8XYsv93GbmV/2BFgeiq40lZ1bHVYN7PipwnTb81fx1jajiBD9pT7quoUVvxoJ
	 UoxXytJncNTOoygj6RzqJb+TZ+HTyaplXTXl2DszVzrdpl7pjKfuuLsY/CcOB2OW/PFbv
	 QG4VvdDRMK1dRB5mcTS1MJPzta56MEO6q6gJ0jqij03qQR+c75yaa/xZHD2woeqDThvX5
	 k4mOo6xEvc2hqPK2E7cAg0dbSyGlBn/1tivX/d+zk9uH2wD9obxTaKbD3nD+8VU3HoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4bTj5V8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CC8606A32D;
	Wed, 16 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4bTj5V8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9261F01568;
	Wed, 16 Dec 2026 15:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434975;
	bh=hPNSEBnWGBc9XRCM2qruOE0VlOF68TkbWPKnpSRvh4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4bTj5V8ss2C2n542XOcCkpxWj5L/agkjXxvoKCeNji/pgJ6APdapUTbb8TGRBzju
	 O2bQ3h2bPV5Q/qdYdHDH9zwvPY5anXg2AVcePrk5BW+umGnOHLzcNGxg7ssc2BMziz
	 81QB/YzE/s+DVjUW4VVZ7brOFuAFvUDHlq7B09w8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0497/1124] ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl
Date: Wed, 16 Dec 2026 15:43:58 +0100
Message-ID: <20261216145354.928801332@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

commit ffe0f6f3e264b2b1893b02b6568d1192833b651d upstream.

snd_seq_ioctl_set_queue_timer() for SET_QUEUE_TIMER ioctl closes and
reopens the timer for the given queue by calling
snd_seq_queue_timer_open() and *_close() with its queue ID.
Meanwhile, when this queue is deleted and another queue is created
concurrently, the new queue object may take the very same queue ID
with the currently running queue for SET_QUEUE_TIMER ioctl.  Since
those are different queue objects, the protection via q->timer_mutex
doesn't cover with each other, hence they can collide and may
eventually lead to an unexpected closing of a new queue's timer, which
could result in a UAF.

Instead of re-taking the queue from the queue ID, just pass the
current queue object to snd_seq_queue_timer_open() and *_close(): this
works around the race above.

Reported-by: Minseo Kim (neck392) working with TrendAI Zero Day Initiative
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261210165215.1285217-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/seq/seq_clientmgr.c |    4 ++--
 sound/core/seq/seq_queue.c     |    8 ++------
 sound/core/seq/seq_queue.h     |    4 ++--
 3 files changed, 6 insertions(+), 10 deletions(-)

--- a/sound/core/seq/seq_clientmgr.c
+++ b/sound/core/seq/seq_clientmgr.c
@@ -1779,13 +1779,13 @@ static int snd_seq_ioctl_set_queue_timer
 			return -ENXIO;
 		guard(mutex)(&q->timer_mutex);
 		tmr = q->timer;
-		snd_seq_queue_timer_close(timer->queue);
+		snd_seq_queue_timer_close(q);
 		tmr->type = timer->type;
 		if (tmr->type == SNDRV_SEQ_TIMER_ALSA) {
 			tmr->alsa_id = timer->u.alsa.id;
 			tmr->preferred_resolution = timer->u.alsa.resolution;
 		}
-		result = snd_seq_queue_timer_open(timer->queue);
+		result = snd_seq_queue_timer_open(q);
 	} else {
 		return -EPERM;
 	}	
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -402,12 +402,10 @@ int snd_seq_queue_set_owner(int queueid,
  * q->use mutex should be down before calling this function to avoid
  * confliction with snd_seq_queue_use()
  */
-int snd_seq_queue_timer_open(int queueid)
+int snd_seq_queue_timer_open(struct snd_seq_queue *queue)
 {
 	int result = 0;
 	struct snd_seq_timer *tmr;
-	struct snd_seq_queue *queue __free(snd_seq_queue) =
-		queueptr(queueid);
 
 	if (queue == NULL)
 		return -EINVAL;
@@ -423,11 +421,9 @@ int snd_seq_queue_timer_open(int queueid
 /* close timer -
  * q->use mutex should be down before calling this function
  */
-int snd_seq_queue_timer_close(int queueid)
+int snd_seq_queue_timer_close(struct snd_seq_queue *queue)
 {
 	int result = 0;
-	struct snd_seq_queue *queue __free(snd_seq_queue) =
-		queueptr(queueid);
 
 	if (queue == NULL)
 		return -EINVAL;
--- a/sound/core/seq/seq_queue.h
+++ b/sound/core/seq/seq_queue.h
@@ -85,8 +85,8 @@ void snd_seq_check_queue(struct snd_seq_
 int snd_seq_queue_check_access(int queueid, int client);
 int snd_seq_queue_timer_set_tempo(int queueid, int client, struct snd_seq_queue_tempo *info);
 int snd_seq_queue_set_owner(int queueid, int client, int locked);
-int snd_seq_queue_timer_open(int queueid);
-int snd_seq_queue_timer_close(int queueid);
+int snd_seq_queue_timer_open(struct snd_seq_queue *queue);
+int snd_seq_queue_timer_close(struct snd_seq_queue *queue);
 int snd_seq_queue_use(int queueid, int client, int use);
 int snd_seq_queue_is_used(int queueid, int client);
 


