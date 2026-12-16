Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439682;
	b=Gb08MaM6dCf0idEsL6+L4ppvLDtvNBSRRGI3t9ZRXNkGupVLhLcBcQtXe6mqXyNgXbPw
	 9p8p9PGPDAJJ7JyDc0q06ug2caIv/lr0svLFMiEAvhfl7prKk+Cws7gYl2AkVmrbgMP/U
	 2xMmTb4BY7/z+VTYQHW6/4nlC6VmvC7TfULnjbqQVr+nVzZuwYrIM+S5FqzCkgLtOm9/v
	 qxCAu0oPbVz9uzKKk87+rZDw37VVtNVA4mmlFsRHfNkCADJ2EbWCgenuAO+gA2oDqbiWT
	 0BnlGWOsOYXDdeZWsqhIDt901l6QwJ/bATbDlHqFtP73uo3xThXK9D4mTFdsemn5sMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9OcCC/86zOKbX54oZBKBpZg0GPuOq0DLCNuPoMm8Qg=;
	b=orcjaNACsAfO8joXh0spdlA8mX/BCjtawGQ102QRLMZXL/u6/Nx2FSgKzfpW+pBmqkrD
	 TRw05NLd1VyeLuG/Hqcc3Ro6HriGj1JgQWP88t4mJYpz4E2QxVYP4zYY0o7QG1iURl8JK
	 Kvolr7a7tLHaLvD8oVXYC92CvP5zlANgUGCCqzHNCxaGNcDRUGtMr3ZrKGf59WboKvJct
	 /5lg1vtoF+RBZ20mkq08IepG/66zil1XuwMiy1r/HTwplIX0/Qsm3zePVEaMRJceXa4UA
	 bjmmsDNKXhGuek4c8btIgH/OLeB856TO1BALY3MzgjARkOos70Oj5J6zlf2k2/3PtaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZSzk0Q+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDC8606A320;
	Wed, 16 Dec 2026 16:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZSzk0Q+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3BE91F00936;
	Wed, 16 Dec 2026 16:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439682;
	bh=d9OcCC/86zOKbX54oZBKBpZg0GPuOq0DLCNuPoMm8Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZSzk0Q+14DzD4miTTcYIsSSDzZCQB+7RBkxH37rFJXoTZgQZfr5xe9+/uDLWYuYXK
	 Kb/hqxA/Q+XsN33sQ2wPUwIfB/YyEHnH15Z9zPdZiiVLH4cqOMVamXqj41e4AVdcI4
	 N3QAYU5y1bguHx3M+cWZ9hoN7Lm2aq5UiSXRDlgs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 6.18 784/986] mm/damon/core: do not overwrite wmarks.activated in damos_commit()
Date: Wed, 16 Dec 2026 15:50:43 +0100
Message-ID: <20261216145347.710048740@linuxfoundation.org>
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

commit b79fa4777f2ba7a077321ce8585a0c9bdad84b9f upstream.

damos_commit() copies the whole wmarks struct from the source scheme,
including the private 'activated' field.  The source scheme is a new
one, so the field is always true there.

As a result, a commit turns on a scheme that the watermarks turned off.
If the metric is between mid and high at that time, the scheme keeps
running, though it should stay off until the metric goes below mid.
DAMON_RECLAIM and DAMON_LRU_SORT use the same path for commit_inputs.

Save 'activated' before the copy and restore it after.  Do not restore
it for DAMOS_WMARK_NONE, because nothing sets it again in that case and
the scheme would stay off.

Link: https://patch.msgid.link/20261123150049.81317-4-sj@kernel.org
Fixes: 9cb3d0b9dfce ("mm/damon/core: implement DAMON context commit function")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.11.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |    3 +++
 1 file changed, 3 insertions(+)
---
 mm/damon/core.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1084,6 +1084,7 @@ static struct damos *damon_nth_scheme(in
 
 static int damos_commit(struct damos *dst, struct damos *src)
 {
+	bool activated = dst->wmarks.activated;
 	int err;
 
 	dst->pattern = src->pattern;
@@ -1095,6 +1096,8 @@ static int damos_commit(struct damos *ds
 		return err;
 
 	dst->wmarks = src->wmarks;
+	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
+		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
 
 	err = damos_commit_dests(dst, src);


