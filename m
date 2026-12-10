Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917193;
	b=H5jiKlvLhJVEFhxynqa4BW80qJ2DmAr9fDjuJMCgNz9+p265y3dLcda0dxRcTneLngC1
	 Pe/CQkc6w2O/xTiXf09deQVD0GfV/BAfIiRtAaOXfDEnl7CIeTK9FQQvA8iHR/0po5YJo
	 fJlOCObsszZczE/z6T2zSjhnuHI2S1xuHnSnSDUrUqhmqVJNGwMhKzL6WZOAWqYFmUOPL
	 1yEGOyicE22gt0+ACgWkNPb65Hv+tEn1k/YphsCOM0jZUX6TAhbZOegIN7JpQu6PyLDAS
	 NqAREz3fNhVxOxBnImjgc1+A0vfQF8+Y9EjpPHnZsIfeeyc2kFdm2Qp/5qQhww0RyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uolZGug7KtzZ6UltS2Kpy4o6szAcoXQqf8WUT94+gLI=;
	b=eecH9mGkHwRhBIvjMB56UjIDghZ4++vJxatx8oYW8rT7ULYZXhAeMSKdUN+t28xn36EG
	 dJC1366UYFCPTjrEIJXZ9rIPsPB/YAFf9pdlr0oNDP6jphSDRHPgUQo14nOvBlpM05CzR
	 BpWAImXJXiqwoqwaBrjr/mrqujsE86lG3k+jf9PEcXaarBUxymK7/Y96q99t/65PzKDBZ
	 dRRXVNAT3dxI1O6GjtDmZX5TGjkd71plugMBA/H+uZvFdcuFA2hhwrZEIAiLFAMvNtdIi
	 ImD72Jcv519VSlMFVvYEd9tY0loPjGFMzDz9+h7kYYCm4tOov6uzOFD8BG7Ko/uJQKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6Xz2ZuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254A2606A329;
	Thu, 10 Dec 2026 15:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6Xz2ZuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B661F00936;
	Thu, 10 Dec 2026 15:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917193;
	bh=uolZGug7KtzZ6UltS2Kpy4o6szAcoXQqf8WUT94+gLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6Xz2ZuW1FcWI5itzyeBjrdj7teHRrHW2z2brGhSH6n+pN1OmGcMBgcr8fFVIDzqS
	 yDXLjtz2S1XZ8rqos89OX7RwCwDNSClDwFzJuckt2EC2SN5EEWWZAbDcKeyF+OLgMF
	 k1y490Bnn4zPNmQbXxPUxeaGynVCFK/1Bl6JRbIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 141/443] btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
Date: Thu, 10 Dec 2026 14:35:44 +0100
Message-ID: <20261210134023.799391783@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index d2e638453e354..f40548a9aa031 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1686,6 +1686,12 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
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



