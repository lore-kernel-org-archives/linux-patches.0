Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911208;
	b=Hb8dVOr+6dV+R1EcNOWcGcLWiWeJqtL7AsP58CNbL2h4DM1bPKDJ7KYWaeE0BVDo4uYb
	 F8GhLpC0xZRKLm8qMFrdtEUu0qYS6dYKHiyNOGMDpXacFHCCwG1wnkeHGKaY1uSvKrx/3
	 zyujUJAo6FghQ4YD8BMAChp7/j3N1dFYYzFVSQZlrKxteFyiqNp4T+T1HpwRHxMpBceD6
	 m0hkTZhf4TnBfMy+cKEFRn/RnUr9cz6Y+XFrbanxxelHzVBA2G2hbyg8Udve7AwTG4T4d
	 r13BzzNfC4eiCTl24AIbmyOJQpenbmFVV2QJPqAu1dGoNjo/75MRqdPH0F3g6ds5qJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=poP+ogxnzkPzmt7Se/C63LT2MdiIysHwbf1GEcNj4O4=;
	b=gZEyjntNQasvN9mZ82+ufJEJyNPa3JzuWcXseCnHS+S1ooaRnjsCWZ2ndOuJmDV67ngG
	 +8XVQGZkNnz2HujHzB37nfnrVuOKSn8vZzs22fAzC02RAm4g9s0zoLN2SzVCOPHhU3AtF
	 9i5LuBnta9VZT/JYjoyx7j5Vq5EGHM2rLt07kMzK7s9CHzGwXN54NQMjTjaKsJB3I4WkD
	 GQfMd34WRRvl6zelVaY50+grie3QvVu5K70lJDEeKTvHAibhwX4vWCIsp+7/cRqZbLqny
	 C4iX6z/tFDIbuOYi5wbgZbhFp+GCFvUVX6jTTGZkglnWeQQNY8ecLuYNlBdnpfw7NSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGAM4cDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25180606A331;
	Thu, 10 Dec 2026 14:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGAM4cDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762D71F0092B;
	Thu, 10 Dec 2026 14:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911208;
	bh=poP+ogxnzkPzmt7Se/C63LT2MdiIysHwbf1GEcNj4O4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGAM4cDTcUBFQKnYJj/oaYgCHONXpSRc8d2jLFOuipOnb9PBfpGHi+FsOqJltZ7Nx
	 ecwtv/67PW/U23BobwBTviU/CntonZTV9IByEOMJ7iM4MsHwI8IqDIwj4jUwagN4yQ
	 bGUqQsGa2As1Wt9kLuGX2VaqSxufLB5hqiHnVzgU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 7.3 384/509] mm/damon/core: fix damos_walk() hang with zero watermarks interval
Date: Thu, 10 Dec 2026 14:38:51 +0100
Message-ID: <20261210134033.534870548@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Yifan Feng <evanfengff@gmail.com>

commit c66912d6e0beb291786154849f4ab69901d1e607 upstream.

kdamond_wait_activation() cancels damos_walk() requests while all
schemes are deactivated by their watermarks.  But it returns without
waiting when the watermarks check interval of a deactivated scheme is
zero, which is the default of the DAMON sysfs interface.  The kdamond
main loop then runs with all schemes deactivated.

In that state, kdamond_apply_schemes() finds no scheme to apply and
returns before it calls damos_walk_complete().  The walk request is
neither completed nor cancelled, so damos_walk() waits until the
watermarks activate a scheme again, possibly forever.

For example, with a scheme that has the free_mem_rate metric, zero
interval_us and a high watermark below the current free memory rate,
writing update_schemes_tried_regions to the kdamond state file never
returns and cannot be killed.  The writer holds damon_sysfs_lock, so all
other DAMON sysfs writes including "off" fail with -EBUSY meanwhile.

Cancel the walk request in kdamond_apply_schemes() when no scheme is
activated, as kdamond_wait_activation() does for a non-zero interval.

Link: https://patch.msgid.link/20261123150049.81317-3-sj@kernel.org
Link: https://lore.kernel.org/20261121025626.75981-1-evanfengff@gmail.com
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)
---
 mm/damon/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3308,9 +3308,13 @@ static void kdamond_apply_schemes(struct
 	struct damon_target *t;
 	struct damos *s;
 	bool has_schemes_to_apply = false;
+	bool has_activated_schemes = false;
 	unsigned long max_region_sz;
 
 	damon_for_each_scheme(s, c) {
+		if (s->wmarks.activated)
+			has_activated_schemes = true;
+
 		if (time_before(c->passed_sample_intervals, s->next_apply_sis))
 			continue;
 
@@ -3322,8 +3326,12 @@ static void kdamond_apply_schemes(struct
 		damos_adjust_quota(c, s);
 	}
 
-	if (!has_schemes_to_apply)
+	if (!has_schemes_to_apply) {
+		/* The walk cannot be completed while no scheme is activated */
+		if (!has_activated_schemes)
+			damos_walk_cancel(c);
 		return;
+	}
 
 	max_region_sz = damon_region_sz_limit(c);
 	mutex_lock(&c->walk_control_lock);


