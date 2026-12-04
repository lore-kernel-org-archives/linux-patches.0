Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380386;
	b=MNYAzp1FYHd+habvXCbqWNH4/IRy3IT/whwm8K4VJJJVBYhaqenSjOwXi726NfZDM3uM
	 1q7m8x+bSqAXF1U80AELR8tSbOW9yQqnjE9U631LY5kTOmYkug+vyouy5tPTDiez5bQ9r
	 qVEt2ANNEAVWdmVOxra5AuekUD+o8oz2+OPm+i2lk+fMEzlqRVlfvM5FWSf+fZ48dc7xW
	 ZB1Jx21bVLnMjgSbWNNWZdfwh7gOL42Ku/FQB8PG9GsmJM6duheTysdkv0ozL3j96b2qK
	 adXTB9Ce8qAgMiRW9H+OIeAvTXPmY1ius8RsCQeW5T8a1Liudd/kLex4RDWBjOgr1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/kJYa8r0I/xYP3SonAC3OceERiKwcXi7pzjdPHwLRjQ=;
	b=EWA34nIintKlDR+QQ4xJeW2y1yZfI8xjsqTAWVRZrNW4uah3OjzHkkhX01vnVnS7WQ7/
	 wyajjSUN2bQjQoet876uaXkTbwzkNOMMv8rXQEmsd2HgRksuUZNKyJuSUZU6PrlGdAwww
	 X8p81ENlW8DfwtSV2Op8Yjn4riWaTda9h1tF7EN+b7tXEM1wBIuRc/FXBJMuUQkKT0pbu
	 nEiGKpCmEjg9l7H+GkOkxpMjLODOdDdwd4ELG9N9ewSxIir54g+d970qN8+07rulWFt2i
	 TbmQhTQxODAqk250UWfvPdoKbLDfVQKjva1Z7Kb9TKaKRgruwe8FVrYzsSFWdWWWuMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nWqHITJ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35348606A330;
	Fri,  4 Dec 2026 10:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nWqHITJ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589E91F000CE;
	Fri,  4 Dec 2026 10:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380385;
	bh=/kJYa8r0I/xYP3SonAC3OceERiKwcXi7pzjdPHwLRjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nWqHITJ1NLOoRGVl0zAKM5kXTkN+HFAtBwXnNUxzhtwkXx9uiqpCacoJ0iOrPpf0G
	 Bl9BTSqjJa9HzocMgqvvnYzAvcFOeqZ06vTlsS3rcPseTN2VjqAhy6g+UJ6aRtjwzV
	 pJMEMQVsOaaeXN8F46GchJIb47KKsYaecFmd+aGA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 223/742] btrfs: fix blocking allocation for nowait encoded reads of inline extents
Date: Fri,  4 Dec 2026 19:01:27 +0900
Message-ID: <20261204100640.998387972@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index e73f3197e426c..9cc5464d05fe8 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9508,9 +9508,9 @@ static ssize_t btrfs_encoded_read_inline(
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



