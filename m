Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439685;
	b=o9rQgArJEiVDPmCjJ0vK48NkFes0BBRDiy+fpDggmT4bI+c19BzYXt5UZsjgE3RMRgz2
	 20c55Cqx1GVz49uPWrJzvSVawOQt1GbzI+z1S/QleRc/ridpXxnTV4B60QeqOPCXjGx/e
	 suEP++VEkWQYNuE0tHR546NNeHJp3oQYvmaEnNUPWgI/ZobjHo+pLNs7mzQwORTRXTy28
	 XsIXOlXw/ivqNWlNDFL+wyyFkY7+Qx0V56ZxbUySEzc7lPNRCmrTtFB3nJ4Or8/lj4joK
	 2kW9CHkceG6SLDG0SklE2ExvC4Sp1Du/0qrsQVP6xInH+FUBnW6gVdrEAUxlTt4myQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qstdr7LuubD/B1W7WhJL24sarlRS2uBebQEvn2lSR6U=;
	b=LG1MO5FaqQzluNv3BKDXNj4NTnsjkrCXNRd3ew8hSX0QrvptOtPFTz3g6zdSzSNV7aGO
	 pbLSPydynT3JA/8jlgPvfS9h73w6s98Jbv6zfy/6O1RXUTg1KzOkNyL/446NyI3D/L+Xv
	 9m4SKOLTRmxfkgDKDH9cA7KEuEB83OTb/gVlcSa/c5SXyE77mamXLduu8mCTtlRgcCVaE
	 g14EeBozvAHLhUljND5CesjKqYFokdyA+FIRbp3UjtUr0i+1v5Pdva61OlTQomarquaDW
	 IdiG04IXR5S1YB1eVKQWIGC5kAPAQMiVUYMC8ayhD8CqmNnIZb8O7wIKaDH+qz4+X4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNW5oG7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364AE606A31D;
	Wed, 16 Dec 2026 16:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNW5oG7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A06D1F00936;
	Wed, 16 Dec 2026 16:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439685;
	bh=Qstdr7LuubD/B1W7WhJL24sarlRS2uBebQEvn2lSR6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PNW5oG7z48GJplbD65UZ7Q6HYIKPeiLLdPd9enNb+apCVGJel6vfhWWC2LC7BBYXV
	 kM/dRaCWnTsCIu7TMJxzYJDWMjGQFP8hmwL3lFuWQsCGr8KArN0H/caA1bw6Y/k2aI
	 LYuGJ3pLnYiEyveSyiR6Skfs//mMbzpHDwoJ1TRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 6.18 785/986] mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
Date: Wed, 16 Dec 2026 15:50:44 +0100
Message-ID: <20261216145347.736888971@linuxfoundation.org>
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
@@ -1959,6 +1959,7 @@ static void damos_walk_complete(struct d
 static void damos_walk_cancel(struct damon_ctx *ctx)
 {
 	struct damos_walk_control *control;
+	struct damos *s;
 
 	mutex_lock(&ctx->walk_control_lock);
 	control = ctx->walk_control;
@@ -1966,6 +1967,9 @@ static void damos_walk_cancel(struct dam
 
 	if (!control)
 		return;
+
+	damon_for_each_scheme(s, ctx)
+		s->walk_completed = false;
 	control->canceled = true;
 	complete(&control->completion);
 	mutex_lock(&ctx->walk_control_lock);


