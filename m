Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434746;
	b=lVMUqg//yj3yb0LpnjDqtOY4ELheeJLGafAeqZ2p8VQ08jnsMqf5zCTlyaErK0e1DNQe
	 PGZVC0rV1sQQujP4ioq/Z+o9o6W/go+Ogn/EWVqolKcJNu/YOMCyh8lx2zyCxQ7MOvl9i
	 VlW5zKZHwblkabTqoZrw7oLmpTs81NrMdnXj4/LGihcnIiQ7H+megW0f+Pp9oswgAhRxq
	 5vHMkOmV+UULoxQF0k7Ip1AycDfJlpkl4SI1ZY/JXflFVJ8utgF77IwDIXWoy5kDO3Bwk
	 KQsBTfs3/EaBh7QlfYYVDcJI0BJkWYZlP4gCLk3bnOKkX/COdqBLE3z8CiJM0DdQ5eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BTJBr9gwl4owVh6dUC1FYdJQAz61j81+IRf6I/uOa3k=;
	b=b88yel+hZK38AAdS5dWple9aVUD94DUCBnJ5mFqY0mhaP6g6/4wL7DbknH/napROA30W
	 glELJLizB3UnMzXf48nyiuwICNxqjrI27uZyLCOnjpZoymkMJZ18n1ljcoMMcyGUqyDWr
	 olpoROrHicmiSwlj03Dj+UJzdQEITLwhr+vrH95TMbnJFojVXa7Zvq4Sx4o42gJh6Snp1
	 fyQpCb1bA5HLEjnjhD9sZaZDlWiXKM6w6rS9jEU/bLyN8DQdbfEIuiExDByoorXeAVWX+
	 Uafb5LQGk55+rXwiUuBfHfmIg21sU8+ITmeJHqOBITgNjmTR5G3sJKYAgMVpHBRYA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZV2js1g7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECD5606A320;
	Wed, 16 Dec 2026 15:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZV2js1g7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F22F21F01562;
	Wed, 16 Dec 2026 15:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434746;
	bh=BTJBr9gwl4owVh6dUC1FYdJQAz61j81+IRf6I/uOa3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZV2js1g7Vjm+ElNOzazDuKs0zTb0bii+mRnzWaUmYzMYRQzSSbFxA2d6RGDIqmDC1
	 9kErOI01MeZchdmiuvVYIvi/1eP28UiOkltQnMEUdLif380YJOU+2I1ZpWOxEEgjy7
	 IeSxly2S3kDf6Fvw6ykUwphYhfrVAfHkz5hr/TNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0415/1124] ext4: save converted extent before merging
Date: Wed, 16 Dec 2026 15:42:36 +0100
Message-ID: <20261216145352.783193915@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit 8d90b9ab0875a6a838125e4980c8c6ab4a021c0a upstream.

In ext4_split_convert_extents(), merging can release the leaf holding
the extent pointed to by ex. The later extent status cache update can
then dereference freed memory, causing a use-after-free. KASAN reports:

  BUG: KASAN: use-after-free in ext4_split_convert_extents.constprop.0+0xb98/0xc80
  Read of size 2 at addr ff11000002547034 by task fixture/65

Save the converted extent before merging and use the copy for the cache
update. This also avoids using the old extent slot after a merge with
the left neighbour.

Fixes: 716b9c23b862 ("ext4: refactor split and convert extents")
Cc: stable@kernel.org
Assisted-by: LLM
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20260930134516.397754-2-Jeremy.Jean@oss.cyber.gouv.fr
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3846,6 +3846,7 @@ static struct ext4_ext_path *ext4_split_
 	ext4_lblk_t eof_block;
 	ext4_lblk_t ee_block;
 	struct ext4_extent *ex;
+	struct ext4_extent converted_ex;
 	unsigned int ee_len;
 	int split_flag = 0, depth, err = 0;
 	bool did_zeroout = false;
@@ -3903,6 +3904,9 @@ convert:
 		else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN)
 			ext4_ext_mark_unwritten(ex);
 
+		/* Merging can move ex or release the leaf containing it. */
+		converted_ex = *ex;
+
 		if (!(flags & EXT4_GET_BLOCKS_SPLIT_NOMERGE))
 		       /*
 			* note: ext4_ext_correct_indexes() isn't needed here because
@@ -3913,6 +3917,7 @@ convert:
 		err = ext4_ext_dirty(handle, inode, path + depth);
 		if (err)
 			goto err;
+		ex = &converted_ex;
 	}
 
 	/* Lets update the extent status tree after conversion */


