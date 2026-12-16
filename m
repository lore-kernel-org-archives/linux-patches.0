Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443154;
	b=a5EUfEH2ZvMggmnEUTExCG+wGMBju3MF4DqMddREW0YPWTYCNuo6xqxt6Mc/nzA8C3xp
	 +XYixMCNibh3DTU5xVPr4JlDVmYAnUXNZCXBB0QqGSJm4wq84pFyanJ672B/DJdp6iBeh
	 yM0bCcR7UpJDe2N0N3mhpn7hSVMuuhVRsPpx1X9a2HYAsKnrvRNg0i1tr8iHTG/QEvl0J
	 Pctm/TYonlrLhzmlAJF29zbrgehR4x8mZgmANP8I2ny+jDp+yDUtvEbierlQtZSjQYz6w
	 G7e+09eWj1E2BRj2vp3aiLOp8bIfM/19rPk74/fn77RSpR8mECi2zzxrba/qvHGyf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bu/iVMGfixj9mDB6N0njznVAEjOlb59mi5axdwOy8A=;
	b=3KC9kpu0eGTHROgLTZBuCsO1iAXV4K4fsEt2vFzE3iN7QIOUIX55kAw5khi0ed0PTVRG
	 fhpguynEVCX3Ldhl+91I2GOIJrvGz8NebClt9YMZNUWWYExBU3HXLVcAcODSC5mSUQm85
	 Y07TSl0gwsNB96SxZbTBlpHQtFYHxcndS2idiwMRgdZYcqa8yGWkO7TnpjD+pqxoLu1YJ
	 IGglyM7HFleFwRwwtSjVISC7kudvGCqgygs7R1oT7vyR/sK+FDdFKMs1i7M41Qm4ewnl6
	 ON6v9lt4jN4yOUXtVOAZqdsBKnm4+nEIOFldx5HQ3kvRMuDPLeXg7CFgoXZmWd2daSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1k4Shm41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0458C606A31D;
	Wed, 16 Dec 2026 17:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1k4Shm41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D861D1F00936;
	Wed, 16 Dec 2026 17:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443153;
	bh=3bu/iVMGfixj9mDB6N0njznVAEjOlb59mi5axdwOy8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1k4Shm41C2L38MUw6wXppWh1w+3O7J2yRTCmnmThjivZDTDM8v0Fl/7odkvhHcHQ3
	 JxIyPdf1XFJ0KjMGOo3Lrov9n+ix8ykVkoGmpq8P6O2T38pzD2OelOyNviIHKgGVQI
	 kKA1XhD8zClBqnGm3P+zspbnDKlO++YgxjXPPEjM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 288/631] ext4: drop tmp inode ownership before migration cleanup
Date: Wed, 16 Dec 2026 15:47:44 +0100
Message-ID: <20261216145301.745673296@linuxfoundation.org>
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


