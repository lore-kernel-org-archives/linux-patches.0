Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436476;
	b=4WJ0eK6pQqnY0keQtFOnH6GKlWaHQ9FmBFEIWdTMR3Y2vjaMiD85uLxsqMn64h5bRqVW
	 KrP/4WfYwc/saqBZN6vrZsy98OgT+XYZwdIEjQq8onyVlQo2Pzr81PE4szBIf60m2Swmq
	 UtufA4el5gLBrliy4CZn+VD9ntgrZ2fBl1urDte3IKP2UEAQNhhggUc035piaKPP2iO82
	 LLxSGZ9I1zSdxE+fyfAmSWXd0rrbCQOit79YPozrUgTUs0U8sosUwghaivTRT23yl0ARz
	 2wDUJECpcza8XPMtj72wvoXRzWd72TLLIiTwMXjSX3OsXZVXIV1jrWb7LB6RYu2ryow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HIyqHd7Fgt+CdVnezLHhLUpqzpsyiLwOLqaRi7mnmlo=;
	b=QOCYQ2+qL/eedpWufkjcimAnE1d3oV3xRA+QE3v+g3SQCvdu7dFsMuX4ipv4F2tx+9tk
	 RhIxeWs8dmZuWiYhjqmPymyvQP5lMBhW41BrYcBT4iSyzP6WeI+3NLJIhJGhe5MNselCe
	 XUhuiyQs2LbR50jzCnq71t8g8NaXWqii8GiQXOhH6UpsVN/oJv310lRoNykJGUfESSHzL
	 08sHdGiLGC6egDhQwlEu7yAZcgaebJBPLtck95vzIhrESOqTm/zOlK93EB4tJ/TdPajak
	 UYbXe2M5pHt/UtPgitUNVSJ2H1GxJniyisKGW1I7/p8Ud7BvTR7Je+jr/c2tHAuH4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d59GqxT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209F5606A689;
	Wed, 16 Dec 2026 15:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d59GqxT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729D11F00936;
	Wed, 16 Dec 2026 15:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436476;
	bh=HIyqHd7Fgt+CdVnezLHhLUpqzpsyiLwOLqaRi7mnmlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d59GqxT6VomlNCkIIssvk+aIJNZyDI5KcIZXfzHyMR38VMXWbPTtx1YVvjy7g6MzV
	 e89yEtQHBlnaTCaxgruRTOF/SZ+MtCmXrqjFuCaLRYOmRD4mwpzg1OpFT19bV+ql21
	 4vVo716CD6ugSRRRf345jxaEqO0nT9x+/HxQ8VSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1031/1124] smb: client: convert DFS target node name from cache charset on mount
Date: Wed, 16 Dec 2026 15:52:52 +0100
Message-ID: <20261216145408.582764342@linuxfoundation.org>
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

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

commit fa72921a0c9b1ec3d1bcf07a7003cb239a39705c upstream.

parse_dfs_target() converts @path_consumed to the mount charset using
dfs_consumed_to_local(), but @ref->node_name from the DFS referral cache
is still encoded in UTF-8 (cache_cp).

In dfs_parse_target_referral(), passing @ref->node_name directly to
cifs_build_devname() and smb3_parse_devname() copies UTF-8 bytes into
ctx->UNC and ctx->prepath (and mixes encodings when @prepath from
@full_path is also non-empty). On mounts using a non-UTF-8 iocharset
such as iso8859-1, subsequent path checks re-encode these strings to
UTF-16LE using local_nls, corrupting non-ASCII characters on the wire
and causing initial mount to fail with -ENOENT.

Convert @ref->node_name from cache_cp to ctx->local_nls with
dfs_cache_local_path() before building the device name so ctx->UNC and
ctx->prepath stay in the mount charset.

Tested against Samba with iocharset=iso8859-1 and iocharset=utf8 for
both DFS link referrals with a non-ASCII target subpath and mounts with
an additional non-ASCII prepath, including reconnects.

Fixes: c870a8e70e68 ("cifs: handle different charsets in dfs cache")
Cc: stable@vger.kernel.org
Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/dfs.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -23,9 +23,10 @@
 int dfs_parse_target_referral(const char *full_path, const struct dfs_info3_param *ref,
 			      struct smb3_fs_context *ctx)
 {
-	int rc;
 	const char *prepath = NULL;
+	char *node_name = NULL;
 	char *path;
+	int rc;
 
 	if (!full_path || !*full_path || !ref || !ctx)
 		return -EINVAL;
@@ -40,7 +41,12 @@ int dfs_parse_target_referral(const char
 			prepath++;
 	}
 
-	path = cifs_build_devname(ref->node_name, prepath);
+	node_name = dfs_cache_local_path(ref->node_name, ctx->local_nls);
+	if (IS_ERR(node_name))
+		return PTR_ERR(node_name);
+
+	path = cifs_build_devname(node_name, prepath);
+	kfree(node_name);
 	if (IS_ERR(path))
 		return PTR_ERR(path);
 


