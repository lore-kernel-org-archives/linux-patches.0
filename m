Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439200;
	b=C+wLBQ6/sjMK2iMU1Pjo/uKBxfp7nG6iG86Lah+kNVMjYqVGOpR2r2LCxwIlPGWG07/M
	 6A0lV+ByjjPJDKlYe+1k8PwfwCiHPhWrTvMHIno4UfWQSa7Qw42Z06/wleYzWta6i3lbf
	 SyoFhmx0yfrCODzbZjj2wFynCBmF6RufGETTOZaQZmXJnZeWR82RNW+tkYpn2Vie6iAoc
	 mJxLKKMZ2I3vhoQWjtr3zjRqsZKP7777WGO/BZ6dRpvZUAFszF/WXuZ+ns4yx2o1/2cu0
	 8Ap6cVPBdTMbABkYGx4Bpe50/DA3lUOkQyiB3K3FhqyX9MD9BBCIJsErpWtHfhXn4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JM1Bhrop3T0ulK/I4e6ShUB7+b0Ys4Cy4f8Uel1CfU8=;
	b=WhcruUFIFO//4ePg6Ks/zLZgKi845d9boDGIPEFSRXzKFTLVrDmpVdfbD3qpORQosH6j
	 Z8v4+xiX0wmlqA7oWMi6QiRCvKXO3ecYE+cuEDuFs8kzdEdQFr7gxlYmUS96XH6rWrUhp
	 9Vfs1boJK/vqfoEvlP7fZ3xEMaZLjw5DD111ylU9Tb4g3WAfHvLeNzjPUN91YyUOTbPjY
	 xMOGHXr9p4jXYYJWzlThzkcvV9tjEmyKuk64rtWSj8Nun+EFSwK89vT4aSaLHzmic4JTW
	 vu6jef8151vqHQtCyrA/DZXCysVnb31nzvPVsRL5ABKB7cBiwFGXolu1EOg7odLqo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YCI7+Hqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E505A606A31D;
	Wed, 16 Dec 2026 16:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YCI7+Hqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9231F00936;
	Wed, 16 Dec 2026 16:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439199;
	bh=JM1Bhrop3T0ulK/I4e6ShUB7+b0Ys4Cy4f8Uel1CfU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YCI7+HqkQHCi6LFYDOIVoW/nciMUy7+wXuPef/I4ScgukDGiyTznkIfL79z/NZ+Tt
	 2yAUV5zAvhxhDANzmXIZdVQjLM7G34J9iEDye6WOeEgoW0E3iuN1YVPDqIMdZPwiso
	 qAnkn6WvKpUp9DiIDtkBJaccLLXf+UwelbYbB54U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+cade843a1e4af0651f5e@syzkaller.appspotmail.com,
	syzbot+a5b220cacb0618384d5a@syzkaller.appspotmail.com,
	stable@kernel.org,
	Michal Pecio <michal.pecio@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 612/986] usb: hcd: Cancel BH giveback works on removal
Date: Wed, 16 Dec 2026 15:47:51 +0100
Message-ID: <20261216145343.574081856@linuxfoundation.org>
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
@@ -3066,14 +3066,13 @@ void usb_remove_hcd(struct usb_hcd *hcd)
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


