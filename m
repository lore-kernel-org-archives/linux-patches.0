Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917469;
	b=qg3xQHQc7YPJG3jmf5Mx4640M1K6acSkkGzXXS+Lpnjei7NbpJbJ/xdEEsoD/2uchPLZ
	 SnEzd0vSnibLY5GJ2mIovT90jyZ26wSSUiC2oGSjrC4oZJ5qpzkzyTA96kmzvE3PChtGZ
	 0oM0dOVTItF8qVqLdsZETsCQI//97sxB+HlQcueycwl+Z0p8GBDkKlLF/YMJ1rajfApt/
	 73MjwFeB7ACWwCf53tQ0NG76PakKsV0UiF5ZNWiUVoFrL+e3C9H8hQoAwZUUV1YHzTjkY
	 as0LQuPbrKUCtqjwsoZmbRtC2kxlXcpLB/AIyn5UcGgUr14IqqX96VMSAq5RfUQhFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0v3r2b6+9QzarWaSnUNzYR1+xTiCmdFB/MpNX77MIM=;
	b=TDkUsn+klvpUfS9hfCTmDZVtedwSzvGkJwOHd37aMJKaHnvEfpfdWUO3Jz2txtU3CGk0
	 aWJRADobWSyp9XTwZ6lq2u6jTVGmfQyVA71jcnp/2IdJrKJArFF1wwGVoC4TiGGqoE8qk
	 Z2TeJGKNeCLVbhoSTlgE8PRwvcwXsVu648Jpxk23qQFH8mRPStn2O0CiUGsJgVWNsiPQs
	 DvQV5DHcN8MJltkEqEGjXhcQ0YtWaJRFqOcKbRktL48qLfSeS9sdGO00gvsr99LLXoNzq
	 Mbln+aX9RcEwHPpntgCCNkI/7jmoit8clEFsqdQCKRejKp8A6oDgqshtUVSHBBjSGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HlQ7puAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9EE606A31A;
	Thu, 10 Dec 2026 15:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HlQ7puAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350471F0092B;
	Thu, 10 Dec 2026 15:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917469;
	bh=p0v3r2b6+9QzarWaSnUNzYR1+xTiCmdFB/MpNX77MIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HlQ7puAM99GKdZ0p9+NodzovKqP2JSX7AzF99BQS+jix7ZtqY11EWgmwsfnrdTMzF
	 EFmfaokocPx7VIenPDuwb7X2OwDkME6u1WR2ULWLgXaKzAkQG5yJCVvnOR9EY3pO5e
	 QnmSEVTTj/7D/Z6Z0Ow0UV1Gmi6d8MqQ3uWOb598=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 242/443] fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()
Date: Thu, 10 Dec 2026 14:37:25 +0100
Message-ID: <20261210134026.560632732@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

[ Upstream commit 7a5783cfac71b3c12e7fb1c2894dd4538d57d513 ]

In default_llseek(), the range checks for SEEK_DATA and SEEK_HOLE compare
the signed loff_t offset directly against inode->i_size:

	if (offset >= inode->i_size) {
		retval = -ENXIO;
		goto out;
	}

When a negative offset is supplied to SEEK_HOLE (e.g. lseek(fd, -10,
SEEK_HOLE) on a sysctl file in /proc/sys), the signed comparison evaluates
to false and execution proceeds to:

	offset = inode->i_size;

This overwrites the negative offset with a non-negative value before the
final `if (offset >= 0 || unsigned_offsets(file))` check, causing
default_llseek() to update file->f_pos and return inode->i_size instead of
failing with -ENXIO. Similarly, for SEEK_DATA on a file with
FOP_UNSIGNED_OFFSET, a negative offset bypasses the range check and
succeeds via unsigned_offsets(file).

Read the inode size once via i_size_read(inode) after acquiring the inode
lock and compare (unsigned long long)offset >= eof for both SEEK_DATA and
SEEK_HOLE, matching must_set_pos().

Fixes: 982d816581ee ("fs: add SEEK_HOLE and SEEK_DATA flags")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Link: https://patch.msgid.link/20261101060049.81441-2-sidchintamaneni@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Kept the older inode_lock() call instead of upstream's inode_lock_killable() with its return-value check, since this tree lacks that conversion; the eof logic is otherwise identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/read_write.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index e0f5debf89f50..977322e62dc2f 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -231,11 +231,13 @@ loff_t default_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *inode = file_inode(file);
 	loff_t retval;
+	loff_t eof;
 
 	inode_lock(inode);
+	eof = i_size_read(inode);
 	switch (whence) {
 		case SEEK_END:
-			offset += i_size_read(inode);
+			offset += eof;
 			break;
 		case SEEK_CUR:
 			if (offset == 0) {
@@ -250,7 +252,7 @@ loff_t default_llseek(struct file *file, loff_t offset, int whence)
 			 * long as offset isn't at the end of the file then the
 			 * offset is data.
 			 */
-			if (offset >= inode->i_size) {
+			if ((unsigned long long)offset >= eof) {
 				retval = -ENXIO;
 				goto out;
 			}
@@ -261,11 +263,11 @@ loff_t default_llseek(struct file *file, loff_t offset, int whence)
 			 * as long as offset isn't i_size or larger, return
 			 * i_size.
 			 */
-			if (offset >= inode->i_size) {
+			if ((unsigned long long)offset >= eof) {
 				retval = -ENXIO;
 				goto out;
 			}
-			offset = inode->i_size;
+			offset = eof;
 			break;
 	}
 	retval = -EINVAL;
-- 
2.53.0



