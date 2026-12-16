Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438616;
	b=yTP94Ev9/5iay4rSb2XlHZGA8/t9OYURpI1VSC/FhSk3W5aD+0ZCvQ85XczT6pAMjG6g
	 Vn2wIxxVoL4ll5Tq59K7ETo/sDPi8dI4coyctSYFQ1pMpWHLI41VRVSLiuurHF4gkC3qO
	 7AN/Hve3Kr4mDr8/9l9MMSMUtL4uIsaa+rGkkidsNAwCCCsJ+7Cap/DUbkvZt1u2oNB6X
	 Nq/FEMBR3CiIJg/eR4GoKk+QkEvZzetTD6c7jkywGe702i5L/njGum8TwptxL3yQk0ATJ
	 M7JBAcKAFyEWHcXaDDCe9DgsSrrhbqWnofmbQ18CQCbYfJNCLrDD8Vw7afZU8okrNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TovhlD67D+xZbfir6sqXdNxi4fJ8f3e1WjmK3UgaBYo=;
	b=QoFslzqyT4Xg0pCpueA8S7o1DCyDoiqynKf12am/jRPbrjNWtu7mpRPMK31/GyrkcU8N
	 Tz840iFG1oST5wNtl4Dw+VUGQuAkMhaQyDO/p6q/JEtjXQJ8V+bT4lTtqXzpc9ELBprJ7
	 HqcJYMy3mHblrGKMnRMj0At8ZX+dI3ylomXCbAIUdPItKpDGmrou3nttGj/vyM8mplsXa
	 rrepr9gJhkJ+s3uUbV0SKx1ic2fQOU0QrWaB7lR6p+UWZydC5ozir0ELuFcFoa+5JpbVZ
	 YqcTx03NuKoVfn4mSs0iIhGaNsfSSN/aaXqA0wRMc9ErnYR9i+Ima56cdUmSxbBJJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MnPDFSzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A4C606A324;
	Wed, 16 Dec 2026 16:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MnPDFSzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75391F00936;
	Wed, 16 Dec 2026 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438616;
	bh=TovhlD67D+xZbfir6sqXdNxi4fJ8f3e1WjmK3UgaBYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MnPDFSzQsSiHAKgzTcuOkwnVDBSn4jmk/GNjwgZGR2MDG4oLH/j50mGYMnL0VpaXr
	 9/J/y0g2uEK0K14HSaGgkxngHm06bHjh9ANKHtJ6pYoMYmNCSgIpwUeimTJleczmG7
	 WPLQ2nzVrcZs9KxxAJ/d0KykHAkeH7J/3BDIqC+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Guangke <gkwang@linx-info.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 6.18 407/986] mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculation
Date: Wed, 16 Dec 2026 15:44:26 +0100
Message-ID: <20261216145338.918046744@linuxfoundation.org>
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

From: Wang Guangke <gkwang@linx-info.com>

commit dedc63739690f130e19d7ff10945cdd54a9dc30f upstream.

estimated_memory_bandwidth is calculated by access_bytes * USEC_PER_MSEC *
MSEC_PER_SEC (= USEC_PER_SEC) / aggr_interval, and users read it via
/sys/module/damon_stat/parameters/estimated_memory_bandwidth.

On 32-bit systems, access_bytes * USEC_PER_SEC overflows unsigned long
once access_bytes exceeds about 4294 (U32_MAX / USEC_PER_SEC), so users
get a wrong value.

Fix it by doing the calculation in 64-bit and splitting the division into
quotient and remainder.

The issue was reproduced on a 32-bit system (qemu-system-i386): the
parameter estimated_memory_bandwidth reported 362 instead of the expected
1926150; with the fix, the value matches the expectation.

Link: https://patch.msgid.link/20261110004816.100066-1-sj@kernel.org
Fixes: fabdd1e911da ("mm/damon/stat: calculate and expose estimated memory bandwidth")
Signed-off-by: Wang Guangke <gkwang@linx-info.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/stat.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)
---
 mm/damon/stat.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

--- a/mm/damon/stat.c
+++ b/mm/damon/stat.c
@@ -32,8 +32,8 @@ static bool enabled __read_mostly = IS_E
 module_param_cb(enabled, &enabled_param_ops, NULL, 0600);
 MODULE_PARM_DESC(enabled, "Enable of disable DAMON_STAT");
 
-static unsigned long estimated_memory_bandwidth __read_mostly;
-module_param(estimated_memory_bandwidth, ulong, 0400);
+static u64 estimated_memory_bandwidth __read_mostly;
+module_param(estimated_memory_bandwidth, ullong, 0400);
 MODULE_PARM_DESC(estimated_memory_bandwidth,
 		"Estimated memory bandwidth usage in bytes per second");
 
@@ -55,15 +55,18 @@ static void damon_stat_set_estimated_mem
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long access_bytes = 0;
+	u64 access_bytes = 0;
+	u64 remainder, bytes_per_us;
 
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t)
-			access_bytes += (r->ar.end - r->ar.start) *
+			access_bytes += (u64)(r->ar.end - r->ar.start) *
 				r->nr_accesses;
 	}
-	estimated_memory_bandwidth = access_bytes * USEC_PER_MSEC *
-		MSEC_PER_SEC / c->attrs.aggr_interval;
+	bytes_per_us = div64_u64_rem(access_bytes,
+			c->attrs.aggr_interval, &remainder);
+	estimated_memory_bandwidth = bytes_per_us * USEC_PER_SEC +
+		div64_u64(remainder * USEC_PER_SEC, c->attrs.aggr_interval);
 }
 
 static int damon_stat_idletime(const struct damon_region *r)


