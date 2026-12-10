Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915859;
	b=bs/n/xmTqQhbps8tzGGppgZ+t8VsLU06bpPh3ckMEtV5X8lukCmJpKSQ+yyeBZoN2Cqa
	 AsQjeghK4aumZ8sJHa9TNSWuWTnWQ07zDbInN78nTInk+2MM4Zyin1ApgItqfEJj+rxQf
	 Vo745chLA3IupK+L/xE1CqTpRJMsyLt/27Tkzas3jM3cPAXlIDAWH9kZPyRr1i5kKzFje
	 DGCK647O2YGDR9LbQ1tcvEtqN4YXXXnv9i4+Xoe8XM59JiA/t/zF9vE4Jgpn35id+d5Mp
	 t5fmOA+hhIeWLqCu4rK0YllKIe0gTNoQWJGIITws1g4WDOoBS0RBZUMkwcaO32+/lmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e9Dgeig3GRKKG6VGAFoGsLRYKfKqmNIpA+AqmFgpf5M=;
	b=OYyIyNmt54OPy+fYe+LSr1AK4E/oMORJexHMYrJOVDu9uAZNYwIpAI7B5sQW5IxfmWaP
	 pEpiQcBazQLW2yxYdPFlfsIStqvKJkC3525TVg15Dxd4ECi+nCxtizctEghw9I0U0fEyn
	 QB6TQ2uuOFnRQBcxbQUQtTjQPky/xudDrk3m58NcyM7A+Gs3OGNYHuPtwiajN0UIb9FK2
	 sN9Y5AAeSHWCA9waoTju8gLJg6Ji2DoOJBDYbj/Q3FP5OswQn3tyml9Hg0PiPeO34BvIn
	 WIfX+Yf9krgU7hVbjQpRq4dYLguiv9JNNkfk+uKmEtePbaDr3jzpMf73sMs6gIZcXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LgoDlVGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6597E606A335;
	Thu, 10 Dec 2026 15:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LgoDlVGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5542C1F00A11;
	Thu, 10 Dec 2026 15:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915859;
	bh=e9Dgeig3GRKKG6VGAFoGsLRYKfKqmNIpA+AqmFgpf5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LgoDlVGkl7NIIM7PauJqdWjnJDtdS/pqmhgX1C40vN3TcxQMYWPnx85vPQq6geEx+
	 tXvqWCf7WdhALf0QF3fXsYMPqNyqpO1twSKmk+M1HlB2le+S2P7ooSuRoSyQ0ejvVn
	 d5XSb8pcRiSxJ4KpVe4JUn9tfQv6HLFuL25wAOig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 178/502] btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
Date: Thu, 10 Dec 2026 14:35:26 +0100
Message-ID: <20261210134027.920889461@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 0dc26e19f41e292fb97b171e4e93ff112a1e3ab6 ]

[BUG]
If btrfs_get_root_ref() is given a preallocated anon_dev and loses the
race to insert the new root, the preallocated ID is freed twice.

[CAUSE]
The offending call trace looks like the following:

 btrfs_get_root_ref(*anon_dev = X)
 |- btrfs_init_fs_root()
 |  \- root->anon_dev = X
 |- btrfs_insert_fs_root() returns -EEXIST
 |- btrfs_put_root(root)
 |  \- free_anon_bdev(root->anon_dev)
 |     ^^^ ID X is freed here.
 |
 \- again:
    \- btrfs_lookup_fs_root() finds the existing root
       \- free_anon_bdev(*anon_dev)
          ^^^ ID X is freed again.

[FIX]
Clear root->anon_dev before putting the unpublished root, the same as
the fail: label does, so the ID stays owned by the caller.

The next retry either got the existing root and free the anon_dev, or
win the race (the root is removed by someone else) and reuse the
preallocated anon_dev.

Assisted-by: LLM (exposing the bug)
Fixes: 2dfb1e43f57d ("btrfs: preallocate anon block device at first phase of snapshot creation")
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/disk-io.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 2efd39ad15ce1..a6333cf9657f0 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1347,6 +1347,12 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
 	ret = btrfs_insert_fs_root(fs_info, root);
 	if (ret) {
 		if (ret == -EEXIST) {
+			/*
+			 * The preallocated anon_dev is still owned by the
+			 * caller, don't let btrfs_put_root() free it.
+			 */
+			if (anon_dev && *anon_dev)
+				root->anon_dev = 0;
 			btrfs_put_root(root);
 			goto again;
 		}
-- 
2.53.0



