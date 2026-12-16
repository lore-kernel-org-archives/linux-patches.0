Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444822;
	b=wSXf3ddBx7aZIDw6wiTy00kPoNYl3Z3bqYckrtsf4ydyTaE/xQGZwKClcm8eweziE2T1
	 Yiwi1azv4fLK0U98dNgG/LofjSFDXtV0OrJSkxAhraQ8otUtS7HA5sMlUTvx1idZR6+o+
	 4NkCTItpN78Fm+r0DFagoVV8Yw/kYDVHPJprXJNkGML0cAQkUwemj/I8V6fGrlOlaD6wi
	 gHaUfx4y1fls8xuXqDmZmxmGh+gseNuTs8kFwCYoFGD4leq2uGRZOzauvU/0PJkYfZipU
	 Ziv+o45SHuXzg+z5oDucSgdQp2suEaCfd1kkgF2Uzj4T2xbk4QYrlrThl0N7OI+tQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8xhVjJioCcm89lM1E3sTvg/uvkEa/W230BAxfRpkjWc=;
	b=zuZAhqB7KNihkkH1IQqGf3IbTyR/pLTkyOfuOtukwUVcrahZyyR9oixdKmER5DDsyhqO
	 dmpZv15tP3gN3dKAdBWwX+SBerbKNq/fY4E5SaFhoGSFmhEVfi0axos9qQ1nVjHRPf2Iw
	 nVvdM64gjUZ6vHq1YoSnFIJEnJprykiRSw29UxzUh0lg5pEfh4dcb/GwVgWnrrJIXWm+x
	 LdfRqUukMFSLOAPlE6LCTsE4y1TcvLH4f+HcJFzlz8lJ/jgxHRxwzScnlvZOZq2SEouNt
	 U/u2Z3GAjd0vj22Hp099DnhxtxF+uibC1fawDt2VSxW2PCrqSW6BMKBt6l+f90rPt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dfQUBfRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783C2606A334;
	Wed, 16 Dec 2026 18:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dfQUBfRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28C51F00936;
	Wed, 16 Dec 2026 18:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444822;
	bh=8xhVjJioCcm89lM1E3sTvg/uvkEa/W230BAxfRpkjWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dfQUBfRHsTluAeLaw9sqa0pEIgQCVZaZCcBFQ6Upqz6DyEkO+tUkv0Ei4KOtyu0/o
	 RUilIy8tkbvU+E7cSgyYUQTGnFP+QZEDd/GWwYvn/in2pkhgEcbYcWIMbHMVX9H+Kz
	 4BOOdNFfgAFAAKc/AblJhusDoYxrUcRXK+mB+ZOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Brakhane <simon@brakhane.net>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 241/540] ext4: validate inode block references during fast commit replay
Date: Wed, 16 Dec 2026 15:48:18 +0100
Message-ID: <20261216145252.916235944@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

commit 58b186b5bbd295b0a3001ef4d40af1ea84501e5c upstream.

__ext4_iget() currently skips ext4_ext_check_inode() and
ext4_ind_check_inode() when EXT4_FC_REPLAY is set in s_mount_state.
As a result, an extent-mapped inode loaded from disk during fast commit
replay never has its in-inode extent header or root extent entries
validated before replay paths such as ext4_fc_replay_inode() and
ext4_fc_replay_add_range() walk or modify i_data[].

A crafted filesystem image with a fast commit journal and an inode whose
eh_max / eh_entries exceed the four-extent capacity of i_data[] triggers
slab-out-of-bounds reads in ext4_cache_extents() and slab-out-of-bounds
writes in ext4_ext_insert_extent() into adjacent fields of struct
ext4_inode_info and beyond the ext4_inode_cache slab allocation.

ext4_ext_check_inode() and ext4_ind_check_inode() only validate the
in-inode extent header and check block numbers against static superblock
bounds via ext4_inode_block_valid(), not block allocation bitmaps. So,
drop the EXT4_FC_REPLAY exemption in __ext4_iget() so inodes read during
fast commit replay are validated.

Cc: stable@vger.kernel.org
Reported-by: Simon Brakhane <simon@brakhane.net>
Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Link: https://patch.msgid.link/20261026164853.3125835-1-hamzamahfooz@linux.microsoft.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5128,10 +5128,9 @@ struct inode *__ext4_iget(struct super_b
 		goto bad_inode;
 	} else if (!ext4_has_inline_data(inode)) {
 		/* validate the block references in the inode */
-		if (!(EXT4_SB(sb)->s_mount_state & EXT4_FC_REPLAY) &&
-			(S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode) ||
-			(S_ISLNK(inode->i_mode) &&
-			!ext4_inode_is_fast_symlink(inode)))) {
+		if (S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode) ||
+		    (S_ISLNK(inode->i_mode) &&
+		     !ext4_inode_is_fast_symlink(inode))) {
 			if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 				ret = ext4_ext_check_inode(inode);
 			else


