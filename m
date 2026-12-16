Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443188;
	b=jTHxV/vENFSj16nk8pMS5ZCBaYpL5d8JCtlmJTs/WsOT3NsRB0WO5qLtyJkGsG3Hpdru
	 RYoi9pFc8zVmWmVHyWuHd909R7wk593mCWKlGKcu3ugKCnQWB648Mpmnic6V2PaKK17Jo
	 F3b5goecz5o+ysBmEK1NnhwYpb12D8C1+bhpTwJMJWQZ19zXZUtYkUMRCdAFK3z2rjSC8
	 vZfANetxIyU6c2lad/bUDEVL2M4LXac2svS/jd8c9wfA6Buza0UhLMKzSgan2tmAyKh26
	 TO7IUxt6H92MJP7pWkJalkCNE1vHxwZfH3h9ch7A+6bWuoheDbo6/JvNC70Gdp2CH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=enWpXRIo5vRChLXLlXvqDNbo/hNBvOZ0iYsJkxMdNlI=;
	b=enFCx47AUFIqtONdKC3Aw93cRZHFzVIs4CxEIu9o6r2V/qMCQbla+kbNKWClkTEVcZja
	 C29Y14tnAXqpn+8aMt8Pq7gQU7Pfs8/Jk8Jea6dJehTLxbQDipSGoDwj/2ylgl6JWzcaK
	 QcDpbLQRamLG5mZ9dlZGCXMMCKs5K7vapFo8XEfOmqmY/w8NRPorM4OarfhVzim9VUvf9
	 Lqdlg+fNogP2J5DUrLPQ41/eBGB50hfw2wmUsaBYdAA5ikOMRt994xY1FdMQHYjyC8OZF
	 ujQpsHVOVvjQ4JgpGMNNXolEAjosNmKqcQhCfmF7Ps8euiewF1zQnfbWoySDP5HnSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDJt5KDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580A1606A31D;
	Wed, 16 Dec 2026 17:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDJt5KDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FDA1F00936;
	Wed, 16 Dec 2026 17:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443188;
	bh=enWpXRIo5vRChLXLlXvqDNbo/hNBvOZ0iYsJkxMdNlI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDJt5KDG2YjIjYDFLWSZk41ZbpvoPp/GvnChnJjEVpdpcSp+bxzwCdqIbPfj0fUMD
	 mB/cY1a25o8Q1zD4A/t/1vybhVsZbiLrR1YepToUgaM8+fyiydJY8e6HWoqng4QXPM
	 TS28C8N6e/VlaArHa1tV8VAwjABx3nN54JBoLf3Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 280/631] ext4: propagate errors from fast commit create replay
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-ID: <20261216145301.542452840@linuxfoundation.org>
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

From: lty <781735889@qq.com>

commit 489b444770b16cfdde86e10c05766da976a57928 upstream.

During fast-commit replay, ext4_fc_replay_create() can fail while
looking up the parent directory, initializing a new directory, or
dirtying the replayed inode.  The parent lookup error jumps to the
cleanup path while ret is still zero.  Errors from ext4_init_new_dir()
are explicitly converted to zero, and the return value from
ext4_mark_inode_dirty() is ignored.

Consequently, replay can report success and mount the filesystem even
though the directory creation was not completely replayed.  A failed
parent lookup, for example, leaves an unconnected directory inode.

Propagate these errors so journal recovery aborts rather than completing
with inconsistent metadata.

Tested with QEMU fast-commit directory replay and injected failures in
the parent lookup, directory initialization, and inode dirtying paths.
Before the change, recovery completed and e2fsck reported an unconnected
directory inode or inconsistent inode metadata.  With the change, JBD2
reports recovery failure and the mount fails in all three cases.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: lty <781735889@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_46A95D4281B70962D6EC1D523A85C448DC09@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1683,12 +1683,12 @@ static int ext4_fc_replay_create(struct
 		dir = ext4_iget(sb, darg.parent_ino, EXT4_IGET_NORMAL);
 		if (IS_ERR(dir)) {
 			ext4_debug("Dir %d not found.", darg.ino);
+			ret = PTR_ERR(dir);
 			goto out;
 		}
 		ret = ext4_init_new_dir(NULL, dir, inode);
 		iput(dir);
 		if (ret) {
-			ret = 0;
 			goto out;
 		}
 	}
@@ -1696,7 +1696,7 @@ static int ext4_fc_replay_create(struct
 	if (ret)
 		goto out;
 	set_nlink(inode, 1);
-	ext4_mark_inode_dirty(NULL, inode);
+	ret = ext4_mark_inode_dirty(NULL, inode);
 out:
 	iput(inode);
 	return ret;


