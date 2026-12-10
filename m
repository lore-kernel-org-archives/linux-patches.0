Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913932;
	b=x9iDi5z7rUC6zAZqQyjb0+HyKzEDjMhqHYOUANVEL4TDAWGvJAxdPXE4kPzaY/3IVH5L
	 PlC4aeaP07g7VXClRWQ84AYCP4ZgHuI42cj7MMVT3TLZHU5fXpkouUYrgpGGPs/Hle24W
	 89sWLMC9TSdseTLWkieAmfIJuXZaLgXJ8CchjQ+0PaqunC3lbiVumS4CD63aJyjNzQlPT
	 mdoo1Vjc1lwPNJukovYbRLeiE7AvWY/eSqd07FHR8r6ycvBYo9mkxNbDh1tk7qafrtka5
	 gZBY9CK/iGAQxSiNWRxVHGW+ET7WyBo2lmON3VHzz+8NJrNAhEWUbtqA53YZjwb3CxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YwHjlZbMamWgP0OZZ28bNX1GwD/rsFdtckQuLnZeJM4=;
	b=T0Ozsq50WciWfnq7c64UAaokcbmpjArUBCSFU6GYhXnDYzW1FlGrs0MBJhmWt/GQm+wb
	 mNlM+HKNbrvbTSrg9jO6VEMqiDBiwib5eiLZctRCFgiwUiuoLft90754rAJdLfEz8Ofb7
	 tGIqyGgSDAYT6uub7SKFeU4xnzWILQSH6etQC4n9M+7LghQNetwtCgrQDeozJ5oF918O6
	 OYmvN9WNf8OrtT/mkm9E6yCYmHdjvvYyLrwG5iRRiXjd+VZF34R2/xwMoQeeTzvDpH5oi
	 VhC2EWe8gUkzBQcNs/XUA7GMn6EBPpRCZPluYXPuuWpKznd9k1j9ShfGXAZoJo5S1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bFpUA3SD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D89D606A31A;
	Thu, 10 Dec 2026 14:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bFpUA3SD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7533E1F0092B;
	Thu, 10 Dec 2026 14:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913932;
	bh=YwHjlZbMamWgP0OZZ28bNX1GwD/rsFdtckQuLnZeJM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bFpUA3SD9o8gQWUlegNL4tS55e2b6dhLmSuUz5TEaxh+aAULGm175KJmtdEdymGjN
	 3vf2a5PKBX7N6Zvv7TQZDQbkWkrv+c4i+PSZm/9I39gPbY0svJBQ7+jjsas4YKCugO
	 LgDrByigjqG/cizSRrqO3BMyreKkA5iobv1JDmuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 086/592] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Thu, 10 Dec 2026 14:32:37 +0100
Message-ID: <20261210134034.586379853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Oleg Nesterov <oleg@redhat.com>

Commit 4e15fa8305deecdf20233558ed9f7a8a62b708fd upstream.

Now that poll_wait() provides a full barrier we can remove smp_rmb() from
io_uring_poll().

In fact I don't think smp_rmb() was correct, it can't serialize LOADs and
STOREs.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/r/20250107162730.GA18940@redhat.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 98cba56724759..0ad03f222bf5f 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2912,13 +2912,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
 	if (unlikely(!ctx->poll_activated))
 		io_activate_pollwq(ctx);
-
-	poll_wait(file, &ctx->poll_wq, wait);
 	/*
-	 * synchronizes with barrier from wq_has_sleeper call in
-	 * io_commit_cqring
+	 * provides mb() which pairs with barrier from wq_has_sleeper
+	 * call in io_commit_cqring
 	 */
-	smp_rmb();
+	poll_wait(file, &ctx->poll_wq, wait);
+
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
 
-- 
2.53.0



