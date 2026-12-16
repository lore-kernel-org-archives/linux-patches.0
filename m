Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436400;
	b=SsTGVp6MyLhPrYVS87ayHIjQCALH6R2hyAc+k9e9+OyoqmFAu5Isw130TanMSBDyRvU4
	 SK8FH9E2cY+r1vIbq4f+FdPrsN7nW7XyKPHweZFaxdUPA6cCBLJkTgn4GJfjdaEtM8Ztz
	 IfQdj1Ebi7LFXBRXNp2OAoGv4DBxVpm1NphYHx/ILbLmpOgTe+JwgvMIHENt0NbwbZTrv
	 1aQP8xxY6T2v3lRAyWPLIb/Ej9AYh2GLyriniZs/6y5w2rgT9CCm/Fo+LWg3uAWuqhVTH
	 MMN7T0mwNpAC4f9ZMv+UMiv5F784MuCyCWMSLIIcatxA5/en6skClR/Vbn+u9K9esGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v4odFnaEXGLmhemvOXJHGvHTU4CxtLx36HAfFGEUstk=;
	b=eEYTiGvttkaZF42D5Cwbziuup+ZFQNhRChwa4G1DOfP+blHH5KlKavtjI1lJGP3P31jr
	 CLnmy0+iTusQx1zF2dKNyoXP47MhXqdYFjZG30C7tA9SbwnltCz8893VbNdJa4idOaJzU
	 YLkKRkpZ96H8dIghF4TOhShpoHGoespBlgjTKh8aHFf8y4fScUHYl4UDNij35JgAXV4zi
	 uvyKIu4I/4cXFfgMboHLAIV1il5U6hIZszlgNwMwtdKCIw7VL832rGVx50atdUQlYVCsL
	 gr+LX4mDQLRWMfzz2hMMN6wcvWTnWPu2o//kHZtCehYyvUXR2gfD5kuzejyePorlONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6DfW52L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F85606A333;
	Wed, 16 Dec 2026 15:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6DfW52L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04CC1F00936;
	Wed, 16 Dec 2026 15:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436400;
	bh=v4odFnaEXGLmhemvOXJHGvHTU4CxtLx36HAfFGEUstk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6DfW52Lb6aiR9AeDFe6RRmWbv117Zi7nPcQIQJdJthrU6EBeteViIRKAI8oA1UID
	 jpVqYGjXMzSLTVO8f9/Z6gQiEHhK30C7JqGuOMb2e3x+/iG1sqmL2XRCeGYUSWsGgv
	 UpfyXX0iaBnLA86G3CZd6S1MBbbvhjwhk9rG7E7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot+sashiko@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1042/1124] smb: client: dont use server->smbd_conn without a reference or lock
Date: Wed, 16 Dec 2026 15:53:03 +0100
Message-ID: <20261216145408.869583927@linuxfoundation.org>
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

commit 34e616231b295ba71371d4dfcf47f677639e7597 upstream.

smbd_get_parameters(), smbd_register_mr() and smbd_debug_proc_show()
used server->smbd_conn without any locking, while
cifs_abort_connection() can destroy it via smbd_destroy() at any
time, which frees the smbd_connection and releases the smbdirect
socket.

smbd_register_mr() now uses the new smbd_get_socket() and
smbd_put_socket(), which take and drop a reference on the socket of
server->smbd_conn under server->srv_lock via smbdirect_socket_get()
and smbdirect_socket_put(). Once the connection is destroyed, the
socket is no longer connected, so
smbdirect_connection_register_mr_io() fails gracefully. A registered
mr has its own reference counting.

smbd_debug_proc_show() is called with cifs_tcp_ses_lock held, so it
holds server->srv_lock instead, which prevents server->smbd_conn from
being destroyed.

smbd_get_parameters() returned a pointer into the socket, which can't
be kept valid for the callers. Now it copies the parameters into a
caller-provided struct under server->srv_lock, so each caller gets its
own stable snapshot. If there's no connection (anymore), the snapshot
is filled with zeros. This also fixes a possible NULL pointer
dereference in smb2_negotiate_wsize() and smb2_negotiate_rsize(),
which called smbd_get_parameters(server->smbd_conn) without checking
server->smbd_conn, e.g. during a reconnect. The per-caller snapshot
also avoids a torn read, where a concurrent connection drop could zero
the parameters mid-use, e.g. underflowing a zero
max_fragmented_send_size in those functions or reading max_frmr_depth
as 0.

smbd_send() is called under cifs_server_lock(), so it uses
smbdirect_socket_get_current_parameters() directly.

