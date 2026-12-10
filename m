Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914015;
	b=dHuLTuZJRbyyca0EWSPOE7Id13gWXxBmu2iDD8A6rFLXpTYiwpkEYYBsJmR/dO2S5+GJ
	 AjE1KH8NYoegYSsTKmEB5OqEqYTOaKFt1GG3xN/Z+7lqG87U+vYhaSsEfrIYL0olYqBI8
	 dOfxkgPvjW36F/d3cDXojmeq84SriGZoqL5jacm85jnNC3D+xNUZWmH7vh0tlwaRNokYJ
	 okq58r9mlyxVTNf6aAkuRtTDGfpvxijdudyqwHf2n7weJLQJ4cCK5GZpqBkWeFofS2K0Z
	 HK2UvXprkcW6fBZpPDjf918FwbYkn7dqmux34DEEyk6XCUmMsT5o1B07phvVMmc1uGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iPIBu2boD/TQzw+p4nhp9RXrIhPpuiRqLLxFatFwxkA=;
	b=vdlhpuePBMSea/rqzyx1OUWciqgMdWQloupETSuee8P9iG3X7tLZMvX2/RwmcivvKbm3
	 y9BnpYDILXClbb39zqKvrNNo4BFmExpeiX6JyVz+SduXYhtVRzoSHaE7mXmmehhfN6lcu
	 nHwj2YFE7cuQn5A1US/TyVuBBgNamBpJPm7yd5BngMOFwXacE3GvD3hq1ogOJsevgH8nD
	 vWaMw5Kvz6wLmCN0b8H/Wbhfwy5f2KHruax7QGMFHvxiFe91IqnagHJQWmQAWpVbFLTCm
	 W7CF/vnWyQ8vpIyRIuGTIgeWA2nRbjDHeANCUxi5jeu7coaGjfZ6HGagPcET9sBfP+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EtZBW1nE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B75606A31D;
	Thu, 10 Dec 2026 14:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EtZBW1nE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2911F0092B;
	Thu, 10 Dec 2026 14:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914015;
	bh=iPIBu2boD/TQzw+p4nhp9RXrIhPpuiRqLLxFatFwxkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EtZBW1nEpgTySilFeCdYCwMt208SKkFXU5BGgP2gB6RmxF1DiLcdgBIQ9K9KGEH/k
	 QZO4JNdpNodGWm4VmYJa8g9HQ1Kvztu5OrR+nYrxLlYjEbKEMhx/sFr87f1vucjL2/
	 bVvjMa1kvjHmbC0A5HbEHTa+5yYTU0PSz9A42ulU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 117/592] smb: client: convert path_consumed to mount charset units
Date: Thu, 10 Dec 2026 14:33:08 +0100
Message-ID: <20261210134035.391907756@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

[ Upstream commit 3a191eec3627acd558640cf4092e9e337aa15291 ]

path_consumed in a DFS referral counts bytes of the canonical path,
which is in the DFS cache charset (utf8). dfs_parse_target_referral()
applies it as an offset into full_path, which is in the mount charset.
When the mount charset is not utf8, each non-ASCII character in the
consumed part that encodes longer in utf8 than in the mount charset
makes the offset too large, so leading characters of the prefix path
are dropped. For example, with iocharset=iso8859-1, mounting
//srv/dfs/café é/sub yields the prefix "ub" instead of "sub" and the
mount fails with -ENOENT. (A single accented character only worked
because the offset happened to land after the delimiter.)

Translate the count in parse_dfs_target(), where both strings are
available, by matching path components: count the delimiters in the
consumed part of the canonical path and find the same position in the
mount charset path. Delimiters are ASCII in both and are not affected
by remapping. If the consumed bytes are identical in both strings,
which is the case for utf8 mounts and ASCII-only prefixes using the
default backslash delimiter, the value is used unchanged.

This assumes the server reports PathConsumed on a component boundary;
a translated value that ends mid-component is rounded up to the next
boundary.

Tested against Samba on a KASAN kernel: with iocharset=iso8859-1, links
with 0 to 3 accented characters followed by a tail, a two-level tail,
an accented tail, a link in a subdirectory, and mapposix with an
accented name; iso8859-15 and cp932 mounts; and iocharset=utf8
controls. Not tested against Windows servers, with posixpaths, or with
reserved characters under mapchars/mapposix.

Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index 47393988ddba6..7b14876b0c195 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -82,16 +82,87 @@ static void set_root_smb_session(struct cifs_mount_ctx *mnt_ctx)
 	ctx->dfs_root_ses = ses;
 }
 
+static bool dfs_is_delim(wchar_t c)
+{
+	return c == '/' || c == '\\';
+}
+
+/*
+ * @consumed counts bytes of the canonical (cache charset) path @cpath.
+ * Return the matching byte offset in @fpath, which holds the same path in
+ * the mount charset.  Offsets are matched by path component, since the
+ * delimiters are ASCII in every charset and survive remapping.
+ */
+static int dfs_consumed_to_local(const struct nls_table *nls,
+				 const char *cpath, const char *fpath,
+				 int consumed)
+{
+	size_t clen = strlen(cpath), flen = strlen(fpath), off = 0;
+	int ndelims = 0, seen = 0, i;
+	bool ends_on_delim;
+
+	if (consumed < 0)
+		return -EINVAL;
+
+	/* Identical bytes in both strings: units already agree */
+	if ((size_t)consumed <= min(clen, flen) &&
+	    !memcmp(cpath, fpath, consumed))
+		return consumed;
+
+	if ((size_t)consumed > clen)
+		consumed = clen;
+
+	for (i = 0; i < consumed; i++)
+		if (dfs_is_delim(cpath[i]))
+			ndelims++;
+	ends_on_delim = consumed && dfs_is_delim(cpath[consumed - 1]);
+
+	while (off < flen) {
+		wchar_t uni;
+		int len;
+
+		len = nls->char2uni((const unsigned char *)fpath + off,
+				    flen - off, &uni);
+		if (len <= 0) {
+			uni = (unsigned char)fpath[off];
+			len = 1;
+		}
+		if (dfs_is_delim(uni)) {
+			/* check if start of next component */
+			if (!ends_on_delim && seen == ndelims)
+				break;
+			seen++;
+			if (ends_on_delim && seen == ndelims) {
+				/* just past the last consumed delimiter */
+				off += len;
+				break;
+			}
+		}
+		off += len;
+	}
+	return off;
+}
+
 static inline int parse_dfs_target(struct smb3_fs_context *ctx,
 				   struct dfs_ref_walk *rw,
 				   struct dfs_info3_param *tgt)
 {
-	int rc;
 	const char *fpath = ref_walk_fpath(rw) + 1;
+	const char *cpath = ref_walk_path(rw) + 1;
+	int rc;
 
 	rc = ref_walk_get_tgt(rw, tgt);
-	if (!rc)
-		rc = dfs_parse_target_referral(fpath, tgt, ctx);
+	if (!rc) {
+		struct dfs_info3_param local = *tgt;
+		int off;
+
+		off = dfs_consumed_to_local(rw->mnt_ctx->cifs_sb->local_nls,
+					    cpath, fpath, tgt->path_consumed);
+		if (off < 0)
+			return off;
+		local.path_consumed = off;
+		rc = dfs_parse_target_referral(fpath, &local, ctx);
+	}
 	return rc;
 }
 
-- 
2.53.0



