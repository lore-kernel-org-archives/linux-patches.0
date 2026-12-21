Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869558;
	b=O1m3Xmq4tut7VjJTcSr2h0ycEjQQAUOFj3nwazariRjLuiwDHYyrebNW6mRhwNs4+Yum
	 mIQNc0mDc1HGwMMwGD721iWqX1Y3TdEQmxsFqOGYHld/eibLC48J2Lthat8awMi0U3aOz
	 t+m2Sfw0AtU+a8ScWZVBMSf/IoRsD7wIcNDqhZb75LKhb7hOt47pcb7quHXFW4pd4fh7r
	 aSpcDRocDJODMiQKrnlAch9yc1k5OUhKb1QkCkcfv1wopNXKvZxWaODUjhNMKQACBvnQB
	 B2W9m6wmc6XgUkfh5hFFRtUo+H8epHZN5KuhCa7vbDwLKzUJ97wVTCTpFlRn1pI2KsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=clmYMRqMnuUKTB7YL5OXIsP9Dqjcjll3gVu2sgwXF3g=;
	b=o5a94kK7OZ4XfnlbjCYqe4iDlVa51lL2P+4XCov2RZe/zMC8yf8yh+ZzrTVaijdgH8V8
	 2KemBqTXPZdxZ3DsDkpvTx0oF3tX9hRvkSM78VZat6WEs5TQ7BuGnu8PcRaBwXM7ZlZa1
	 w2bw/UUnV69DLDsPW6p+ktX9VtVuR7NQZymJcTqxuIHUBB4hra7MQLEbZaj8zidEZSrJa
	 8XGBJzqSYG7vlTE4Nda5CR6I2b6mK1mxtPL6KYPO0/qM+fPJjx57dNIyilaQmQW6IsDpA
	 l+BhsWkvXtXvk5QZ4YzwoyxWetvYptu40UcN5FMiE5ESpmirCIurACAthn4Fg9EtJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPiNKBMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BF1606A31A;
	Mon, 21 Dec 2026 16:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPiNKBMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC68C1F000DB;
	Mon, 21 Dec 2026 16:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869558;
	bh=clmYMRqMnuUKTB7YL5OXIsP9Dqjcjll3gVu2sgwXF3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aPiNKBMGTU/YUEmDSJ2R29DaLoWQlYCdkkQyE6OCv0s9pvK203Qqgrrf4O09vOaml
	 lge+MjtFw1E/FKswPCX/JbT6Z6CLCZAcn4yIGJRzobcv+nEMA6TXLHYXWYE+9EKMMf
	 9yyYjiwqaz58fUqCC1/tpXK11bsOfgXddPlm7eD4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Kalinin <nikolai@kalinidze.me>,
	Vladimir Petrzhikovskii <vladimir@dfb.sh>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 077/336] vdpa/mlx5: Bound the KLM count of the user MR
Date: Mon, 21 Dec 2026 16:50:18 +0100
Message-ID: <20261221155105.120532085@linuxfoundation.org>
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

From: Vladimir Petrzhikovskii <vladimir@dfb.sh>

commit 8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a upstream.

create_user_mr() builds one indirect MKey that covers the whole vhost
IOTLB. It fills each gap between two mappings with null KLMs, one per
GiB, and never checks the total number of KLMs against the device
limit, MLX5_CAP_GEN(log_max_klm_list_size).

With a virtio-IOMMU the guest chooses the IOVAs: the VMM (QEMU)
forwards each map the guest makes to the vhost-vDPA device. If the
guest maps one page at IOVA 0 and one at IOVA 2^58, the driver needs
more than 2^28 KLMs. create_indirect_key() computes the buffer size in
an int, which overflows: the driver allocates 336 bytes, and
fill_indir() then writes 16 bytes per KLM, 4 GiB in total, far past
the end of the buffer.

For a huge gap the count is also wrong: the number of null KLMs of one
gap does not fit in the int that holds it, and rounding the gap up to
whole GiB wraps.

