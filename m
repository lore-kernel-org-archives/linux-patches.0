Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436074;
	b=3eNgB+g5ic78jgonKV7zKhTEyirzTMSBHiKVJg7ooJGT4oBr1uENyUE8DjPulex9nL/a
	 xEDmHHIu3uwgmcWlMme8DjhwQqpwAEU+s8lU/BNDEQqL5FqR8iBm723XbMcGMD+OSGks6
	 sFwYGmRhqFKU0c573OnKZY8h+qy+Js+S/T4rlZiGpYheFJnc/bDUd+vClk4O7F/uLjN7x
	 tL6zgBuMj9Dvhu6iNZNpfZHwg7U1dBbhqGDrI2fycnxUXbDUP4QblMXRiJkCyn43X9Pvq
	 FEOSNjIPsLcV1T67P7W8I0ZpZNeaRqNBWh3a10acfJurUsrrmgPrMoMIKoySZNAR2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KogV59pbQFp16iPSV5xa635yFVOn+vFCXvdI6YGHsLw=;
	b=Gt+2+ToP4KAfyor3lU3aw8SDEx9f1oLAi+yMFyojODlfJ7uQ/2568ozSBpslCFF7P9pk
	 2BGCzB8Mp9MH/dY8Y3uwJRcLnSqBHZGQ0JrmUv+qESN0xK466mc3XhDkPKlAu0gM2EkAm
	 0ZqQNMI+XyfYjWh7E08mb+HARW7j3e0u42/Ui6UTccEaEcHCgENnN7XpxPvfL2LvmcKnQ
	 pzQ3DdThlCU6is7H1JblGZw6R2gHLewqIo+ARCgx/jAfdDkfDBJu3AkAzrqeTpb4eV+eY
	 uDtWvXqil14wjvEbikSzIq63CvKlsijkX6f0LU1hVz2nKWVOCswItjFovxEYpQ5n/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qqtNG82N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA2A606A320;
	Wed, 16 Dec 2026 15:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qqtNG82N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB6E1F01567;
	Wed, 16 Dec 2026 15:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436073;
	bh=KogV59pbQFp16iPSV5xa635yFVOn+vFCXvdI6YGHsLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qqtNG82Nc6eRlmL4GBoaO8OWgMLYk1G6ztaElapc6LjOaoqeO6itEQwsryxfGpan8
	 dx/HSAm5Zpt8a0Izonhyc53K4tTBG13OZS/K/Xh+CzIyH2fbV5we0JIBw+yz1JrS3e
	 Ru076BLQEY591+KdV3P5kTs7sUhk4M8Qn6ZVXlt0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH 7.3 0926/1124] mm/damon/stat: avoid 32-bit overflow in idle time milliseconds
Date: Wed, 16 Dec 2026 15:51:07 +0100
Message-ID: <20261216145405.996400285@linuxfoundation.org>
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


