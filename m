Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436635;
	b=5iO2iXtSRvOQYaDaZ5f+8qH1LvTc2T83HjDCYKXmhhpEnKsjKIm2p5j4JwOiacXIzzss
	 MgUTYfaNxS0G1Jk3IdwOU30mAWxqUE3kBjhlE64alI5ynvvcZhl3m16TNpOT+4+BRB8FY
	 S9BxSwUvmZIj6e4yDSXD6+Xm1iwQXe64L7V2FmlPLkEFKuUZCSHtC+GNLdGPOT7jTfYir
	 IqUaK1JpwUjdkEwj9OHhYIWIccgYGKppn8jiF1WxZUJW8Le3eGv/h3z/IOLV6unUGUVmm
	 /6laLa0oP/DPsup6HRNIaRyBVyi3zqS22izOBxBXw7mub7mX19Ix6aK3NPzVrtokPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMUskyA3vtQsbB+spUxKsrWclXbiLATvxGMO0npvJGY=;
	b=KIPuFYqmS1xITgUOuF17SCxaEsWStwGCmm2Ng3fEJab/i8a+Whno3S/fuKQmZLrWikdY
	 4BtB4H25iVk4jwKrEl/qIFW6dMujf46/Y9ycfQOuzvU4cj1Z0azrh2kQKIfk9lMGagzQ8
	 Ljf09rRoUfhGAFNdYgxcfr1FlJokHk11mrChyfmLErgBTIb51l1w/s2sJ9ivNoMXXOk0t
	 2DIy4n2JrHc1Eh1bDEkeipFa6lDJUufCI9R9dr5ehDFB2Wdd0svevB0xtu6mmv/ADG+BH
	 3RpvsQOTM3msJKuDA6+V+FNxuC7KPzU00TjChTLmMg19laUaTQq0uz4bosbVHOEbrSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hJlfxEit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E530606A31D;
	Wed, 16 Dec 2026 15:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hJlfxEit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637571F01562;
	Wed, 16 Dec 2026 15:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436634;
	bh=nMUskyA3vtQsbB+spUxKsrWclXbiLATvxGMO0npvJGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJlfxEitSLfXhbysfdWizOETfprESdpmF/OelLHKK5AVbIUnG9AtGXZIjSy9n7mJo
	 os/3AbONY7A0z5SmyCTQy28NUpXRDqm9ReQLtvifLqfDVuR7aHHrfDVT/9uDh92AID
	 H/eJr1PC0KfWg+ZztWpIMANsS3MLc3OeuEM2Y/NI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiguo Niu <zhiguo.niu@unisoc.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1107/1124] erofs: print error code in erofs_err() of erofs_readdir
Date: Wed, 16 Dec 2026 15:54:08 +0100
Message-ID: <20261216145410.588511310@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhiguo Niu <zhiguo.niu@unisoc.com>

[ Upstream commit bb6713757f26cb11a12723b7a8ae0ec6e7200eeb ]

Under system stress tests, the following log frequently shows up:
erofs: (device dm-8): erofs_readdir: failed to readdir of logical
block 0 of nid 124

Without the err value, it is hard to tell whether the failure was
caused by an interrupted read (e.g. -EINTR) or a real I/O problem.
Print the error code so that we can get more clues to the problem.

Also fix the similar codes in other erofs_err() call sites where a
real error code is available but not printed:
- erofs_read_superblock: "cannot read erofs superblock"
- z_erofs_init_pcpu_workers: per-cpu workers allocation and CPU
  hotplug init
- z_erofs_readahead: "readahead error at folio ... @ nid ..."

Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
Stable-dep-of: c9f1f6a547f6 ("erofs: validate fsoffset alignment and fix metadata reads")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/erofs/dir.c   |    5 +++--
 fs/erofs/super.c |    2 +-
 fs/erofs/zdata.c |    8 ++++----
 3 files changed, 8 insertions(+), 7 deletions(-)

--- a/fs/erofs/dir.c
+++ b/fs/erofs/dir.c
@@ -83,8 +83,9 @@ static int erofs_readdir(struct file *f,
 
 		de = erofs_bread(&buf, dbstart, true);
 		if (IS_ERR(de)) {
-			erofs_err(sb, "failed to readdir of logical block %llu of nid %llu",
-				  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid);
+			if (de != ERR_PTR(-EINTR))
+				erofs_err(sb, "failed to readdir of logical block %llu of nid %llu: %pe",
+					  erofs_blknr(sb, dbstart), EROFS_I(dir)->nid, de);
 			err = PTR_ERR(de);
 			break;
 		}
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -273,7 +273,7 @@ static int erofs_read_superblock(struct
 
 	data = erofs_read_metabuf(&buf, sb, 0, false);
 	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock");
+		erofs_err(sb, "cannot read erofs superblock: %pe", data);
 		return PTR_ERR(data);
 	}
 
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -416,13 +416,13 @@ static int z_erofs_init_pcpu_workers(str
 
 	err = erofs_init_percpu_workers();
 	if (err) {
-		erofs_err(sb, "per-cpu workers: failed to allocate.");
+		erofs_err(sb, "per-cpu workers: failed to allocate: %d", err);
 		goto err_init_percpu_workers;
 	}
 
 	err = erofs_cpu_hotplug_init();
 	if (err < 0) {
-		erofs_err(sb, "per-cpu workers: failed CPU hotplug init.");
+		erofs_err(sb, "per-cpu workers: failed CPU hotplug init: %d", err);
 		goto err_cpuhp_init;
 	}
 	erofs_info(sb, "initialized per-cpu workers successfully.");
@@ -1903,8 +1903,8 @@ static void z_erofs_readahead(struct rea
 
 		err = z_erofs_scan_folio(&f, folio, true);
 		if (err && err != -EINTR)
-			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu",
-				  folio->index, EROFS_I(realinode)->nid);
+			erofs_err(realinode->i_sb, "readahead error at folio %lu @ nid %llu: %d",
+				  folio->index, EROFS_I(realinode)->nid, err);
 	}
 	z_erofs_pcluster_readmore(&f, rac, false);
 	z_erofs_pcluster_end(&f);


