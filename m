Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443102;
	b=YaAcHOViiez7UUHjNR/f13PYPRHRZ94WuACNk9q0sa6bnYeJJ7uB1Sqw/54nZd5BE2pO
	 MN/maQHVeilJ+kNleBp6dF0Uobm8D7SWTpMEkf9Sko5vD/tA8uofavCbC3tzHqX3VGCis
	 uG8gbUgRyayR03z42FMwJQSy0Wi+5Y7zYRFxRy34tnu15Qmj/1hMEWekorA2px9fHXt/K
	 0bZH5pSWMocY7hdS5UVrPjzmCZ/XEcg1+jgG/h+gTT1o6w+ev7TV9pc52edAyNe2Uuyts
	 6gPXNos40vEl+kDfvoJp6o3t9Pm2snweHoyygfV04zIXRIza+uyPbuQ4gqeAop6bVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oor5YmYDkHVIo4EEhqh0BcoZowOBpPp12N0DLdfZcJE=;
	b=5aavNbUjQaSQNvG+r1Vk/rD9JsipK79fUeZ9m5cFEe/Ii2te8/tKwfCUDs3jRxGf/mjj
	 of2VKpxCFJ4LGdWEuqwP73kbdd93YUMkXnRpzAIEgOTIB8P56fsEGMryptFhD/Kf6SEab
	 x5RNsEHK00/hWBuohSUUg8Xx46K/x84Dn+jpaU4CUYI58KAB60duSFio7hBs+yxR80YcA
	 A6TPypHSbaqfALLreHpMJJIJbYnCmunUpI5jchUd64fZp0dYj5QHRAdBEXLJ04RNLp4aB
	 VW7RZ6nZROaPdZA0OQfR/eX5iZj3chFA02QZ7X2YqvdqoGboQvgVUP7kVhe7nTt/apQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLuDhzYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F8B606A32E;
	Wed, 16 Dec 2026 17:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLuDhzYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38891F00936;
	Wed, 16 Dec 2026 17:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443102;
	bh=Oor5YmYDkHVIo4EEhqh0BcoZowOBpPp12N0DLdfZcJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JLuDhzYpI69X10DtCy/ZHWyeCUVJNntFlIdtmT4yUS0525GcJd1neLlJN86Y8qCvK
	 prEBbXdXslHNXthAH8krbbso9OYZcMhiVlKlbb4slPO+Xo3n+IIswBoEsb9ERZLhwZ
	 GSFdbybWkJcRXbKCAABYPFSMQABHyQAXKrliBnuI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 272/631] ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
Date: Wed, 16 Dec 2026 15:47:28 +0100
Message-ID: <20261216145301.335656104@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


