Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444080;
	b=N+z8n99vuoPc9S27141Y31gSmR3xrN1u94sR7L2uIHUZeMFE5pOy2nZIYdqcRmDW7BIR
	 mtMGsK1c/ooOCc3DShohtzxBWznvuT/AzoeI7XobcMJAeklhe2JKnDgpoJa0xrwdSo4Sn
	 vt4Z+k9IIog68ybwYaS3xE7iPCr3jBXco0HNCNrIbHJophJs01x3FanqHkCGYqLk3SRSM
	 TGXj9JVjj2BMeU3NkijT2D1fEWU7m6HqczqFGvy+fSc4FM1556pQW3wyRuwdJ/CGzb0Cw
	 H9nx65deuUuQV9YhdO5GSCiclkCNTsiT9PqoJVyqcenY7s7vm11DnJR1tOnNw7AT3HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dpoyvoIjxEoSMKC4gtdloywXvqk+bBkd8JIXUWQtFcA=;
	b=vCFTaP+BgiHh0p6Dp8ZP0p39LSkLKri67Y7PQS0mkWQBOiH9BwEm611ST+OhtdfoEJvo
	 ZdGQUYyYZeW4Nu+h6VGlOA6I0QggqtLesO9bR7Z0AUCDtKxki/3BjuTWeDycDxzPB2x1f
	 PyAAc3NUf2Q1WeKVj+Ns9zgiHmkFaYOao+0B/0hS1T3oiecvOOJIQ/XSUDVPUcXUlJS5t
	 xO0bDi+ShzR7gr9fF4u+8hXR3w/zTAuXuii/s0b13nlzAOaxE/hHTeLJoD/g1HtDE5XWD
	 60V7rlpvWRvcteQeOiDSJg/FRbNBpVZmCcEcwLz5n1qBZglPFJ9iYr+iTnKsE9amNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KP2Cbpv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645BD606A324;
	Wed, 16 Dec 2026 18:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KP2Cbpv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95111F01565;
	Wed, 16 Dec 2026 18:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444080;
	bh=dpoyvoIjxEoSMKC4gtdloywXvqk+bBkd8JIXUWQtFcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KP2Cbpv1fPioJAU7FlnPKMYEqmD0G7THZnbcBdRTHMYjtVbHRZW3Gn5Ydl/aD7R3r
	 EATQjSbgIg/8By8brn7aQDPXYKKiTw1WtNtBFRE/e0shQYa+NSEFi9cKMBioiIUjAD
	 go6i3nHlV7IlUpZ82AntVzzlGgX0xVMAOXG960D8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH 6.6 576/631] mm/damon/core: make kdamond freezable
Date: Wed, 16 Dec 2026 15:52:32 +0100
Message-ID: <20261216145309.518522153@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
 #include <linux/slab.h>
@@ -1391,7 +1392,7 @@ static bool kdamond_need_stop(struct dam
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -1533,6 +1534,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_region_sz_limit(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		/*
 		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could


