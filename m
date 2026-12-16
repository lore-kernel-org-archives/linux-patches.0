Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438491;
	b=hbkyVZcqO609JHSSyXwVO45p2bbW481P4IDzG+622A+RI7VlTeRgG0WZ//3ULYh5To9b
	 GjgxJP0aRW0pHkM9D1dx4MhTEtMuQ0uayIQ7J2tw2ja/4RBeLrVkrTmKEZi4kBTXGKNTg
	 t4O2BVr+RbWWpYg81/8QKQEqdd8Ms84qSSWQWD/7uwsdURYOLVo9v7DpxJOncKfuhJeTo
	 AVCZwtSoOg7d+g81t7EaR8ydhVWTcE3x0XpO/Cn84E9ksR5kvokAecwCbLyzYFFqtGngw
	 Ab0zAFAiP8s16qIAEEAJMncsZHHqZRahjCy+Z7WeySbjw2nwfLd+Nn7s4KVqukT0Uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKnhLZrQxPLnnPMoxnixv/0bG6SMt/1Ok7EfJqG8vm0=;
	b=G6Swr2r2edRkCG5SnBXPqsnsP62QcaXu9CJFNrFHKZs38uvOg0/pRnaTuX+eBoEOkUHR
	 ZXQnrblNSFmmivCYqcAtQmT6oq28mB7WGzmqDUSeHOg8BLbSo/zO/kv9rSRSAeVunLzzK
	 VB2U6jBQfBogaKYdJWYU0uCJpXoOkzUc/MonuMILLrybfyQhNzFZ8yk4Mo2UpuCvR+mI4
	 eNqJDDubhZgs8tQjVYz0BYKciDJ9/JZhZ+lgyvSjZqzfXxdrmqkn7B031iiRBsQ+aV9jJ
	 MdA7i7LsuR6KNK5QO4mNkRKVkadkyKnZ7gpHt1c8QDWyMK7pHslsLVsnt+FpHBWNxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b7y7+L4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF86606A326;
	Wed, 16 Dec 2026 16:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b7y7+L4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1DE1F01568;
	Wed, 16 Dec 2026 16:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438491;
	bh=TKnhLZrQxPLnnPMoxnixv/0bG6SMt/1Ok7EfJqG8vm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b7y7+L4geD14Kb0PwT5xCqE1x6U8n7s1V09ZEWB+dJEkf5B3y3Yf4pz3oi/t6JnAg
	 /VATHSLysKFCtacEBzMNYIF2TpExvQtZrBi6L9pBqMuyGE0UPWiv25wokG7o6c/Izk
	 1V8wbuEfVFe6en5ZJwK8Vru9rEVkCmTAJU7NvuPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 363/986] ext4: clear journal restart indication after inserting extent
Date: Wed, 16 Dec 2026 15:43:42 +0100
Message-ID: <20261216145337.943194652@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit 3b6aee59883c3056bb0a5e7491f9dc995bbac964 upstream.

ext4_datasem_ensure_credits() returns 1 when it successfully restarts
the transaction. finish_range() leaves that value in retval when the
subsequent ext4_ext_insert_extent() succeeds. Its callers interpret any
nonzero return as a migration failure, so they stop building the extent
tree and take the cleanup path instead of completing the migration.

Before ext4_ext_insert_extent() was changed to return a path, its integer
return value overwrote the restart indication. Restore that behavior with
PTR_ERR_OR_ZERO(), preserving insertion errors and returning zero on
success.

Fixes: f7d1331f16a8 ("ext4: get rid of ppath in ext4_ext_insert_extent()")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260909033542.3087876-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -53,8 +53,7 @@ static int finish_range(handle_t *handle
 	if (retval < 0)
 		goto err_out;
 	path = ext4_ext_insert_extent(handle, inode, path, &newext, 0);
-	if (IS_ERR(path))
-		retval = PTR_ERR(path);
+	retval = PTR_ERR_OR_ZERO(path);
 err_out:
 	up_write((&EXT4_I(inode)->i_data_sem));
 	ext4_free_ext_path(path);


