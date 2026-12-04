Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379520;
	b=oS4fpRey7ihoQjkz1gi2Z5hDoBgyvkAnNnJjeQ6w+S3MSQsMEvbWNLvTMHjSgDNJ8Otg
	 f+Wnsb+sF+r+A8dAsmhIDMUD5x4GzyfAOF6q6aSKCb7bXnlV3R1g5CCoiIntMaVcsquJQ
	 6nKyeNO0TmPxTryZFCGpUmqa8/4t6BrNJ3wpqVjo9wP4j+vv9PByQH77ONeqDRNz/PF1Y
	 T8+jKq7DZRVPSk9rWUAjdx93g/myyRodq4gSEEX+Re1k3fEkMkVQCGkIasMXQ8Ye9ob37
	 a9H6iLy7xguZ7Lnk8rIA20OC3jboAGFn0P9q04RVmfzPuZ7bzVEWHIDr7IY3Vclb98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZvvhCwJZanJzF2YhGMqSl+O3NVLEZSDpcm9W8iDlLDY=;
	b=1XTwxwj0WNTETRvP+I1l39eaAQdssS9vT7IpWo99XbdQGuBL55y2z5vX0XzLnV5Uq2Fp
	 N7/mrYGFdSFBkmAH6furzG54G8u9SUs++FF/UutuAI0bBa2O7FNtgG4Ku1ARsT4eEGKpe
	 QPvsPkx96Prczw4MsZQSGri8Yf25DLEWOksT0qZNVqJz/FUNDhyKkslqPftK3m4kSS5Pr
	 aLEfQXZG1LdBLdRnjIfbB+yaJ62qEmbymbAH4R0ij30HKojPJaapX/3Bv+TsrwN7v8CvA
	 MJS9vFcG1N2gn4PrxIkVegl0KFbVNdX2wanfsEjWgELqSZk+LW2PFFnZQ9EPddfS7nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WTj4OFUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E53E606A322;
	Fri,  4 Dec 2026 10:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WTj4OFUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF581F000CE;
	Fri,  4 Dec 2026 10:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379520;
	bh=ZvvhCwJZanJzF2YhGMqSl+O3NVLEZSDpcm9W8iDlLDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WTj4OFUSpexLXGTghV30Lpp7QfgI1lk0Yv9nUgCD21GOgYX+04vlJgvQIWIK04Zig
	 l8FMBNds6khd2g9Yh0YKzukIe4KYgQB4dRqfA1V/ZmYnW7/EXwfUA7Q9119Lbpln1q
	 /JeI8+0KDaQYDgg5A6Y/RZQYwA9HkWkHeqe0UU1o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Udvare <audvare@gmail.com>,
	Christian Heusel <christian@heusel.eu>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0027/1167] io_uring/sqpoll: ensure that normal task_work is also run timely
Date: Fri,  4 Dec 2026 18:50:54 +0900
Message-ID: <20261204100702.751975419@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jens Axboe <axboe@kernel.dk>

Commit d13ddd9c893f0e8498526bf88c6b5fad01f0edd8 upstream.

With the move to private task_work, SQPOLL neglected to also run the
normal task_work, if any is pending. This will eventually get run, but
we should run it with the private task_work to ensure that things like
a final fput() is processed in a timely fashion.

Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/313824bc-799d-414f-96b7-e6de57c7e21d@gmail.com/
Reported-by: Andrew Udvare <audvare@gmail.com>
Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")
Tested-by: Christian Heusel <christian@heusel.eu>
Tested-by: Andrew Udvare <audvare@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/sqpoll.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 3849252f61351..b1428f91b5ee9 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -253,11 +253,13 @@ static unsigned int io_sq_tw(struct llist_node **retry_list, int max_entries)
 	if (*retry_list) {
 		*retry_list = io_handle_tw_list(*retry_list, &count, max_entries);
 		if (count >= max_entries)
-			return count;
+			goto out;
 		max_entries -= count;
 	}
-
 	*retry_list = tctx_task_work_run(tctx, max_entries, &count);
+out:
+	if (task_work_pending(current))
+		task_work_run();
 	return count;
 }
 
-- 
2.53.0



