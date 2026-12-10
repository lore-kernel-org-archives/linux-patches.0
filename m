Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911043;
	b=NtZwqSpbLWTPoSekzU7nDtipmtU3PH3pRzw39coZRXkGcXv8PjLgctJ1j2PqqMtNCjf4
	 CjYFkDncAT3k6TYn+EAZupa2d2UVjfxiAwhj5kaEdFoIiUy4uayIt3OSg5fv6v+lcedcq
	 JyenwGBHi7TpZoHTeitahTnpYLLUqMr1SI4ol/gU1C5NfDbVMYXoSqpRTGHm0RojEeNvc
	 pIxRY0nUZvIJC+WgE2xkZfMlHHuf3XqO+1S+Z7xdzvZM87uHYfLFSNpMKXap7xD31og89
	 6FpIf+YPqBYozGchOsnH8qDmk/JKzcooqNLrWgNrIdrPF8yifGs/kSp2dOj5+cTMbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzxeOug6/ZbFNdQKNXd20knpJthK/1WBcjDMtEmH/Co=;
	b=JuZBA8lZoosvvbnCK+5ISrYQEUKTHpvupG4wLlBaTsiibfknqLbcolRsj5BlnMAcdoRJ
	 sx3UmS/41Vzda60e5WMWwjnf9D0kTFeCER5+1+Z8CQvpEya/MaFMQCaoOSUC3xI+OIw8y
	 g7CQr/c51uZlDceKuG7HwdQq8f6gF2Y5uQaJgWNncdt4El9cxt8P8xoJ06F58TwTe4U6f
	 uWECiVPzQjruOAh+zjCHRu8jhuJFOjbA9emfnwk6goFn52eY7AGzLgOXsFf6F2wrOvZay
	 bo9zQn6bfnozF07PKHy37Lp6DPW8yn243zDfaxVLA578XwyGcuds4Ro9KVGvtIi/mLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kT08tb/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99878606A327;
	Thu, 10 Dec 2026 13:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kT08tb/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF57A1F00936;
	Thu, 10 Dec 2026 13:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911043;
	bh=bzxeOug6/ZbFNdQKNXd20knpJthK/1WBcjDMtEmH/Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kT08tb/lZPzsVtNbHKRS45GrmDYKkQZ8eYInU3rXBdGvem6kp6C/poTooPddvIMU+
	 s1e2KU8ZcvmavF7YKdXzunA8GuZeU0J/YH0P/KhQO2DbyU94D3MG6RzBGvA86TbpK6
	 dJ7VUit4j33wTFTY8nxkBGKuOs8LmKTBz2ly54po=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 288/509] vfs: fix file_getattr hint to request xflags
Date: Thu, 10 Dec 2026 14:37:15 +0100
Message-ID: <20261210134030.979775240@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index bfb00d256dd56..6e771b6eaa2c0 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -378,7 +378,7 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	struct path filepath __free(path_put) = {};
 	unsigned int lookup_flags = 0;
 	struct file_attr fattr;
-	struct file_kattr fa = { .flags_valid = true }; /* hint only */
+	struct file_kattr fa = { .fsx_valid = true }; /* hint only */
 	int error;
 
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
-- 
2.53.0



