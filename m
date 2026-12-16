Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438483;
	b=5GXrujI5DOgW4tKkDSjbYFy5S5ruSixgAyWHhfr3lM8vQ/vFFE3vA8Y2Zk7pe0h2tFmp
	 nqfL5GkqJnUPuD+7l6UTfz7GkUeyVcqGXacaMCMRgQ7eId+TGK/w5+clTbJd/otFjjmig
	 3LF2rEzu9ZnYACq3xgcQlhYN9ePyO2QrGGwKraSc5LhiH51i0QleP7g5fjIke7tRmMUYc
	 bKCO8ehja5D5VE+EVMcCYm3P0+rTPbgUJlpsBCaLBQT6l4zxd1sVsV9JqRp+dwCt5i1HT
	 nO45NLwa7VyIYuZzVk7ZuFdWCuLoOKou6MdUUuuBUTcSjXNF72NCTFbei4B2YYRNz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ASkOQQMGQkqbzysrKNHFYOvd3yMCGQJJpMKt5eJ6Fgo=;
	b=mF3UXQhrUI+OLpVMg4I+H4pHUV+iLcIXoe6EO1SXdbUE0hAVndgwO1VxVJFTbfjM69Vt
	 8WnmpZ/KDN/fRyL9PTprBD5R9tm3L69Rd8lvT5WwPMC0j7REdB3B+MF4l57BmAXsuh5YV
	 GQl5y4vEjvuVHcG1I3OGuXfNhASa5539M8oNio1dDh1G1qwjDGGLzz/vefaQSU+XTb4rY
	 pChsi3dd4zez+6yzWztbgC5FYnsMoAE9rY/ujQTMV58Xl40cx7g6d8GvqwWqJ1v6nYptz
	 967Ocz8OzFRETRtbet73FQdYg0eo/n8DcZTAbU6KKBEHaPuDzPLz/a2uXI/Xm2QYf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itufuqYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869D2606A32E;
	Wed, 16 Dec 2026 16:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itufuqYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A221F0156E;
	Wed, 16 Dec 2026 16:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438483;
	bh=ASkOQQMGQkqbzysrKNHFYOvd3yMCGQJJpMKt5eJ6Fgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itufuqYzHjxPtOrTK9TKm7yf8E+lQqrePWX9+HMX6t2ujR1NGUBUJv7wggbrbKTTf
	 +JD4dVSmIvQBMvdiYarFiX2DmN+k221q6LpKlIIeqdbExsn0quOk/tdpPVJTZ0MdTW
	 MlmnUxC6nc//pVNxW9cRltJg7ek0ML6oGkqaQevo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 360/986] ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
Date: Wed, 16 Dec 2026 15:43:39 +0100
Message-ID: <20261216145337.878270702@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 79c818505d4a7bee51fb9a5c935e2fc9889c01c5 upstream.

When ext4_ind_map_blocks() is called with EXT4_GET_BLOCKS_CREATE on
a non-extent mapped inode of a filesystem with the bigalloc feature
enabled, it fails with -EFSCORRUPTED via 'goto out'.  However, at
this point ext4_get_branch() has already acquired buffer_head
references for the chain of indirect blocks, which are stored in
the stack variable 'chain'.  Since 'goto out' skips the cleanup
loop that releases these references, they are leaked permanently
(each failed allocation can leak up to 3 buffer_heads, and repeated
allocation attempts keep pinning the corresponding pages in memory).

Jump to 'cleanup' instead, so that the chain of buffer_heads is
properly released before the error is returned.

Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261009062846.327298-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/indirect.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/indirect.c
+++ b/fs/ext4/indirect.c
@@ -620,7 +620,7 @@ int ext4_ind_map_blocks(handle_t *handle
 		EXT4_ERROR_INODE(inode, "Can't allocate blocks for "
 				 "non-extent mapped inodes with bigalloc");
 		err = -EFSCORRUPTED;
-		goto out;
+		goto cleanup;
 	}
 
 	/* Set up for the direct block allocation */


