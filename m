Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444167;
	b=bA9Zdh9GeOXFnIXAoDDgvvwBAd8yTrt3XQ9kDYLnkLBP2twytLsEY7xpwRZw1oFUjnBo
	 iVbR937++Xhbov3c6+IYCylmela+c14c/wruK8q/1hIEC6BLcQHOVHkTnBJZ1kqvRzvC6
	 ncMufjMgMaLxKcFn47vV2yHnkcmbKemJK1CByVfe1+U9wb7IHH5BZ9jqIS6zR69e43e9k
	 gUG4zhX+4Scrv+ixG+njC89XRcZXibIxOrCkfrrmkp8V1hKUaztngaojbwCQuzO5Bac/I
	 T7IxXM4qmII2l3WBiErr6YjlgRGLu5mo7ANZDcZ3Y8iYeWxg3+Zp0inJTb/yVjdLC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5pSACmQXxeHQUIAxflEHgMJaJGfnyQTT89deiZyPs2Q=;
	b=H1A/ZXjJtwmb9NxzQeAHfyMZ/J5CCgN+p2vvegkM539pwaP3g18YB8txim5MgZB8rGIW
	 ZkwTKjniaSkpW40UdbzUtxmxFRgAf/iu5B+WbmzC470xTT0o6aIMuWIVfuJ3E00hfQ/k7
	 75KjLyyidNjYh+DUq5JgWePVvwiFrAldtQf7P5TErrsoih6QLOCh0nTPOVLPMQG6g9cHW
	 AyCfTtdFGkMOiakxtK1ehsO2zA1baLZFdV/nrlRDNc/tMEtTgk3bUrKkADri7NTVBMX00
	 sPSBwQ16tvK7urVbvfdZFcFB7cv/b4aHGTYZK9Tn2XAr54IpTD9ZWN/OAnBZpcRwm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jkw+0YB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D75B606A31D;
	Wed, 16 Dec 2026 18:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jkw+0YB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8343A1F00936;
	Wed, 16 Dec 2026 18:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444167;
	bh=5pSACmQXxeHQUIAxflEHgMJaJGfnyQTT89deiZyPs2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jkw+0YB5tWwFQMl8ieZDDxXq0D6LTNhYN3LEpDrTkAsJbQwitX0sCo6u8Ez6EX+2z
	 luVEgMhEZ2zSuKsbda7XBnvVgeMxcFUYmKyRlA6nlXykSuk9ZlsNvzR+GrWYlX+Yuo
	 xeesmlkIi0ALI0e3Kb3yBPuX0aZ5S1j2jzmYG0pA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 017/540] lsm: put the copy up creds when an LSM hook fails
Date: Wed, 16 Dec 2026 15:44:34 +0100
Message-ID: <20261216145246.690756786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 1868b4bac64325bf0059bd141d0185c0de5469c7 ]

security_inode_copy_up() leaks a struct cred when one LSM allocates new
creds for an overlayfs copy up and a later LSM then denies the copy up.
One such pair is SELinux and a BPF LSM program that denies
inode_copy_up. Enabling both LSMs and loading the program requires
root. After that, each denied copy up leaks one struct cred, no matter
which user triggers it.

The hook calls each enabled LSM in turn. SELinux or Smack allocates the
creds and returns them through a pointer argument of the hook. A later
LSM can still return an error, and the hook then returns that error with
the creds still allocated. Its kernel-doc does not say that the caller
owns them on error, and the only caller, overlayfs, does not put them.

Reproduced with SELinux and such a BPF LSM program: 36000 failed opens
and chmods by an unprivileged user on an overlayfs mount left 36000
struct cred objects allocated, which kmemleak reported.

Fix this by putting the creds in security_inode_copy_up() when the hook
fails, so the caller gets either creds that it owns or none.

Cc: stable@vger.kernel.org
Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook for unioned files")
Signed-off-by: Chris Mason <mason@kernel.org>
[amir: put the creds in security_inode_copy_up() instead of in overlayfs]
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Retained the explicit 0 default return value required by call_int_hook() in security_inode_copy_up(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/security.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/security/security.c b/security/security.c
index 86c7659fc203b..388d6b802b963 100644
--- a/security/security.c
+++ b/security/security.c
@@ -1498,9 +1498,29 @@ void security_inode_getsecid(struct inode *inode, u32 *secid)
 	call_void_hook(inode_getsecid, inode, secid);
 }
 
+/**
+ * security_inode_copy_up() - Create new creds for an overlayfs copy-up op
+ * @src: union dentry of copy-up file
+ * @new: newly created creds, must point to NULL on entry
+ *
+ * A file is about to be copied up from lower layer to upper layer of overlay
+ * filesystem. Security module can prepare a set of new creds and modify as
+ * need be and return new creds. Caller will switch to new creds temporarily to
+ * create new file and release newly allocated creds.
+ *
+ * Return: Returns 0 on success or a negative error code on error, in which
+ *         case @new is left pointing to NULL.
+ */
 int security_inode_copy_up(struct dentry *src, struct cred **new)
 {
-	return call_int_hook(inode_copy_up, 0, src, new);
+	int rc = call_int_hook(inode_copy_up, 0, src, new);
+
+	/* An earlier LSM may have prepared creds before a later one failed */
+	if (unlikely(rc < 0) && *new) {
+		put_cred(*new);
+		*new = NULL;
+	}
+	return rc;
 }
 EXPORT_SYMBOL(security_inode_copy_up);
 
-- 
2.53.0



