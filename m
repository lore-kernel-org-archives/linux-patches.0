Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913444;
	b=v5hg+95tfMsJFN8GcUK7wC/Zl+Akx2yjiQVRiBOihjHg6sDJ1dAOfjEyUTiczaofUKlR
	 7nQKbqkKsgR8342RGePlpknILoW/wPWBs/qOKU0Nb/sICcIfWKRklcW875xUnSmW1ZAna
	 cDE0Bvja3z/E+OHOgwshtNawhMPa1k8jg0upb84bN9W5ocm83lTY0JIlyChFWGprxc1ii
	 I4UlWqsQ624rhINJxQbvkShMZPeWG7xMIJvI3DnbYz4UclHkNewS2lPJYY2eT/tvNS9lI
	 q3QK7vDYODoWaRjlQCFT/7EQ0xzqhEM19Jpr3S5K5duBYyuCyHfkf5TQhAY2QV8ZLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9gQ3/0eHvisvm0sq0CEBzVsVBMtdt10eBR9i5pACfW0=;
	b=m22oxeJybeH3y5yjCDuMY9tbFpwGodLaoxWwr7hhJ46NLF6sq/4p+9npBTiKhbsf7qD+
	 DqSQYAXtjRpEpjSd6CPGfvaUl+OXwJDd14VKJ5FGiseWuonwoVxigqXzBfryz3yR+KL13
	 6Wfv71yH9AMjnbW1eOOdj1ZQl8RRYNEsrn3tCZhsTT90/4C+p6U6CM/RZTP6BRnNlwxqJ
	 83TtyBdpnMJshjpAYZ1zx/uZKibWtxfwbpmySMMzayfnnFqPAkkfol2L34t7p381XrVql
	 iwW4VMyTvWSwsiWe+4neBQq/2vn92S9fpWZPweygcnzFsSMO1IyS8CtCDCcTcZNJUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MbnVoJpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBC6606A31A;
	Thu, 10 Dec 2026 14:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MbnVoJpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B721F00A04;
	Thu, 10 Dec 2026 14:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913444;
	bh=9gQ3/0eHvisvm0sq0CEBzVsVBMtdt10eBR9i5pACfW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MbnVoJpH8bnM6KDaBKx8qt2btcoIyMZhA6dew9oPvy4bEQWUYvhmRwY2gDd+HwRLd
	 uLGxzTY/dFqRUWbnp4/cPayyOYnQwbQsIwPZ1rgBQJM/dQA9JEJyxx1PoIO9Ya7OVG
	 YOeglFIziNZW5WZcN9dp5zMFO0pEGlolg4Pkgn5g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 499/588] memcg: flush nr_charged_bytes when the obj stock trylock fails
Date: Thu, 10 Dec 2026 14:39:31 +0100
Message-ID: <20261210134044.637104536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 391f7207cb876b1f68368f2f7aed5abfb242a5ea ]

When interrupt code, such as an RCU callback in softirq, runs on top of a
task that holds the obj stock lock, its trylock fails and the bytes go to
objcg->nr_charged_bytes.  Nothing empties that counter while every CPU
using the objcg keeps it in its stock, so it can grow without limit.

Users see memory.current and the "kernel" field of memory.stat keep
growing while the cgroup's real usage does not.  With memory.high or
memory.max set, the cgroup is reclaimed, throttled or even OOM-killed for
memory it does not use.  The counter is 32-bit, so after 4 GiB it wraps,
and those 4 GiB stay charged to the cgroup and its ancestors until reboot,
even after the cgroup is removed.

Fix it by uncharging the whole pages in nr_charged_bytes whenever the
trylock fails.

Link: https://patch.msgid.link/20261112013220.4064478-1-shakeel.butt@linux.dev
Fixes: 200577f69f29 ("memcg: objcg stock trylock without irq disabling")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

[ sashal: Moved the two added lines from the NULL-stock branch in __refill_obj_stock() to the trylock failure branch in refill_obj_stock(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3069,6 +3069,8 @@ static void refill_obj_stock(struct obj_
 	if (!local_trylock(&obj_stock.lock)) {
 		if (pgdat)
 			mod_objcg_mlstate(objcg, pgdat, idx, nr_acct);
+		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		nr_pages = nr_bytes >> PAGE_SHIFT;
 		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
 		atomic_add(nr_bytes, &objcg->nr_charged_bytes);


