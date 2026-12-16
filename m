Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439679;
	b=L2uegnyef+irGEyjKoCzQqgQHAUmjeGPQLHSr6IVyBHbnFFPQ+DjvfYIT+jP1SObdBA/
	 bnxux2WLEzqsh4Dx93wW9UeI5wqpa3CBUh36a/0lj1JwKzfajn04CujsCuJYITXLoGQov
	 AMyiJj4P+OJiAwpJFcTP8BzF6lIXFVVnIFY740dQNUA0pZiwdSdxZW7603/AO9rDbYvsD
	 Gpe1ChawUZc9EDoKiZjwt8woKmMOlCe8/gHv9I5hLhUgDeIVdJ3vLouT5VNsB+h0d+29u
	 cKTeXXCR5VqG8Z4XeW2LuFTsftbS/CALYyAQ68EKRHtV/Vz+xKiqHmtclqFhRJiBhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DjfbK+5eaqU0DQLZsfX8/rRQY6ObsK3jfYI1TDT82vY=;
	b=FLHACBAvb0iZXv18MfmYMZp2CYE475/gwRgtHqAugVY+pUmgPl/RhafilGuMW1sH0daP
	 EWs8r6P0HFktt9Tf3/JmWzmlc74CyPDZYGOXQB8eiZrSYZhxxVHXW0XIARrWQ8wbPuuvW
	 24XSpn85nFEAhl1tSRWIwh7EyfnFhqAhXZ+dVbJFq2ZpPKR9EWov1H0B2caLlOsfBcjOW
	 p6iacxODzmN6MZKW3A6fEplHbMSksNDS/qx+NlK560WbnmSz9QrUdBmymC/mZcgIVt/hy
	 Y5X+Z0BvNrWO4Qf9mt8EZCoE6dF7eqjAmr7FSfHbGJ6CnRaWHL56udDycT7TZROGAzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="10a/SDIV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797BD606A31D;
	Wed, 16 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=10a/SDIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD9F91F00936;
	Wed, 16 Dec 2026 16:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439679;
	bh=DjfbK+5eaqU0DQLZsfX8/rRQY6ObsK3jfYI1TDT82vY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=10a/SDIVigIkRglbNWPozVX42u2dfxLme+ksNCne3n9/DwXygYmNfazhVq98PyKCw
	 q/0Nj6AUkKt+rs5xuFxQjOPqnWIbu36nIksk8EgTWeR/kre0sGsi4gsFVJhh+Lur+F
	 y/ArgBuNI/gEg8yRiaA9tOsyS5zH4FPp1ONM9Hw8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH 6.18 783/986] mm/damon/stat: avoid 32-bit overflow in idle time milliseconds
Date: Wed, 16 Dec 2026 15:50:42 +0100
Message-ID: <20261216145347.686078564@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

commit c10a3664e3a67186413b5ed1d8e7dd0d70860bb3 upstream.

Patch series "mm/damon: three fixes for idle_time overflow and damos_walk()
hang".

Avoid 32-bit overflow of idle time calculation in DAMON_STAT, via
patch 1 from David Carlier.  Fix a damos_walk() hang that can happen
under certain watermarks setup and a watermarks commit internal state
overwrite issue, via patches 2 and 3 from Yifan Feng.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.


This patch (of 3):

On 32-bit, the region idle time in microseconds is computed in a long
before the division to milliseconds. It wraps once a region has been
idle for about 36 minutes regardless of the intervals, so the cold end
of memory_idle_ms_percentiles reports wrong values with flipped signs.

Do the multiplication in 64 bits and divide with div_s64() so the sign
of recently accessed regions is kept.

Link: https://lore.kernel.org/20261123150049.81317-1-sj@kernel.org
Link: https://patch.msgid.link/20261123150049.81317-2-sj@kernel.org
Fixes: e5d2585d9e85 ("mm/damon/stat: calculate and expose idle time percentiles")
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Yifan Feng <evanfengff@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/stat.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
---
 mm/damon/stat.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/damon/stat.c
+++ b/mm/damon/stat.c
@@ -129,8 +129,8 @@ static void damon_stat_set_idletime_perc
 		accounted_bytes += region->ar.end - region->ar.start;
 		while (next_percentile <= accounted_bytes * 100 / total_sz)
 			memory_idle_ms_percentiles[next_percentile++] =
-				damon_stat_idletime(region) *
-				(long)c->attrs.aggr_interval / USEC_PER_MSEC;
+				div_s64((s64)damon_stat_idletime(region) *
+				c->attrs.aggr_interval, USEC_PER_MSEC);
 	}
 	kfree(sorted_regions);
 }


