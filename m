Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436087;
	b=kKsp9qMMDtL5X7gZmnmzoSm37kFqLhTBDw7a/ZEBo2pjYhcdgjUXjeSMXCjtkmyQcOfG
	 /dbbqBtX5lE5WIrQlE5sa4xn78crfd3JL0WPatwIOddBClCzHQSCEeNjgAa0dG2po0fPJ
	 Qsa3ULhCyU7Eb3U5amo1Qg9dZrsFFs8HJ9yJTKnHPEGoJAcnNYYp6lyCY3gHhrCdubStk
	 xwXftonN7XyzZzBU8Wh7BK6aNyebwjeZRNNyvYLsVhgXYhnZiNGwPfxfrg7oyOYSPr2C/
	 nARNHDCcxO16LByLdVOGz8R54XVEhGHt1V4qCwrvsBMeMiDinNPjxGUfdOCHBAWcP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9TcMWGkPQ5q30+2hM6R6xyNZUTaGsKIH8IuSXMd+Hc=;
	b=t6hjcnFVt2bGPuP4Po6UrNIaGNd47BlM5OBceiM/akR32tOz4G2eHWHOOok0HVDKeBni
	 ynfjoSqGutSyH/iQ/dCzBcIbEBbMflMhYwn3COced5ZlbLXDhR+nzxeXonENT09CUKmH+
	 urRotGSPDuY4M3x3P4Deg8z5CdhWP1IZgfubD/is/3cE30P5lTb6qSNVvH8VMS9sTgzH4
	 LVRyAycd60fqy8XcRI9T988UoHNM8MQatqNY9AJeUmlfQHcl+vcrR/L368VELIluDnzMy
	 Rtm6VUypWosTCBM/BzIpfJ/jKyrM4vZj3ejHEZuP9FWTFVunnGKtNWEyDhCWGZ6Hy4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btUzkt1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5EA606A31D;
	Wed, 16 Dec 2026 15:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btUzkt1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C101F01565;
	Wed, 16 Dec 2026 15:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436087;
	bh=d9TcMWGkPQ5q30+2hM6R6xyNZUTaGsKIH8IuSXMd+Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=btUzkt1rteLFhf7D4OOt/7IRjm1DrHev2NfsZx45WOiKhstTiMn6X+Ea6YuJHfZwO
	 MyKE8h0NbyjlTfgElf//OJrebMz1zJPYAgl77j9wstRJBUFsS3pwuEshySCWL4f6UK
	 qpYrZcAh7ZXPA3lHe6oMYLZ4MWPytAOx1V/CfcBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 7.3 0930/1124] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 15:51:11 +0100
Message-ID: <20261216145406.103048457@linuxfoundation.org>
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

commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9 upstream.

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
Cc: <stable@vger.kernel.org> # 6.6.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
---
 mm/damon/core.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2643,6 +2643,9 @@ static void damos_apply_scheme(struct da
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_core_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2652,8 +2655,6 @@ static void damos_apply_scheme(struct da
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r, nr_accesses,


