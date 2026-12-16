Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442259;
	b=bVzNpVeLIPKjkUvcJBDfdD7HQk6GxFk3+SbnyxIaO/CB8pFbKXHUAaO0OiCyiZUqQ6wc
	 9cHj2FB+nwFNEZC94EUjT1qg1HL7+dC9v+q+Z9p18RCQmQaOe6GJCiFVOnUg4veF+EaUL
	 L5xJMt4E8zqMFhpE57/jXMuSXe8Z+bfxZQDmDlKezSfZuiFTO3nGF3kIcBlT6XfLD6z9w
	 xGEIXSxm4a1cd7UEAFhN+HBrs5itsmKBjKnwbzDHWhlJC/FXeo0+oRKFmSWpXBvBB3pnX
	 SUz3gMg9g6KxxSR8Mfmn0A/lqPKvCFtxjKltSDv6ztdb7H8YSVIHKPO5T6GwrEhbMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=emI5cU7g17749NPgPKuHyzbkU7hUmXgGbC6Ei6vs2GY=;
	b=4EQVpSUDTEu0tUcGZv8QXgG9flAWr99SyYQZ9lddEJrwqV7kGTjYmsaodag2dCiPNUCc
	 f4Ts+NH6+OS6ECAuyLMftCwWorLZmALiPJgwOLvtXNn+mWTeMJdHiIuqVUPgkXrIVJSf8
	 km3DRluxygEeydXWCH2Uma0GOmP4Qqvi6LRZ2N1VnKJdvYN71lx5p9YrOAP06zKAhJyM+
	 Ya/wayUDFmnUtwVTaxFmZwCRw1TzQ+4XFhsS26eZQbOAr0god19VzSbw03c6tdDSZn4Yu
	 OhIUQ3McKox0WStcxwYunJEJsssGnGa4XvnWBqWhx+RQaBk3h5p5H1qD/zwsSYZ93cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f+YbIAlF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D093A606A31D;
	Wed, 16 Dec 2026 17:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f+YbIAlF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3255E1F00936;
	Wed, 16 Dec 2026 17:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442259;
	bh=emI5cU7g17749NPgPKuHyzbkU7hUmXgGbC6Ei6vs2GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+YbIAlFk3Z4VzctLRTRWAUdhEn42+oN6QKEjPBfOwcjH1rge6diUUR3HN11CwXgi
	 6709QKckayECgaQdq0L3rMlyCQwY/NDP2KsbX8xK/wzDIOaqkNe2pPgywCNyTEiXvG
	 tGcSJVRHB4qNhVAKXS/++HyGks90Tz3oTBPlYEHo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH 6.12 679/747] mm/damon/core: make kdamond freezable
Date: Wed, 16 Dec 2026 15:52:29 +0100
Message-ID: <20261216145323.658601771@linuxfoundation.org>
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
@@ -2005,7 +2006,7 @@ static bool kdamond_need_stop(struct dam
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -2150,6 +2151,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_region_sz_limit(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		/*
 		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could


