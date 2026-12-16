Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442455;
	b=BUqpVxMI3o+75YAUexbUL+80N8/uZBhebFKAkA5rSCApRgwESrONcED2T97IDpXap/93
	 60u5JGj8I0Q/MdkuFHHQ/01dKqjsJ9LSNV+m7T3NWRCBmWca3tNEYa+S0l9ByFkpX53ms
	 K8N04ZHLRb9VzQdSltlaoNvGTi+gk/YID7ZO0NgLuXFJI9QLshUlzQD4SjesD489nIE2d
	 HlIBRrLBSNxeHK0p7lP+5kWXDtOFG22O7N0B4bKeh8+TmPvzr4G8w/yIuBgjY8ocQhPEr
	 YsIvBjwRPTECOoDUoW3y9ullv4DQFQf5pbTUgKi46q9c1+FYS43dOlwiEKQOmlLq1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSOhJV8JtycxWRkH6K0qcGCQLgAPtBtXZ4sL7nZ6vRg=;
	b=obUXVaQpQGaemCKaDZFmTcLTweo9hFsRzMAHURGyILxynZwd0CI0HD082uOd0C0dj0Zs
	 dORl3UDf8px1PIn+cnw9zQ8zXtpG6lqSJVt1yZN4HwgNfc2QnX5AsAy9od14p6HPUcOv5
	 eluHNeGJRyfcF7D3rU7osCcNqkEZXMv8TSahXx0nJGZNL4VKYMwFN/9+jpf3HVhuqkqxp
	 QLC72myDH+1PH1nQva05cJO6BAPR/BAin1yZSgeOj8gjYvd+rmNCCSOH49dkEwuAXmOc0
	 ZuzAM+cQyiEdgju0vNgF5FVW6Hu8QnuN95kn6OfS7bp3ViINKSSzFkUFMVvR/9S1cHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dqSu+U6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544E9606A322;
	Wed, 16 Dec 2026 17:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dqSu+U6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D111F00936;
	Wed, 16 Dec 2026 17:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442455;
	bh=VSOhJV8JtycxWRkH6K0qcGCQLgAPtBtXZ4sL7nZ6vRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dqSu+U6VEhnrdJbSij+GCL06YaTho3tOiSKskhX2CRGicprv+SW5E7bUxnFO8NfAK
	 gNXhI0WypxUvBeW8f2nrgDqtLFlnYjwfegbcClSPqiX7s4ZM+6YXum0Pjt8dwc7mTI
	 2UH5wnc376ruHgS2q/3esQV+1ugKeI4KHDcF7wJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Syms <mark.syms@citrix.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 043/631] smb: client: dont truncate the file when punching a hole
Date: Wed, 16 Dec 2026 15:43:39 +0100
Message-ID: <20261216145255.127767503@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mark Syms <mark.syms@citrix.com>

After the hole is zeroed, smb3_punch_hole() moves the server's EOF out to
cover dirty data whose size update the local hole punch dropped, and
decides whether to from the netfs remote_i_size. In 6.6, cifs tracks the
server's EOF in cifsi->server_eof and never initialises or maintains
remote_i_size; only this function writes it. So the "extension" sets the
EOF from a meaningless value, and for a file larger than the hole's end
it truncates the file there:

	truncate -s 64M f; fallocate -p -o 1M -l 512k f	-> 1572864 bytes

qemu passes guest discards through as punch holes, so a guest's first
discard cuts its image short and every block allocated above the hole is
lost.

The extension has nothing left to protect: commit 216e46958605
("smb/client: flush dirty data before punching a hole") writes the dirty
data in the range back before the page cache is dropped, so any size
change it carries reaches the server first, and dirty data beyond the
hole is left for writeback to extend the file as usual. Remove it.

Only 6.6.y needs this. The extension came with the 6.6.49 backport of
commit 416871f4fb84 ("cifs: Fix FALLOC_FL_PUNCH_HOLE support"), which
upstream builds on commit 966cc171c8be ("cifs: Share server EOF pos with
netfslib"). That commit made remote_i_size the maintained server EOF, so
mainline is correct. It was never taken into 6.6.y.

Fixes: 288d398df80c ("cifs: Fix FALLOC_FL_PUNCH_HOLE support")
Assisted-by: Claude:claude-opus-5-5 checkpatch
Signed-off-by: Mark Syms <mark.syms@citrix.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2ops.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 186c7035f2349..7eaaae0e21a97 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -3363,7 +3363,6 @@ static long smb3_punch_hole(struct file *file, struct cifs_tcon *tcon,
 	struct inode *inode = file_inode(file);
 	struct cifsFileInfo *cfile = file->private_data;
 	struct file_zero_data_information fsctl_buf;
-	unsigned long long end = offset + len, i_size, remote_i_size;
 	long rc;
 	unsigned int xid;
 	__u8 set_sparse = 1;
@@ -3406,25 +3405,6 @@ static long smb3_punch_hole(struct file *file, struct cifs_tcon *tcon,
 			sizeof(struct file_zero_data_information),
 			CIFSMaxBufSize, NULL, NULL);
 
-	if (rc)
-		goto unlock;
-
-	/* If there's dirty data in the buffer that would extend the EOF if it
-	 * were written, then we need to move the EOF marker over to the lower
-	 * of the high end of the hole and the proposed EOF.  The problem is
-	 * that we locally hole-punch the tail of the dirty data, the proposed
-	 * EOF update will end up in the wrong place.
-	 */
-	i_size = i_size_read(inode);
-	remote_i_size = netfs_inode(inode)->remote_i_size;
-	if (end > remote_i_size && i_size > remote_i_size) {
-		unsigned long long extend_to = umin(end, i_size);
-		rc = SMB2_set_eof(xid, tcon, cfile->fid.persistent_fid,
-				  cfile->fid.volatile_fid, cfile->pid, extend_to);
-		if (rc >= 0)
-			netfs_inode(inode)->remote_i_size = extend_to;
-	}
-
 unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
 out:
-- 
2.53.0



