Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869191;
	b=XbXCECV/rqeYibXbgjHOvhd8ENeRt0H1ytmj8aiMqp3jhUBYe0C4SUT1W8h65k1QpMNI
	 CF3PPNHHHQNcUqRuxCPMl97DVHmYNztEzTlpqPqRqLmf6Jf48e7ldndEJs77NCoy+NC/H
	 6s25keAxZerKEvNhY1ld1Ibz7MSaGna+waYQwVbtsQsbelbMFMRDRMUIcIXp6+d0dpbP1
	 mgY9VUTmAm/wnI0JeUsWEY0HTuBB6ZwKbQLbNmokaMiJuUxT/2Mjy1KvQgqcgGmJNTMkJ
	 MDCgnEiPxrUPE2S4D+v/evCUygbnA6y/gg/Iu42UzXTBviLaPwjWcjQIjHpyqD6YFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I0NuSu4LFUKYSz6ryMiL8nuMZaN0UBRTtcTc4WQOsu8=;
	b=O6PB3M2S8KXGm4wn9dg2XK4jlQre34OjkgYj/B5m1vYCwo6Z3M+E8uZAjeMDOUIzZlax
	 8Y17cCAJi1+in4F5D1b7xKH1DsG4ddpiN+udc0U7tkFugIzl9ZiUODr+F6OuTVKm3Txxi
	 gU5rRCDXEl4GB+gTK0VVaf3wqAPP7AGQwJpvOIUPeBa8QL3LZfpZ0GZZQI81ERS+8oVIW
	 rvBWV/Anuld0CJiaK4XoCEPQEcu3d+4HX1Nz0yc0iabEwlgUiaQvSCmPzZGMv0Z7FQwJy
	 LxjHDURUi4QSn05E3/+qj2aVA3KPg5WFE/ZBXhy8isMsStatkdRSjsvg1n8EFvj/PAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bFh6Z7Ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281F3606A31A;
	Mon, 21 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bFh6Z7Ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3C41F000D9;
	Mon, 21 Dec 2026 16:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869191;
	bh=I0NuSu4LFUKYSz6ryMiL8nuMZaN0UBRTtcTc4WQOsu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bFh6Z7FtjiieuOZTIs/x3oKZNLWC4+r3ip+ZtS4XmGkFCgcTXgyonYm8j0Wd+Tm69
	 ZcyFPG3kpj1QzxomZGC/Q4q4cMqZYsFazJiRtT/fm8sGsAFULz3CjWR+1wzYdNfZbv
	 gH6tHMCpFkLJ2h5aMWoadceZjf61vIC3mxhVOwco=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@bacik.io>,
	Tejun Heo <tj@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 297/359] kernfs: dont take a failed id allocation for a wrap
Date: Mon, 21 Dec 2026 16:53:17 +0100
Message-ID: <20261221155112.941333779@linuxfoundation.org>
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

From: Josef Bacik <josef@bacik.io>

[ Upstream commit fd2bb2e50a0684df2df39ae0c151d60383c415b1 ]

After one failed id allocation every new node of that kernfs root gets an
inode number above 32 bits on a 64 bit kernel, and the 32 bit stat() and
getdents() fail on it with EOVERFLOW until the root goes away.

__kernfs_new_node() stores the result of idr_alloc_cyclic() in the u32
last_id_lowbits even when it is an errno. The next id is below that
value, so id_highbits is incremented as if the low bits had wrapped.

Reproduced with failslab on radix_tree_node while making cgroups, the
inode number of the first cgroup made after the ENOMEM:

    before: 0x1000002c0
    after:  0x2c0

Getting the last id once more is a wrap as well, and the stored errno
covered for that after an ENOSPC.

Fix by only recording ids that were allocated, and by counting an id
equal to the last one as a wrap.

Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io
Acked-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/kernfs/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 2dbd09888f81b..c4ee80717cca5 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -672,10 +672,12 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
-	if (ret >= 0 && ret < root->last_id_lowbits)
-		root->id_highbits++;
+	if (ret >= 0) {
+		if (ret <= root->last_id_lowbits)
+			root->id_highbits++;
+		root->last_id_lowbits = ret;
+	}
 	id_highbits = root->id_highbits;
-	root->last_id_lowbits = ret;
 	spin_unlock(&root->kernfs_idr_lock);
 	idr_preload_end();
 	if (ret < 0)
-- 
2.53.0



