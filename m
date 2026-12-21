Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868559;
	b=a5aAKv/IRK9Gre1fmBav8Q5adbIgebEOUSX1kiMmGrYcy4+1vS1LYDXaDDn7kjYqzw5s
	 dzJkO7DbYO/zWQkUpm9AekawUxJLHG386JOIQ8NAeeDzUzXe9Qrk3CZcJKybAyIapJbD3
	 oQM3DAQoKobWPSQw0hRt6UU+l/sAy92TBsXaZE2makkymsKJzwGBjQhT2Y3ysRVHbY9ij
	 gris5Sl/jlswDtbzAHBcpFJpK/iSN3WYCNMlYveXT48kAGayzEr2N9JG9c1PSLdMDtdKx
	 jAFGIvvqEN2mfSoigC0P4Xp9Yal5BuJajShrHPV5P2k9BVJHPWvM6ppB3ACSPdzVZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RYdVvJkN8jG4EB3thZDxwVKgPfU/HCfD8H8J/ylJGmw=;
	b=dpbRHdPXYGDZF7r2St6JVeWmSUHWKTOTEAievlu07X4raonyPMZrLmyIvQbPSAJcyc7B
	 PPBLRxufqyplnXvwKFX3J67XGPhJO+p1ssuvyg8YD0W4iI10etsORY+xkSgOIjMvx/MjG
	 jKaHe5tD7ya2+0Epu5R0VZI3sOetaZU87i0PcUzKqThVFItLt7UpLrQpn6zFSY6APRak6
	 G1zjEdRi44HyDvZXi4mWKc7AgYgXAgGl5azU91SaT1S/pfqgw7cpNAqKPegQU2ky5hC3r
	 35U77pTTb2sjxpRG6fXEYswIZjWyJ9O4xjgWlyz3RBmb2fkLnyPvi+px/yDSmnSEzmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dva2sr29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09645606A31A;
	Mon, 21 Dec 2026 15:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dva2sr29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE0C1F000D9;
	Mon, 21 Dec 2026 15:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868558;
	bh=RYdVvJkN8jG4EB3thZDxwVKgPfU/HCfD8H8J/ylJGmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dva2sr29JLcXoTrFgaEDlWRAHu420mZc94YaAbb/xwvlWkn53dj4MNgyNjzQIP9G+
	 ZrFXjY0Fy8+Ogrxb9m3Yd2FHSKDxg97om9PRKWeQUndliYaQTEl7KjePF+AqOLHy3X
	 BjKQxGxQBRJ0MpqbT9Urc5iQGc823H7cTHH6BzY8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 028/359] ovl: do not report atomic write limits in statx
Date: Mon, 21 Dec 2026 16:48:48 +0100
Message-ID: <20261221155106.666278557@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

commit 1968af98d3f027aa84a3df72bff6d8cbf62aa679 upstream.

ovl_getattr() returns the statx of the real file, including the atomic
write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
file fails with EOPNOTSUPP.

fsx enables atomic writes when statx reports atomic write limits, so
generic/091, generic/263 and generic/760 fail on overlayfs over xfs
with "dowrite: write: Operation not supported".

Keep STATX_WRITE_ATOMIC in the result mask, but clear
STATX_ATTR_WRITE_ATOMIC and the limits, which tells the caller that
atomic writes are not supported.

Fixes: 0f9ca80fa4f9 ("fs: Add initial atomic write support info to statx")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://patch.msgid.link/20261214125400.2751010-1-amir73il@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/overlayfs/inode.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -194,6 +194,18 @@ int ovl_getattr(struct mnt_idmap *idmap,
 	generic_fill_statx_attr(inode, stat);
 
 	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
+	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
 	 * With xino feature and non-samefs, we use st_ino of the copy up


