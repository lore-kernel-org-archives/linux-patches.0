Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436076;
	b=Su+n/nkavEjEaaPxczA0rITJ0AFz/uwusWnf31s24iuteuJ9m7baIrfPEBik/UoEReyZ
	 E2XqEO9QzM1bs0P98AGmaMyE0xC2ZaojTEQe/bCNbsjq5tEWr33UAcPGMma80QmFwITOG
	 8b5APypAcef8PZXlWGRS3tKKgpooyBeXGKoJa464tRre2CMlkCGiWydopn4Y06cNDJqJ6
	 wNkVMGPYkwXJBX1qAtmlz0R7YJT4Tzfi5117j+6o3ivshOLD+PyqD6W+mraWeQjHoIvvf
	 8Lh3M3Mqst9jLBvBjh/TlOXcxTjtIZE/qE2m/Lys5hAYj/Nhss/5SHa6XwufuiACHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yaVM+pD2e0MkIxaBgy8FIahQX7ZPffz1Y1hVwEp4k3o=;
	b=MTKtD8Swoqscr0XefbSdjIdohT5wVHbEneLGuvHyc74g4vv4kH0E8gEiUDkT8/ZI1jI/
	 QvM7YFveyS1ofGd87UOQ2f/YdW4NfywnFXXIia4+J4PbEpz5Gi4eWlzwRpZu94iUh+XS8
	 6vxarFPf0XU0j/JlwMMW3pstvtXDy2ZvuvkRzU4s2nIYbbuDg/Kwff2wKf/zNiF8BOynk
	 L9DPllWmHxb7tzz2GdaqyrwL9b2Anox4Kz0Ipig/HnLMZ6Yxb/V0G9EoSDgFkVIrVP7Gl
	 s+QFgZCnqJ7ZdyzBvlwGWcGxmUw/EVBM83fku541fckDsvH9+TNMH2zzp6X1d4oc8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzYuQhW9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F123606A332;
	Wed, 16 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzYuQhW9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4DBF1F01565;
	Wed, 16 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436076;
	bh=yaVM+pD2e0MkIxaBgy8FIahQX7ZPffz1Y1hVwEp4k3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qzYuQhW9BrhATAYt5Mtahm15BY6I0cg7LH1wGS9zorjOIbKE6Ni81bzIwCFcgjKM6
	 J5OLPi2GEV7qtfmBoWL3xWTZDNfDGArB4RtO5tU3mbhhC1rY5Dg47Oy/KKNrHCQ8hl
	 dM5WpNdhQXYLZmv5kd/OQ8Z2p9xpVEtAm7IuC948=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 7.3 0927/1124] mm/damon/core: do not overwrite wmarks.activated in damos_commit()
Date: Wed, 16 Dec 2026 15:51:08 +0100
Message-ID: <20261216145406.024573811@linuxfoundation.org>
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
@@ -1460,6 +1460,7 @@ static struct damos *damon_nth_scheme(in
 
 static int damos_commit(struct damos *dst, struct damos *src)
 {
+	bool activated = dst->wmarks.activated;
 	int err;
 
 	dst->pattern = src->pattern;
@@ -1471,6 +1472,8 @@ static int damos_commit(struct damos *ds
 		return err;
 
 	dst->wmarks = src->wmarks;
+	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
+		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
 
 	err = damos_commit_dests(&dst->migrate_dests, &src->migrate_dests);


