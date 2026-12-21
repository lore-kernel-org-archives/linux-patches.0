Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870107;
	b=mNnOIhCFNKlXCEyCUIP+rB2FhHC+m6aFQQHYR6/r1tyGZ/YGAXEIOowU42nym5VLsS3Z
	 Y5VAPNr6DtoV4Tfdw9xDCH2as8AZPGiZ94h20qUrIaZFJjp66E9OqYhMVzOI92X94UVO9
	 RWTPrFLeE8/q6uDIoCqiimqeBOH5CYxHXCIi13MBRr3huzIxAcdTNPiAGDlrdJ7gdy8ZF
	 B4RTjD5hK2jWQLqIYmCunCeziwE8rOVcUIclA6jpXgKwuu6Y0vLoTcJP21yoeW5/QFGPD
	 d9tojRFGeXyZdTPQ0BGdyCXwgszlUcBXJiH1EejSpt25iJOaG6tnkWv8xHvDYORUU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxGBFHjzRTBL6U2IZMZx7svYKUvKi1BhJ3kMcVg/irQ=;
	b=3294WgMcTvbY1fKU2UR+P0VvTyTfzNIvuOlhGbyR2+J/pbDUa585NtuhlZnNr0Nz6FP3
	 jX760H7XUjBdfJzqWMwdxjvSynI7JasLDVVvn7fjLDXtUgyeX3HsLzsrO5Lf3oY0KyUJc
	 BjJlpP0ntFuIeF0SrPTmC/IEFeMeGvx+4PjDSs/614f2WpC07iH4KEba1s3wMg40sup1M
	 +mi0loMtBCcwhaqNd6qJzjMnrlyjq4Bt+m6uBDyIFZqJaCz606gIE3gj3oxe7kh4V3oIW
	 vDORluZghTMjLPOpTZb2HDw4bJivZpCvFQ/3f1F5OoacWyOoQqATGSoDKonXZBpfMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFKgjDbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33CF606A31A;
	Mon, 21 Dec 2026 16:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFKgjDbb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177081F000DC;
	Mon, 21 Dec 2026 16:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870107;
	bh=YxGBFHjzRTBL6U2IZMZx7svYKUvKi1BhJ3kMcVg/irQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dFKgjDbbj/4ChYfWctT8kpIPwbbQPk2/REnAyqSGfErR4Z6LOszEE1viJN9BEmAJg
	 j7HsKC5tg03ZgGwX0p2XevAMCPkxJtvGLkwZQPRqk5W2pycIml1+JUgl94EWAd3GVG
	 SGIcfXHMYOO6UnfjEaqAep/+yGGkekyIGLjmL6wM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 303/336] smb: smbdirect: use separate cqes for MR registration and invalidation
Date: Mon, 21 Dec 2026 16:54:04 +0100
Message-ID: <20261221155110.417278481@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit 108fabae9ab2430f29bc0510b158c92506f6331f ]

smbdirect_connection_register_mr_io() posts a signaled IB_WR_REG_MR
with mr->cqe.done = smbdirect_connection_mr_io_register_done, and
smbdirect_connection_deregister_mr_io() reused the same mr->cqe for
IB_WR_LOCAL_INV, overwriting cqe.done with
smbdirect_connection_mr_io_local_inv_done.

If the deregistration happens before the REG_MR completion was
polled, that completion already ran local_inv_done(): it set the mr
to SMBDIRECT_MR_INVALIDATED and completed invalidate_done too early,
so the mr went back to SMBDIRECT_MR_READY (and ready.count++) while
the LOCAL_INV was still outstanding. Its real completion later set the
already reused mr to SMBDIRECT_MR_INVALIDATED again, leaving
ready.count counting mrs that are no longer READY, which can make
smbdirect_connection_get_mr_io() spin forever.

Rename mr->cqe to mr->reg_cqe and add a separate mr->inv_cqe for the
LOCAL_INV.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: adapted the patch to the pre-refactor SMB Direct code layout ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/smbdirect.c                  |   12 ++++++------
 fs/smb/common/smbdirect/smbdirect_socket.h |    9 ++++++++-
 2 files changed, 14 insertions(+), 7 deletions(-)

--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -2607,7 +2607,7 @@ int smbd_send(struct TCP_Server_Info *se
 static void register_mr_done(struct ib_cq *cq, struct ib_wc *wc)
 {
 	struct smbdirect_mr_io *mr =
-		container_of(wc->wr_cqe, struct smbdirect_mr_io, cqe);
+		container_of(wc->wr_cqe, struct smbdirect_mr_io, reg_cqe);
 	struct smbdirect_socket *sc = mr->socket;
 
 	if (wc->status) {
@@ -2980,8 +2980,8 @@ struct smbdirect_mr_io *smbd_register_mr
 	ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	reg_wr = &mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
-	mr->cqe.done = register_mr_done;
-	reg_wr->wr.wr_cqe = &mr->cqe;
+	mr->reg_cqe.done = register_mr_done;
+	reg_wr->wr.wr_cqe = &mr->reg_cqe;
 	reg_wr->wr.num_sge = 0;
 	reg_wr->wr.send_flags = IB_SEND_SIGNALED;
 	reg_wr->mr = mr->mr;
@@ -3050,7 +3050,7 @@ static void local_inv_done(struct ib_cq
 	struct ib_cqe *cqe;
 
 	cqe = wc->wr_cqe;
-	smbdirect_mr = container_of(cqe, struct smbdirect_mr_io, cqe);
+	smbdirect_mr = container_of(cqe, struct smbdirect_mr_io, inv_cqe);
 	smbdirect_mr->state = SMBDIRECT_MR_INVALIDATED;
 	if (wc->status != IB_WC_SUCCESS) {
 		log_rdma_mr(ERR, "invalidate failed status=%x\n", wc->status);
@@ -3084,8 +3084,8 @@ void smbd_deregister_mr(struct smbdirect
 
 		/* Need to finish local invalidation before returning */
 		wr->opcode = IB_WR_LOCAL_INV;
-		mr->cqe.done = local_inv_done;
-		wr->wr_cqe = &mr->cqe;
+		mr->inv_cqe.done = local_inv_done;
+		wr->wr_cqe = &mr->inv_cqe;
 		wr->num_sge = 0;
 		wr->ex.invalidate_rkey = mr->mr->rkey;
 		wr->send_flags = IB_SEND_SIGNALED;
--- a/fs/smb/common/smbdirect/smbdirect_socket.h
+++ b/fs/smb/common/smbdirect/smbdirect_socket.h
@@ -533,7 +533,14 @@ enum smbdirect_mr_state {
 
 struct smbdirect_mr_io {
 	struct smbdirect_socket *socket;
-	struct ib_cqe cqe;
+	/*
+	 * Separate completion entries for IB_WR_REG_MR and IB_WR_LOCAL_INV:
+	 * smbd_deregister_mr() can post the LOCAL_INV
+	 * before the REG_MR completion was polled, and with a shared entry
+	 * that completion would then already run the LOCAL_INV handler.
+	 */
+	struct ib_cqe reg_cqe;
+	struct ib_cqe inv_cqe;
 
 	/*
 	 * We can have up to two references:


