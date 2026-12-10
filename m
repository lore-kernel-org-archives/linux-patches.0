Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915567;
	b=LkdhBS7nlboKtmSqNG1RTVCWqxhTtifyhNHE9r7IlMfMqSxAjGWAcxOa98S8kv9u5IB1
	 0BOOr//BcFVg5E6ddPwI7//gUQGa5uvoZ6xnBLRSofGktyXql9AZKySNETYDZs+9WB/VN
	 zCpZyUgdPZjmvW2ujgqtqaWr7M/BXxIQhz341lLrchtSaeJ3zmJRHIMc18D0RRCWm+PMS
	 pFuLTkdxlpXUzWUT7TodLgebyOLQL/yTZ0aJ+Sa8i5wZHYS8P+suYFhHwv9cr+XvgzLpL
	 R2PIenqnrDfn+M+H3hBLaYz5I2z/icWdC4keMnMg5uDzfA8zHlnwrcg0hWhrxqoH9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzcgZwq8iyHg1Um2SMcHNeGXBOLrhdvd+nKJPr5vfwE=;
	b=Yk3evQxaTjP42vlb5/mKWVBqAZWtRaXXAPirtgYuXxbIhTBn3I6N7uRU34DEd0jwcytC
	 srCgP+XS9HxlzYWMyaDvcxeg7Sp/kUy+9+KwlR0RPWaSUT0TwygFeoGC9ICJqK0f6clEX
	 enGK6qomTGRnER6uCOUS6kRJbFjxrSIkk9qGcjRREUsqyz9s4/LjqzQBcox4+nJLIaymq
	 SRpL+olSTOUz48aM9gDSZqj69+h3fvs2cLPCM3W2SwszxDhNVgdO8fDHT0rJRfhyGX7Hl
	 p7iEYWkjtV9vMkrp058eRk26MuDXhDKaFQ4iV8h+LFRNAsG7tQuLsBi5LP07tn8tcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq6Qgpjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAB5606A329;
	Thu, 10 Dec 2026 15:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq6Qgpjz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C0B1F0092B;
	Thu, 10 Dec 2026 15:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915567;
	bh=hzcgZwq8iyHg1Um2SMcHNeGXBOLrhdvd+nKJPr5vfwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fq6Qgpjz/OiViOD5YpCRkoE37Aq5+BSj1Oipj5vlexN4BshY73kd0q3AOog0HxzVY
	 9e3g2TGX+mnTz+stgb6qDf4ReExTL4ET/gEwGGMnZh7mhr1ch3cwR7ygCkOM/gUoc8
	 JlGYLYXBNEdF03N253ZeACCZytffiLDkmgeaq9+A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Nesterov <oleg@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 079/502] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Thu, 10 Dec 2026 14:33:47 +0100
Message-ID: <20261210134025.282039589@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 7a05875d2b7da..11f7679eba601 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3202,13 +3202,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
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



