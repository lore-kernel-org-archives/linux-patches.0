Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439691;
	b=0JKqxk1c1wlVVTOje9YWpfuC14BVQTZZ+lsWLQjR8NrklGCxlvAikWxquxjUodcx29H+
	 2Zst42DYMG5YwyHA10DWZ2KE3CyAIDuPjPwLkTQAdmAHe1vjitPOC5RWNzldWJXEbSYoA
	 4slB1WYM6f6lpKq6moCqAOJ0kmtYFjIVq3lEuNoIse/IWR3g8IGyLsHcfRT1bXi90zvuv
	 Hk37lnEGBIrwgovvx9pEj76axyMCP9KHIk5ND47U7F5b6Xwd18Dhmqcuk89E0N4aL2f2t
	 U0RgtUOGvV4bh3RUi0kDqxTPn6iCXfCKjmtxCnK/vaKdp+Oucee9Y0wQItxKCBr+Zqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jNDcwHJJeonSG4Zx5eSdFmO4KQleJ4Qdnj2beumu5MY=;
	b=vFGNdYGNEDl306RhKzuNelUr3zJn9n7uzgIeLhktA4kZ5NUGApRoN5dzbK1qe2S8v346
	 jIUnWKDNxkbuiQY4wW6pgfKbrzJb6lBG49RQlUdpMRxlao2PoJ5rk0sVs+C6xUCX3DHLA
	 EpVG2g5aZz8Lo0wLTPKMTR7+Uwt8MlcyzSKG2ef1RVwOud34Plh/ix9k5Ph3Ywhecp3oK
	 8HHWI3iOMu/sHdhQGDTpmMkn5KCl/bzJhQ8DHATDcJfuwWQKmUfBTx/G9q7REtn1JfghL
	 1mIbWuuTMvwU4YkYjsfM5tNj9TgOf9T0wdQ1Ybkq8JHaaqkFHiLn770oRYxAmf7My1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pcg7Znvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D1B606A31D;
	Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pcg7Znvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36EB71F00936;
	Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439690;
	bh=jNDcwHJJeonSG4Zx5eSdFmO4KQleJ4Qdnj2beumu5MY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pcg7ZnvcdwTLeERWDFiJQ4iH7nVtIC5PDbOxwB4v4f6xQ9Rs09R3+P0jOeztGNUVf
	 gG84StLzaEK3EGgtkV9hVpuC+I94d+r9lbXrFZ81NlmUhyj5QdqHQdP1oPQRPVxy5S
	 KeLWZtYdVVTpKtSi2tJ6T7eWo+o91YTZ66h9VhPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH 6.18 786/986] mm/damon/core: make kdamond freezable
Date: Wed, 16 Dec 2026 15:50:45 +0100
Message-ID: <20261216145347.761676854@linuxfoundation.org>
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

From: SJ Park <sj@kernel.org>

commit fe366e221e0f1e3f81bcf4fef0a6a4dcf3a01357 upstream.

DAMON's worker threads, kdamonds, are not freezable.  If DAMOS is set, it
could migrate or reclaim pages while the hibernation image is being
copied.  It could corrupt the resulting image.  As a result the system
could run with the corrupted memory after resuming from hibernation.

Users could work around by stopping or pausing the kdamond before the
hibernation imaging is started.  But it is easy to forget.  Just make it
freezable.

The user impact is quite bad.  Nonetheless, the problem is only found by
the theory.  No real issue from such memory corruption is found and
reported so far.

This change was originally suggested [1] by Lin Ruifeng.

Link: https://patch.msgid.link/20261128184311.161492-1-sj@kernel.org
Fixes: af122dd8f3c0 ("mm/damon/dbgfs: support DAMON-based Operation Schemes")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Lin Ruifeng <linruifeng4@huawei.com>
Link: https://lore.kernel.org/20260408080652.1745410-1-linruifeng4@huawei.com [1]
Cc: <stable@vger.kernel.org> # 5.16.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
---
 mm/damon/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -9,6 +9,7 @@
 
 #include <linux/damon.h>
 #include <linux/delay.h>
+#include <linux/freezer.h>
 #include <linux/kthread.h>
 #include <linux/mm.h>
 #include <linux/psi.h>
@@ -2614,7 +2615,7 @@ static bool kdamond_need_stop(struct dam
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -2817,6 +2818,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_region_sz_limit(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		/*
 		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could


