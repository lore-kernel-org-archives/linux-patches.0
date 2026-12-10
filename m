Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913107;
	b=jWkcjkOSVUhpXq2S1Bi9b3/nrry9fE2PyMJBbwPT1Z+QHaVp7aTyoKBaYXbw/u0bwgd/
	 SZW2czMMMba50Ntu8h1UQjZ3qFTEB66t/TjdWLP6yTC9jOfruCDNAd/Tvsr2NlBDsPV6L
	 ogz2/TpXnwY1Ui18RSV7osOWBjR0RfdoSRPeFwc9C2ILilsKQlIRMES7TU7Eb2PQO4kb7
	 xa+3o8DvVKchS7jCvwwa7F/anlAFtxFzn1B2z7eo+aesQjtB4UmZgPmfXiCFHEnJKP9iT
	 7kY+lfr3lq70DlYTEAsHQ1kWkNOzUZDxdfhf8BoC7UhQumqH/xrySrzH+w9EvSsb7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOLhCCTyQmS22OAOcopBMVs7s+Qat2mlKIuDozhZ+Qw=;
	b=JNlAKBo6IOeJOmjziPMt80SO6MckulTnPD70RNuoSkIjwpeiA5S/yoU2lSulwm8rsUCw
	 0jK3IOKhG2UuAsgF3D79wZ+Y0zdW82wm51zHMg1Fy+LLQHlbQndrzjXDdDjQYxJkVp+NN
	 1fIbmp6o5tKnc09duKJPS5m23de4kwu8gRWWwZXB47mVvbjBnt8bMbkhpBWyRsmd26YE0
	 wJ69P4dG2TMyIDp0NNVvw4ezhXdh2u8zDTLNlDWdLAvbm63IWnpjjmMgN7UpRgTNOvdpw
	 o/W5StldEsLpGpLLGhR4ItKufDElmWqXy+OT73hjWPE/fAEjuZEHUTVAX2ELljuBK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8zr9mT0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4A3606A31A;
	Thu, 10 Dec 2026 14:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8zr9mT0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81711F00A11;
	Thu, 10 Dec 2026 14:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913107;
	bh=HOLhCCTyQmS22OAOcopBMVs7s+Qat2mlKIuDozhZ+Qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8zr9mT0RPILhg97uqegAFHWQAPR62T7IiMvv48gn9vBhbmXGohLO0+Dnd9J9DQQZ
	 Vb0CyZTtA83FCkrgaHB+xQ8RECCbrc352S6kiaBPVzauS0wNBwGSV++NulafN3tllp
	 FzGozZp+/fU/LmakUya+v4byUcUJCduOH5jvKhhw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 358/588] NFS: stamp after the servers ctime when truncating under delegated times
Date: Thu, 10 Dec 2026 14:37:10 +0100
Message-ID: <20261210134041.157233399@linuxfoundation.org>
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

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit f13110f9cfb95a09d286eee561adc96c6a02664f ]

A size-changing SETATTR always has the server stamp c/mtime
(__nfsd_setattr(), per RFC 5661 section 18.30.4). With delegated
timestamps the client discards the reply's ctime and stamps its own in
nfs_vmtruncate(), clamped only against its cached ctime. A coarse client
stamp can still land before the server's, which then won't move ctime
back when the holder returns its times, so ctime changes after
DELEGRETURN.

- Raise the cached ctime to the reply's before nfs_vmtruncate() stamps,
  so the delegated stamp lands after the server's.
- Stamp before nfs_vmtruncate() drops i_lock for truncate_pagecache(),
  not after. A delegation return starting in that window made the stamp
  a no-op, and DELEGRETURN sent the pre-truncate mtime, which the server
  could apply over its own truncate stamp.

Fixes: e12912d94137 ("NFSv4: Add support for delegated atime and mtime attributes")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/inode.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 542ae1b70a533..a34e6d869f2a5 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -659,6 +659,21 @@ static struct timespec64 nfs_delegated_stamp(struct inode *inode)
 	return now;
 }
 
+/*
+ * The server stamped c/mtime itself (e.g. for a size change). Raise the
+ * cached ctime to the server's so that the next delegated stamp lands
+ * after it.
+ */
+static void nfs_delegated_ctime_raise(struct inode *inode,
+				      const struct nfs_fattr *fattr)
+{
+	struct timespec64 ctime = inode_get_ctime(inode);
+
+	if ((fattr->valid & NFS_ATTR_FATTR_CTIME) &&
+	    timespec64_compare(&fattr->ctime, &ctime) > 0)
+		inode_set_ctime_to_ts(inode, fattr->ctime);
+}
+
 static void nfs_set_timestamps_to_ts(struct inode *inode, struct iattr *attr)
 {
 	unsigned int cache_flags = 0;
@@ -831,10 +846,14 @@ static int nfs_vmtruncate(struct inode * inode, loff_t offset)
 		nfs_ooo_clear(NFS_I(inode));
 	}
 	NFS_I(inode)->cache_validity &= ~NFS_INO_INVALID_SIZE;
+	/*
+	 * Stamp in the same i_lock section that checked the delegation and
+	 * raised ctime, before a delegation return can start.
+	 */
+	nfs_update_delegated_mtime_locked(inode);
 
 	spin_unlock(&inode->i_lock);
 	truncate_pagecache(inode, offset);
-	nfs_update_delegated_mtime_locked(inode);
 	spin_lock(&inode->i_lock);
 out:
 	return err;
@@ -860,6 +879,8 @@ void nfs_setattr_update_inode(struct inode *inode, struct iattr *attr,
 	if ((attr->ia_valid & ATTR_SIZE) != 0) {
 		if (!nfs_have_delegated_mtime(inode))
 			nfs_set_cache_invalid(inode, NFS_INO_INVALID_MTIME);
+		else
+			nfs_delegated_ctime_raise(inode, fattr);
 		nfs_set_cache_invalid(inode, NFS_INO_INVALID_BLOCKS);
 		nfs_inc_stats(inode, NFSIOS_SETATTRTRUNC);
 		nfs_vmtruncate(inode, attr->ia_size);
-- 
2.53.0



