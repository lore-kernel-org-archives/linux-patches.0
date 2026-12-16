Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436079;
	b=Tx8tt8j1dRSdKr7jMX5Z8w5TLYjIrrNdahcZ83fOJAQH1nGGe0yg96XqPLGPElxZvgH5
	 3tdQP24w8iB4UESm28U0xQauf/lz/q+dXM0k4bUgkcEIYp5BwW623fJaQn0JeTVULvI3N
	 ZLTqXB2rzfX5O7OTAERs9vbagDS//VhdOpgr/vVMwaxRJ/dSOMw+9IFOxYdQ4VEO7DA/y
	 9Kvx6kETpPHf8A544tqbyb+IlAPBUbc98yMa64xZJ9yu2Ro/BlQwsSy0c/nDcAU/lE+iP
	 tkUWOZuAjiiO/LoZ210cZUKIM9aFZc0XUvLUxyXreXvwUDxjOk/KP7s0y25clV2T1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2OPBKeaFamL2cp42h3d2+PBQf+1QbHWbjdlys9zdhpE=;
	b=WmIuc93ccQ7JTpWg7dpnagV0OzbuBSrbGPaH/493UHeBHUMwWConT4mltoK2Of9gykEq
	 +HY2Gc6CE2kveR5N+p6lePdtGjqsWZraXlAjuKM68eM3/4fjdfFWpwoU0GqifEw6rosOZ
	 vCJw+uiGCNj/edAwe+RX6oY8NB8B9WW6SNaI0vu6bXdvFj+pDZ78jVctbNwYa9zVh6W3g
	 12bjhAbegXjwvZXl0TJzUDltS9PtUKbAVjkJd2izeo1b34QqPBcL/ahpnwNm9D1pvGHrA
	 cg4syxEc6CKtIVPyDRO360TcDp7PSi1uEtLPiXVrW4aR2pZocSbifnRRTckIzZ9S1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+8Jtye0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BF2606A31D;
	Wed, 16 Dec 2026 15:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+8Jtye0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C48C1F01562;
	Wed, 16 Dec 2026 15:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436079;
	bh=2OPBKeaFamL2cp42h3d2+PBQf+1QbHWbjdlys9zdhpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d+8Jtye0cFixfnkDB/k6zJMSWLEI5e7GxWv//1C9IywePrsQHl0ohtqy/KU09NQp7
	 d35chAXKGbrDALr1QfLwTgz3sNxLqQbvRBWK8lNkMXeqs9E9W987AVeR0b25Ybuted
	 tEq/GFzF1IhV8gp8WpuXcDeZ6CaJh3oIwZ6Qq0bY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 7.3 0928/1124] mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
Date: Wed, 16 Dec 2026 15:51:09 +0100
Message-ID: <20261216145406.052312149@linuxfoundation.org>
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

commit 3e3ec3b71b19d577a49c28ec41f4b785be506606 upstream.

DAMOS walk could be unexpectedly only partially performed.  It can happen
when there are multiple schemes and the walk is requested after the
previous walk is canceled.

The expectation of DAMOS walk for a setup that has multiple schemes is
that it will walk for one snapshot for all schemes.  To know if the walk
for the one snapshot of a given scheme is done, each damos struct has the
walk_completed field.  It is set when the walk for the given scheme is
completed.  The walk skips schemes having the field set.  It is reset for
all schemes when all the schemes get it set.

damos_walk_cancel() cancels all existing walks.  But it does not reset the
walk_completed field.  damos_walk_cancel() can be called at any kdamond
loop iteration.  For example, due to DAMON context pause or DAMOS
watermarks-caused deactivation.  It means that the function can be called
while only some of the schemes completed their walks.  And users could
request another walk after the canceled walk.  In the case, because some
of the schemes still have walk_completed fields set, the walk for them is
skipped.  As a result, DAMOS walk based user operations such as
update_schemes_tried_bytes kdamond command could show incomplete output.

Fix by unsetting the fields of all schemes in damos_walk_cancel().

The user impact is not critical.  No crash or leak happens.  Only DAMOS
based monitoring results retrieval could work unexpectedly, under the
certain setup and the race.  Given the best effort nature of DAMON, such
occasional monitoring quality degradation would be not critical.

The issue has found from the Sashiko bug database.

Link: https://patch.msgid.link/20261127203116.92895-1-sj@kernel.org
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-228a4c52-0545-4c1f-90ce-41114d8272e9
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |    4 ++++
 1 file changed, 4 insertions(+)
---
 mm/damon/core.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2555,6 +2555,7 @@ static void damos_walk_complete(struct d
 static void damos_walk_cancel(struct damon_ctx *ctx)
 {
 	struct damos_walk_control *control;
+	struct damos *s;
 
 	mutex_lock(&ctx->walk_control_lock);
 	control = ctx->walk_control;
@@ -2562,6 +2563,9 @@ static void damos_walk_cancel(struct dam
 
 	if (!control)
 		return;
+
+	damon_for_each_scheme(s, ctx)
+		s->walk_completed = false;
 	control->canceled = true;
 	complete(&control->completion);
 	mutex_lock(&ctx->walk_control_lock);