Refuse a map that needs more KLMs than the device supports, or more
than fit in a CREATE_MKEY command, before any key is created. A normal
guest is unaffected: memory at 0-3 GiB and 4-68 GiB needs 68 KLMs.

Found by an LLM code review agent auditing vhost-vDPA backends. We have
no mlx5 hardware, so the fix is untested on it.

Fixes: 94abbccdf291 ("vdpa/mlx5: Add shared memory registration code")
Cc: stable@vger.kernel.org
Co-developed-by: Nikolai Kalinin <nikolai@kalinidze.me>
Signed-off-by: Nikolai Kalinin <nikolai@kalinidze.me>
Signed-off-by: Vladimir Petrzhikovskii <vladimir@dfb.sh>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261120-b4-mlx5-klm-v2-1-5b37ace483ff@dfb.sh>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vdpa/mlx5/core/mlx5_vdpa.h |    2 +-
 drivers/vdpa/mlx5/core/mr.c        |   23 ++++++++++++++++++++---
 2 files changed, 21 insertions(+), 4 deletions(-)

--- a/drivers/vdpa/mlx5/core/mlx5_vdpa.h
+++ b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
@@ -32,7 +32,7 @@ struct mlx5_vdpa_mr {
 	/* list of direct MRs descendants of this indirect mr */
 	struct list_head head;
 	unsigned long num_directs;
-	unsigned long num_klms;
+	u64 num_klms;
 
 	struct vhost_iotlb *iotlb;
 
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -206,6 +206,15 @@ static int klm_byte_size(int nklms)
 	return 16 * ALIGN(nklms, 4);
 }
 
+#define MLX5_VDPA_MAX_KLMS_INLEN \
+	ALIGN_DOWN((INT_MAX - MLX5_ST_SZ_BYTES(create_mkey_in)) / 16, 4)
+
+static u64 max_klms(struct mlx5_vdpa_dev *mvdev)
+{
+	return min_t(u64, BIT_ULL(MLX5_CAP_GEN(mvdev->mdev, log_max_klm_list_size)),
+		     MLX5_VDPA_MAX_KLMS_INLEN);
+}
+
 #define MLX5_VDPA_MTT_ALIGN 16
 
 static int create_direct_keys(struct mlx5_vdpa_dev *mvdev, struct mlx5_vdpa_mr *mr)
@@ -502,6 +511,7 @@ static int create_user_mr(struct mlx5_vd
 {
 	struct mlx5_vdpa_direct_mr *dmr;
 	struct mlx5_vdpa_direct_mr *n;
+	u64 klm_limit = max_klms(mvdev);
 	struct vhost_iotlb_map *map;
 	u32 pperm = U16_MAX;
 	u64 last = U64_MAX;
@@ -509,7 +519,7 @@ static int create_user_mr(struct mlx5_vd
 	u64 pe = U64_MAX;
 	u64 start = 0;
 	int err = 0;
-	int nnuls;
+	u64 nnuls;
 
 	INIT_LIST_HEAD(&mr->head);
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
@@ -523,8 +533,8 @@ static int create_user_mr(struct mlx5_vd
 					/* We have a hole in the map. Check how
 					 * many null keys are required to fill it.
 					 */
-					nnuls = MLX5_DIV_ROUND_UP_POW2(map->start - pe,
-								       LOG_MAX_KLM_SIZE);
+					nnuls = DIV_ROUND_UP_POW2(map->start - pe,
+								  MAX_KLM_SIZE);
 					mr->num_klms += nnuls;
 				}
 				err = add_direct_chain(mvdev, mr, ps, pe - ps, pperm, iotlb);
@@ -540,6 +550,13 @@ static int create_user_mr(struct mlx5_vd
 	if (err)
 		goto err_chain;
 
+	if (mr->num_klms > klm_limit) {
+		mlx5_vdpa_warn(mvdev, "map needs %llu KLMs, limit is %llu\n",
+			       mr->num_klms, klm_limit);
+		err = -E2BIG;
+		goto err_chain;
+	}
+
 	err = create_direct_keys(mvdev, mr);
 	if (err)
 		goto err_chain;


