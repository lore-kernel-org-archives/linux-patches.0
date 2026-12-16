Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442374;
	b=Whe3n75RrtK/sju6D4ahua61nwcy+Dx+Q942hRsl8HhMonuUc6vYRjNZGv2bdl5mAZAv
	 ot2S0VCpmacXF/OG1WYNmD0AXvK+kJR91ciqMwJt6Qt/1kL3M9sxrgs4CrCYCfWFDs1z8
	 hqNxiP5/SjZmXm0vyT94WG51ZYqt5VjcO/bQLuupyShxots+tm3fzso7gOgdq0vwt3Uso
	 +hnP8ime0YAsRU0IAtwrYJLL54yuYFdOztXVu1V/uitG6YVQAFMXnOVvegDRKNSvUDT5Y
	 VLs9Q/HJv59HFF213mk50nkXi7KQUdix9dTa/UamdWKm5WWTTIvq+QCuBWY3TWL+VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztuZcryuai8KaGfZoP3CYxHIst6uZzB+IHSu6sy90e4=;
	b=PWXFVwUHInmh7OLtMPmXw0r2Q3FwyZAvDh5AM8bBCuaCx0KdEyOcByqN9NN8kgKJtaPF
	 5022mQaQWkYiSWtSST2nvWSeqwbCWoRBMYVSMe6bGuRNWlP60CSTbPJ7vlvdNI3aE3unb
	 BFvGWA3p9AlFyb8N7zDP5rD6nYt6GIL6Qp/q7NvoqHVhcivr0OgNt00a3iHntTiCxSeEu
	 4MrPbhciBzRzYFx/nZf9WomMccmjX4pHWhqeN/eVF9L+FhaENuucdAi6fi3SDvmm48IS5
	 YG7bon17AByMChMiEHSzS+LRU76LkGRyQI7jFMbRc6ec76XGHQ81QsX6W+30EDcVFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eqicJxin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BD9606A31D;
	Wed, 16 Dec 2026 17:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eqicJxin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21E41F00936;
	Wed, 16 Dec 2026 17:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442374;
	bh=ztuZcryuai8KaGfZoP3CYxHIst6uZzB+IHSu6sy90e4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eqicJxinJZ70C4uVNj4/KM4X5ZxVul4eXR+lynHqL5WBDoov5hzbtEbIbQDWv+MCV
	 F58mQLzU+F/us4JoOHTLI/9qN3gMN8L7Oy5d+47dV62/Q1a2my3+D1XISkc384coCP
	 ang8bxfSGVtMdHIVtZ7+NB3csPLkq4TAuLjb5W4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 014/631] lsm: put the copy up creds when an LSM hook fails
Date: Wed, 16 Dec 2026 15:43:10 +0100
Message-ID: <20261216145254.237902462@linuxfoundation.org>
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
[ sashal: Retained the explicit default return value of 0 required by call_int_hook() in security_inode_copy_up(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/security.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/security/security.c b/security/security.c
index 517bd61269456..7c17766c79d26 100644
--- a/security/security.c
+++ b/security/security.c
@@ -2532,18 +2532,26 @@ void security_inode_getsecid(struct inode *inode, u32 *secid)
 /**
  * security_inode_copy_up() - Create new creds for an overlayfs copy-up op
  * @src: union dentry of copy-up file
- * @new: newly created creds
+ * @new: newly created creds, must point to NULL on entry
  *
  * A file is about to be copied up from lower layer to upper layer of overlay
  * filesystem. Security module can prepare a set of new creds and modify as
  * need be and return new creds. Caller will switch to new creds temporarily to
  * create new file and release newly allocated creds.
  *
- * Return: Returns 0 on success or a negative error code on error.
+ * Return: Returns 0 on success or a negative error code on error, in which
+ *         case @new is left pointing to NULL.
  */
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



