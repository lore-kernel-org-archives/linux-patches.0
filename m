Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441236;
	b=hiclGqxM+l+ZGICoyhbJ0bbSTkRuIp6b0HAEEnE06WZ2jOvzggrXUwBy7GcNRzlT6a59
	 M6Ou6LOr8z0Te3lXuPY5C2FyZQrF33RkSgjpfsxcdjmbjwD/hBLmrBTkBD5mdr6l5fOfb
	 kAFDht0a30Ph+2VOHHchOUTZSZDUXQZW2Uox6Cgq3a5BzHMqK72HQ7XtlgB/GWiXEhayH
	 4SfDy51CueJKcUM95nAFOBHkcIjyB/IMXnl0P662omGZRaDlZFNZ50s7LI6lAZFBazmPg
	 FMvMjbztLuJN6KApXC+SliSVp1VYQhmjpMa5oQqTdF+nJ1S3VG8JGYEBEPCGkS6Rmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HD2AQUn4WWjbvPNf+VqLhRmortI1nx7rzJQO3oWj7eg=;
	b=JrAWOBPG2/H8brU+RQpwdEBL6y7AyORof1lD+sN9yQeINmPPNfyZEYuMb8fbqgTULs6D
	 I3cq+jOUOJ6x6Z7FjJ5XQ826vJ7RCVQ6in1yYLb27pdRj2hBdyweH57JdaoNmrBbiG0Yb
	 phBNeIUUZWjGnpFRU7gUBurx/Dq6D+jvDxtC2W0+1Nia9wFqjIJcKIhi5WYBhTHxIfbS8
	 Q9C8kb+VnFrRbgcKnxfMEhQrRdLERcfSqslPchSImwAZkH/4Pra1wAf4kCI6wA7pJWtcn
	 h8AeWYQz+2mpSvFx21c68/+UuIFRw3iJ5XLK0/SYDtZTjC4/MwrrqTzM9fu8ELJIUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gjtSMuST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB0606A32F;
	Wed, 16 Dec 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gjtSMuST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051391F01562;
	Wed, 16 Dec 2026 17:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441235;
	bh=HD2AQUn4WWjbvPNf+VqLhRmortI1nx7rzJQO3oWj7eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjtSMuST4Z4CeWc4tqpO6ncGgJRf6a74jdjr40h3pJlcTo0Fs9xjtG+zIExOx/AvX
	 zsLEKyAVuqrUKn+Fq2U9UcLXe6Lm6hOK4CHnM18jfxa844iYFCVySPunle3S+2IkNr
	 /Vk90yVg9BaB7v12p+joZpA38XK1DXDrC3FGM46g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	shuo chen <1289151713@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 353/747] ext4: fix WARNING in ext4_journalled_invalidate_folio
Date: Wed, 16 Dec 2026 15:47:03 +0100
Message-ID: <20261216145315.531729696@linuxfoundation.org>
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

From: shuo chen <1289151713@qq.com>

commit 263f338d312a7a57ce50591142e743e5782c628f upstream.

Call the ext4_wait_for_tail_page_commit() helper before
ext4_truncate_failed_write() from ext4_journalled_write_end(),
which avoids invalidating the folio while it is being committed.

Closes: https://lore.kernel.org/linux-ext4/CA+0ovCgxFN3TLpdS_O_Z48sARuQ-WR-JLDCqQWEmd9ELtkzddA@mail.gmail.com/T/
Suggested-by: Jan Kara <jack@suse.cz>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: shuo chen <1289151713@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_87F5A404ED65B0B1349C60E830C485716705@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -54,6 +54,7 @@ static void ext4_journalled_zero_new_buf
 					    struct inode *inode,
 					    struct folio *folio,
 					    unsigned from, unsigned to);
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
 
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
@@ -1461,6 +1462,7 @@ static int ext4_journalled_write_end(str
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be


