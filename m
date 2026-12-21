Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870095;
	b=xICM2G0azkMxQLG6Ee186W8QU4VktYbl/PtSKVUpq+KrXGFSxNjL3MOF1IJOQF3KSORg
	 Ul3J5B2vZI1thLJ3gpeFPaJixIeCUdo4oS+jsEEuORbl/OH9F1WCrnc/gebcDqJMW117o
	 AIaDkL1zpWXFMZCWCCRr4wGqFWntbkIGZETMgs6o8dsHQ6NQ4gtwaDrje0QLMcxK6Shz9
	 ngOCCs6uCjkeMMK389tZ+5CWQ8prR5GqQGITHwI5vippB/rPI8mRjpjmwzNbOZUDZ+k5q
	 iZ1yMAjAQa25BbozFXhARMkn6C9cttkBHiCBPitY4LgC5KPg/bPc0gpWFzfJ3YmU6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2TNmcrakf5PPNYmCpFU5YNCmiy688vOGBKseN7grMg=;
	b=F8aFIfxIDIAiuSFB49AdIwSVISOQfNYW0ZNzDde1Zq2/URAWTpLoi48lKPZL2/GIo0hA
	 vesPj0oZ8VWA6YQphKEXIUplb5t/KGxETYq8t+FV4I7gzs1JPN0UcQa3hnuzwpiqbLFzG
	 ppCnug7etrLxL/4KolXppAyLWQyyQkxeu3m4uuLJ3kxHikcu8jW0l7JHUgyUswweuJAXP
	 MvRJfhtifuhU/Zy7C9U9KW0uKFae/X/1GQ3DIA5d6yneNelM51yQg4m55X9ODu2GhmfdT
	 Xf1nL3B1C4ojhY7Y8+NJju/dE2YJTs7Y//ocRCgexZJaiE41/1L4wqlpv2g2XylRWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gcWhCmzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40258606A333;
	Mon, 21 Dec 2026 16:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gcWhCmzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11271F000D9;
	Mon, 21 Dec 2026 16:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870095;
	bh=H2TNmcrakf5PPNYmCpFU5YNCmiy688vOGBKseN7grMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcWhCmziHtfMiY60TaQg73OP/EzGv9Qrjh5EvwISlFIKjIEHEtrXvekM0eccm5r+u
	 3qgpmBz8FFk1CGuewU6Z4ibSPlBWoN/2mPrl4jqkPiSFUoW0z56Pa/KiGGwCz6q1cp
	 X/K0nnmLN6Czqez0tm3vU0sP7XHmWhLJ3GYFfWqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 272/336] net/sched: taprio: fix race between taprio_change() and advance_sched()
Date: Mon, 21 Dec 2026 16:53:33 +0100
Message-ID: <20261221155109.702498782@linuxfoundation.org>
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

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

[ Upstream commit 1bb44bc0dbf27e547fef6f82834ec8d56df5073f ]

advance_sched() picks the next entry under q->current_entry_lock, but
writes the new expiry with hrtimer_set_expires() only after it has
dropped the lock. taprio_change() calls taprio_start_sched() under the
same lock, so on another CPU it can run before the callback takes the
lock or after the callback drops it, until the expiry is written.
taprio_start_sched() then reads the expiry that has just fired and
queues the timer with it, in the past.

If hrtimer_start() comes first, advance_sched() changes the expiry of a
queued timer from the old one to the end of the new entry. The timer
keeps the place that the old expiry gave it, at the head of the queue
of its clock base, so timers queued behind it with an earlier expiry
wait until it expires. If the clock base also keeps the old expiry as
its first one, every hrtimer interrupt on that CPU until then ends in
the hang path of hrtimer_interrupt(). Otherwise hrtimer_start()
replaces the new expiry with the old one, the callback runs again at
once and the entry it has just started gets no time.

Cancel the timer in taprio_change() before the schedule is changed.
hrtimer_cancel() waits for a running callback, and only taprio_change(),
which runs under RTNL, and the callback itself arm this timer. So
taprio_start_sched() reads the expiry of the last callback, and the
callback never writes the expiry of a queued timer. advance_sched()
takes only current_entry_lock, which is not held at this point, and
taprio_reset() already cancels this timer with qdisc_lock() held.

Fixes: a3d43c0d56f1 ("taprio: Add support adding an admin schedule")
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Link: https://patch.msgid.link/20261211120117.1091586-1-krystianmkaniewski@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sched/sch_taprio.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 289b3d66cef03..69ad0daee26bd 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -1976,6 +1976,14 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		/* advance_sched() sets the next expiry after it drops
+		 * current_entry_lock. Stop the timer and wait for a running
+		 * callback, so that taprio_start_sched() reads the latest
+		 * expiry and no callback rewrites the expiry of a queued
+		 * timer.
+		 */
+		hrtimer_cancel(&q->advance_timer);
+
 		setup_first_end_time(q, new_admin, start);
 
 		/* Protects against advance_sched() */
-- 
2.53.0



