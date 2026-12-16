Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441701;
	b=T2EaXS+7RLnk6GzjTgKPy0vMBCaaVDUHXPfI70t0KC0G5U5KiRMSYfTUr54PjUZ0UoF/
	 WF1Q3d5+Tx1FP6rA65usDyogFPrVIld7eSB6QdSnkYaOe/MWvbTl4X4QfKx5jRLClQoW1
	 kugGYO5RWvfrHdA7IshZA+Tk/6gWMEd3BAm+XgNICW47YEMFa35O2bvazbRldlm27ovWK
	 lEYGc8iY4K3cXfXQUMR+FHM/8aqvvVHAGuB1GR5r/7c0vyWUwu1lkuQ90wIfXbQe8nZ20
	 UUPVwNnlE/FqJ2E53IoLcD+HvWH+htJ2x9J8I8CgieA42lz43umr8tR8iLWKgPPQcCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GoEXLipxQlXUFfRHsbgOu+/0e03q8v6WflFJ9CssLo0=;
	b=jdHzOlrqFiRXekP/pSeJEcUztltpZR0Ktoas/TkKoqtO+4xHmK81SReezXZrlFxX/hfl
	 yhTxzkOSOjfXGWBpx/hQFTlkJ58e5AVIwRe/zDykKnpPgQX0Gb0ECS1rgWReLvS7u6/a4
	 txSJrxr0lJOkTB57Nc6qIQK5G8ioZIPmjaNNby5zqrEaWOeThgOs9nU+InvUwDqz/bdy9
	 i4kHo5SgnCVelHwYQZF3fZjnGXSCjAffV5ZYINkCDnFoqkAtPO2Wmy81vPnZtpuVluvRV
	 KepSaQyYlJJuNOVRKePbUBMq/7vhE4AAzGqaLyBKhoLOpeh/bl8YI/cyPLdgEVZsChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1otU70Mq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8114D606A320;
	Wed, 16 Dec 2026 17:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1otU70Mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AFA1F00936;
	Wed, 16 Dec 2026 17:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441701;
	bh=GoEXLipxQlXUFfRHsbgOu+/0e03q8v6WflFJ9CssLo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1otU70Mq2oSjjAkpwgyGjldEfGn0MfLLzLF+x/0Z3dJ2SFm1bD6fxdx28KExXt6c2
	 7OQeok0OXl/CiTKtrOi2fu/dxPKGXG4cJYume6xQiCJFnhLS/l/Cj/0HfJjZPAPpSl
	 w265yaExLYsNTrGV3LFXCmuIJ4oMqsaLcvXMGkIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengfei Zhang <zhangfeionline@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.12 519/747] workqueue: Fix stall on pending pwq with no inactive work items
Date: Wed, 16 Dec 2026 15:49:49 +0100
Message-ID: <20261216145319.888098181@linuxfoundation.org>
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
@@ -1756,11 +1756,16 @@ static bool pwq_tryinc_nr_active(struct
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


