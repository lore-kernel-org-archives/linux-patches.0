Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777405;
	b=Jhxvx0W1AyIHKF3U+wS1HLUfzqPUaAeCdCgYd5D9KrAGbK3IIoFGGHJfTNoxkeCylrjl
	 mw3/79TG9hSSbtmD+BXvSSIf12nf84aXvg7VN98+RsGHqpsEjrK4bZlP6DokJXh50DCQw
	 RtCfVXT6CFmZO7v9CY8esr938ly5DwRzGWz/tOnOJm+te9Jx3m4bG9I8ZBnaUup1uEgAZ
	 Qz6GcKLX1IsB4/nIit/WFv30n65yAZbHz4Y/d88tw+ZLgptycOJsMIcUqZqRDvwCPqZaz
	 N/YAT/xYCT3ILBI1cirVjhiNR2mImUvDA31s81zmxtRakUESzVrQxnqDdPxis4M0o5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777405;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2R5r7Qx70Q6zSQ55a+kJP0cf+mQe01UH0h/hfNXwOMQ=;
	b=shsaZeUlMO2HybLtGOG9CmNC5sOgQ5edp21edUdCQ4ojDjI2RfBZ4LaU9f9rhXs0whXi
	 ZKtQ9Vm0Hkx3/HMK2i9W4w5ohulsGCthWO3G7maPd3Ko8J/FPSxzahbxqbKiUfFLWlaVF
	 6bpRVAepvTcT6A62X3CCnFCuFneGlR3QBrb/Pw2EYJsl4bqtmoJeJCMsnQIOQQYoC8nSD
	 cSpYHZs55OqysfQxCr52tHxQkcWgzrztudAkojtD01hojvEPhyP5OM6GPe64zHsdzlrdt
	 AAH0YL2UEnpxmLpEA5e4JMZToHl+nmSVJEXg0bUbVCy3qVr1m33wru6rZu+dXnn7q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m7VtQWJH;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222DA606A31D;
	Wed,  9 Dec 2026 00:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m7VtQWJH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=2R5r7Qx70Q6zSQ55a+kJP0cf+mQe01UH0h/hfNXwOMQ=; b=m7VtQWJHNA0fBLc0WYCZDLOcjj
	IvhPy36zRhSTXLy514MD3/Ygr0YudQ88KKagLHrLR/S4xh8XgUTQxjLo3CwpztZKgKCH1dkA92nW4
	7i8MyytDw2/CDRtaZ1qXWux8EuBaQ+YQVqZFTo0Mt+uKhpHrOAO1zSGPULrnNF/fBdxu3T86Nrz9u
	f2Rma4c8NSGDzY2DO6OqyNc75cj9+CxtmRjAEFDftgmuE4sc5PLBggykMMPgw07CMLwOaLvFcOo3J
	wY1sXpkQnTKUhW3RpxWn5yhW+EG3ifD6IvoN4jVKvPqFdCnDuRy39tT68kRTnMR+8pVp+yvnm1S0/
	4kH6cZ2w==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5sh-0000000Adze-1shf;
	Wed, 09 Dec 2026 00:50:03 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: linux-doc@vger.kernel.org
Cc: patches@lists.linux.dev,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH] docs: filesystems: api-summary: add more source files & reorganize
Date: Tue,  8 Dec 2026 16:50:02 -0800
Message-ID: <20261209005002.2819969-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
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

Pull in kernel-doc from more source files and reorganize the sections.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/filesystems/api-summary.rst |   44 ++++++++++++++------
 1 file changed, 31 insertions(+), 13 deletions(-)

--- linux-next-20261207.orig/Documentation/filesystems/api-summary.rst
+++ linux-next-20261207/Documentation/filesystems/api-summary.rst
@@ -32,6 +32,9 @@ Inode Handling
 .. kernel-doc:: fs/bad_inode.c
    :export:
 
+.. kernel-doc:: fs/anon_inodes.c
+   :export:
+
 Registration and Superblocks
 ----------------------------
 
@@ -47,9 +50,30 @@ File Locks
 .. kernel-doc:: fs/locks.c
    :internal:
 
+File Attribute & ACL Functions
+------------------------------
+
+.. kernel-doc:: fs/file_attr.c
+   :export:
+
+.. kernel-doc:: fs/attr.c
+   :export:
+
+.. kernel-doc:: fs/xattr.c
+   :export:
+
+.. kernel-doc:: fs/posix_acl.c
+   :export:
+
+.. kernel-doc:: fs/stat.c
+   :export:
+
 Other Functions
 ---------------
 
+.. kernel-doc:: fs/ioctl.c
+   :export:
+
 .. kernel-doc:: fs/mpage.c
    :export:
 
@@ -59,6 +83,9 @@ Other Functions
 .. kernel-doc:: fs/open.c
    :export:
 
+.. kernel-doc:: fs/fs_dirent.c
+   :export:
+
 .. kernel-doc:: block/bio.c
    :export:
 
@@ -71,12 +98,6 @@ Other Functions
 .. kernel-doc:: fs/fs-writeback.c
    :export:
 
-.. kernel-doc:: fs/anon_inodes.c
-   :export:
-
-.. kernel-doc:: fs/attr.c
-   :export:
-
 .. kernel-doc:: fs/d_path.c
    :export:
 
@@ -86,21 +107,18 @@ Other Functions
 .. kernel-doc:: fs/libfs.c
    :export:
 
-.. kernel-doc:: fs/posix_acl.c
-   :export:
-
-.. kernel-doc:: fs/stat.c
-   :export:
-
 .. kernel-doc:: fs/sync.c
    :export:
 
-.. kernel-doc:: fs/xattr.c
+.. kernel-doc:: fs/mnt_idmapping.c
    :export:
 
 .. kernel-doc:: fs/namespace.c
    :export:
 
+.. kernel-doc:: fs/fs_parser.c
+   :export:
+
 The proc filesystem
 ===================
 
