Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914965;
	b=Q8LQBszqxBwJqGB0t+bVAX/EkX+vDL2n+0MPHNUCx5JhLR976qWeh1Cb0bdE3LX2Z2TS
	 S3H51F7eX/5FCRstXt8edVUCdsrkhgxxDvxed2yzUqWS0bH0jZA9FUFZCe31dZBHOhEoF
	 C/dM5hRYxdNCy5WiIabnajj4oGK7KAtl4ixrMTK4llmW7GbIAoDczqOkcUFxmPcyPjEkg
	 K+7p6cmXBZj7iX7n8tEtHy1xdcPvJTbpDaA4EhRzNxLN3mLd+iIfh0gAtG5ncpSxrbmlD
	 qsERR5nMBvwkkpv/UGnYhGCFy6iSXDcmdMr78ktUUDQECZv7SviFjD8sxUk4TPldAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=at0/O5LPBXpmBUWqogT9Jfsxc1aMlQRmVQHhaGkYa9Q=;
	b=Nm3RcOyW2b9kYXMk9rb5911ILRYDPrU4uM846ZszPml6/JQeGgrSlQBSRWunOBZs4KTT
	 pL5aMLqrpecyMax/MR6cKtq70HRTR2A/haXSFPdVPsF6uznlhg0dWRMJzNpKydUtlzCjR
	 AAis2YQ1n4/Wz1nmvliTa+MI/qG4VcVBt3m/IcoBSn5fMvNZneQmcRTSea3e0larEflzS
	 NICinqqN6P9N4wyu/B6DY3RnXnLd4+Xb3A4cO1ppllhY1BhmBrY10BB2YexHZgp1RVSTd
	 7wFDxj8BAfq7l3/2bhodjo7Oz3b/ainWJxD6LoMwiOKqWubOetP8y6mE2O+sRP7mD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="roCL/Nor";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28307606A31A;
	Thu, 10 Dec 2026 15:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=roCL/Nor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C0B1F0092B;
	Thu, 10 Dec 2026 15:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914965;
	bh=at0/O5LPBXpmBUWqogT9Jfsxc1aMlQRmVQHhaGkYa9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=roCL/Nor9MfA6UUiiqsmHYN02KAr/Ts+JVQJArzWKXnn3RqGC7MwbNgSnauLRLk3r
	 AXY3yoyWZadvV221aaPJgz54ld0F9A8maZkUJvrb9ou8YCEGwCPqLzfhR8esrVFgNw
	 nsFoqP2ktNP4Osd0x5uueWqgTwRLS57rqawnCgLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Protopopov <aspsk@isovalent.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 455/592] bpf: Add a __btf_get_by_fd helper
Date: Thu, 10 Dec 2026 14:38:46 +0100
Message-ID: <20261210134043.795325463@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Anton Protopopov <aspsk@isovalent.com>

[ Upstream commit 4e885fab7164689f031a6c73522a3d91674c5bdc ]

Add a new helper to get a pointer to a struct btf from a file
descriptor. This helper doesn't increase a refcnt. Add a comment
explaining this and pointing to a corresponding function which
does take a reference.

Signed-off-by: Anton Protopopov <aspsk@isovalent.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20241213130934.1087929-2-aspsk@isovalent.com
Stable-dep-of: 419c69483a62 ("bpf: Limit reads of variables of the kernel")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf.h | 17 +++++++++++++++++
 kernel/bpf/btf.c    | 11 +++--------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 34a0e4c0ec60d..0066e0984c5dd 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2317,6 +2317,14 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
 
+/*
+ * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
+ * descriptor and return a corresponding map or btf object.
+ * Their names are double underscored to emphasize the fact that they
+ * do not increase refcnt. To also increase refcnt use corresponding
+ * bpf_map_get() and btf_get_by_fd() functions.
+ */
+
 static inline struct bpf_map *__bpf_map_get(struct fd f)
 {
 	if (fd_empty(f))
@@ -2326,6 +2334,15 @@ static inline struct bpf_map *__bpf_map_get(struct fd f)
 	return fd_file(f)->private_data;
 }
 
+static inline struct btf *__btf_get_by_fd(struct fd f)
+{
+	if (fd_empty(f))
+		return ERR_PTR(-EBADF);
+	if (unlikely(fd_file(f)->f_op != &btf_fops))
+		return ERR_PTR(-EINVAL);
+	return fd_file(f)->private_data;
+}
+
 void bpf_map_inc(struct bpf_map *map);
 void bpf_map_inc_with_uref(struct bpf_map *map);
 struct bpf_map *__bpf_map_inc_not_zero(struct bpf_map *map, bool uref);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 94ad886503643..1f6d4827ad39a 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7993,14 +7993,9 @@ struct btf *btf_get_by_fd(int fd)
 	struct btf *btf;
 	CLASS(fd, f)(fd);
 
-	if (fd_empty(f))
-		return ERR_PTR(-EBADF);
-
-	if (fd_file(f)->f_op != &btf_fops)
-		return ERR_PTR(-EINVAL);
-
-	btf = fd_file(f)->private_data;
-	refcount_inc(&btf->refcnt);
+	btf = __btf_get_by_fd(f);
+	if (!IS_ERR(btf))
+		refcount_inc(&btf->refcnt);
 
 	return btf;
 }
-- 
2.53.0



