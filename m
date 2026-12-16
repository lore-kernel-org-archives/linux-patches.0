Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444919;
	b=Po9YbkEs64r2Rp7+16GzZIk1gj0RZp8zL9aU9iqUMuQZS/ErtrHhDWxdxseuhR/0fEQI
	 BYJChz1TeRfia1cxYibl4hmpQYgTkIbPLK+fLQ1ToG1PqOFPnW/FfA0fXm9NfnckfN+y/
	 kammBV0TdZDlNXogNh1KUkXCF2nL7mry3SqctX6NR8wBZTmPYCgfm1WWotpv2HpI7GlGu
	 SzlIilDVubopnQ0ClN4A/6Iqqzds6Hi5ss3RCnNLPeuvOE5AfGRcBDHJFwRyQJ+oOxw5R
	 alRtZGy7Rx6YD0WZhuPPLNR6htCMat5D2K/5lKH853+Qvn1Yz29KmqQIVs0BzE58iow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rn0mJWcaL5PDrnpRHwuu1Nd6PDAuVYe7kTgKoLWpp8A=;
	b=E88LHDW5ND8LUaG5oTz8xs/XcERhvOMoLrJ9rBVmbEgBzKEe7nbXEkRE0R7p/4HuX658
	 w1Nhzh+PvPfsrBvqdtLrYnn9+5ZHkqhVIOGzyOv1a3lnazF1IyGwjPzftvqJgOQ8PCFy7
	 r/hvpmvyuzQWIRpTo3EaX0Muk4e0Qc6RfCklmVfBsWLmHHAxNI+mu3oHIsV8ZfeQAMLww
	 7sPiAQznN30baVDQLaWozoUBKhbv996nstjmE2zByKLei5su1N9SEJLMdBHVghCdhqmcO
	 jvHgjZusx3s7Tk8JvVEJYVpflEYcso+N1CfaAO6KvnIIcGdodg+D+fE/YZlV5a3P1Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nCFyOAYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7D8606A339;
	Wed, 16 Dec 2026 18:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nCFyOAYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E601F00936;
	Wed, 16 Dec 2026 18:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444919;
	bh=Rn0mJWcaL5PDrnpRHwuu1Nd6PDAuVYe7kTgKoLWpp8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nCFyOAYUBSOYtA+ROrzmZaZGSozVkzLeQZm3RItVKfnHA8DIxLH9m3aYOYmQssWB6
	 k+c5uZ0V8pQ2zyImFdlOp3B65Ryk7uGYKU2GP8bULC32vZLkiZhROvk9GOdqdNPSff
	 zmr56EXBBowF7NBrmMrEwb2ArlUQImh5hlQMW8Q0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 250/540] ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
Date: Wed, 16 Dec 2026 15:48:27 +0100
Message-ID: <20261216145253.140266466@linuxfoundation.org>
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


