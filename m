Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913743;
	b=JQ5ToK4ECdm6g49DfDqjF52oZkacPj83hOC7zaU0xEZw0gUqOf+JTUM4r3nu3UEIdrQD
	 NsEBB9hY6HfPgu88uV7M0t+sqLKNh1shsBP/qfTkJH0qeSGEaQkADpqvr3SfWHZ6JJCWT
	 7TsIRcjZAjJo8qoJ93cTzmYtDKGnYRpmry2uxELYbW02wra2g1vPgRkm6K/Legun2h6Gt
	 K7HI5jocUTtCUxINEepAqpz2c4ZrmSTOUazldFrorgoAjpUm7cqGJtkvats0GgkdeP6eJ
	 ulvFEXwKe0bepoTJvUMfH+gBpdnMykWXe+qMxqt7tsJkNCPs6RIqmjw46gbaNmI3s+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrSkODT9wFMiWrOToccp55QFofR5vzYSYMWsS55JtrI=;
	b=BLNdi/odYH7Xg2CegMPi85OiDDDLPBBxKrK4N0ptGS7ppQ8QVhRf1fT3wzdbnpolRgQi
	 fb/KnOCCs3FjTGqNe6waLfzwCO1sZzjWncvlr8z+hXTJjRUBzbb1TyiFNBqHY/ivcz7r9
	 tpE5A6pyjmFVq7lBVN3t8qT/b0nVJCl/wVOgsNDBXG3S8fPDm8PPXsjDo6KBwtnMTjOmm
	 RXxnmpQwbRvQm9v3Xh8QSCZ4qkmp1PjW1g5wbnTrZ3g07AdXdo+cYdQJhb+maVt59oGCS
	 i3FL3+H5cCgS8lHg/ef8QmQRX0KQ6FowMQF4SQ5A9MHBGzb8nWPuwZqEoNF2ghkLR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDhCG997;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB665606A31D;
	Thu, 10 Dec 2026 14:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDhCG997
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C05E1F00A04;
	Thu, 10 Dec 2026 14:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913743;
	bh=DrSkODT9wFMiWrOToccp55QFofR5vzYSYMWsS55JtrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rDhCG997iAeZkzygfa2xbIxlk8jgOG+bagbDF9Uw5j416rFbCxN9GShxbcmyHHWm6
	 72QMv+U9WMa9K7HEc7hasP9FRFPnUZSKUmsBehRiLCS633zP1bZStpo6lMW7dRHnK/
	 9gTA2pfBKz3QDOL07s3bkigwF1fISRePxr45bnWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Coddington <bcodding@redhat.com>,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 003/592] gfs2/ocfs2: set FOP_ASYNC_LOCK
Date: Thu, 10 Dec 2026 14:31:14 +0100
Message-ID: <20261210134032.365029096@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 2253ab99f2e978d94693d6f63c83aa5b5d4c7839 upstream.

Both GFS2 and OCFS2 use DLM locking, which will allow async lock requests.
Signal this support by setting FOP_ASYNC_LOCK.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/fc4163dbbf33c58e5a8b8ee8cb8c57e555f53ce5.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/gfs2/file.c  | 2 ++
 fs/ocfs2/file.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
index 0b5be4ad3a961..1b40ab2409139 100644
--- a/fs/gfs2/file.c
+++ b/fs/gfs2/file.c
@@ -1597,6 +1597,7 @@ const struct file_operations gfs2_file_fops = {
 	.splice_write	= gfs2_file_splice_write,
 	.setlease	= simple_nosetlease,
 	.fallocate	= gfs2_fallocate,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 const struct file_operations gfs2_dir_fops = {
@@ -1609,6 +1610,7 @@ const struct file_operations gfs2_dir_fops = {
 	.lock		= gfs2_lock,
 	.flock		= gfs2_flock,
 	.llseek		= default_llseek,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 #endif /* CONFIG_GFS2_FS_LOCKING_DLM */
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 451f0c5a53528..2bebb10a07540 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2852,6 +2852,7 @@ const struct file_operations ocfs2_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= ocfs2_fallocate,
 	.remap_file_range = ocfs2_remap_file_range,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 WRAP_DIR_ITER(ocfs2_readdir) // FIXME!
@@ -2868,6 +2869,7 @@ const struct file_operations ocfs2_dops = {
 #endif
 	.lock		= ocfs2_lock,
 	.flock		= ocfs2_flock,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 /*
-- 
2.53.0



