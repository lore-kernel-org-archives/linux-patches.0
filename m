Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912061;
	b=cy3bkbmaEiN5ZbW9gbr+UJTD1TlDiBWVZgeS/rSeu5NvRdPeo/q9AgTDt2oC9A6w8UCH
	 /M2vHk2a2VvxvjGbB4wUkbA6Pl/gVpy+pj9L1usjKfS8qV79UfzSyKTcTg4yFL+LisiaR
	 8QrU1SkFJRjHgQbtWHFbz62G1la4Wp1FE1RzyF6M2qhFPgGgb5fGUgvscIAolNA87HdnB
	 qldqWJ0goYCOETDmq9nQPihVLg2zLLBiybEF//bZsEUyxs5HhIXyGcnw1tughgNn0vnai
	 KLnG6pkf+JhGRhvAZapKk//Ovf+iRkVx6zYG2e3HTavM0J8B1gldS77KkRreGzrqJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LhYnRaV59uJs2Qs6CeqnJIiZTGxT4qVPgEvOEWLhhqg=;
	b=RxBD7BPzSrUydhcXO3aBQb1olQI4uKqTHoYa2VY0aUpBJtkhOKgIqNoxQw3TohsF7OPo
	 w6oQBr57CszhcnEAqcmL6+EOenfofFnYanDKkFPMorp6d5VC41MZuYGa+ozSYXSbXRdpb
	 Ac/vjShmwqk5ijsILBVgJwNKvWab0si9XgzMqeGFUmw0FWmqoIYoSLmxcJgAhC1SYKTUh
	 AgYbTNWi32V1IepwTqVh6QKI8TYFkeiN2/6uME3kkevtqelU/z6I+P8Jy3hgqwqbBsuue
	 7dhvbJFzwI8OTve4zB3NJDWAagI5z7xBOwI+MHLH89p2W3xeNb9fBPpzoFuXOr61jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LCTH9nma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105F5606A330;
	Thu, 10 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LCTH9nma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493741F00A07;
	Thu, 10 Dec 2026 14:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912060;
	bh=LhYnRaV59uJs2Qs6CeqnJIiZTGxT4qVPgEvOEWLhhqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LCTH9nmaWkdh2376ogR6MetfYkBeg/DYbzjD7v+OT0VotxcyXn/HZnN5DYN1JwyHH
	 SRrJA2HKT6/iyFOyc84R8aZk3BeWvAYCrhu1NqcBjAWCU8p+gQ8tfwYxZ2KEAsDgxi
	 a3+Ed4EZi6uX5mjFWj0/S7j6SuaEyCqs8Ydfx1EA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 179/588] xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()
Date: Thu, 10 Dec 2026 14:34:11 +0100
Message-ID: <20261210134036.716374335@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit c43e28d4f2d2000777478a5b87946bba65c3dfdd ]

When xfs_getfsmap_rtdev_rtbitmap() was converted to iterate over realtime
groups with xfs_rtgroup_next_range(), 'error' was left uninitialized. If a
continuation or range-bounded FS_IOC_GETFSMAP query has start_rgno >
end_rgno (for example when keys[0].fmr_physical + keys[0].fmr_length lies
in a higher realtime group than keys[1].fmr_physical while both remain
below eofs), the while loop executes zero iterations and returns the
uninitialized stack variable 'error' directly to userspace as the ioctl()
return value.

Initialize 'error' to 0, matching xfs_getfsmap_rtdev_rmapbt().

Found via an x86_64 LLVM=1 (Clang 21.1.8) allyesconfig audit with
-Wconditional-uninitialized enabled; fix and changelog drafted with an AI
coding assistant. Build-tested with LLVM=1 W=1 and
-Wconditional-uninitialized; not runtime-tested on a live XFS realtime
filesystem.

Fixes: e3088ae2dcae ("xfs: move RT bitmap and summary information to the rtgroup")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Eric Sandeen <sandeen@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/xfs_fsmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_fsmap.c b/fs/xfs/xfs_fsmap.c
index 0921d288b590e..24e826fed86d1 100644
--- a/fs/xfs/xfs_fsmap.c
+++ b/fs/xfs/xfs_fsmap.c
@@ -760,7 +760,7 @@ xfs_getfsmap_rtdev_rtbitmap(
 	xfs_rgnumber_t			start_rgno, end_rgno;
 	struct xfs_rtgroup		*rtg = NULL;
 	uint64_t			eofs;
-	int				error;
+	int				error = 0;
 
 	eofs = XFS_FSB_TO_BB(mp, mp->m_sb.sb_rblocks);
 	if (keys[0].fmr_physical >= eofs)
-- 
2.53.0



