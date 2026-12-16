Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438533;
	b=uHlY/gvTDF1ey7D3+a4AkQ/AC7MDJnjRFx4chHXS/P7x8t1uhxztDB6sVQpiIGE2Yv1R
	 VJE5FXzgCTOBqYSFfG74srW8j08O8ji82B5si0qgeRsvYO8UwuFCDKov3m4mzVMk2JDrm
	 anlLhFqP4Fmqgd/bEVXxUcDGboSWRo10OS0+5hafiPfJSMAigBvSO9ACB8hud/5QIHvVK
	 QctofiOUnI2UemiutMO8SK9lC/PGhigrVOWbXS42KrvKobFuZ1O+4WQQhKz5T3Iif6BpI
	 dhiyQYcG1xy99Uiqh6ARvNJD3xQ4/E3q/Jn2do3K4cRL8CdJcrm+9SsjJfphl3bMH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXZ5n0uRbKZsSmGZIJXgkcKbPQFdt6BGP6S9CIbD7J0=;
	b=HHwndjmPmKyHkFRwdjhb6ChfLn1NL2h0YvvyDMw3zwvbT7Qc9dH19jzvyQ0kDFSJMX3N
	 KlACpaciyecUmIjE4gK5jxDTC3UMEU4XDxrJPmKyLDcgkYST+s7kKl4i6QXm+W7izi35r
	 sP36H2rCoJE1bFM/N7YPh6zRQYwjDouF+HooALGpEGS0Zr89d+vu5GMXlgnfBYqoIn4zh
	 /D9V6vYS3PMKOILllEazLbaexGYBEI8Ig/NupOh8gjmLC7Ihu5RBeK1OFRL/iJ9Cbf1of
	 RtsKNNqspx0pYIhvM8WXV4BzzY7fKOlwYYjcUEGeezA+sPifSXS7CYlBcGjWy4SmaxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TDdJ+yC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73601606A31D;
	Wed, 16 Dec 2026 16:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TDdJ+yC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C931F1F00936;
	Wed, 16 Dec 2026 16:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438533;
	bh=vXZ5n0uRbKZsSmGZIJXgkcKbPQFdt6BGP6S9CIbD7J0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TDdJ+yC8crTHl91z+AP3qTAOBmj9mv0IuXR/8tG49wT1ECANGq0kiYKg5rOKGvRwv
	 WF8Q/tXoHt2o+1JCTj7sRJ84aIyoAPO0lKe6h1LBC7PtUZJ8ZwfTuuKBi2y4nLFTBa
	 s1NTbUd1B54acboha/K6j87s/jWGTSSFKqOSuOok=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	shuo chen <1289151713@qq.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 377/986] ext4: fix WARNING in ext4_journalled_invalidate_folio
Date: Wed, 16 Dec 2026 15:43:56 +0100
Message-ID: <20261216145338.252443705@linuxfoundation.org>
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
@@ -1614,6 +1615,7 @@ static int ext4_journalled_write_end(con
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be


