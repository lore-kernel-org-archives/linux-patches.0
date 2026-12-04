Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385937;
	b=UKcqaKn5lZ9ZBQRsQ8IFygpZMYoj+VVmnO0nombnCtki6TiW+2WxbObqQWduXGByOZS8
	 tZDhbUB8KYqK4vG2558aPT8WjUHd/x9UWcT2YvUEaPGkIv8Ub8Ry3ZalU5a8CHVjqdOLc
	 vsDg+E7IvCXdd5FdoATqfQJax37n+iHqtVKFT/uxI4iTpuQhI2d1QBjROgAil6dEpeiGa
	 9pxstdxXTF5mRyeuR2zT7V+MMQkQY9OrTrAgwHhR0t8W4YVB8seTUjY2soNnDvYjAGTeI
	 CpkXVX0p8IATzgGI5QIatiPOHrpmixgYXQEaOv6ckQ2TzGKdcIC6DHWl1h51r1hW7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0fE7CrUIVUeaR0UeXS8LP+qw2b4uI1f7ETARQ4SMrZA=;
	b=iQnlgf+BtbeZZHowLNwX61/gr39knPafhdaOc6KT3C9OLAjlKjQDo58jeOxed17JcFiy
	 CFqPOUORxvLvvXx5VwKt0Bugrw8Xry+qGctpLcXJ1NDeNTutYblWnV4auu6wX5rC5+u6r
	 3s9cuMaX0L78Qrug1BG1GbG78s2ZfmXDxvScDCD0E0yqeFwEKAZVivWbYAK9SmWY8gvmN
	 xYQcAzt2KcbK/ioSCC1PGcxEF4Ib9ySWPC2iFvSvHLVNPbX4XXSxLk0HU7S8SAOcp70mW
	 dRu5AnzeRxUHJ2OhMjrDJOjQInCSpKTKuB6giR8b0D94/FjAMsZc1NgvUAaqrwM6ytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVl7orfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08035606A322;
	Fri,  4 Dec 2026 12:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVl7orfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268BE1F000CE;
	Fri,  4 Dec 2026 12:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385936;
	bh=0fE7CrUIVUeaR0UeXS8LP+qw2b4uI1f7ETARQ4SMrZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OVl7orfjHFaQai+YNdbKPKQrD6+W224GL4QcNxyNpHzGbg2HigL+LvrrtLQlCVegb
	 dwh3nq4GRIR1XnnDURi1jhTtAqlaug1TSoNf7PPKv4ByvJAfG52OFf5SUfHlD39ia3
	 Qwu7m4uWBuAhDlf/K+y1e2DU25a6EilvSIz7a0EM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Olga Kornievskaia <okorniev@redhat.com>,
	Benjamin Coddington <bcodding@redhat.com>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0754/1167] nfsd: fix possible badness in FREE_STATEID
Date: Fri,  4 Dec 2026 19:03:01 +0900
Message-ID: <20261204100721.709560867@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Olga Kornievskaia <okorniev@redhat.com>

[ Upstream commit c88c150a467fcb670a1608e2272beeee3e86df6e ]

When multiple FREE_STATEIDs are sent for the same delegation stateid,
it can lead to a possible either use-after-free or counter refcount
underflow errors.

In nfsd4_free_stateid() under the client lock we find a delegation
stateid, however the code drops the lock before calling nfs4_put_stid(),
that allows another FREE_STATE to find the stateid again. The first one
will proceed to then free the stateid which leads to either
use-after-free or decrementing already zeroed counter.

Fixes: 3f29cc82a84c ("nfsd: split sc_status out of sc_type")
Signed-off-by: Olga Kornievskaia <okorniev@redhat.com>
Reviewed-by: Benjamin Coddington <bcodding@redhat.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4state.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 1087ce23d4997..73145f485995e 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -7037,6 +7037,7 @@ nfsd4_free_stateid(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	switch (s->sc_type) {
 	case SC_TYPE_DELEG:
 		if (s->sc_status & SC_STATUS_REVOKED) {
+			s->sc_status |= SC_STATUS_CLOSED;
 			spin_unlock(&s->sc_lock);
 			dp = delegstateid(s);
 			list_del_init(&dp->dl_recall_lru);
-- 
2.53.0



