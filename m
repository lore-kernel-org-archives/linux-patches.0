Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445560;
	b=GVrXcYFeeU7xPmMO4O7mp1DZ6ipZJTwYeBHpsk26WxKlnNj+jAZqwVhiIcGDqnEz9WUt
	 mUeqLOEzVzWe/JXkIXo7PiFx1BbB9cDSdkyUCzuVNWZbR/DptkbPFWwwszZFjYr5ZHxdE
	 AiIfI12oVynkeZJtP7vo35x3DqBjqKRWTDglbwKOdpjq4wbvmxtKiNDDF35FRQ4VqK+1K
	 p1VXIIt6S+652ZFvC46/hMfqLSxG4GnFQOs+aQAQtErCGkKEBsqWIxJAB0muLYZ+YlYY1
	 bP+Ya8zvv40qmsFhPl4CASD1axDT5tTTzGHDuJUrSgKGnNY5uMax/kof7s3YZ5AlrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AqWw8J5x2ryczcy2a6FBndCaxuYIw/DeEr3EMT+Vi1Q=;
	b=yjqVgCt9Wu+stXz0ABFqLO2ZnYUckCJgEHvAVLrYcFOPPyAQKaTnCHVuLXvZAl2LqIHj
	 gilo3WG3bcTLS5yJFIG7My2/q1vAvfoktQV16+Q0gfBpj8PpZmQrofZYH+D1eOmyFKhsU
	 FqtmCdUOuiQtRz7m5RCIY2IVGWQOwHWlx/IA5uYXN08PkFpY/GojwB/d9er6hbdRbI+Lj
	 NXJu4Nv/uMGhdojdfJevhvOVO6HoRf3cCoxBo5fXNpfjwXTYXnoY/gv7laXImhMh/9PPA
	 UZ/C0eDyjUbDXGkswphnnSFQD9A9NynM/i1iu8NUFKzvhSPVLUHfUloO6Xa/qjS4S3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=grHwwaOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89609606A320;
	Wed, 16 Dec 2026 18:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=grHwwaOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7401F01568;
	Wed, 16 Dec 2026 18:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445560;
	bh=AqWw8J5x2ryczcy2a6FBndCaxuYIw/DeEr3EMT+Vi1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=grHwwaOe4OZXX2rNwxztYbfXSbhY982+NVUdI23+WG/LcrRG2e5bfLK5GearhBB3T
	 cFDB3UcDaxU/M1qtXZT5iutF+IQ1xtP8Qpv5quLQLjYdfqLfgpy06FjpCBgD8jUXPu
	 nXosYiygVxEIgNxUzgOR9MoshdVw1VkI7Qb5mxuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH 6.1 505/540] mm/damon/core: make kdamond freezable
Date: Wed, 16 Dec 2026 15:52:42 +0100
Message-ID: <20261216145300.170501301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1144,7 +1145,7 @@ static bool kdamond_need_stop(struct dam
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -1266,6 +1267,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_region_sz_limit(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		if (kdamond_wait_activation(ctx))
 			break;


