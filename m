Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910664;
	b=5ED4NfWmG6WD39lPye7Oz2Dbm3sox7yZ+IM4Dsox85J5t8NxqGX5D2FKeuJWvTcO2v9p
	 ou5Bit09TK91rP2cx2tm7LDVS3ZCs9nUqECdwXjsgDcOangEdn/Q1J99mur7k/ISfAZw/
	 KwGeiet95D7x00o9TDMqHZ/RsAWyyI/1dIdLOOasOnCHiyZ3S+gexASd/3t4qM6y69F3g
	 CVPjqRrYwU3buc5l35HuslFr0pslN3pDVZCWRpfhzldMyFoBEtGiBwPx/cPvIXcQ4nvQJ
	 eje2uBFFunb9LtZ+4fWrpIXoJQj59+hiIi0r886olRNyH836DA4bUrkjsrY0q7BPBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZD0X4arEdyaJuq88JkJJBB0XiobQygh9quB+DBiiAA=;
	b=u8Hj31P7ciJ6TNEUlFUGAI6LJglDuOiibZ33dZPEM6iOBkV5ztkiUboTDB8Av2KqrCu0
	 X1IhYleR0teiyr+KFIeSJih+dJsXWJMWDisUzuV7fXVC10E3feu7pApNMMYJDbukEt3Fn
	 JzwGi1dCFEIgSv3cDWpRGdQsFBYLgq+oaB1dTB/IzlWo1BLgoNIviMstlh7qeMwPooxeO
	 Qy2CFX/kfzWP2e75h1M5y0mkzLCjbl9RBmjagz+vk9c8bRKSjyNy+aiZ4cTD+0gxTBABW
	 RbFCMjpG//kK4K0BsdFs27NClv2ljNHBH2rjx4RF7kk0lBraQ+4mlOoWYSXB0Tq4+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3vzwFO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337C3606A325;
	Thu, 10 Dec 2026 13:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3vzwFO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D3F1F00936;
	Thu, 10 Dec 2026 13:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910664;
	bh=TZD0X4arEdyaJuq88JkJJBB0XiobQygh9quB+DBiiAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3vzwFO8mNjAhWi4v8rAqdah57Wt9hP4Cq6Zdnux2q32xmBDJkzDJREThW2/5KaLh
	 VkyItqmiH4+XH66ZWaWZROGgk+N3DidTEag0kYGJanewubeDYs0M6puAFU6CiVW93v
	 mdyn/7FQQjfGEcQW4KK3C1LZr5GiPJCDqaF0oxn0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 192/509] xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()
Date: Thu, 10 Dec 2026 14:35:39 +0100
Message-ID: <20261210134028.460606412@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 041bb2105ec64..3ccf3ce233328 100644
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



