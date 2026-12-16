Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434617;
	b=GvxhoI2MBup4SMkAgmBeED5R0ezWXigDRirxM4PF0xCMAjfru06EYm486PtPiQHT0QSm
	 UrzDKbb5LpHsEz/T52TR6eBEW7ILeZb2heze/b9SvA5/KMOMXvpncR4OSe/Gcp+uPJ8AW
	 nF22BXKttGCyDstWaobMkePVZurSWdq6lnFkF27tG5C7Y5qncWnlO5+kHJJN1K2d9ZJHQ
	 6Wt5+F4oP2RixE8SN0wQj9lUJT8iF2tSl9u5RfcKZiUOAg08aRESOVVr+AQGBtzt2YsXY
	 RQZoFVC0FKKKs/FC6hL4Z+CghhO52Dg4pb+xajqthFrS6bVKWIiR2GUBHFDHKqRXwvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kxHwrdFT25MvH9eYTFe23rvMG6n7Y5frG6vHN36fPzY=;
	b=hW3FgorEc3+i35QpxMePhhBzn34HmpjfJX6ip4t8iG5GeeO1p5hZ862z4/aNPur/R3+5
	 VFl9MBdZ3i9Pren6/KnzoRJlOBfNzpyNVpBNJBTAk1Qr+C8WYvvq9EgboGhY6aj9I/PDJ
	 6dCWIrJriyoBwv9AxD85d5EjZYwN2PeRJTGMHKTFOkqT3O9Uh/3AtvhGwhhrpDv1PTF28
	 6bMsvxnZtXdTljvKWOgvaRoqOIlxTr6Jx1VFNUAQm3NnDwDib15UigLTJhzCkq4piX3tI
	 O1ZkbFx4u9+e+rp6g9/PudL7Fnqa2DADYLRo5ZteXkcF1drPoiYpPIAPoTfTQ18FZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yi0YtxpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1353606A327;
	Wed, 16 Dec 2026 15:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yi0YtxpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C571F01565;
	Wed, 16 Dec 2026 15:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434616;
	bh=kxHwrdFT25MvH9eYTFe23rvMG6n7Y5frG6vHN36fPzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yi0YtxpTk7SIGtxQnJPiJ3gF2JQ7xIM90db8g4Bd4+xNg9x4xt0Kaa+HdHx4BVzN8
	 G6+eM4riJSugezsendYkPPER6pxi3pu9TtFV6yifb+VMtbU4kR3QbxzdH+D6RmYqzW
	 mlKy/DUvkm9X0Mjz7bZSsFCk38zZRgmrcO7nmJr4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0406/1124] ext4: clear journal restart indication after inserting extent
Date: Wed, 16 Dec 2026 15:42:27 +0100
Message-ID: <20261216145352.560222069@linuxfoundation.org>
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


