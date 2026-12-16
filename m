Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439122;
	b=tVW6Hv1IPgMjJfmnwVsW+VWYbHTE5NCk0XhGBJlAKuK0lhl+gacHbe/TogC2CqyjcmAO
	 dFhCLBDFlN96ILnzOVg+xL/bVcaoXko6EBjCK9vAnNYYNFIhSSLpwaZU8bRK2xD5JMhGF
	 zvrQ1JTClPkcQO8vpYIM0I9GJ18LVZAxfXmmevjb9mJU8YuoHPVw2tFmzMQwC75Bf6wAX
	 4MF/B3N/cmT6LMPgayNlrdGCk+uOdSoHbT1nDPA6hk0OApGGVh4tuvnkG8PExwIV5Qyf2
	 aA1Ztdn31Cu/wWCKp+ZC0m65AYVJddQDbk1QGrTkJiOZFNtIoyROpL2ZRXcnp3Fg/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Str0oXmarS1DQQ66y61qwssRnsk+gCQlKva2+fFAL/c=;
	b=jimrXKFECXBKxef70bn/21YG8p45Z9QBpIlkHSqyMb5ge65mp5gGED57i3PyS385hkC8
	 psBJ18Zq/iKcyBYhImh7NgJ9s5QBFQeWBndzZ4DpVyfzJ9leVQNMhHUQRVXAu1Pxs30+S
	 Oo29Ydnpvq68BVy100UuWOcl4GG0yT0p6dA8jxpI7Mxd9mbMi7pzmK+yF5NGOF1tCIsxp
	 rsclyf05j9tr2/hvowSw9ztHsr+GBIUIIEqjJEtXOVsTHuu56Wl2yTNVZZDdO5HYNilC7
	 vG3fhNIDLJi/snPyq1o8X9XA45kdsPTsvslvNMs3LobNbceyHno2479JyFBmN1e7bzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nZ3tZKda;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BEE606A326;
	Wed, 16 Dec 2026 16:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nZ3tZKda
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CA71F0156F;
	Wed, 16 Dec 2026 16:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439121;
	bh=Str0oXmarS1DQQ66y61qwssRnsk+gCQlKva2+fFAL/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZ3tZKdablIAtde+zTJprzu2jj80bRCPLuUfbaoqjTgHwjpnneg1FRYHqw9nK9r+e
	 zimvTHJpAgTeXUOuIz7dMHothyawxkGcdSVNgKfMaUU3hFtMRsJE3EiJgv669jm8y7
	 YfwonvV6iEnNim7fPTvwtzLDVpu7mQ0oO/wB2cfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengfei Zhang <zhangfeionline@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.18 584/986] workqueue: Fix stall on pending pwq with no inactive work items
Date: Wed, 16 Dec 2026 15:47:23 +0100
Message-ID: <20261216145342.900775839@linuxfoundation.org>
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
@@ -1757,11 +1757,16 @@ static bool pwq_tryinc_nr_active(struct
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


