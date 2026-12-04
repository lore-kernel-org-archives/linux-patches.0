Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381991;
	b=pDwz8oEgzYW27qQAQeqTTbKAGVD3aCaZsmDocBPtiPwOHFVJ4dDv5DwQJirvMHgKXkcc
	 KdTRZUmISif5kW07euH1yJf9GcnPe6OvQGkgM+uT7/ettohnc/7resMOS8C+Lsn+mpm5c
	 5bRCSu6X/fX9z10eDE6GZBtjPDApqlW4w3NAdXmN1J/uMLiS6trtwF5B6xArHkuK5HfgO
	 RArOhc81RdWkjqpG5Ax1tw6YfCjNg5h9XeILbnOYTuvQmtbU4EMK+HIp9hSU3juGLGFRk
	 sO9zT13a4a96T2p6PZ5sCJRwOwcSpxvMabbRuEtHDsbdp4StFgmMIKiMg0cKl7E8FMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hUx8E4VSe9+1gbySGXOrKRLKbplRjBZcjclvxNtVofo=;
	b=Rt9p1EBI5NqL2gYmzjz7OelgZ90zVF7hJ6tVvx25bD4HsaSYYuWFoCHbHPQv1kg4Hr2N
	 hW7p2l3XrVxP8emsE1rRyh5nc8gWqOf2Io9l4u0JHCCmI7nO8ON871ec3Sv+bwiMomVtz
	 S9VJBvfJJRr8Ach84S57Z4HYy6AJbigU1rwkFGHVWTT5g8btTfchCHtKqomR4tSDMpr+7
	 Qak3WIQf+u2LiVFuoR9i7lSL9RCz2wrCMTOtx6+zlQ5S892iqr3Qe+dwdTAa721PXl94q
	 EVg5+4k620/VmXQMGCJ1YwKe06HKh+fm+GHpmdZNVAIqYQBeYknIRI1cR6XAl0rCECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fiABVEmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0D2606A322;
	Fri,  4 Dec 2026 10:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fiABVEmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862FC1F000C2;
	Fri,  4 Dec 2026 10:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381991;
	bh=hUx8E4VSe9+1gbySGXOrKRLKbplRjBZcjclvxNtVofo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fiABVEmLgaz4eL6o8MHhbKMcOaK+WHXCA8vlMoLT5ILa7zTG8fngp2QFGzIbl1/l0
	 2dmXf4LvPq0Klpv3xTNpKZBkeTUmvCpj3NWiwftIJUCVkylUKeKTL5DRtWTqH9PVNx
	 RULpslTnswTbhKszFUHHu2DBdIFDEwSFubQyDHsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 260/703] btrfs: fix blocking allocation for nowait encoded reads of inline extents
Date: Fri,  4 Dec 2026 19:02:39 +0900
Message-ID: <20261204100634.707438766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 85c98fd512bb3e2f326f1a1cac30f2fb0af30c6a ]

If we are doing a nowait encoded read of an inline extent, we are doing
a GFP_NOFS allocation for the temporary buffer, which can block. We are
also returning -ENOMEM on failure, which is wrong for a nowait context.

Fix this by using GFP_NOWAIT when we are in a nowait context and by
returning -EAGAIN instead of -ENOMEM if the allocation fails.

Fixes: 973a432637ed ("btrfs: don't sleep in btrfs_encoded_read() if IOCB_NOWAIT is set")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index c58bf3cbd41d0..28a4adb63dbc1 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9438,9 +9438,9 @@ static ssize_t btrfs_encoded_read_inline(
 		ptr += iocb->ki_pos - extent_start;
 	}
 
-	tmp = kmalloc(count, GFP_NOFS);
+	tmp = kmalloc(count, nowait ? GFP_NOWAIT : GFP_NOFS);
 	if (!tmp)
-		return -ENOMEM;
+		return nowait ? -EAGAIN : -ENOMEM;
 
 	read_extent_buffer(leaf, tmp, ptr, count);
 	btrfs_release_path(path);
-- 
2.53.0



