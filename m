Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439891;
	b=KkVXCajGToxbYO6b1nYBIjGMt8+6XgTdpJmfsNfxWr2jXLqjvpyYfBvBq6XqnfkBuKso
	 Z9ungi2HpLnKbsKPYLflrdsjEmfYGS89inOF+64muEw35E4TlnKplAEgqMY964DiUyYrF
	 pm0smVPXngN2C7mwXXga6LoZrbsMbNfZDibclt+qtcSiCBInhsaEa1PAMGdBMOZ0pL4iN
	 6cPfB5Wca35X7Z8pKPXojUJedjksZ9hkYxzcTkCu/2JcgXx851ZbK0v5Swx1vZmc5F/gS
	 dR35ntivS4/5z9Ukoct3ZQhAjlY+raNqKdsv4Uw/IPHDz+unApdWsaSPycAuwk6EMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JhhXUKmZkQ348NjDFN+JZRaj76jk62+fJfYHisEqyW4=;
	b=FBkFMUm9UUGVB3WFkMho4Cbuly/nb8nCGi5oK/hZI8KGKeT5JkyEsWSLN6Kcl5rQpFYV
	 yVkJUzkTLdSPr/Rkz+nBIAa1/opwRwQHeYv5bfXiVgk8474naeY2ZDP073YsKkn99EfNR
	 1sp2VhNgBfnfsypA3QEJ4n6oZTnpsl/MI4kmFRrgd6ytDczIYlOrEmsjU2Lvqjbe89ls2
	 sQ1KY2J7MXSueLSKGXvrLGzzEKxNe939t1DUaatRAmF9PncPa0JhrDv7rAr1s/LUOAyt5
	 ne8soKRU3/tfo9feM9/fkUtz6MMuVjFXA5Cchq7itC7e/FbxFK3ki542V24XtUHuY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ckjSpTEv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5B7606A31D;
	Wed, 16 Dec 2026 16:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ckjSpTEv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EA51F00936;
	Wed, 16 Dec 2026 16:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439891;
	bh=JhhXUKmZkQ348NjDFN+JZRaj76jk62+fJfYHisEqyW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ckjSpTEvZYbt25IS9oQUWS1pqgj0wCFw1ONfo4V0vswRCAhfhi7ntsc1hCQv4R0HX
	 uxf9uubkHnggPNApHnJK7BbnyCCsTNVxZNhEg7WXLf4gt+4zFgQZvprXIrxngQq2fr
	 xKvunwno3HBJiDPn7ofQx79Y+SVBYUB2lnx4wNnc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	miklos@szeredi.hu,
	akpm@linux-foundation.org,
	18670333770@163.com,
	guoziyang25@nudt.edu.cn,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 858/986] selinux: check FILE__MAP when rechecking remapped backing files
Date: Wed, 16 Dec 2026 15:51:57 +0100
Message-ID: <20261216145349.491037127@linuxfoundation.org>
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

From: Stephen Smalley <stephen.smalley.work@gmail.com>

commit 1c8761d7cd8004646c585f2bfe639ee529a54652 upstream.

remap_file_pages() establishes a new mapping at a caller-chosen page
offset, so it must pass the FILE__MAP check that mmap() performs.
Give selinux_backing_file_recheck() a bool map argument:
remap_file_pages() requires map on the user-visible file with the
caller's credentials, and on every saved layer and the lowest backing
file with the respective mounter's credentials. mprotect() keeps its
existing checks, where map is not required on any layer.

Cc: stable@vger.kernel.org
Cc: miklos@szeredi.hu
Cc: akpm@linux-foundation.org
Cc: 18670333770@163.com
Cc: guoziyang25@nudt.edu.cn
Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |   33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4134,22 +4134,43 @@ static inline int file_map_prot_check(co
  * Recheck a backing file that is already installed in a VMA.  Operations
  * which do not go through backing_file_mmap() (mprotect() and
  * remap_file_pages()) only have the lowest backing file at hand, so check
- * the user file with the caller's credentials and every saved layer, then
- * the backing file itself, with the mounter's credentials.
+ * the user file with the caller's credentials, then every saved mounter
+ * layer and the backing file itself with the mounter's credentials.
+ *
+ * remap_file_pages() establishes a new mapping, so it must also pass the
+ * FILE__MAP checks that mmap() performs, on the same subjects and objects;
+ * mprotect() only changes an existing mapping and must not require them.
  */
 static int selinux_backing_file_recheck(const struct file *file,
-					unsigned long prot, bool shared)
+					unsigned long prot, bool shared,
+					bool map)
 {
+	u32 av = file_map_prot_to_av(prot, shared);
 	int rc;
 
+	/* the user-visible file with the caller's credentials */
+	if (map) {
+		rc = __file_has_perm(current_cred(), file, FILE__MAP, true);
+		if (rc)
+			return rc;
+	}
 	rc = __file_map_prot_check(file, prot, shared, false, true);
 	if (rc)
 		return rc;
 
-	rc = backing_mounters_has_perm(file, file_map_prot_to_av(prot, shared));
+	/* every saved intermediate layer with its mounter's credentials */
+	if (map)
+		av |= FILE__MAP;
+	rc = backing_mounters_has_perm(file, av);
 	if (rc)
 		return rc;
 
+	/* the backing file itself with its mounter's credentials */
+	if (map) {
+		rc = file_has_perm(file->f_cred, file, FILE__MAP);
+		if (rc)
+			return rc;
+	}
 	return file_map_prot_check(file, prot, shared, true);
 }
 
@@ -4202,7 +4223,7 @@ static int selinux_mmap_file(struct file
 	 * and a valid mapping can be denied by a spurious fd { use } check.
 	 */
 	if (file && (file->f_mode & FMODE_BACKING))
-		return selinux_backing_file_recheck(file, prot, shared);
+		return selinux_backing_file_recheck(file, prot, shared, true);
 
 	return selinux_mmap_file_common(file, prot, shared, false);
 }
@@ -4304,7 +4325,7 @@ static int selinux_file_mprotect(struct
 	}
 
 	if (backing_file)
-		rc = selinux_backing_file_recheck(file, prot, shared);
+		rc = selinux_backing_file_recheck(file, prot, shared, false);
 	else
 		rc = file_map_prot_check(file, prot, shared, false);
 	if (rc)