Fixes: b8aef8c8808c ("smb: client: make use of smbdirect_socket_create_kern()/smbdirect_socket_release()")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot+sashiko@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1791225453.git.metze%40samba.org
Closes: https://sashiko.dev/#/bug/linux-211bb822-8907-4243-9dd3-da2595595552
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/file.c      |   12 +++---
 fs/smb/client/smb2ops.c   |   16 ++++----
 fs/smb/client/smbdirect.c |   91 +++++++++++++++++++++++++++++++++++++++-------
 fs/smb/client/smbdirect.h |    3 +
 4 files changed, 94 insertions(+), 28 deletions(-)

--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -305,10 +305,10 @@ out:
 
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->smbd_conn) {
-		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server);
+		struct smbdirect_socket_parameters sp;
 
-		stream->sreq_max_segs = sp->max_frmr_depth;
+		smbd_get_parameters(server, &sp);
+		stream->sreq_max_segs = sp.max_frmr_depth;
 	}
 #endif
 }
@@ -454,10 +454,10 @@ static int cifs_prepare_read(struct netf
 
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->smbd_conn) {
-		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server);
+		struct smbdirect_socket_parameters sp;
 
-		rreq->io_streams[0].sreq_max_segs = sp->max_frmr_depth;
+		smbd_get_parameters(server, &sp);
+		rreq->io_streams[0].sreq_max_segs = sp.max_frmr_depth;
 	}
 #endif
 	return 0;
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -516,9 +516,9 @@ smb3_negotiate_wsize(struct cifs_tcon *t
 	wsize = min_t(unsigned int, wsize, server->max_write);
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->rdma) {
-		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server);
+		struct smbdirect_socket_parameters sp;
 
+		smbd_get_parameters(server, &sp);
 		if (server->sign)
 			/*
 			 * Account for SMB2 data transfer packet header and
@@ -526,12 +526,12 @@ smb3_negotiate_wsize(struct cifs_tcon *t
 			 */
 			wsize = min_t(unsigned int,
 				wsize,
-				sp->max_fragmented_send_size -
+				sp.max_fragmented_send_size -
 					SMB2_READWRITE_PDU_HEADER_SIZE -
 					sizeof(struct smb2_transform_hdr));
 		else
 			wsize = min_t(unsigned int,
-				wsize, sp->max_read_write_size);
+				wsize, sp.max_read_write_size);
 	}
 #endif
 	if (!(server->capabilities & SMB2_GLOBAL_CAP_LARGE_MTU))
@@ -567,9 +567,9 @@ smb3_negotiate_rsize(struct cifs_tcon *t
 	rsize = min_t(unsigned int, rsize, server->max_read);
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->rdma) {
-		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server);
+		struct smbdirect_socket_parameters sp;
 
+		smbd_get_parameters(server, &sp);
 		if (server->sign)
 			/*
 			 * Account for SMB2 data transfer packet header and
@@ -577,12 +577,12 @@ smb3_negotiate_rsize(struct cifs_tcon *t
 			 */
 			rsize = min_t(unsigned int,
 				rsize,
-				sp->max_fragmented_recv_size -
+				sp.max_fragmented_recv_size -
 					SMB2_READWRITE_PDU_HEADER_SIZE -
 					sizeof(struct smb2_transform_hdr));
 		else
 			rsize = min_t(unsigned int,
-				rsize, sp->max_read_write_size);
+				rsize, sp.max_read_write_size);
 	}
 #endif
 
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -362,17 +362,58 @@ socket_init_failed:
 	return ERR_PTR(ret);
 }
 
-const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server)
+/*
+ * server->smbd_conn can be destroyed by cifs_abort_connection()
+ * at any time, so we take a reference on its socket while we use
+ * it. server->smbd_conn is changed under server->srv_lock,
+ * see smbd_set_connection() and smbd_destroy().
+ *
+ * Once the connection is destroyed, the socket is no longer
+ * connected, so the smbdirect functions fail gracefully.
+ *
+ * smbd_put_socket() may free the socket, so this
+ * can only be used in process context.
+ */
+static struct smbdirect_socket *smbd_get_socket(struct TCP_Server_Info *server)
 {
-	struct smbd_connection *conn = server->smbd_conn;
+	struct smbdirect_socket *sc = NULL;
 
-	if (unlikely(!conn->socket)) {
-		static const struct smbdirect_socket_parameters zero_params;
-
-		return &zero_params;
+	spin_lock(&server->srv_lock);
+	if (server->smbd_conn && server->smbd_conn->socket) {
+		sc = server->smbd_conn->socket;
+		smbdirect_socket_get(sc);
 	}
+	spin_unlock(&server->srv_lock);
+
+	return sc;
+}
 
-	return smbdirect_socket_get_current_parameters(conn->socket);
+static void smbd_put_socket(struct smbdirect_socket *sc)
+{
+	if (sc)
+		smbdirect_socket_put(sc);
+}
+
+/*
+ * Copy the current smbdirect socket parameters into *sp, so each caller
+ * gets its own stable snapshot. server->smbd_conn and its socket can be
+ * destroyed at any time, so we can't return a pointer into the socket,
+ * and a single shared copy would be torn by a concurrent update.
+ *
+ * The copy is done under server->srv_lock, which also prevents
+ * server->smbd_conn from being destroyed, see smbd_destroy().
+ *
+ * If there's no connection (anymore), *sp is filled with zeros.
+ */
+void smbd_get_parameters(struct TCP_Server_Info *server,
+			 struct smbdirect_socket_parameters *sp)
+{
+	spin_lock(&server->srv_lock);
+	if (server->smbd_conn && server->smbd_conn->socket)
+		*sp = *smbdirect_socket_get_current_parameters(server->smbd_conn->socket);
+	else
+		memset(sp, 0, sizeof(*sp));
+	spin_unlock(&server->srv_lock);
 }
 
 struct smbd_connection *smbd_get_connection(
@@ -400,6 +441,9 @@ struct smbd_connection *smbd_get_connect
 	if (IS_ERR(ret))
 		return ret;
 
+	/*
+	 * ret is not published in server->smbd_conn yet
+	 */
 	sp = smbdirect_socket_get_current_parameters(ret->socket);
 
 	server->rdma_readwrite_threshold =
@@ -445,7 +489,13 @@ int smbd_send(struct TCP_Server_Info *se
 {
 	struct smbd_connection *info = server->smbd_conn;
 	struct smbdirect_socket *sc = info->socket;
-	const struct smbdirect_socket_parameters *sp = smbd_get_parameters(server);
+	/*
+	 * We're called under cifs_server_lock(), so
+	 * server->smbd_conn can't be destroyed while
+	 * we use it.
+	 */
+	const struct smbdirect_socket_parameters *sp =
+		smbdirect_socket_get_current_parameters(sc);
 	struct smb_rqst *rqst;
 	struct iov_iter iter;
 	struct smbdirect_send_batch_storage bstorage;
@@ -549,13 +599,19 @@ struct smbdirect_mr_io *smbd_register_mr
 				 struct iov_iter *iter,
 				 bool writing, bool need_invalidate)
 {
-	struct smbd_connection *info = server->smbd_conn;
-	struct smbdirect_socket *sc = info->socket;
+	struct smbdirect_socket *sc = smbd_get_socket(server);
+	struct smbdirect_mr_io *mr = NULL;
 
-	if (!smbdirect_connection_is_connected(sc))
-		return NULL;
+	/*
+	 * The mr has its own reference counting
+	 * and doesn't need the socket reference
+	 * once registered.
+	 */
+	if (sc && smbdirect_connection_is_connected(sc))
+		mr = smbdirect_connection_register_mr_io(sc, iter, writing, need_invalidate);
+	smbd_put_socket(sc);
 
-	return smbdirect_connection_register_mr_io(sc, iter, writing, need_invalidate);
+	return mr;
 }
 
 void smbd_mr_fill_buffer_descriptor(struct smbdirect_mr_io *mr,
@@ -580,7 +636,15 @@ void smbd_debug_proc_show(struct TCP_Ser
 	if (!server->rdma)
 		return;
 
+	/*
+	 * We're called with cifs_tcp_ses_lock held, so we
+	 * can't use smbd_get_socket(), but holding
+	 * server->srv_lock prevents server->smbd_conn
+	 * from being destroyed, see smbd_destroy().
+	 */
+	spin_lock(&server->srv_lock);
 	if (!server->smbd_conn) {
+		spin_unlock(&server->srv_lock);
 		seq_puts(m, "\nSMBDirect transport not available");
 		return;
 	}
@@ -588,6 +652,7 @@ void smbd_debug_proc_show(struct TCP_Ser
 	smbdirect_connection_legacy_debug_proc_show(server->smbd_conn->socket,
 						    server->rdma_readwrite_threshold,
 						    m);
+	spin_unlock(&server->srv_lock);
 }
 
 MODULE_IMPORT_NS("SMBDIRECT");
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -33,7 +33,8 @@ struct smbd_connection *smbd_get_connect
 void smbd_set_connection(struct TCP_Server_Info *server,
 			 struct smbd_connection *info);
 
-const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server);
+void smbd_get_parameters(struct TCP_Server_Info *server,
+			 struct smbdirect_socket_parameters *sp);
 
 /* Reconnect SMBDirect session */
 int smbd_reconnect(struct TCP_Server_Info *server);


