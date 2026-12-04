Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388089;
	b=H1qfmykjZquqMsHuXeepMPZENq85YdcXIM+FibvC9XoxpTqK6toO8fXX+0LEIshNqOEw
	 tlIXABu+Y9FKiu57EcmfbfoG+riFWUPS3M/eAY7cGZpiHYPFaK9CC5CZJ4UU23CRPdQ1f
	 rFiVpmWjWMURWCi3lnKgzHO7aLB6Zqq8edryVgH/Jgo0tosAyLuqnyGhiqDL1hOkQ9jyT
	 AuV7rhuGqmTAU4tSWKGjLS8MtJSH4jYa4gfKted+1T/oA/F7u1Pea0ZIMRkn079k/Z8xD
	 zgKizjx2GvcrQsBJvnwdQJFyX5/GZq9S8jF0TtD4vH0gHP6qnpt+Zfzo6+gAixtvk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1I+gfNv+HVRNn2h7OqgmWdnmfSncKggYWqzLAXIoCv4=;
	b=AZHHnAqlpohjHzuwTv1L5eSJaghh/uSEUP6ZIu/W176BObgIJaNFpcVtcHpLwVv4DIwB
	 TVlK7Bb/Qlf2AgKghuSlFVxMigPUBTuw+S4qrVhQz0vuiiUwD8ZLhhaq69BxTs7V1g/uV
	 lXRsx+3rijXMNnyLgSLA3g5A7iCt4E6KKM75Lx9D3SkSe9Pzf7wmdcF4UM+wNzPir+Lp2
	 3Qhx4WGI/fIKsU7VSykpkp3eI48XMIqWngPAwr9oVa8ntb4D3NCxzQ18rKkTb/Eg7EZy5
	 4vsTI5wfn6nVKJdjgSf+joTZP8XI2Qjl8tkASutWoDAKSks5JxvgIDenUjMeWRTVg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HgIGBmwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD4F606A322;
	Fri,  4 Dec 2026 12:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HgIGBmwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A970A1F0092C;
	Fri,  4 Dec 2026 12:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388089;
	bh=1I+gfNv+HVRNn2h7OqgmWdnmfSncKggYWqzLAXIoCv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HgIGBmwyiIwm6NT422WyPYgliN0W1PUsD7fA8O2qzMAQrZ3OqwihXaeCAFDpyoV3x
	 uYhaMRhkJDXCoY3nj9i1lhismaf+a92DabD+4VGi/pSlwtOBPYkBl/Ay7T3ldhW5pU
	 l28B0cfXnE8AwIhB/4g+79g/ZFELUfCWOu6GclLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mani Tofigh <mt4022@columbia.edu>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 0478/1059] eventpoll: wake the next waiter when a woken waiter is killed
Date: Fri,  4 Dec 2026 19:00:09 +0900
Message-ID: <20261204100656.629827782@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

commit 9f4413e522faed76f4cf610098b2369eb3ba1f1c upstream.

Processes sharing an epoll instance can sleep forever while an event is
ready.  An event wakes only one waiter, which then wakes the next one in
ep_done_scan() if events are still ready.  Since commit c257a340ede0
("fs, epoll: short circuit fetching events if thread has been killed"),
ep_send_events() returns before the scan when the waiter has a fatal
signal.  If the woken waiter is killed before it runs, nobody wakes the
next one:

  Task A                     Task B                 Task C
  epoll_wait(ep, -1)         epoll_wait(ep, -1)
                                                    write(efd)
                                                      /* wakes A only */
                                                    kill(A, SIGKILL)
  ep_send_events()
    return -EINTR
      /* skips ep_done_scan() */
                             /* still asleep */

B then sleeps until another file on the instance becomes ready, if ever.
This can hit eg a pre-fork server whose worker gets OOM killed.  Commit
7fab29e35630 ("fs/epoll: restore waking from ep_done_scan()") fixed the
same kind of hang when the wakeup in ep_done_scan() was removed.

Keep the early return so that a dying task still doesn't take events
nobody will see, but wake the next waiter there if events are ready, as
ep_done_scan() would have.  With the fix, B gets the event.

This bug was identified and confirmed with the help of a deterministic
hypervisor currently under development.  The C reproducer below however
hits it within about 2s.

Fixes: c257a340ede0 ("fs, epoll: short circuit fetching events if thread has been killed")
Cc: stable@vger.kernel.org
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Link: https://patch.msgid.link/20261103-epoll-killed-waiter-v1-1-36e08c16b8a2@columbia.edu
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/eventpoll.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -1673,10 +1673,17 @@ static int ep_send_events(struct eventpo
 	/*
 	 * Always short-circuit for fatal signals to allow threads to make a
 	 * timely exit without the chance of finding more events available and
-	 * fetching repeatedly.
+	 * fetching repeatedly. The wakeup that got us here may have been the
+	 * only one for the events on ->rdllist, so pass it on to the next
+	 * waiter, as ep_done_scan() would have.
 	 */
-	if (fatal_signal_pending(current))
+	if (fatal_signal_pending(current)) {
+		spin_lock_irq(&ep->lock);
+		if (!list_empty(&ep->rdllist))
+			wake_up(&ep->wq);
+		spin_unlock_irq(&ep->lock);
 		return -EINTR;
+	}
 
 	init_poll_funcptr(&pt, NULL);
 


