Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914295;
	b=J5dEvukiXKtqfTnGKqL0v3pxB9qEgWKbBij03sZva/OHWCj80jREruR1x9R8DuVz8Ssz
	 PbcUlEXhFcdKi2Wt7Ewm1iPDG7+0hLc3t+K1nOKMgVatvOJhl0bioxlMvaMyL2rJg6egt
	 kPbsq52oo3aypWMRs8SeMHwoUoVQ5jF8TxUr7zxVpZd70sWkwVCBE3ENvgYR2y8W06rjJ
	 b+25iIpr8P7pTFcIWCV8BnWImVb9h0ob2cvuPeGGex7Q9AOG2oNbZc7+992+I+J2ZeUUd
	 KkdIE3NQXmU3IfU1e3Ng9JS13qPVJsnJlywYcL3F0JB6TyWoXxu7B+f7j5JGMZWaZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ndajOaFulivs37jgwAqI2ugyedRXwNa+Yzj8DnJwG4=;
	b=UNnyR5V9ZYr9UgsZnnA9Fxq3ib7ZEpkU09hJjUprXa0piU6r3lwWzJ2CDxZFC6mGzSzI
	 pex3WluYKwlCwCrAppTVuTmHiOIKoPWTPiuv5IG1ufK4AeLiPYD0oRN34efvxJrMl2VMc
	 tZ/82sgTuqKz0XaNXVJ3ohze1lAZt7zlEISqt78pDQHGaw6qBsygTHP479J3Q9Y87U+D+
	 U0hDrn/va5OQVmJIkfgziXi/HkeFR5HDuLK/skZsU0Kzq20ZxkGYyYpoyifr0eGhM4kE9
	 306dqF05VCqyJfjXvt8XEvf1jH8ftZ1L9HLVbYpq8NohxmyJHpzNS6dLk+CdsyqmOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GIP6GGID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC319606A327;
	Thu, 10 Dec 2026 14:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GIP6GGID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8201F0092B;
	Thu, 10 Dec 2026 14:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914295;
	bh=0ndajOaFulivs37jgwAqI2ugyedRXwNa+Yzj8DnJwG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIP6GGIDL1EsvskzzPUJfgUSgHsUo5BV19ofka+kJmS08kzkjyYBq94ENv7yxTAba
	 9rdBfXOd+PtRT5z2EMwCLImpx30l71Fl/NQKZsa27IUrNNFTc+3cu9/CMc1N8FXzQJ
	 BYYktJKpTp+hI1o1JAiIMAIsG/6OskHUkhHLm0zI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 216/592] btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
Date: Thu, 10 Dec 2026 14:34:47 +0100
Message-ID: <20261210134037.947095028@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 5f8b24ca928ab..c6b43e61460f4 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1359,6 +1359,12 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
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



