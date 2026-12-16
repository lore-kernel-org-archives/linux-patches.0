Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436649;
	b=Hi15FcunS7AfemSvUlbuHljRNBSwj1G/4pIf+7KpicrXflsfVDv7DV5Ta3R5kQZQWc6h
	 HiatF+JnsHCp3Nt5oVsKYFxfAm8DzDRsVL1kSEze/PPSYEY8u7AjyjwNtK3qkewzre9VE
	 lFnMKZ9DGDd55l+2RojKOCub4cxtBKsMVKy62xEAyDNcKcAAAfq8oi2Heaew80O18n4C8
	 99aU5KdNdqY6VaVDgH3zOks0HAdpd00cie5Nwkr393PHg3J0OQR+JbNOD8IHlNuz2hvGh
	 j6b1oaM3ZXSn6iiDa+W20jD8L3/Ed35aAf0WlRQmy7goa4cVkHpz9ZeTFmVFbzN8Xvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yk6jAQPCucEqjEG9w9yx2CNISCkyXefLeIFPC4DJEPk=;
	b=cmqpSkQfZ73Tfsbfk9AqzT9fzdcaDASR5cLy/xdokYD/XGm+WMKyWafSchk7hVfzKI3O
	 3jXnG2MgDG12+waEKQKQrGSkKoC7SRtp5V5iiixZtFtwNmJBh/TVSF8M2RPv7kH1KjLbs
	 eUxwxTV99Bis//K1xGl07fxyNxTPJpL55xk3kpWsPYEdx328NqFuyFUfyNLBfTAo1xshc
	 STkzJAwH8NX8+o5A3L4Sdun0Ts0RB4TM+x+irM1vrcRrwomoX5AeX9tmk+pibDfjRpj3b
	 rANrkB94C42PZ7aFwq+F8rqQYquKSd9yf5Ra/XU7UDxpXCAQl+l2Xn/THpyRdA7Gmkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SHm6MVys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029B3606A31D;
	Wed, 16 Dec 2026 15:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SHm6MVys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539D41F00936;
	Wed, 16 Dec 2026 15:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436648;
	bh=yk6jAQPCucEqjEG9w9yx2CNISCkyXefLeIFPC4DJEPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SHm6MVysKxx7r3N58UN4eHCOGfEyn0dK8G5BoYL/5vYzG81Pd5yMrwcSdu4WNkScU
	 HXjoEqwN0fVwtIOWwRjoFkrrmvEulrKYyoa+5iRVJa9d4FiUZhF/PbWzdWoBk0YRwA
	 Rq+dNCt4RABkllbCAfO+w3x6s50ZSuhFvm1BwkO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1112/1124] fuse: refuse kernel-internal files as passthrough backing files
Date: Wed, 16 Dec 2026 15:54:13 +0100
Message-ID: <20261216145410.723784526@linuxfoundation.org>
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
[ sashal: Moved the check into fuse_backing_open() because fuse_backing_open_file() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/backing.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -103,12 +103,16 @@ int fuse_backing_open(struct fuse_conn *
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


