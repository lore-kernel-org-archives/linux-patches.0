Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444873;
	b=tXS1D2fZxSGAf8Iu2ulFghhNBDYXiXhVZCQ4o66z6MuqiTA80/2HfFcEYgJX6kiZy+oH
	 OD0dUo9N7XNCmNbliEqWvhJ2w8Y5SRwpvuqVaKGB9RbZwbdJYnT7XkvnrBBHkeUE+S0dQ
	 YypK1knv+xXzR+EC1HoqXCDRt/bKMEDtZS37LolU744nRVntlFn7mmoH/kG79qEYLw9Ld
	 F8YtFpDBNKG1BdgFvqfO0jv6a9XvPJj9mkysdDsOo903Gh2X7ohMMwOW7euIZVfps5j92
	 QTHnTVBLD+trvKtyafqmNZRPT7m0ZVEiuNBXvd6BKAWu4+5cag2KD5Rlo3bbTpmTJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pmf32Rx+EuDVK4UGKCgDf4o7G0lN9q+/Lzv8JbZZwPI=;
	b=jhzPqLWSyDC2pIl5MXflx+ZCA9OW181RD06D8UTzaw0/UX+2CVe0ehS7A/oj+Y9DQXXQ
	 FyZrOrX7pS49uaD3cohxMfBijdWzjGHcMmrgA22RfdcTEaRNuyc19+AjQRsFxrl6+GIGu
	 lbZQvOnVqA51Orb/6y0+E4KwdRTCcR4wLncUCcj1cYJdRdzEQgXKZx/bhJdL3hdFYhzTL
	 ShFNoPCcR2gfFfpiB00v938CDmPV5JFQzJFjw7bjguoIlDyh8MJfzozaVwBdGTNxM2o6U
	 c8xhSFLd/ULfz8a+7yLyIUlAefUgnGPvidavjExBy9RE2JGSUcaf37b3lAQq1/JIIdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIre2qNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657FF606A32F;
	Wed, 16 Dec 2026 18:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIre2qNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8DB1F00936;
	Wed, 16 Dec 2026 18:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444873;
	bh=Pmf32Rx+EuDVK4UGKCgDf4o7G0lN9q+/Lzv8JbZZwPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YIre2qNMwGTxXlb7WVhVyjCk0ORzp4IZ65vBfcld+BLGKx/DDCUdeOBJ0RGbLc8w7
	 /P3jmiZfWqsVaPLwKlU0i/X5Yp4SCQMT4YSmdoKyZ3YWY0ojA3a1XD4FI92vnfqu+U
	 ic6Bug/NFlrymZH+z+2x9pdr9h4zWl7novuMfMx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 262/540] ext4: drop tmp inode ownership before migration cleanup
Date: Wed, 16 Dec 2026 15:48:39 +0100
Message-ID: <20261216145253.448583414@linuxfoundation.org>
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


