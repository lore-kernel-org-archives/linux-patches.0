Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440221;
	b=Z2btg3+atJQtX6aZoK6I6jXrsx2Mx5lNxZZ0Hu9PenUlhF03EUHkBtXuhDNcW3EOvQRt
	 ID0z73xQOt1HLdwQupuRPLbZtGno7z4TRk6AhA4QQholWjLhzJbPwbnL3WuRfS2crs9lX
	 CCJ+G3meUFgxhkPPW7AFNLronNoMuZMS9XCmAaNrW4lNq5avP0UcSU79U4kWMIBCuiTyp
	 +DguWDP5w+SCF2hLXicm6dFYG+qv6gMBq8aloIsKh4Iys6tVXr4OrFonYmNJ94mOK/C3U
	 +QKekr38fZ+M4h4zeKhQi45TQkE1RYAU8NRPP7k6vlcHRVUJqoZqlO3/X7ioyhMzBbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NhH7t2Z61MUxeSH95mPnU4l0M3R0Do1acf3p8gucxHA=;
	b=ryZus07pO4myYV9y3RAUdZQQcNiwvfCvxCY/hrPLkygkVgxVIqyd647zYtHHIhSj7Ew/
	 nLwqGay3o+BKw7WeiVvvUDKXpL4hQQj9EtTMsO9SsGFXl75e2tmBYw0N08UbL/D/mGC9f
	 chmFKJ2AxJr+UpRXT7HBr7vjfLXEsz/OHd2Fm081cL6hXmkS+ND88aSdJ325zlvEMgWQN
	 MCTTKeJ0q9fedWgezX5sxwCgs9OPfOZuYN8vBJs4SifapQjwHzZ4rC0+x0bakWR0Zw+Xa
	 pEC2rRS9vzXDSbv0iyD9TK6iFvFDHbcLp8bzOLqy3DjuebkC04lPy+ZsiVfUgTMzftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gq7gxwmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294F760A2639;
	Wed, 16 Dec 2026 16:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gq7gxwmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991131F00936;
	Wed, 16 Dec 2026 16:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440221;
	bh=NhH7t2Z61MUxeSH95mPnU4l0M3R0Do1acf3p8gucxHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gq7gxwmYzSkGfs0cN9a6Fdg0XdIRLByAa71/7thgZic20p8FUswoSQppXTnp1MQIw
	 XlGujZK5bmOIsNfVRcLYBGa9bPCFQNbX8+yVvRTmsMFYkcPpehD5mzfwnbCN9qmF/8
	 D1mhGpookaCRp6uOj7zG9OyEdseEQsI1dkMKjRMY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com,
	Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 976/986] lsm: dont call d_path() when current->fs is NULL
Date: Wed, 16 Dec 2026 15:53:55 +0100
Message-ID: <20261216145352.391969977@linuxfoundation.org>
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

From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>

[ Upstream commit cd045136b894113ca6e2a828738ba7c9a018723e ]

When the last reference to a file is put from exit_task_work(), the task
has already run exit_fs(), so current->fs is NULL.

syzbot reported:

Call trace:
 get_fs_root_rcu fs/d_path.c:244 [inline]
 d_path+0x224/0x4dc fs/d_path.c:287
 audit_log_d_path+0xdc/0x19c kernel/audit.c:2221
 audit_log_lsm_data+0xe0/0x12d0 security/lsm_audit.c:199
 dump_common_audit_data security/lsm_audit.c:421 [inline]
...
 security_file_open+0xec/0x258 security/security.c:2739
 do_dentry_open+0x2a8/0xfbc fs/open.c:973
 vfs_open+0x44/0x2dc fs/open.c:1101
 dentry_open+0x74/0xc0 fs/open.c:1124
...
 security_file_release+0x84/0x148 security/security.c:2424
 __fput+0x2c4/0x74c fs/file_table.c:506
 ____fput+0x20/0x30 fs/file_table.c:541
 task_work_run+0x1cc/0x25c kernel/task_work.c:233
 exit_task_work include/linux/task_work.h:40 [inline]
 do_exit+0x58c/0x1a74 kernel/exit.c:986

d_path() renders a path relative to current->fs->root.  After exit_fs()
there is no such root, and no substitute root is meaningful: the
record's pid/comm describe a task that can no longer name the file, and
the file may have been opened by a different task entirely.  Falling
back to another root would produce a well-formed but misleading path,
so report the field as path=?

Handle this in audit_log_lsm_data(), where the meaning of the field is
known, for LSM_AUDIT_DATA_PATH (Smack file_open), LSM_AUDIT_DATA_FILE
(SELinux file_open), LSM_AUDIT_DATA_IOCTL_OP and the AF_UNIX path in
LSM_AUDIT_DATA_NET.

Cc: stable@vger.kernel.org
Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Reported-by: syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=975ace299d6ba2eb1cea
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Inlined the current->fs checks at all four call sites instead of adding two helper functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/lsm_audit.c |   20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -196,7 +196,10 @@ void audit_log_lsm_data(struct audit_buf
 	case LSM_AUDIT_DATA_PATH: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = d_backing_inode(a->u.path.dentry);
 		if (inode) {
@@ -209,7 +212,10 @@ void audit_log_lsm_data(struct audit_buf
 	case LSM_AUDIT_DATA_FILE: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = file_inode(a->u.file);
 		if (inode) {
@@ -222,7 +228,10 @@ void audit_log_lsm_data(struct audit_buf
 	case LSM_AUDIT_DATA_IOCTL_OP: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.op->path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.op->path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = a->u.op->path.dentry->d_inode;
 		if (inode) {
@@ -321,7 +330,10 @@ void audit_log_lsm_data(struct audit_buf
 				if (!addr)
 					break;
 				if (u->path.dentry) {
-					audit_log_d_path(ab, " path=", &u->path);
+					if (current->fs)
+						audit_log_d_path(ab, " path=", &u->path);
+					else
+						audit_log_format(ab, " path=?");
 					break;
 				}
 				len = addr->len-sizeof(short);


