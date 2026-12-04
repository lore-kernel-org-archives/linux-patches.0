Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385091;
	b=kPiRjCeU9F2tIjm5ErKG0ilSlV9iCkpAR7oh2uIXy51HJWwuwzOXsemjgB8Fz2C7Y5vF
	 DVt/bZo/q/PfsJ2sudWjrOyzK4vYFsHVvy4wI/r6lnlbIOGMOiLEWHUReYxA2Hw7VfRtP
	 0L4FLpCighXHXxaBIZjQQ5qP21BU//NaQOY41Ymfkd3bt9AlRt2O62uyR4PUv6aIb6U2F
	 n6zVrorOhyAKS5TiUoyxCC7+X66kC0bvbY+BGByC5S7IutTD91HhCJ8cx0zWTvWMRwCN3
	 kjxPixhLhbXQjH4/XSgVg+sfUHnUY9nHSUEZQad3VIA5kuxVvXDEQccE6+L68W+u8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uJiHTM69/SRV86QrJ6zjEqAKpoU98AckGPb/mQsc+TU=;
	b=UbCo47i+IgUBOgnIltC7cGK+H5bBCienNGKB0aUHSUAJ6i34mUpyG/TxqVJ0lqtaggoe
	 MMfKzS3nS50682YwBqweq7lea0bHEKkdyRgFeDMypIqJB1mqLFneT3HFdPs+yTOZBh8fu
	 nBOnzUAnMdfoFtGkw2ONF9nF2EFdLOw4HndXQO7qJEFD73mxrhEAR/engjZVpiqe28/Lv
	 kku9mf0W3w9OSkJ+S38AbK2Jg5M0HFK5wCNjnHp80qAo26W+ulEUTQUPc/ZE0zWisYMll
	 z4ysHVu7690I4n8w7bzCcXxgGwY9hY9jkpFWHjlFeLSSU4QIdTUSQh5JLUpb7yFoJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UhOUgZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B915606A32C;
	Fri,  4 Dec 2026 11:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UhOUgZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4CA1F0092C;
	Fri,  4 Dec 2026 11:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385090;
	bh=uJiHTM69/SRV86QrJ6zjEqAKpoU98AckGPb/mQsc+TU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0UhOUgZDVLOxx6vPqkgEycSJFVJugLpzhsizBMu6N6EkcYCwgTQ2Gl5dmcGCa7r/z
	 gntCYmyvkl3CNC6GedRAV0XMpjjwEOgXkRlWlDJh2fGEdzHtHtcjPOdoju2BGkN2M/
	 XiXiOj6uDNEDmEAm5IHaxYzyfEoBfmsb5RqSO0yo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wilson Felipe Pereira <wfelipe@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0374/1167] selftests/cgroup: test_zswap: fix implicit unsigned promotion bug in test_no_kmem_bypass
Date: Fri,  4 Dec 2026 18:56:41 +0900
Message-ID: <20261204100711.738928534@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wilson Felipe Pereira <wfelipe@google.com>

[ Upstream commit 0567c7eaefd7ea1b26d76c46964f9a1d92120d7d ]

In test_no_kmem_bypass(), delta (stored_pages * page_size - zswapped) is
checked against stored_pages * page_size / 4 to verify that the pages
pushed to zswap belong to the test memory cgroup.

Due to slight stat update timing differences, delta can evaluate to a
small negative number (e.g.  -5MB out of 1GB).  Because delta is declared
as a signed int and stored_pages is an unsigned size_t, C's usual
arithmetic conversions implicitly promote a negative delta to a large
unsigned 64-bit integer, causing `delta < stored_pages * page_size / 4` to
falsely evaluate to 0 and fail the test.

Fix this by declaring zswapped and delta as signed long long and comparing
against a signed threshold, ensuring negative deltas correctly evaluate to
true.

Link: https://lore.kernel.org/20260828033741.2184560-3-wfelipe@google.com
Fixes: a549f9f31561a ("selftests: cgroup: add test_zswap with no kmem bypass test")
Signed-off-by: Wilson Felipe Pereira <wfelipe@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Michal Koutný <mkoutny@suse.com>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
[ sashal: Replaced the missing page_size variable with the literal 4096 in the delta and max_delta calculations, since this tree has no such variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/cgroup/test_zswap.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/selftests/cgroup/test_zswap.c
index 6927b4a06dee6..b8bac796ff57e 100644
--- a/tools/testing/selftests/cgroup/test_zswap.c
+++ b/tools/testing/selftests/cgroup/test_zswap.c
@@ -212,11 +212,14 @@ static int test_no_kmem_bypass(const char *root)
 			break;
 		/* If memory was pushed to zswap, verify it belongs to memcg */
 		if (stored_pages > stored_pages_threshold) {
-			int zswapped = cg_read_key_long(test_group, "memory.stat", "zswapped ");
-			int delta = stored_pages * 4096 - zswapped;
-			int result_ok = delta < stored_pages * 4096 / 4;
-
-			ret = result_ok ? KSFT_PASS : KSFT_FAIL;
+			long zswapped = cg_read_key_long(
+				test_group, "memory.stat", "zswapped ");
+			long long delta =
+				(long long)stored_pages * 4096 - zswapped;
+			long long max_delta =
+				(long long)stored_pages * 4096 / 4;
+
+			ret = (delta < max_delta) ? KSFT_PASS : KSFT_FAIL;
 			break;
 		}
 	}
-- 
2.53.0



