Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434793;
	b=zqLVmyiaiR7hKNSIbau7AjurD1DDz0HThaMb3HI9Ug8IOBJieaU8yGhBLTCsMGXHvnm2
	 6SKPX43vsYkj4Ma+chUZSUBrjrxxNIc2UdpJF6ZobvNqvWxpmg6RsqSTV68rmC+nd3aQ6
	 IHC6CWV2nCltCaAVl71NEf6Rlp+ojsq0UCcBqlkBbQQQMPqZKIt0VtXYR9/92bCjX3AA7
	 e4RuvkDr5m3QxTnCu91YaAe02GSIheK1qTb3HX54sEKlRcrZvSBm1a2ieByinmf6Fu+td
	 A62N87mNpCT9yiNrUVa744kPskiceufrotWDda/6anbwqr1LueJKHYNTlI9vPsOaa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14gjuwWUq0BicCPE//xnf2P4h2mH+IM4ON82+D1DAEs=;
	b=rCC2G4FH3XF7yRGqdGLmoh/Ab4EyJdyL1AD7fP4SpzgGbEM1Pc9F2876dbyq0pCvBnYm
	 WNXl9XKaU2P9huQszkOLBm6TIzQG2t6pU67A2EBE0pcPdWzP8Kpv5ZyaaZmyLM4eOKBzN
	 xyPpPOueWTS4HrwjNlY5426+9ivchPT2QVW8632LFX52zuyNCrHXk8QNRG4uCqjLOE+Qp
	 LKYblFe3KoQn3Tmhd+ZMbpjQ3VAV+y1OvplTHEZ8pxOSNyua6EZoEUrqtWDqgi2IbJpE0
	 GX+BF+SxfD7WLtRm66bfazSYu49tOLpEA/OLETTtb7iWFUOZ7MRe9ODuuItxxU8wfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cz114YEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A4D606A326;
	Wed, 16 Dec 2026 15:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cz114YEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075FA1F01566;
	Wed, 16 Dec 2026 15:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434793;
	bh=14gjuwWUq0BicCPE//xnf2P4h2mH+IM4ON82+D1DAEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cz114YEhCZqAw1YJ4ShGhH22TR/6c4yF4XzXrhM98EXsgpPOgnwfFiZKOfLX96E1y
	 GXLxk4qVUoBky34FvofhKvxu6+09+J9bLPtTYtdgmvN86M/mULBMaShc5xOl0SMxcD
	 /fixkLXdEGDjaW2GnG038V6TbBJyZHXPcASOzgU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Guangke <gkwang@linx-info.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 7.3 0471/1124] mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculation
Date: Wed, 16 Dec 2026 15:43:32 +0100
Message-ID: <20261216145354.265855835@linuxfoundation.org>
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


