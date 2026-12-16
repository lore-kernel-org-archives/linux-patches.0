Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441765;
	b=D0PaGxwCVY3F+fIEo4fPReJ1dajFl1CRDMpZx/C/PcgQ2qRiUbgRsAxyx6DVceuiZ89c
	 3yMvU82eSCRwcFrjaooq5p2GsAbSMk+3lIyYjCHUbxcf8eVId3N31+MXnO+dJvpFV/KAw
	 3xFs0xizN6+sZbAkZ2XAurl/QnA/Dqy2lkLLNtltGP6FvXgumiG7OpgRe1pW8NZdoiuE6
	 iPp+Qaj+BBkDUgyt5NOPln4WgYFHtgP12btSDKLbRx31AUJBQn8o4xj+fuHI9OHt8EL2A
	 AD1jtrBWAes/dqWQ6oPZfopYWoDiBqUc98ColAB/IwMJqakmXY9rnCpETxQbqw4CZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pBV/HZfU1l2Khzg7Qn4CsHc2e7vkUTN9oo0sJy0E3F0=;
	b=IeTckt9CvtOQ9nsp533uBB91eraDXPEm3Gi7tlhbBc35qcfuN+7EHXJHoDGpdYlyoK8G
	 lYt9WYBJSxnwyKqlJq7ByblSQl3wS1pd+/alngserMpQy8YxTv9n9ms4n+yc6rAKkOIZQ
	 20APctENpirmU0Bw/jx0RiLG4fM0r3SWwCSldfhR9noJx9RK6FvH1OucMxJCqRozgEPeL
	 Juko9rzSuBMb0+4O+bsGFPBBSgq6lnw2xORbnzHE5BYqEESgaKYmlsRHwwndLK07qSdcH
	 NbYBIIvHXP2cmyGGSfN2OciNtqxQzArCJ1VGBoBBoKlDJpGKYdh5KA2gh4LXMuhSG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fjjEzqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967DF606A31D;
	Wed, 16 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fjjEzqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A756F1F00936;
	Wed, 16 Dec 2026 17:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441765;
	bh=pBV/HZfU1l2Khzg7Qn4CsHc2e7vkUTN9oo0sJy0E3F0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2fjjEzqXmdt5WZxZpDr8U7A/xiF4ZrlOIdO88hvA3Ghm5Bl0YSCPD7jzqbDitNP76
	 CaPSOXhj6T5L5FhWIE4AulyoBO2/VKUrNQ48CEY8jCigibnLk3NS3g+A/as56OEalC
	 jv+s+Xdy0Y8ja6hMtj3/rYpvd6trKJ7lpb/vNeHo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+cade843a1e4af0651f5e@syzkaller.appspotmail.com,
	syzbot+a5b220cacb0618384d5a@syzkaller.appspotmail.com,
	stable@kernel.org,
	Michal Pecio <michal.pecio@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 540/747] usb: hcd: Cancel BH giveback works on removal
Date: Wed, 16 Dec 2026 15:50:10 +0100
Message-ID: <20261216145320.383514992@linuxfoundation.org>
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

From: Michal Pecio <michal.pecio@gmail.com>

commit 9c50cfb39a4b73ba5eba4ec822d46bb1f2f84d88 upstream.

Turns out, we do actually need to flush them, because workers use the
'high_prio_bh' and 'low_prio_bh' members of 'usb_hcd' for a brief time
after all URBs are completed, to track pending completions and possibly
reschedule themselves - see usb_giveback_urb_bh() implementation.

Flushing would suffice if the works don't reschedule themselves, but
cancel_work_sync() is more robust against stray completions.

Syzbot hit this issues twice, but not reproducibly yet. I needed a 3ms
delay in usb_giveback_urb_bh() to get reliable UAF after unbinding an
HCD. The works run in soft IRQ, so they can be preempted by hard IRQs,
on PREEMPT_RT, or in a VM. The latter in particular seems to offer an
opportunity for "unlimited" delays and may have affected syzbot.

HCD unbinding can occur on hot removal of Thunderbolt peripherals like
docks and monitors which contain xHCI controllers.

Reported-by: syzbot+cade843a1e4af0651f5e@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-usb/6a8a5047.dbb3a75c.13dd47.003e.GAE@google.com/
Reported-by: syzbot+a5b220cacb0618384d5a@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-usb/6abb3515.c6a7fab7.e5ea7.0459.GAE@google.com/
Fixes: 8fea0c8fda30129b ("usb: core: hcd: Convert from tasklet to BH workqueue")
Cc: stable@kernel.org
Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261030072129.40d0d89c.michal.pecio@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/hcd.c |   13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -3053,14 +3053,13 @@ void usb_remove_hcd(struct usb_hcd *hcd)
 	mutex_unlock(&usb_bus_idr_lock);
 
 	/*
-	 * flush_work() isn't needed here because:
-	 * - driver's disconnect() called from usb_disconnect() should
-	 *   make sure its URBs are completed during the disconnect()
-	 *   callback
-	 *
-	 * - it is too late to run complete() here since driver may have
-	 *   been removed already now
+	 * Hopefully no complete() callbacks are running anymore; disconnect()
+	 * routines should have waited for them to prevent UAF of driver data.
+	 * But we must wait for workers to finish accessing the hcd which is
+	 * about to be freed (and shamelessly drop any remaining completions).
 	 */
+	cancel_work_sync(&hcd->high_prio_bh.bh);
+	cancel_work_sync(&hcd->low_prio_bh.bh);
 
 	/* Prevent any more root-hub status calls from the timer.
 	 * The HCD might still restart the timer (if a port status change


