Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868636;
	b=MmkT8HgvACje6Fp1snniRHhop5yadq6PmlIKie0UwxsbHTs+qf3VigDpqN1dhURdoNBj
	 Tm2NK+GToEO3w1/3pUa9XQkn8SBYGwvwaXgw1g12xxJDSEAoan2YDlwy2qWmNG9ysOmlO
	 g/cZB5T1hRVASQaVZOFk8uSaYIoHal5jC61hqXtYcGEtoatIVLR+kvzqeD46gpXUEUw7t
	 7rsfZY7lFTdA3/Gm/tnddUjomdJym5V8ELZ8yB6krfPSIvqddxhS8xYs7TJDuk2S/OJn/
	 BPfeczwgZOZH9+aw9bbntnAsMmD3tMs78VnsPdYGJqKnng91f2CXL7Ugw0ewDsk2Yhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W+M7Iu29VUyilZcyrTtOKkIyOeuRsVPSfjgShDNcXK8=;
	b=gN2tuDdYawwlG6Sg+nujZ/qH3MH9ioK9pq/LvTcxpedLmr46xtpCh+PXWy2ATMUxlO8R
	 9MhkDRlO1XRaUeTGTmYO4Z61m3GoQLQMxxYAdcfpLoB0BbekE4g3soakmtPPKMwe5//fh
	 e/sVO9NSkRc+m3hnqt5hxQQQb/CMyD7OLI7mov2DtEi+e5115igP71jyyBEb9RznvClM5
	 9AnobH77noor+zjYVGr76vwhG+aZnXhYEo/D1uRK0BMT/lLRSYjFhBnrrQsGLtCUYL3u5
	 VV3uDfNDE8FKVHLsn9NClRDlqI+PgiqeH49AnbdVF0OALyWcOIx1aOldiExSA9RX6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0d5nQ2Zt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649CE606A333;
	Mon, 21 Dec 2026 15:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0d5nQ2Zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20AE1F000D9;
	Mon, 21 Dec 2026 15:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868636;
	bh=W+M7Iu29VUyilZcyrTtOKkIyOeuRsVPSfjgShDNcXK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0d5nQ2ZtVwdciP5/hoSZTnPDO3SZxCo9oU3Qynm+XPM5V9R7P/szljCdclWPVvCg9
	 Pg+3yIlA6HNVTiNf/O0DoH4CqNaJV+IbHD6M3LY1ywei+GaPH5hUfd7PfH4PdeN59g
	 rvl8wpLosZcptkLW1p4PqccJ8FIV6Z8lM0GHsz+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 7.3 031/359] ovl: reject file handles with len below the header size
Date: Mon, 21 Dec 2026 16:48:51 +0100
Message-ID: <20261221155106.735397453@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit f2d8ec9e5f87a59a7ce8508f6a0db7c7b98560fe upstream.

Decoding an overlay file handle whose len is smaller than its header
can cause out-of-bounds reads in ->fh_to_dentry() of the layer's fs.

fb->len is the size of the header plus the real fid, and it comes from
an exported file handle, an xattr or the name of an index entry.
ovl_decode_real_fh() subtracts the header from it, so it can't be
smaller than the header. But ovl_check_fb_len() only checks len against
the size of the buffer, and btrfs, ceph and nilfs2 compare the negative
fh_len that they get with a size_t:

    ovl_decode_real_fh()
      bytes = fb.len - offsetof(struct ovl_fb, fid)  = 20 - 21 = -1
      exportfs_decode_fh(.., bytes >> 2, ..)         fh_len    = -1
        ceph_fh_to_dentry()
          fh_len < sizeof(*fh) / BYTES_PER_U32       false
          __fh_to_dentry(sb, fh->ino)                past the buffer

The fix used here is to treat a len below the header size as an invalid
file handle.

An index entry now fails the mount if its name, or the origin xattr
that it is verified against, has such a len. It was kept or cleaned up
as stale before. overlayfs never writes such a len.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/overlayfs/namei.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -96,7 +96,8 @@ static int ovl_acceptable(void *ctx, str
  */
 int ovl_check_fb_len(struct ovl_fb *fb, int fb_len)
 {
-	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len)
+	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len ||
+	    fb->len < sizeof(struct ovl_fb))
 		return -EINVAL;
 
 	if (fb->magic != OVL_FH_MAGIC)


