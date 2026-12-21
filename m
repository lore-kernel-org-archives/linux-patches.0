Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869425;
	b=QNHHhlui9g20KJrU3cbS20qSM+YosbYOqz/VZ6vXjVaaQiJSIQVHxOBkD7hN4WmtCP8N
	 pWMy1MITp8KkIijRF4Kt7eHvSev/JFE6E90ZlhwFhiMrtB68BF3Y4TY1r1auCs/JeeAK3
	 /iS1PUfr7jAe04pjBqIjUSulOhKODdgxnVCPcqo0qX2wt3blmU2UfU9s06H9vesSTuJKL
	 5fMB/f7isQWFR4L73a7hFGFmYmJn/SwAgrFbMsl8dpS2Ik1NJRGOfGyI/IUwYMUeIP3cf
	 +1CsW1w4Gf57psW28g1XOUKulxnsBL9BrwTqzV69DPPE0TEQeYfJ1J4j7bGejkNvFtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qDiS6nN0ge57zlkwBZlBAeLxawbCiiZ6S0TrR6/c3c=;
	b=Ku75EJqPy+v7Q807Z7ETJbyEa3Lp9um9oW8MzsySf/aLPBT9eyVQH8DKlj9Y7XXDsxnP
	 C22cQd51XqD9jWECwzTwSLSE3noEhFnPJOp0r+99AC/Vx4/HJ5Z9oDG8JSPLH2R6/FBgX
	 8FaQlUQoIBy6CvRPJ6C4rl/15oWAMrcj13XLzSz2QW9HO3urp6CTNjG4z7btkVKoj8vNF
	 SpcM0QwXrn2HXa/gR9ZKw7SgmPEd+S60BBE5RTcYhqJsqYI+5Dd5WbPirLKI7R3V6Jomo
	 iLipB29Cs57UmfSCZyCO6D3CP8UmwHaAE8tTEIPDPuepYvQ2F8fcWqC8B8iIA8PC4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmKG70RK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430CF606A31A;
	Mon, 21 Dec 2026 16:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmKG70RK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6FD51F000D9;
	Mon, 21 Dec 2026 16:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869425;
	bh=2qDiS6nN0ge57zlkwBZlBAeLxawbCiiZ6S0TrR6/c3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qmKG70RKcCrAJrSX+2WIfG+qRv3Hpf6vBJQ0Z1Tu+Fjq3+8/cpjhXN6MOyReqFNOd
	 r6/oUPP3jYme2CcK8ZQnG7xNGj8QM+TEPotbsPVAFnlqDq0h5iOgWc12NK6uUAVXMa
	 BPmjGjEIG1UL9hrEmiRJ9oZbDw2pNmnfNQ3yUF64=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 007/336] mm/damon/core: do not update stat for core filter rejecting region
Date: Mon, 21 Dec 2026 16:49:08 +0100
Message-ID: <20261221155103.486238403@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
(cherry picked from commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9)
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: SJ Park <sj@kernel.org>
Cc: <stable@vger.kernel.org> # 6.6.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 369a58ad9c27d..a929ea7111f69 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2015,6 +2015,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					c->min_sz_region);
@@ -2023,8 +2026,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		trace_damos_before_apply(cidx, sidx, tidx, r,
-- 
2.53.0



