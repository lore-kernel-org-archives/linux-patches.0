Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912105;
	b=dWqKHUC6d1OlQCWK1lJDeZy05hklZKZEXEi+KUs1clroagBVoTosQRqR57nIq6Qv1Q4t
	 cpQpg+eVw5cUoHjxzF+2j8eD+EjIMpXvjjPZn4yIL0JUHZ7KrpHL1l7p8c7d9ANRWLa7d
	 J7G9mT5E9rzfuoJXjB64QwQPILt5i+i2pnLaCISMnMixtIhXOj8QKyYj/X0j4pYw2qwrg
	 k76oCVuYxyKFq6ZyZr/mwy2x/DaEmLiz2kj+sACH/QivPQeJpmmrvZjia/YVPJV5OsZk6
	 zTksTFBb9PEc8ZIv91GGollTKZ8uYs5yoCRp6cVteo6nThlfbzFzja0vaey0CfW1g5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KzrzVMWyx62JEQf/DmrkKRDeUFZ31FTaVEiNWn1RAJQ=;
	b=gGV21W6UB0ae9MWQ0Zi4yioM1aaXGyaJBjKrHec5fo7l1NqlsPVoWn08T+7ZF6QN4KtG
	 4FLx1Vdm6DaMCQ6LJ3TRcL8VOUE6VjqzxCeGpxYEdzw7miJ7Ciy+4h97LXXuoRNeEXxOA
	 ZGS3WRUxy1FD2ew8lvzPxFdRRp7Cd+I21KfxSVmxhh2ZWVEK5GoEnzdvQzGyUr1pBNE/j
	 NjMtPw0RDvww4SRaW9cZL2gPjNzPqEGEknsDqAV4/sKKbbTR6IqpoDidzcJwi0LFgkZhi
	 OHPJhxAnJn8hlw4KVlZ6C/+zt7l7tgQUZ7dbapMAbl1qQR5AFjwfyTh6GUtBwi1vPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S3IepaKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61F6606A31A;
	Thu, 10 Dec 2026 14:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S3IepaKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E511F0092B;
	Thu, 10 Dec 2026 14:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912105;
	bh=KzrzVMWyx62JEQf/DmrkKRDeUFZ31FTaVEiNWn1RAJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S3IepaKsLlL/3D54b3Y8zz4aIAIDEdqf8Y1wzkp54HLOtmYUS4tUkfbyK6eW8iggz
	 FUd5ru/3sJlM6CYO9HTa+FEQNrkVqaKTkWf32orBOcL+Kkr/X9a4MI1lBlz3HlhYm6
	 1FGOTxwAG8Mh7CDENtPnPS0/CZTVMHa+MzLB4CFw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 197/588] btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
Date: Thu, 10 Dec 2026 14:34:29 +0100
Message-ID: <20261210134037.199955703@linuxfoundation.org>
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
index b6ae56b12afed..e6fdfdd7900af 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1362,6 +1362,12 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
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



