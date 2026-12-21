Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869412;
	b=ufUw5JBByIRRi2A5Fmni+Xen4aC83UA8jBdnMiE43zc1QZegRays06bRpdYgTAkN0TZb
	 pL1wc6TW1EQFX+BtU61wTFI4VWKGC44pJ3or0TBoavhhp16p1YhVaCJ+zfBNUDnTCH1UJ
	 uMSqieZybxghv7lWa07xFf/kdRZo4UbQbOxD+vRFG7HMk11Od19WkzMba5dIZIbJjTt0X
	 I2wgFmehbJEcQ0Xc5TsQfSp+v3fh4SlUDGPVhrafd2iniDGGXUM55L2laZHI708cKysJa
	 twJIShA9Gzj30QNcSadVUJHzNKBhsqyxioeemWIcRQT+fWIqTesqnpnle1V/oCBIR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wL+HuRKZ0r0zu0yiBikubfNI0dA0F33ORK9eILbA2I=;
	b=Qbkc48fKjojodljXJ7HD/r4tfT8tXbdl0vpPYowCpTJBU/YAmSNaZ8QMj6yOqt7Dq3VU
	 KVUcFVlyyuUe3yt5ZAGdNd1H5WkPa9uYRJ9sDYEFbkkYZ9oeCJS2UUU7DlK1E2nJMv91j
	 OvlWKeb5rt3vAiyzixbNJAzN01ANyRxjgUMjRZLvNwN6VlkFX1O9RLCjEARddiT2z1OQ/
	 VAHdMoue9Mp5pK15xO74D4w2C2urJPZA1bo585jP6Tq++hjecekpnQdtcZ8y+ljrCBexg
	 yrKBAzOHurQJcTduWpIZoz0LUhTIltNszbXJaPMpAZ//XIfU5/GGdiyEI0cQOvtKFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oo3UZtoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF17606A33D;
	Mon, 21 Dec 2026 16:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oo3UZtoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2989A1F000E7;
	Mon, 21 Dec 2026 16:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869412;
	bh=0wL+HuRKZ0r0zu0yiBikubfNI0dA0F33ORK9eILbA2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oo3UZtohwXzrFNh2AkaaNw7n84xKjoW7xebr4ObzhXL+RgOaTNSFVLoWMGX8PKltj
	 ipqW5oDWBMJMLWZ21KOpUonwlwAGGLzpKEGG6KyZSBwedgFZUXaiQcvTdOY6ljXnn8
	 AVUi7LBcXYfa6DFbVn3hypbw05DdCdllCcrYv+eY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Song Yan <imeoer@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 026/336] ovl: do not revalidate disconnected real dentries
Date: Mon, 21 Dec 2026 16:49:27 +0100
Message-ID: <20261221155103.928846948@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Song Yan <imeoer@gmail.com>

commit c2531939d5b959ece481f2c9f062cf53fe8a59da upstream.

When looking up a copied-up non-directory file with a lower origin
after dcache eviction (e.g. drop_caches=2), ovl_lookup() decodes
trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
stores the resulting disconnected dentry (d_parent == d, d_name == "/")
in oe->lowerstack[0].dentry.

On the next cached lookup, ovl_revalidate_real() invokes
d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
dentry, passing d's own non-directory inode as dir and "/" as name.
VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
lowerdir this fails persistently with -ESTALE: since v7.1 (commits
2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
immediately; on older kernels fuse_get_dentry() invalidates the entry
timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
-ESTALE without dropping the overlay dentry, subsequent accesses keep
failing until the overlay dentry is evicted.

Reproducer with a FUSE lowerdir (index=on ensures origin decoding is
enabled for FUSE's null s_uuid even when redirect_dir/xino are off):

  mount -t overlay ovl \
    -o lowerdir=lower,upperdir=upper,workdir=work,index=on merged
  echo copied >> merged/f
  sync && echo 2 > /proc/sys/vm/drop_caches
  stat merged/f   # ok
  cat merged/f    # ESTALE

Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
and return 1, matching VFS behavior.  The upper dentry is still
revalidated as usual, and a root or disconnected lower origin dentry
has no parent-child name binding to revalidate.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Song Yan <imeoer@gmail.com>
Link: https://patch.msgid.link/20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/overlayfs/super.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct de
 		struct inode *dir;
 		struct name_snapshot n;
 
+		/* Like the VFS, do not revalidate a root or disconnected dentry */
+		if (IS_ROOT(d))
+			return 1;
+
 		if (flags & LOOKUP_RCU) {
 			parent = READ_ONCE(d->d_parent);
 			dir = d_inode_rcu(parent);


