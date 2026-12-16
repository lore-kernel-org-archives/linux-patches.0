Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434605;
	b=uXYdYlaiPFO9mrc6eRP9d5O+50Q3u2Y7k0S3lbYmt5kIP3BFDFo8XC9whytQz8XnUDO/
	 k/AGfNEMRsKo/DcPNRsWL/jG+Z5TPGX+sL+K1RQ0uajd5rx0etjJ+1Lb2x0IJOZ3HrsBY
	 vCQIePoXrFAwRFu57Dh6rPrbdLWQJLfuuekNnO18fpT9SPEJrBvQRYxn86qC8GA6igFdm
	 IHWqVg/QzKe0VwxZjM4nUGJV3pK99gQr01C3uMPs8iWoT2yAuSzEnwfFZYYr3iF+MqUnw
	 aGduioOJ4K5npN2Vap2DhG0/bHnMa20xdyqXskHwVoxkoYHhMFx+SqzdgDRqpaxsYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j8R4+fkkEhB2xx9J1CNDpqiNAJIUmJPVZIcxeDQcO+0=;
	b=iWUUW3wihlWiNBZFH8Bo+socVcYAgsJA+IKRMGXu6QPjCNG/AZYaY1G+YtwsIG7oqpki
	 vENKjFuS/oZTRTANIM6fKOXKPdFQwjlv+Tvt54MMv2KfRzyItv7fNxEFja0O1futD3JNu
	 tZd/tllzqTE2DnFURS8oVMCfFTQ45QbGEsvjTs4Fo8IPS9sSDDe1dFa1icJLWAGBteJGm
	 6QFoUvIvU1LnEBSdyUyUENZQk6BM9yalCZKoWfKoUTMhvDpfbJbngpzndw1wyxRVLGfxp
	 zre6M0M/tHQZsq/zFSi0g4hWB9J4+tjTedPM8FUT+D5nR16MJFyZCHvKNDsaFPbieQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0rLGAOlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF682606A329;
	Wed, 16 Dec 2026 15:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0rLGAOlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B361F01565;
	Wed, 16 Dec 2026 15:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434605;
	bh=j8R4+fkkEhB2xx9J1CNDpqiNAJIUmJPVZIcxeDQcO+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0rLGAOlQWKpEwT19KyU8IiSbxXbmWcV3sgnIZrfxpSb3ofaVFM0TrZGf4+jVMwb5X
	 f9m41CBAYc2slPZshURpc8K2kr5GKJh7bcVGDjZ3reDrgjUGMkn9fDeb0zlTSWd5u5
	 qKFgVTmM/SaxpOSl0DksFTSCUrZnWLb80KFXhXJQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0403/1124] ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
Date: Wed, 16 Dec 2026 15:42:24 +0100
Message-ID: <20261216145352.488932557@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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


