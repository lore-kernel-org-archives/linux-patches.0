Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441169;
	b=oUV4OstOSezXUMxERg8BZsqtqnXInoQvniaydzLuey/j1XgrpfUzO2/eY8D2UMSNGFLC
	 w+mctp7fInPJezSaHHJK4GddA5LiIIgd+fIPotgd/kY/C4rBKlryXHBhJthat7Hx2z/rQ
	 xCLNBDgn1HJVeJGRsfSwXunWjFHsIc5GC2B4qAA9t34zG91VGRIoKw9vPvMmRiIYhggyF
	 oEIfEp46VgdQduFXq4nzN007tD8mHoE3mxVjQA4w2I7sxnT2uykJxmGTC4K3jLfPGHXtX
	 Z50WZw5puzGk9Sh8mF3CekZazsbtrz4fzbB7ss6Zza2BdydGzmgt+BWyN+F9KcI/bIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e26ufl4P+2bl7Jmy7ZpIKHr6tV6nhzhVb1oE/lqqeqI=;
	b=XSsgt6lIqC41+nqThMmHDUMHq6xY3nHCJFc9u1mIiP00Tjnlu/n0M1lyu8EdU3HVHRoj
	 dWe5DFmXhYWSRkrVardXF3fFipxIeImYY7kR+h9BXpbjjIgQv014w/u6T1LDCNmVmF7Sq
	 b81gSgVDvp4KeKyLoqmR7kUE3nW3g8Nac0S2AFqrs7FJLWvkOM8BBWzKbU9PdsopEpvv/
	 z/ZiXvAd/w9iQQj7YLsP+lyWPtcWwx0Cr86tK+gLc/t+5EUNS0t7HjlMOeUVbrD86MnTC
	 bQoUcYMxlPj061pwrerRprGtZxhAf2andn0pVQ6PLRmHRNJNztniMw/+mM/Y4kFI6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S2xQyBrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2980A606BE1D;
	Wed, 16 Dec 2026 17:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S2xQyBrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8191F01565;
	Wed, 16 Dec 2026 17:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441168;
	bh=e26ufl4P+2bl7Jmy7ZpIKHr6tV6nhzhVb1oE/lqqeqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S2xQyBrbSUH6P7R8y8BYCzgAU48g1fPsN6VeRU/HUXkMao/oYJNXXqnh1t/bHZx3Y
	 b9RZ/v7f5oEoTRnKy9jq0knnFfJ4N9mB1PBfg9Tl/axjRoxgkGuINHkci3+6EGc3NX
	 G+O5VyhXOcZX/sNh5s4R45422KXnavEI1mqcJyt8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 328/747] ext4: do not report inline conversion allocation failures as fs errors
Date: Wed, 16 Dec 2026 15:46:38 +0100
Message-ID: <20261216145314.817927941@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

commit bbae5e26222e901ca412927ef8b4662e6586171a upstream.

When truncate grows an inline-data file beyond its inline capacity,
ext4_setattr() first calls ext4_convert_inline_data(). If the conversion
fails, it jumps to err_out and passes the error to ext4_std_error().

Allocating the first block can fail with -ENOSPC or -EDQUOT on a healthy
filesystem. Reporting these as filesystem errors records an error in the
superblock and, with errors=remount-ro, aborts the journal and rejects
subsequent writes with -EROFS.

For example, create a filesystem with inline_data,quota and mount it with
usrquota,errors=remount-ro. Create a small inline file owned by a user with
a 1 MiB block quota, then let that user fill the quota in a second file.
Growing the inline file with ftruncate() returns EDQUOT, after which even
root can no longer create a file.

Return conversion errors directly, as other callers of
ext4_convert_inline_data() do. The conversion helper handles its own
cleanup, and lower layers report metadata and journal errors.

Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261030025730.3965245-1-hengyul@cs.unc.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5548,7 +5548,7 @@ int ext4_setattr(struct mnt_idmap *idmap
 		    attr->ia_size > EXT4_I(inode)->i_inline_size) {
 			error = ext4_convert_inline_data(inode);
 			if (error)
-				goto err_out;
+				return error;
 		}
 
 		if (shrink) {


