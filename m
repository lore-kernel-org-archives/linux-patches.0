Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436084;
	b=m/Mg3unKPj+vf2NW5w0mOzWbZF8P7Lq80mnt0TGYhgWbG1IXrlpydyArCUnrJ+LwlZRK
	 54j9QGXMkdlj11DRyRXQN+S5Z7z29L1/Xysg6IboIKJD6b5uI+DoWQ8H4g8pdLXEgz+hl
	 P74tb551bVCn6Rr3K6icWScJOzrhiR8FiEAQIg802p/Cd5foDXOQPQMXmxzKTOa9mFIBB
	 EuPOaoH/WwwAYICZmpdqd3HFTvA6dV4X+XeFRuoLv9dl54V3uYWQDKueYnpi5O7KW5Uwc
	 KMMau0mYbHN6qbIycrnQ9r6MdSTdX6ibPEiaeSwL/YYZ5WztdZqVisejtIkduOxRj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05JDr9W7afXSccWt6TTkpFMeSWhEHhsw1BBX8rH+ccg=;
	b=o/2W20++vFjes4B1a7F9BE93Z8PMd6gF80s5urlvyKJkvTJ3KxfUW4n1F5/ppnOeJ/lM
	 JoVfDMRUoHBVjuVtZv0BaSR6hKYUYYYwR1gYneNuHOcRg52gbi+ZJ+xQPrjVicSVo8Sfb
	 ljinCbo5gqzmZi2+lktgQoaxLqzzsDI9vzkIpDDSXF95A+3cn2fZrlkEjLZWGSu6bEmDt
	 3lT8ddN82t4bCHKVu/s8ownnqECd/WMYsJKXBgcM+PdUotYOqx1ChiVb23o1lDYvNS+T/
	 FCW8gMqHqZCplbr+fit9Fc+Vv5C8JWd888XSlM+iZmW+QUh982I18cx+pYobbKp/qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a+GlXa2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF51606A322;
	Wed, 16 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a+GlXa2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6551F01565;
	Wed, 16 Dec 2026 15:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436084;
	bh=05JDr9W7afXSccWt6TTkpFMeSWhEHhsw1BBX8rH+ccg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+GlXa2TU9UyCnqNmn29a90sclF4UEt2Nfxjnye/sYswRVQXl6LysYeELUdeiJCeb
	 D2+7cnAWDU1lcEz2JsHzSaPwf2ERpN19+yMNXGxcd56+7JH/CQBhk/i9RnqFof1SLj
	 XzDqgA2OQlUI/9UuoNzCN1/Y7maPiPoAlrBPeDrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lin Ruifeng <linruifeng4@huawei.com>
Subject: [PATCH 7.3 0929/1124] mm/damon/core: make kdamond freezable
Date: Wed, 16 Dec 2026 15:51:10 +0100
Message-ID: <20261216145406.076783578@linuxfoundation.org>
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
@@ -7,6 +7,7 @@
 
 #include <linux/damon.h>
 #include <linux/delay.h>
+#include <linux/freezer.h>
 #include <linux/kthread.h>
 #include <linux/memcontrol.h>
 #include <linux/mm.h>
@@ -3665,7 +3666,7 @@ static bool kdamond_need_stop(struct dam
 {
 	struct damon_target *t;
 
-	if (kthread_should_stop())
+	if (kthread_freezable_should_stop(NULL))
 		return true;
 
 	if (!ctx->ops.target_valid)
@@ -3884,6 +3885,7 @@ static int kdamond_fn(void *data)
 
 	sz_limit = damon_apply_min_nr_regions(ctx);
 
+	set_freezable();
 	while (!kdamond_need_stop(ctx)) {
 		/*
 		 * ctx->attrs and ctx->next_{aggregation,ops_update}_sis could


