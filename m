Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438549;
	b=c25xhIIP9JGE2UHPUWsNbz/jLekTDHysCn4dGz4/YNp3MBZJ0ffASsRjj85wjl8t6PPT
	 zOMJ8SJZiEozj5lhWwasGJY6qwR53t+lWIjNFBKdhH1sVe3cOHqUN3qEd/8VE/cdmiVHZ
	 cDGtA1K6Xh+jmyRHFGnnvN6T+iWYmuFDEddgp/f53HRvdH9WKGomj5WumDk5owiOyd8Oj
	 gOJDKr4hKOM9AZpMvxmRyn21wPfKV4db8mgHmdMcolqaEJWTwkVyF4tLs2ZNLgK40Wqsd
	 rCfxbq2d06DSZtQUWDLWdlOrjEeRY6E+0pCEZ2cuDuNzZuWzd5sd+KwL2a4iO+KUcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MDkMJNhTjVLGvyyCLv/y5AQtHKFeY58n8xPAAckmozs=;
	b=gPchpqDW3LwnXBKnLvRpSnrmqfra1nU/BBNgmduUQ5E31MuKhVEgm6fo+uIZcZLp2FOE
	 iMiz7vLq5+arc6n0j7WE//Y+3kKks5DQjC0g2On/uvQvaQmRDTiO/IdfGIGgznanjuQ/W
	 vDSI4cFayIZFZ2N/xcPu03v/8T/VUXaRv9QQuL7ZcSka0yQFEWgBWMvvavkCah5ls0K7N
	 UcW+Cnpe1cAxGzpTDbJrSOD9uSdp9088fJbNDdREYT2peSj2POrGmavYFWeLMS+aW+ATB
	 Yf84ZlHdiWOSKVzc6X3VTO7rqJ7jIAcRA3BkYyPN65JKZe/IQocSh6oJY7ip7b7W+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JnNMDyx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD91606A32F;
	Wed, 16 Dec 2026 16:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JnNMDyx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A039F1F01568;
	Wed, 16 Dec 2026 16:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438549;
	bh=MDkMJNhTjVLGvyyCLv/y5AQtHKFeY58n8xPAAckmozs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JnNMDyx06hP/IGS2OQWd96kq6aITwuM/TU6HxotYHMu63Ly0y5ugoia2T/WTM3Xr6
	 jpiSdLbk8D7z6hd/kj/j4A49rtzdnb53Pk9Dvqi8ninrOA6Tqna+l6X68M1D4FVlxs
	 2W+TqfQUI96XMYckeKhNAvWSRBtXXEpjH4faVhzc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 381/986] ext4: drop tmp inode ownership before migration cleanup
Date: Wed, 16 Dec 2026 15:44:00 +0100
Message-ID: <20261216145338.337764716@linuxfoundation.org>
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

commit bfb8f5ce8815bb99770e355a916348df98181f18 upstream.

After the extent tree is transferred to the original inode,
ext4_journal_ensure_credits() can fail before tmp_inode is cleared. The
subsequent iput(tmp_inode) may then free the transferred tree.

Move the existing resets of tmp_inode's size, block count and checksum
seed before ext4_journal_ensure_credits(). This leaves the temporary inode
ready for eviction even if obtaining journal credits fails. Keep
ext4_ext_tree_init(), which marks the inode dirty, after the credits check.

Fixes: a413036791d0 ("ext4: Provide function to handle transaction restarts")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261022070235.17849-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -571,13 +571,6 @@ err_out:
 			free_ext_block(handle, tmp_inode);
 	}
 
-	/* We mark the tmp_inode dirty via ext4_ext_tree_init. */
-	err = ext4_journal_ensure_credits(handle, 1, 0);
-	if (err < 0) {
-		if (!retval)
-			retval = err;
-		goto out_stop;
-	}
 	/*
 	 * Mark the tmp_inode as of size zero
 	 */
@@ -594,6 +587,13 @@ err_out:
 	tmp_inode->i_blocks = 0;
 	EXT4_I(tmp_inode)->i_csum_seed = tmp_csum_seed;
 
+	/* We mark the tmp_inode dirty via ext4_ext_tree_init. */
+	err = ext4_journal_ensure_credits(handle, 1, 0);
+	if (err < 0) {
+		if (!retval)
+			retval = err;
+		goto out_stop;
+	}
 	/* Reset the extent details */
 	ext4_ext_tree_init(handle, tmp_inode);
 out_stop:


