Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436422;
	b=GmAVzj/Fmn0yW5w2BC9uaxUrhp8iVGk/jLPbdEohphlCeEM5V/wSGAgQDZOn4wuokYZ0
	 w8U4fxRr0mtzpYWQBJu7/+NLahtyEvoIL3XA3BZMnVCUhLBZbthA6SmZfrM4xKrnqfLkg
	 dOjf3Rco2Pqr3gnh5HDHtbe2TezDHf9m+GfqaaK+thhEWjIoeHXJVgOfP33H2NyObHHj+
	 TDwlxyR+4yk1A54WBvMqXViuv5babY7QL/MdWqrR8bc5502AjO0s/45BP9w3KmafvJRzn
	 REfzZ4Y8A8ARqopnLflqh2HsUS4gwyRNfjCtu92kZcsHwz2JAPlpLpo5kONeYmqV+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5vcHygjYyy9OA3rOq8y8HpqVJcmQjQgPoqdSCeOT0e0=;
	b=3TX7zzwt1wcxfhDoaAmU9l5o/bietoJTONLYSsIIOCT2CE8gOTwB4vWwPK2/eMvGPwiP
	 B5CO81ViXOBzP5FbobuAWeckhvOEDsda2PzE++hkJ4a8J8FO/NDu/Vjyf2ER4P8oNmKln
	 2X8g5UW7DBv1ZZ3IzVYy1XsYeOcD3EmF6zqNP9nRA944fp2rNuGNl4GPMggWsYAqsLskd
	 PmbiAvPk0a7t60RbObJLuTSJ8h0wxO5MyJxJ5j+P6G6Poz5f+5uCBQdrb2mWvaYTtrNN4
	 Sav0zwGNdbQfoZ5ccZv5JL/Ost/yZA05BuF2xKdI4QG901QR2nTbIbkvp4gHk4jfmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOsTHrby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFE7606A33D;
	Wed, 16 Dec 2026 15:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOsTHrby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E39A01F00936;
	Wed, 16 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436422;
	bh=5vcHygjYyy9OA3rOq8y8HpqVJcmQjQgPoqdSCeOT0e0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jOsTHrbytqRTUq6LGcrMGaOzEna+8yHgYHoAHRBgtbzNvOp4niRQlpsGkFEyySWzc
	 /9Q9UW7853gpB8j1CN3Y9cwOYex5SQLhfRf0Na2r+X7BD6fQaofMHsLCyo+DsYcuGr
	 l74SRqsZftAxgb+wT0uP4+43L9wqnwKO/GqbuYgw=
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
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1050/1124] smb: smbdirect: use separate cqes for MR registration and invalidation
Date: Wed, 16 Dec 2026 15:53:11 +0100
Message-ID: <20261216145409.078493145@linuxfoundation.org>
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

commit 108fabae9ab2430f29bc0510b158c92506f6331f upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/mr.c     |   12 ++++++------
 fs/smb/smbdirect/socket.h |    9 ++++++++-
 2 files changed, 14 insertions(+), 7 deletions(-)

--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -242,7 +242,7 @@ again:
 static void smbdirect_connection_mr_io_register_done(struct ib_cq *cq, struct ib_wc *wc)
 {
 	struct smbdirect_mr_io *mr =
-		container_of(wc->wr_cqe, struct smbdirect_mr_io, cqe);
+		container_of(wc->wr_cqe, struct smbdirect_mr_io, reg_cqe);
 	struct smbdirect_socket *sc = mr->socket;
 
 	if (wc->status != IB_WC_SUCCESS) {
@@ -256,7 +256,7 @@ static void smbdirect_connection_mr_io_r
 static void smbdirect_connection_mr_io_local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
 {
 	struct smbdirect_mr_io *mr =
-		container_of(wc->wr_cqe, struct smbdirect_mr_io, cqe);
+		container_of(wc->wr_cqe, struct smbdirect_mr_io, inv_cqe);
 	struct smbdirect_socket *sc = mr->socket;
 
 	mr->state = SMBDIRECT_MR_INVALIDATED;
@@ -373,8 +373,8 @@ smbdirect_connection_register_mr_io(stru
 		ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	reg_wr = &mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
-	mr->cqe.done = smbdirect_connection_mr_io_register_done;
-	reg_wr->wr.wr_cqe = &mr->cqe;
+	mr->reg_cqe.done = smbdirect_connection_mr_io_register_done;
+	reg_wr->wr.wr_cqe = &mr->reg_cqe;
 	reg_wr->wr.num_sge = 0;
 	reg_wr->wr.send_flags = IB_SEND_SIGNALED;
 	reg_wr->mr = mr->mr;
@@ -494,8 +494,8 @@ lock_again:
 
 		/* Need to finish local invalidation before returning */
 		wr->opcode = IB_WR_LOCAL_INV;
-		mr->cqe.done = smbdirect_connection_mr_io_local_inv_done;
-		wr->wr_cqe = &mr->cqe;
+		mr->inv_cqe.done = smbdirect_connection_mr_io_local_inv_done;
+		wr->wr_cqe = &mr->inv_cqe;
 		wr->num_sge = 0;
 		wr->ex.invalidate_rkey = mr->mr->rkey;
 		wr->send_flags = IB_SEND_SIGNALED;
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -819,7 +819,14 @@ enum smbdirect_mr_state {
 
 struct smbdirect_mr_io {
 	struct smbdirect_socket *socket;
-	struct ib_cqe cqe;
+	/*
+	 * Separate completion entries for IB_WR_REG_MR and IB_WR_LOCAL_INV:
+	 * smbdirect_connection_deregister_mr_io() can post the LOCAL_INV
+	 * before the REG_MR completion was polled, and with a shared entry
+	 * that completion would then already run the LOCAL_INV handler.
+	 */
+	struct ib_cqe reg_cqe;
+	struct ib_cqe inv_cqe;
 
 	/*
 	 * We can have up to two references:


