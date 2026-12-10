Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912279;
	b=lCBXpquQNYx/rtkiQek1CAF3vFn+p0zgtUcp1xnFwOLpJ5SWqD0UL94SOqXazgQ1S0Cf
	 LPW1rpMHYJ4uRYsma0Nr4NZ0NfNgQR0aUGM38txvNulWFDQQDiD9fPRvj1U9sP78EESic
	 H51s7v2XlDvD33rgDii9npZmXwphWpnFKJOZwv/h28VJLl5yN5VgDlsc4fFuQMGVqnhGk
	 07By6Z/ICZRquJnXoYdihrUlV3wV1tMF9dm0aSxBw/Ja8r4N1C8uZ+Ew29qVJZzVGENAV
	 d/UmU/3vZ4X7hXDBYuFpWNGHrNc6p7VcEnS2yq98KZJ7YTbNJwB8nCGGDMVIIZS73xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R3y1Nv8G3gwyVebo9FjF/40SAjhZikAvlNlMGdsPCyw=;
	b=C0oBPXyAidI9tzURKnHk+griLIb2KV0aGS2+F+kTRQD8QOJXNBpR3+9KnsPVMVnFNgv/
	 5aSubfZs7FVTCHYs1x7apciEjITxZftCO389qdtJyeMuvEVv+5PkDfQKLL6gTCWapwSZp
	 EiuEXxowwOOowZ5AU5ngrP9jBL+RYP3Kyybp0QB8KTxTkK6sJw5OHReuCYxEvdZwNq8i5
	 Cv6iPws2fQUmYsbIqq2r/yFVxrOLgkNqBOk3arUEZTj7OtM2AVHaFNtTpGRGQ5HJlrpk4
	 VduhrdnVkczb5/0DIDJsjFrYiT/uDu01+z8uaTenARY/8XGQuFyP8jKcQY8Kts+s4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYZFd5eu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A49606A31D;
	Thu, 10 Dec 2026 14:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYZFd5eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889701F0092B;
	Thu, 10 Dec 2026 14:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912279;
	bh=R3y1Nv8G3gwyVebo9FjF/40SAjhZikAvlNlMGdsPCyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UYZFd5euqh9DfKu9PKRkz4+3+FLT1XE0LPnAJV5Hpu3Rq/iHE3J7SD8kSOicPls+l
	 sz8dNKH8qEB58FBplnplxa2zF9gPMkxdgwfmOHht8S4s7hMOSvYw1u0b3rDvR051ni
	 y2+XQciYG03i9zZO32QcoxI7Rcqx6Hn5qvxyPDVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 257/588] vfs: fix file_getattr hint to request xflags
Date: Thu, 10 Dec 2026 14:35:29 +0100
Message-ID: <20261210134038.697443135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: koraynilay <koray.fra@gmail.com>

[ Upstream commit 35258949f900d8719f7d11683bc4fd7edeb1f815 ]

When using a FUSE mount over an underlying filesystem that supports
xflags, querying them from userspace with file_getattr() strips them
because file_getattr sets flags_valid = true so FUSE uses
FS_IOC_GETFLAGS instead of FS_IOC_FSGETXATTR.

Fix it by setting fsx_valid = true instead.

Output when using a simple FUSE mount that simply forwards the ioctls to
the underlying fs:

before the fix:

  /xfs/file: FS_IOC_FSGETXATTR: ret=0, projid=69
  /xfs/file: file_getattr:      ret=0, projid=0
  /ext4/file: FS_IOC_FSGETXATTR: ret=0, projid=42
  /ext4/file: file_getattr:      ret=0, projid=0

after the fix:

  /xfs/file: FS_IOC_FSGETXATTR: ret=0, projid=69
  /xfs/file: file_getattr:      ret=0, projid=69
  /ext4/file: FS_IOC_FSGETXATTR: ret=0, projid=42
  /ext4/file: file_getattr:      ret=0, projid=42

Fixes: cb184dd19154 ("fs: init flags_valid before calling vfs_fileattr_get")
Signed-off-by: koraynilay <koray.fra@gmail.com>
Link: https://patch.msgid.link/20261124150108.189282-1-koray.fra@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/file_attr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 9d3e177ad7d1d..f5d729d606fb9 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -379,7 +379,7 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	struct filename *name __free(putname) = NULL;
 	unsigned int lookup_flags = 0;
 	struct file_attr fattr;
-	struct file_kattr fa = { .flags_valid = true }; /* hint only */
+	struct file_kattr fa = { .fsx_valid = true }; /* hint only */
 	int error;
 
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
-- 
2.53.0



