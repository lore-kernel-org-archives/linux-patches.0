Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435446;
	b=BxwtaJ5Hh23F0DPLIFExhFucd3nhhbq51haFRpPJcbzungqJKFxh34ithrOL7HUka4ZM
	 4fBoU+S8bSq3VL2R2EJirepjULlXFsTzzYxPlNQi480CNkJx6cWD6b/ObV5r9iEANVZhV
	 FiazjkTZCcVWX2Q0WUrd9CGC0AZdoeAx8xcrcKAguIDRAhhCzC9hAo7qzNS4yknY6rTN3
	 6fRQmkPKefovi6xONI5w+pe2QWPJgIlWWCfGzlzGauDdG694dhNOphd8ancztvWlARn43
	 /GKOcmHDz1N73fqIGZnaBXfX9A483KOkG+GBzZvLcfs4GrdmGaaErQWyqRdhsKR/9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWSl0yFwJpt8/F/92narghZe0qtXCLIGXJflrfeSIig=;
	b=w7HAK+JYOFBISfQQUh1NTBbmetTsJfvV+P3Hl6gLiqXS7vp1qWaA4RR/o2PZqPn/UeMH
	 03o9l3Jhnw0TKBIE3oleCfe5GGZxC97c5RXncNw2wiGyKCSLh3vPWjCXEoubbuIfk1j3U
	 vx4UWM5pJ8RujBi/GefMxw7c6um6ahPEbR2afaBI1QRIYbblklaqqd1agSdeWQn54Fw7z
	 lJH3Hcvw1jheINzwm2HX75xmwVbpwJYoaKlCCIUL5Qz164Q9h2FVal0W2fd7rO/DYnpsN
	 eI8qw+U5vM1qtbJw0j3lBL3HVteeU9I8DiILAXOuGdsAotzkxJgb0bdf9bg3DTZHfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bkpd820h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F986606A31D;
	Wed, 16 Dec 2026 15:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bkpd820h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854401F00936;
	Wed, 16 Dec 2026 15:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435446;
	bh=wWSl0yFwJpt8/F/92narghZe0qtXCLIGXJflrfeSIig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bkpd820hFlyVxJGr+SFoZz0OISQznu1Rja8JB6SycmmeWQ2tRRu6XTPYjpYiSyzxB
	 MXm3ek8NNlHk/8Jr7DP5lYxrGvPJtMjJN0Ep8jwb8fgocd6rPT4jGsgdIV2ukqXHXt
	 Zbk3qs5kJFXBrKx7FAXMw1gCcWExwfxndrmcQ8ZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengfei Zhang <zhangfeionline@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0696/1124] workqueue: Fix stall on pending pwq with no inactive work items
Date: Wed, 16 Dec 2026 15:47:17 +0100
Message-ID: <20261216145400.189052658@linuxfoundation.org>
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

From: Pengfei Zhang <zhangfeionline@gmail.com>

commit 587aacc3f2b9c29cd9ded3f20b223f4357f50789 upstream.

pwq_tryinc_nr_active() doesn't try to obtain nr_active for a pwq on
nna->pending_pwqs. It leaves the activation to pwq_dec_nr_active().

A pwq can be on the list with no inactive work items. Thawing activates
the inactive work items but leaves the pwq there. Cancelling the last
inactive work item leaves it there too. pwq_dec_nr_active() drops such a
pwq when a work item finishes. It doesn't while the workqueue is frozen,
as nna->max is 0.

If the pwq is still on the list after the thaw, the next work item
queued on it becomes inactive. It stalls until a work item queued on
another pwq finishes. That may never happen.

Skip the pending test if the pwq has no inactive work items, and try to
obtain nr_active.

Hit on a physical arm64 machine while cycling suspend/resume. Reproduced
and verified under QEMU with a freezable unbound workqueue and
pm_test=freezer: a work item activated by a thaw and finishing after the
next freeze, and one queued and cancelled while frozen.

Fixes: 5797b1c18919 ("workqueue: Implement system-wide nr_active enforcement for unbound workqueues")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/workqueue.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -1806,11 +1806,16 @@ static bool pwq_tryinc_nr_active(struct
 	 * already waiting on $nna, pwq_dec_nr_active() will maintain the
 	 * concurrency level. Don't jump the line.
 	 *
+	 * @pwq can be pending with no inactive work items, e.g. after @fill or
+	 * cancel. pwq_dec_nr_active() doesn't drop it while frozen, so it can
+	 * stay pending with nothing active. Skip the pending test then.
+	 *
 	 * We need to ignore the pending test after max_active has increased as
 	 * pwq_dec_nr_active() can only maintain the concurrency level but not
 	 * increase it. This is indicated by @fill.
 	 */
-	if (!list_empty(&pwq->pending_node) && likely(!fill))
+	if (!list_empty(&pwq->pending_node) &&
+	    !list_empty(&pwq->inactive_works) && likely(!fill))
 		goto out;
 
 	obtained = tryinc_node_nr_active(nna);


