Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436414;
	b=t27pA3lwHnbfP6gu8fdXjuR4EO9Z7xPc9Ap8nt7gVbbKGms6KBYwmFHMdGO72m+5T5/S
	 EoCJupmk6cRpqHJNgj5ou5K+ja4F6iSa2HNRdxfvid9aigPwwd97/bSxxPSzwGtK/6vb+
	 oKfaPSF+fnLQmhYeUWcO2q7oQqofD4l0FWU/HfLbf1Wu2F9eDzdrUY302c6H3Y/P4EkRZ
	 TVt4BJbYhIjCWnq85EJJszLZYuQHjjhuzEE2IEMWFxXXOdi/vJl+J8FQAoLdMM86oGWnr
	 Pnf+agtbKN6Rzj8GE8MB1FsrrW9fh8ABarOUqgCf6BqanIiHGnoQJKSYPW1XCm3rrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bzx/WcAX4Ha9vdcYs8OqA61R634jdHVyQtIP0iW8dqI=;
	b=HWazKsDVI23KLCu/qw4BtaaM77X1laBBNj6g7vg6/luTFSUdRlqCWSwHik3ov6Q6srRh
	 EtWgyYzqey3jJb61yKIWgBi66AinDk8e59fpEAZ5UWEd1AMiMnrd0Y+xQpUVeEUCAD8Tw
	 xm1QqwsIB+t4Aq6JliFe110h7NTjOXekcz8aHOMGs55UYYt0oYqJ2GVgJLRYwFw7AQcFt
	 1FRjWywMBTeKeu0/i5FTRqm03T0MeTFV+9sqDRpUo4X2ELUWMsAT/CBDs3Hps+ANTSm2D
	 7kuTOUve36/xPYceZkzy02LMALbuSG2E2cH6+g+oIgFQsZTwT5DWyuszjdFRMvNwYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QP70h0wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2876B606A32D;
	Wed, 16 Dec 2026 15:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QP70h0wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827281F01562;
	Wed, 16 Dec 2026 15:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436414;
	bh=Bzx/WcAX4Ha9vdcYs8OqA61R634jdHVyQtIP0iW8dqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QP70h0wm95bAb6H1WIsZeRdWmlxvffrhODB2mYvg0HZjRR+lyJ2cjnePIZtWGiice
	 ACLQpmEJp5w6X25F6z2ymUjYECIu7qlberxZF+yeXzbadrGhbVO9tDqIQ3XBMSlt5Z
	 AhIt60hWJXBIZItDid9PVaNHCqSTTUeR8kxk/08k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	David Howells <dhowells@redhat.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1047/1124] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
Date: Wed, 16 Dec 2026 15:53:08 +0100
Message-ID: <20261216145408.999979656@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

commit 212c013e74c4eb2406ff84149dba69b07df2c8eb upstream.

smbdirect_connection_register_mr_io() ignored the return value of
smbdirect_iter_to_sgt(), so a failing extract_iter_to_sg() went on
with an incomplete or empty sg table. Fail the registration instead.

Fixes: d08089f649a0 ("cifs: Change the I/O paths to use an iterator rather than a page list")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: David Howells <dhowells@redhat.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/mr.c |   21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -242,15 +242,24 @@ static int smbdirect_iter_to_sgt(struct
 				 struct sg_table *sgt,
 				 unsigned int max_sg)
 {
-	int ret;
+	size_t len = iov_iter_count(iter);
+	ssize_t ret;
 
 	memset(sgt->sgl, 0, max_sg * sizeof(struct scatterlist));
 
-	ret = extract_iter_to_sg(iter, iov_iter_count(iter), sgt, max_sg, 0);
+	ret = extract_iter_to_sg(iter, len, sgt, max_sg, 0);
 	WARN_ON(ret < 0);
 	if (sgt->nents > 0)
 		sg_mark_end(&sgt->sgl[sgt->nents - 1]);
 
+	/*
+	 * Kernel iterators return the bytes extracted so far if the
+	 * extraction stopped early, an MR covering only a part of the
+	 * buffer must not be registered.
+	 */
+	if (ret >= 0 && ret != len)
+		return -EIO;
+
 	return ret;
 }
 
@@ -298,7 +307,13 @@ smbdirect_connection_register_mr_io(stru
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
 		"num_pages=%u count=%zu depth=%u\n",
 		num_pages, iov_iter_count(iter), sp->max_frmr_depth);
-	smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	ret = smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	if (ret < 0) {
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
+			"smbdirect_iter_to_sgt() num_pages=%u dir=%x ret=%d (%1pe)\n",
+			num_pages, mr->dir, ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
+		goto dma_map_error;
+	}
 
 	num_mapped = ib_dma_map_sg(sc->ib.dev, mr->sgt.sgl, mr->sgt.nents, mr->dir);
 	if (!num_mapped) {


