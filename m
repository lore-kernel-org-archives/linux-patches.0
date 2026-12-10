Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914775;
	b=rYy8RhNBoyI+VbcCkVE/xDm8XCTNCbx9tM5rotZkZ88F9grdO6ENbmpGS8ep9rx3loYO
	 A7ccpwultQFrvzONVB5vyHfq8r6fWmP99XM2o1ihQWyLuNA0amy00gSn2qDzsxpauzg7v
	 n7252gmblqot9XXi6q8zrD91+h0N+T1R3yr6/TMtKMZu2ufwUHOFgS0I64DDhRtDde9lt
	 cJJ1q4FdIgZn+Ro71tyfdzL4tLyAgeuQ1BmAfX3RCOZmPaOeakXFfkjwFltC9uF38Y3vr
	 v3MbIc8X2JRrbWjkdWiS93rMUp9odW32HxRhPeMiCC1WBU+0VFVYOEwybNkZLD6kdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+E28livKEl7SrD7CGI6+jbEvuZbS07n5yO38EJS/Os=;
	b=Uo6YpDleuwRczXWXRr9C2qLtDy7GgHrnUswkWslrv45DS0nd9taRjUi0Wf0Sz+9DN9o5
	 OTP2J/GkpEoPaRq/UihlVd7APjgEykFktfr4CFqSnxP8qfSE+7GVjmEYrVzFv6N2byFAr
	 LzgmoBykQv7lr38ltqW14cRx0tPEG5Sqx7x9lwJhE7RKsK2BO8Kxfiz82ZwkX+Eaj8p3B
	 FOhHcyx0Gl/iXdf8HHHAgpKximbE+R9yRnvTLxnWiIEQnRWMVmeNZZaaW6h6Atp/Zooz8
	 IcmCuXjkoAa1fs32s6sdvuR17Ghmx/hPMWvd3Pzbsrlmr6P9uV0rLwapoAjbTya8SIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kO7jGDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DA160A2614;
	Thu, 10 Dec 2026 14:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2kO7jGDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9A91F00A10;
	Thu, 10 Dec 2026 14:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914775;
	bh=c+E28livKEl7SrD7CGI6+jbEvuZbS07n5yO38EJS/Os=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2kO7jGDLnIDyz/9twbY9sHW4cqZgY9KFM/lMTNFdUZScw40Bby3NS3fVwnlbYebs/
	 VNikQNvr5u0sIKMhwE3b0IOHr9LyiVmXGXlVefenustQCQ2b+Uo95NPmmLNXNl6VNU
	 O/Nbz3G+FbMYGk66nU5dQo/u38KVmuhAIfMcZAO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 386/592] NFS: stamp after the servers ctime when truncating under delegated times
Date: Thu, 10 Dec 2026 14:37:37 +0100
Message-ID: <20261210134042.112404636@linuxfoundation.org>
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
[ sashal: Inlined the comparison from nfs_delegated_ctime_raise() at its only call site in nfs_setattr_update_inode(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/inode.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index a9c71ee97d50c..cf599a2dd7a3b 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -815,10 +815,14 @@ static int nfs_vmtruncate(struct inode * inode, loff_t offset)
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
@@ -842,8 +846,16 @@ void nfs_setattr_update_inode(struct inode *inode, struct iattr *attr,
 	spin_lock(&inode->i_lock);
 	NFS_I(inode)->attr_gencount = fattr->gencount;
 	if ((attr->ia_valid & ATTR_SIZE) != 0) {
-		if (!nfs_have_delegated_mtime(inode))
+		if (!nfs_have_delegated_mtime(inode)) {
 			nfs_set_cache_invalid(inode, NFS_INO_INVALID_MTIME);
+		} else {
+			struct timespec64 ctime = inode_get_ctime(inode);
+
+			/* Raise ctime so the delegated stamp follows the server's. */
+			if ((fattr->valid & NFS_ATTR_FATTR_CTIME) &&
+			    timespec64_compare(&fattr->ctime, &ctime) > 0)
+				inode_set_ctime_to_ts(inode, fattr->ctime);
+		}
 		nfs_set_cache_invalid(inode, NFS_INO_INVALID_BLOCKS);
 		nfs_inc_stats(inode, NFSIOS_SETATTRTRUNC);
 		nfs_vmtruncate(inode, attr->ia_size);
-- 
2.53.0



