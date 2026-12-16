Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433943;
	b=DlMjkAPrbBhOuDgLV8URSw6WighGKC0lmRTYSxDVN2cHARlUdff8/cwQj4xF1ocz30M/
	 E78FZyok6XFw82Mu7Y4ZTX0TAii3hG3IbpjvuXWm/9Tn4u0rHagpajGxtERuOesiFYuG9
	 e1QRlk86SfZdgFNK6z6bsV09XrHDAtqFw36pOvUUWn/bQgzZ6h5fWVHNjV8QPHvIe9n4F
	 Z5PgxhBnYv/1+WTxL7L0jTOPx9VENu2PhEMgsL6+ESv751HG7e5CeuGGln30G6b4lXBZX
	 MFkpFxeAVS8nayUsfza80K7Y5T82LjeUl44jpodLzuPnTWxZtLqDzOT8i4oablCDbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wF4irztbSmhrQwCO43O7lxaeGP/u+XC91Ai+EKHOTmk=;
	b=ROiaVwpi7qMtq9DxORXrr/P6l7pxirRLMIXqZlQ71JEbGwbDUXAaf1YHsk4GZf8Myzs6
	 vR1igEEZrhiyEd1iwBVdWt6RJLaHXE0jtB4b7y6wo3vFexVoHz2A6NRm2JOzpTeo5bXBk
	 FNiUlJ1sD2gYu46HNS6+zz1ckSHTE6GH9XS40dPO5wv2sYAS12Vt4Hz+lEk6FWlXyT+d8
	 OMXQf64SE7IPXANii5LegZcEOarexA1CNrEnvw3J5yJCg05XgD3LknD8FVQY5XyucU/fG
	 V15G2znPHNWJSxMu7FBIEaVL7GBvWJWNSGBFXiUVWIM74QYsXdBJUHO4HlU3y16iVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+0kRzu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534FA606A321;
	Wed, 16 Dec 2026 15:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+0kRzu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7052B1F01568;
	Wed, 16 Dec 2026 15:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433943;
	bh=wF4irztbSmhrQwCO43O7lxaeGP/u+XC91Ai+EKHOTmk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+0kRzu0J/5gxbhwxahm1WH1Tc6752sDcKjOkH1CIwbXLm6o6nxzoiUi40gah2vEy
	 SBkZHkcHVIXgBMPzn4xNKe1AUvopmt054fVAv1DOKLpouhVrkWRYs+WlTt8nwqxO/F
	 9GM4xBKOHMV6Ow3rKS1fGKjBEqCLe9VlZ+/8AfUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0385/1124] ext4: do not report inline conversion allocation failures as fs errors
Date: Wed, 16 Dec 2026 15:42:06 +0100
Message-ID: <20261216145352.045666498@linuxfoundation.org>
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
@@ -6115,7 +6115,7 @@ int ext4_setattr(struct mnt_idmap *idmap
 		    attr->ia_size > EXT4_I(inode)->i_inline_size) {
 			error = ext4_convert_inline_data(inode);
 			if (error)
-				goto err_out;
+				return error;
 		}
 
 		if (shrink) {


