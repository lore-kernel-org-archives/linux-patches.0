Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434678;
	b=MlyZbvDTK1RCNS4b9SbQAaJTSYT8KFBRYTW+Ib78rW+Fhd+xNU7gho0ZlmTy3GvWyL5y
	 flHDVOzQIribRNq6B7IdD4DGpURnYD//OzFD+sOzQ6eXQUAWe7sgBK5Qe6lXVL2Glnxdy
	 Lnm1r7sgD+W9SFiR18FrDPCfAOChlqYKzpik9hfMx+cZb1+WyPfldWbxU4XvbwHH45/JU
	 CsjJtTgiU7Qia8BZWRO8M3kUvMAOPhWyB4kwIglHE4FlI+7n7B7Q0X/txulvgp7929kO/
	 0n1/OU8M3wSqD4IBkEC/XeB+gOtlnSci0kO8RsxS0tQCrViQWrMHgXacu1yVoBgIqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=guflw9FFC3VsF2YL409S8ZHTd+rSG+h/HZpWZfRnDV4=;
	b=mEEfJiLStbna5CAm18ijT1OKKRO5dUU9pS1r0wbIt9TLAkDJVD+BZBmrfrdjQqfjklkB
	 /5/yzPQAIPzmpd8zXEJ1LuwF+kKTo2K3UVNYxmqiaiOu29FTYXBdzxGKQ9tYrkmbpBe1Z
	 yMN3e3ceTePTe3x+cxrGL7iYqDvG1QqIMzBHtsg56z63bcXoJvZ55xcNke8FL4nYXpb4f
	 qAP1crBUwfRKQFLcz+wJDSZMrrTKiMky54ax8iePo2cVixcf6JIeS305jFv3+dwAvKKBv
	 Xnrf9ZaioWtI5OM7/u7i19IgYWsQOkRU0ct8OfsnCaO5aT+I/xjgk2pStoqVqX/n+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=teo5amB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A09606A339;
	Wed, 16 Dec 2026 15:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=teo5amB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224301F00936;
	Wed, 16 Dec 2026 15:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434678;
	bh=guflw9FFC3VsF2YL409S8ZHTd+rSG+h/HZpWZfRnDV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=teo5amB6wAg+Q9LGA9YZ78efk2AbHHcK1v4gFKFluaq039BtWq60gSompdSpL2qrs
	 btgnNHlM5dLpEMb+7qq24zYIoKqu95cTIqR2pdoiaH7gkQMyTKXjkwlrrDuLoVyx2i
	 nJqLvymuoSYNEWykeX0NTO9k+4ilNqjvJEFwQUkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0430/1124] ext4: drop tmp inode ownership before migration cleanup
Date: Wed, 16 Dec 2026 15:42:51 +0100
Message-ID: <20261216145353.188384860@linuxfoundation.org>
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
@@ -577,13 +577,6 @@ err_out:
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
@@ -600,6 +593,13 @@ err_out:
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


