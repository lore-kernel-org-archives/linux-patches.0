Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440204;
	b=TaJGQEernNJxJ+qCJAROnr/dkJw9dvDfyEtZFZXm5jZrbuox6J77EokwM08LVPdxAYBN
	 KdFE7KxXOh6kxt9+rocD/9xGRqunAxVnrSepoq52OY/0pxLN0X68ydZTt64pk7nZITCKu
	 18zplt+0sRmru2IHyISDVEG01NPEF5Cms2gT89NaNc0fOeztyAVZZIXOvgX62dZ01u5/2
	 8pfD6kIa7yN0HyfazpOTvYvW4bH7Zes6iUWt+VOWg3P3ZPOC4206XspZ3uoBJ3qAbrEXy
	 eM3GBo3OWVmBwQxfLKkvRvApvADhJiXz/oDEQAfgA6XPmU4diTn+AKUz5g81rfJdyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8517mxT+wuHiHBMnBymC1Xb15Wr9ANnjoWATryisBBM=;
	b=4egvh4wXXYdK0elIG/HVXFVx1jx7+EDH81Fi0prUrMSZymeiwfvhAl2n6Tsn3itQgtwD
	 vWqPj7hpR5AU2dIVQPJMBltH5GNFNIlF1wuUa7etUJ8ZPkdcBJJPLIb21HnbJtqSKLnz9
	 PBzgVb9NtHQA1OOj4JqkI25+nqC2kbtqSHI1I/mta1Ew55NqKliBgjB+GxL+dl/DKhfKU
	 L4lMOoaIciMlouMm94nl8ampScqyRk2ak0ccEzuME2v22oygzIFBl7D97+sB2fsEA+Ul+
	 SmvtoXGzi+NwGgsM8R0DmSrB8yeBPW8XCE0X6FkJUmcYZMA8ungnPB4+ZUVFzmfEkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1QSaJkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBA8606A322;
	Wed, 16 Dec 2026 16:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1QSaJkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627111F01566;
	Wed, 16 Dec 2026 16:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440203;
	bh=8517mxT+wuHiHBMnBymC1Xb15Wr9ANnjoWATryisBBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1QSaJkHoGjd6uUNUbL5Zb4TPUWFpQPCg8YFKyDuuSTpntU1pnlFjBF5GSM+km4vr
	 0OhbzCuZpY6FOkft1yJS7hyKG4O9wd1XMxVEuWM2TQDwNn2LdWsu2Dl5T10/Jg8wil
	 /pDHZb6LLb5buyOGdsbCG/zud8MPvCO7cyFYPAYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 970/986] fuse: refuse kernel-internal files as passthrough backing files
Date: Wed, 16 Dec 2026 15:53:49 +0100
Message-ID: <20261216145352.244493799@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 22767ac8b0a55a17e2fa50ea463c2b14e78872d1 ]

The fuse server can register a regular file on a filesystem that only the
kernel mounts, such as a memfd, as a backing file. Such files were never
meant to be passthrough backing files, and some come with semantics of
their own, such as memfd seals, which passthrough does not respect.

Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
files on pseudo filesystems.

A fuse server that wants to keep the data of its backing files in memory
can create them with O_TMPFILE on a tmpfs that it mounts. Such files
cannot be sealed.

Reported-by: Dominik Maier <dmnk@google.com>
Closes: https://lore.kernel.org/linux-fsdevel/20261203020416.3569911-1-dmnk@google.com/
Fixes: 44350256ab94 ("fuse: implement ioctls to manage backing files")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Tested-by: Dominik Maier <dmnk@google.com>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: moved the check from fuse_backing_open_file() to fuse_backing_open() using backing_sb and the out_fput error path ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/backing.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -102,12 +102,16 @@ int fuse_backing_open(struct fuse_conn *
 	if (!file)
 		goto out;
 
+	backing_sb = file_inode(file)->i_sb;
+	res = -EINVAL;
+	if (backing_sb->s_flags & SB_KERNMOUNT)
+		goto out_fput;
+
 	/* read/write/splice/mmap passthrough only relevant for regular files */
 	res = d_is_dir(file->f_path.dentry) ? -EISDIR : -EINVAL;
 	if (!d_is_reg(file->f_path.dentry))
 		goto out_fput;
 
-	backing_sb = file_inode(file)->i_sb;
 	res = -ELOOP;
 	if (backing_sb->s_stack_depth >= fc->max_stack_depth)
 		goto out_fput;


