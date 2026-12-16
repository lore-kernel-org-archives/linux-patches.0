Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441243;
	b=CGki6iwFvFgHlA3b2xQBDx7PmBVYecz4VPetF4+Nl8ewXdZYdhUFr/r64vHfUr0pasCU
	 Y6Gb8B5hPRngH1PtVGcMtZVNB5GQ7uVkd/wQoMmrbfd5PEgBLyh/rUmO/a6RWnWqLVcE7
	 dy8UygR+qHJ/5YiLMkho7znDbmAdhNyL6cm9Q/0sIg7oCEsgdy+nqT9HLGfhblmp/nJuc
	 FyYtykZj9F6DJq4ljHrxCCQ83RjKOCFQ62gjK9uvk9NjzoHcFeyGPmjKOqPldXbbt3Q7s
	 uwoR9cc94mfLlaYByUe2cHXLl2q0MAkLkbAo6D/DwdTvIqRacZGr1DFjUI+kbmDxILA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsrEPqXrDq++mCNuzE5v6yeaVnInotLE4zc3nEmXliQ=;
	b=xwcGSyHhu2HVoQSkdWBjloLM5/zw0q6BQ4l1B+YzxU9i6tnBf3dYO9H95PeQxwM0kttH
	 CTCv54bMWl8VKY0fPxszPbcBlz2f7y+sM9zWc40iPjMptrP4ij+M8FuvkPp/dDAzdYIB8
	 ru0Thux5eKu3w/sFUdYBCsYrB65aj8G6ckinJ9/E5qlj0vJ1k1JBJlCHwpLgCwZl9loJ4
	 GVZz2ubOK8Douz/4DlbmZRlKkM+N/FVzEDx0qodWkHEqJUFAd8qoPmMuEAKflBPhP/znV
	 QnkTlpLiX1gNwPyvSgh1hETRXlDQdKuNIwq5+pkPdCQjE6OKibDxPxXfk7sIzR+ny1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMrUTKcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD77F606A329;
	Wed, 16 Dec 2026 17:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMrUTKcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7F81F00936;
	Wed, 16 Dec 2026 17:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441243;
	bh=IsrEPqXrDq++mCNuzE5v6yeaVnInotLE4zc3nEmXliQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sMrUTKcK/t9DAeRLvb6yH5fof8di41A1h9Z2IAWuW8Qn4++JPr35NOfbhrf6OnvVk
	 doO8jhpQz+FBbHM7r/2HPSyBoO3xbphisikbbb8/utmiQckw2D/4ni2hcqC+QK+WrA
	 v/K8WSDnhDfFP3EYWSs3uNf3KtNYqMlnpA6IMpIo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 356/747] ext4: drop tmp inode ownership before migration cleanup
Date: Wed, 16 Dec 2026 15:47:06 +0100
Message-ID: <20261216145315.622579107@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


