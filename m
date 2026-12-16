Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435512;
	b=tMhKLO9QcmrYU6yJbghSrNaLyYepK012/lzBj/AwZtHYGCCJSZqsPexft4hzbG+hHEzA
	 0mKVufIxeLHVSoyfMMYz7mcS5mJFLLJm756BTfpZf8NTBZfZWpLUihsZ0V6/rJSyHxezX
	 iuNQn2AVMDs78AGQ4RTeUGnux2So86XQLeC6SzwjUVITC0cUmtvw6X8gjJ1gnQXM54gZS
	 ZXd/I9RJIxpq2mUgI+3u1M4iOcV9ckS2Wa8HVOHLSikvnTHYYw79gOVfUVBDy+S3Qq26o
	 tC8XZ360lSQFK1sGnQQ5kpA8qyO/NDzvwyWaHZCu+I3LCj09hY44q4yIznq0p1A8p2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qOp6fckR2Awmsp/GJOCv8j+zzqgVIzJxD6KC6Dc6Y7A=;
	b=WpzLqFR0Hy5chP44TjMuDbVhNdwfJuz9XvT7Ciu7EK2+kOI+eh39Sk8E7u4/f0athumf
	 SOWqISTzFdH9apvDuPearYKLDU/a+y/F8VOABSSnkpy/vYI99a95gI/1HDMoCcku7rUB0
	 rGMxrTyTQBwPARvlBT6kN8R8vSrnDREvzTR3yf53Cd/Ol2mAxc3hukRo6P6HqF9tG9ECI
	 BiNug4taeFIPaNdwe7ZCr/dSfQicEvoUfi5VxKBMM9guE40vafxiQeIETPzxJ4mKA0rcb
	 X56B+mh/SumwPJJpUX/Jxye6xq6LuIxiPDTHK0CK9azYfGdCc7wPArzlXPM1Xm5SrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lvVRSFHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8649606A320;
	Wed, 16 Dec 2026 15:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lvVRSFHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D721F01566;
	Wed, 16 Dec 2026 15:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435512;
	bh=qOp6fckR2Awmsp/GJOCv8j+zzqgVIzJxD6KC6Dc6Y7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lvVRSFHDujABR/namGzIB0LnfRTm7QbPcXCxiT2GaztWZI0lMnW0Jwb3adcer15SO
	 CdQxMwLGCcWCIBA9C0twu+Cj0d+GdUHiawl7BtT41gebnjl8asxOTE8J5n08iRjyJP
	 cPjT40PG72fZ951/uiEJTvFuXnswix6Z0gdu/NoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+cade843a1e4af0651f5e@syzkaller.appspotmail.com,
	syzbot+a5b220cacb0618384d5a@syzkaller.appspotmail.com,
	stable@kernel.org,
	Michal Pecio <michal.pecio@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 7.3 0725/1124] usb: hcd: Cancel BH giveback works on removal
Date: Wed, 16 Dec 2026 15:47:46 +0100
Message-ID: <20261216145400.945132131@linuxfoundation.org>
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
@@ -3060,14 +3060,13 @@ void usb_remove_hcd(struct usb_hcd *hcd)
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


