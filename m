Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436679;
	b=MHh0eQpbNEnOWYLGb05iyCLA2JPSq312SxRsW8B0KkbfuZXd2lOdQLw6qWTxRsvUAVPG
	 a0Ja6eZBio6IO5nIBrqWjEzVMhsUUtN3Ly577EBz55u9m+k78pT/FXHWA1STaCfprzEBd
	 hDPOAxApMt1oh9lRI7Ukr9Q6aJnofJAt4at9aDFrPm/g/pUY7Vg3GL4+/HF1tfv0IGwbY
	 u1owOCRwypoZejFuFAf/ezfmw6PLBP8AY8WpOfTMJo6+FHBlIkQTX37wLGm6ZKw6f8oSs
	 tWhmdvaIrBfECm/6I6oGGdw75JPKUC0OOOcGDFHNybjy3eSBVU6ATEQt/hEPdeLirlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eYTpyFetmo09Ph/nK6kv2S7ys4qP1teBBZnI1lK2cd8=;
	b=DlHQ29m8+wJY+KUh+HDopsn9nniOj0nlTKi0xzf27p76yIVn4JZBlxJiLcZDgxUGnAmN
	 J7zY0ASYjOp1mW+uk7H/CzrLairsCqIoNka9gOPh+gFLFbSByYUF/XTew9cYWdD+ol1KS
	 s4ue2RwDyNSVvCZl4QtwsLNec7NbVfYOAJDyxhIo+mDkOjGVOA3miSplMU5elzmSSGlp6
	 IgCyO4fud9FluX9LOHuEdCU5/xNegF4GFfcGit4aPkHLVtaweOCg3S+vadEAbH/90elnA
	 pmzjaTcqF57jWb+uztjZyKEIRb6F8dBxMmDz9pu1LZ+XAaJYTVhMw7+1bA9nwQgVl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ABdTOgvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B37606A31D;
	Wed, 16 Dec 2026 15:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ABdTOgvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336221F01562;
	Wed, 16 Dec 2026 15:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436679;
	bh=eYTpyFetmo09Ph/nK6kv2S7ys4qP1teBBZnI1lK2cd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ABdTOgvkhql0pMaOsaqthVxJgrmmCvJr/E9VMEPBZyl4thdpWChxt4Kk60yQ3s6ta
	 6cc0RDLzbME1zYYZ8Oe1vVNMC41XfwECJ0lkvtSDReBrMSwyM8UiUn9nSrtrUQO3Xw
	 BABikozYAlW2XTFvkH0m+YjSRADoGhnGPs3R+2v8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 009/986] mm/damon/core: fix damos_walk() hang with zero watermarks interval
Date: Wed, 16 Dec 2026 15:37:48 +0100
Message-ID: <20261216145329.596840336@linuxfoundation.org>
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
(cherry picked from commit c66912d6e0beb291786154849f4ab69901d1e607)
Signed-off-by: SJ Park <sj@kernel.org>
[ sashal: add the upstream commit tag and drop a stray diffstat from the commit message ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/damon/core.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index ac6a7e2d93474..3f3ef7a0c0b8b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2371,8 +2371,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 	unsigned long sample_interval = c->attrs.sample_interval ?
 		c->attrs.sample_interval : 1;
 	bool has_schemes_to_apply = false;
+	bool has_activated_schemes = false;
 
 	damon_for_each_scheme(s, c) {
+		if (s->wmarks.activated)
+			has_activated_schemes = true;
+
 		if (c->passed_sample_intervals < s->next_apply_sis)
 			continue;
 
@@ -2384,8 +2388,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 		damos_adjust_quota(c, s);
 	}
 
-	if (!has_schemes_to_apply)
+	if (!has_schemes_to_apply) {
+		/* The walk cannot be completed while no scheme is activated */
+		if (!has_activated_schemes)
+			damos_walk_cancel(c);
 		return;
+	}
 
 	mutex_lock(&c->walk_control_lock);
 	damon_for_each_target(t, c) {
-- 
2.53.0



