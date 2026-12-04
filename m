Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386607;
	b=TrCydvDUnRSurIZjhG3jVNZqNqKSwaS6jOoPFemVZKve6ingaAe630/fom1DmqrJSNp+
	 bgY62pnL7Vy1yJ7dinPyLk7OvBPjuZd3HJ8WpkRWAsN/rFPEb+IZJ2VyWnws2fNxeIPVo
	 lxsRBS42LcVGF6yx4mNggNOyPk2JRG02Q8AtLNq8XK66dTdKFMXSAq/63mIHXCpTjpPeE
	 tg08IREzW2k3qxkHSleSiXAoJVf1XDbEZ8/oW6kKX+I9euiO8IHjxRvbb9pem7zQXvAKY
	 0orkrWBsBLvDHlaFzG8r+RES0ZC2wcmVIphUQzvXvxW0vbOfIYJvS9lgRxRsMRqP62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DUkcBxtptS36i4u50ZoKqGh3xstrpQhiGUD2EtEI8EQ=;
	b=gudMMrhdXhGKO3xSklau/caSAb4YzldGf0l/SLCsiS16YqkR+2t/FNL4eJ9Vd1/m8Ibz
	 BvMG9NHoVorFxAoFHvrY7BGDOJfsRHMpImYtPiwS5v4VLxDReCBzvhXixvntbYns9ox81
	 1s0LhJccCYwiTmA3DZx17N6ztkKvn6JLA9lJsXRlRNv02WoNivRf63CdKILJXTm0BMoSL
	 D4B6g1LXfBh0GPg+M68kB0mTsW1FWCZJ1TT8YbmNjtF+LcC2ZGHgSdRoOH4SUtLQQsOtq
	 l4VY9URkwkaplkmwBr0c9s0/AQMobD+qvrYTL7FmLJd32DPSQKRT3cI9Ir2VgHBvk/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B7lVKQ8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A20A606A322;
	Fri,  4 Dec 2026 12:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B7lVKQ8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A451F000C2;
	Fri,  4 Dec 2026 12:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386606;
	bh=DUkcBxtptS36i4u50ZoKqGh3xstrpQhiGUD2EtEI8EQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B7lVKQ8xiV6nAX9Iqq3qIDQ9F6IkEe6bc6g7Gby2a+5WvNh7DrGPVCDYlsnszeoQK
	 qc0aWUKGqOiPhvXJKTpnSMgg6ZEIuN3GBdcknu7jxAnoBlC8pwH2iDkqZIGEsz6zQl
	 MFmemXgS5xDfTWsmTFd6gdKrqOEEZkkRxcR3o1ZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.6 1036/1167] fuse: skip dcache instantiation for readdirplus names with embedded NUL
Date: Fri,  4 Dec 2026 19:07:43 +0900
Message-ID: <20261204100729.187783662@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

commit ae932b1f5727004f585d603e0cbab7e0725c04cf upstream.

FUSE READDIRPLUS can pass a length-bearing qstr with an embedded NUL to
d_splice_alias().  Unlike verify_dirent_name() in fs/readdir.c, this
path can create a dentry whose d_name.len extends past the NUL.

For such a name, strscpy() in inotify_handle_inode_event() and the
fanotify name-copy helpers stop early.  The kmalloc() and kvmalloc()
event-name buffers retain uninitialized bytes within the recorded name
length, which copy_event_to_user() and copy_fid_info_to_user() can expose.

Some FUSE servers include a terminating NUL in namelen.  Follow
nfs_prime_dcache() in commit 78d04af4995a1 ("NFS: nfs_prime_dcache must
validate the filename") by skipping dcache instantiation without
failing getdents().  Return -EIO from fuse_direntplus_link() so
parse_dirplusfile() sends FUSE_FORGET for the unused lookup reference
and continues readdir.

Fixes: 0b05b18381ee ("fuse: implement NFS-like readdirplus support")
Cc: stable@vger.kernel.org
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -192,6 +192,8 @@ static int fuse_direntplus_link(struct f
 		return -EIO;
 	if (fuse_invalid_attr(&o->attr))
 		return -EIO;
+	if (memchr(name.name, '\0', name.len))
+		return -EIO;
 
 	fc = get_fuse_conn(dir);
 


