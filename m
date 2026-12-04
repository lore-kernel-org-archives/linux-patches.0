Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383538;
	b=3DN08WiOn+EjWFKM6lPCQvMDxCe5m9v3/SWyUq7MFEneWOENc6b8ku3rBVBgHZYDhqq8
	 J0mi7OcfK5QEGaMbIeQBcp6wAiJUxlmW1FZtjSRIeZ/xs/cl5qzNP7w8Wf54wy46qrFhY
	 ZZAShvcBfI5QN/JIOwi4AuhgWBj8zZQXZTCruHcls/M4wcvoBrotuFLZNz9dPrMPo9wEt
	 Ik4tRj//1YDdWsyGCcJPbNa9Pn0G9kFCBKjRFqfHrm8SZtitYS+TuWA+gtIiyB9TX/tee
	 Zz4iuVFj+dBJXLMNNZ8vyor5aY3mOpwoa08jbtBHaWvrBVbczz9/R1lPdSqU6JQIJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TCfZJdfIsxBQyqLFBnJtm1S9gzLpFpahZNb4gizGsro=;
	b=mW82QmcRkSd4oMuivkkqqUtChhOpWJOMRMLIhjxCuWpp1/7AH3fRR2uUotIwH8X4hdJW
	 2CB0ZISWTZefX6yHBm+oyZ4ouh76YymYrekc9BgqUnuIHmFrjh4wKMdq63hNqeTtGIyVK
	 BQWSfPynEXK2F1v2L57v4lK/SQrwkxIJ1zlWTRQr46TVGqOOGwcqnoiEWIH4viS2eYyfQ
	 32+DHXhRUmKWL4fqeA7If0BrV1Vn2fioUWbrrIE+twkhb6XFZsdN+8lQ00Q7HHELs8QEj
	 t+9KI9L8H3QmQbmZyCI6QqI2D8R/Cdgnw4QJ1LPoYf9Pc2xSgVTmM4VSmF1bCWClvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JbiDYR+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4630B606A322;
	Fri,  4 Dec 2026 11:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JbiDYR+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C8F1F000CE;
	Fri,  4 Dec 2026 11:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383537;
	bh=TCfZJdfIsxBQyqLFBnJtm1S9gzLpFpahZNb4gizGsro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JbiDYR+FDL67gVXjBRuzhDODvbW7Ln2qvV0grekdf9rPsUe9yP4KPpuzDuDHCeBdf
	 DuxxJSGD3sLCkXqIeWzaZDR/SmAd+EzDu6457Q7qo3H4/aGe58HwG9lMo78AtzpN54
	 r+U66urX1lYHuHZdCSDsEgPZ/iWsc07j8d4NUvhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 263/555] btrfs: abort transaction on failure to update inode after hole punching
Date: Fri,  4 Dec 2026 19:05:06 +0900
Message-ID: <20261204100619.125487427@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 6cd72166183bfc290fd853470232020c4b807aa2 ]

If we fail to update the inode we simply release the transaction and don't
abort the transaction. This means the transaction can get committed and we
will not persist important updates to the inode item such as nbytes (which
gets reduced after punching holes) and the timestamps. Fix this by adding
the missing abort.

Link: https://sashiko.dev/#/bug/linux-d8b4cb7a-8dfe-454f-9b19-a67af28b81bd
Fixes: 2aaa66558172 ("Btrfs: add hole punching")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index c885c9a221094..87b8e4a2f9ac9 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2768,7 +2768,10 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 	inode_inc_iversion(inode);
 	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	ret = btrfs_update_inode(trans, BTRFS_I(inode));
-	updated_inode = true;
+	if (ret)
+		btrfs_abort_transaction(trans, ret);
+	else
+		updated_inode = true;
 	btrfs_end_transaction(trans);
 	btrfs_btree_balance_dirty(fs_info);
 out:
@@ -2794,6 +2797,8 @@ static int btrfs_punch_hole(struct file *file, loff_t offset, loff_t len)
 			int ret2;
 
 			ret = btrfs_update_inode(trans, BTRFS_I(inode));
+			if (ret)
+				btrfs_abort_transaction(trans, ret);
 			ret2 = btrfs_end_transaction(trans);
 			if (!ret)
 				ret = ret2;
-- 
2.53.0



