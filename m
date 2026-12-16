Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436403;
	b=MJv3uuD2ES4P6zlOgC0Abms0DCYsrgMgx8Iqr5FnBoYX6w6pvGXT5tUQwkkrxRnIo5qG
	 sf4ppEOLuK/3N4BPIvYlfub1+9eZ+uddRW1vAQNp+U4aB+NnYrCDtl6k/oHvp9QpSPWr/
	 qPJwJfp48YpIXgycN31gKI0TwNlNrxI9eTp9WcewMFZeLMd8oU8jU+imViTivsRM7VInj
	 QMIw0ErSk02vjD1s9MbP+87KaibW8PKJVU5KS6O1O4UFJ44i11cO921cf8R6goEeDvBR8
	 pkYW4Mp0vnEUSNgyFPctbsxVXMJtGqwD/00Z4USTFaNLLcI3nVkQLCXapklUp+lEjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8OZFZofa0gfsW9YMtIcrqloSPKv2wcWJ+4svZDqM9ms=;
	b=ZpEl1cIV7ET6pSNjLGmz5L3j2DV6Q19YOF/83OesDA3cWOHT5w14RQ1WOU+DGpdr6Ge8
	 SiRvs7q5H5YarWeXgDTPI9BsZL8Z0r35ZJXqNRBXu4vg+IFvR/UWJ4q24a6ieH5Fh7Xzc
	 OJTJD6RXpguTBkfDFYYSpEDceJ32sim2ougRFMUGEj8aMegZeDZ7kTypIzvqk+tnBkFrt
	 A6YidCS8VBIW+d8vQdOE72hdsJ8ON+eLuZJb88uE/ONAwlh2on40QEOQPnAopKmCL50hj
	 wg+vqP1xeiOvT/r9oj6CjdxxtZGMF0TM94VYyK0zaSVJ3hotMCcwCqlU7SeIVRiTfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pw7gYRc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D775606A336;
	Wed, 16 Dec 2026 15:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pw7gYRc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D481F01562;
	Wed, 16 Dec 2026 15:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436403;
	bh=8OZFZofa0gfsW9YMtIcrqloSPKv2wcWJ+4svZDqM9ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pw7gYRc4rRY4kzt7O7zDeNLro2b6dmKf0ohmfS/J6DJwYkdEn1vDtv1TnmZGB865y
	 rm1q4XbWMKHaKgRMRSA8gsCgwzg+2Jy3O3i1cm1VVJ86TgqB7LWS92jHFo/HTRQ3bA
	 I9a+Yhu55iJvdNacBGMMJPmNbuhxKUCsRvs+DcrM=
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
Subject: [PATCH 7.3 1043/1124] smb: client: dont use zero RDMA limits without a connection
Date: Wed, 16 Dec 2026 15:53:04 +0100
Message-ID: <20261216145408.897158988@linuxfoundation.org>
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

commit 854aacaa2b294d940ec3aadd348c9d8d4e2f7fcd upstream.

smbd_get_parameters() fills the parameters with zeros if there's no
connection (anymore), e.g. during a reconnect. With signing
smb3_negotiate_wsize() and smb3_negotiate_rsize() subtracted the
header sizes from the zero max_fragmented_send_size and
max_fragmented_recv_size, which underflows, so the RDMA limit was
lost, without signing they used the zero max_read_write_size.
cifs_prepare_write() and cifs_prepare_read() used the zero
max_frmr_depth for sreq_max_segs.

Let smbd_get_parameters() return -ENOTCONN in that case and only
apply the RDMA limits if it succeeded. cifs_negotiate_wsize() and
cifs_negotiate_rsize() only lower an already negotiated size, so the
limits of the last connection stay in place until
cifs_renegotiate_iosize() applies the ones of the new connection
after the reconnect.

Fixes: b8aef8c8808c ("smb: client: make use of smbdirect_socket_create_kern()/smbdirect_socket_release()")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot+sashiko@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d40006cd-d7c3-4ea8-8ebb-1bf2b55b0db0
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
 fs/smb/client/file.c      |    8 ++++----
 fs/smb/client/smb2ops.c   |   28 ++++++++++++++++++++--------
 fs/smb/client/smbdirect.c |   17 ++++++++++++-----
 fs/smb/client/smbdirect.h |    4 ++--
 4 files changed, 38 insertions(+), 19 deletions(-)

--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -307,8 +307,8 @@ out:
 	if (server->smbd_conn) {
 		struct smbdirect_socket_parameters sp;
 
-		smbd_get_parameters(server, &sp);
-		stream->sreq_max_segs = sp.max_frmr_depth;
+		if (smbd_get_parameters(server, &sp) == 0)
+			stream->sreq_max_segs = sp.max_frmr_depth;
 	}
 #endif
 }
@@ -456,8 +456,8 @@ static int cifs_prepare_read(struct netf
 	if (server->smbd_conn) {
 		struct smbdirect_socket_parameters sp;
 
-		smbd_get_parameters(server, &sp);
-		rreq->io_streams[0].sreq_max_segs = sp.max_frmr_depth;
+		if (smbd_get_parameters(server, &sp) == 0)
+			rreq->io_streams[0].sreq_max_segs = sp.max_frmr_depth;
 	}
 #endif
 	return 0;
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -510,15 +510,21 @@ smb3_negotiate_wsize(struct cifs_tcon *t
 {
 	struct TCP_Server_Info *server = tcon->ses->server;
 	unsigned int wsize;
+#ifdef CONFIG_CIFS_SMB_DIRECT
+	struct smbdirect_socket_parameters sp;
+#endif
 
 	/* start with specified wsize, or default */
 	wsize = ctx->got_wsize ? ctx->vol_wsize : SMB3_DEFAULT_IOSIZE;
 	wsize = min_t(unsigned int, wsize, server->max_write);
 #ifdef CONFIG_CIFS_SMB_DIRECT
-	if (server->rdma) {
-		struct smbdirect_socket_parameters sp;
-
-		smbd_get_parameters(server, &sp);
+	/*
+	 * Without a connection there are no RDMA limits, the zeros would
+	 * underflow below. The caller keeps the limits of the last
+	 * connection, see cifs_negotiate_wsize(), and
+	 * cifs_renegotiate_iosize() applies the ones of the next one.
+	 */
+	if (server->rdma && smbd_get_parameters(server, &sp) == 0) {
 		if (server->sign)
 			/*
 			 * Account for SMB2 data transfer packet header and
@@ -561,15 +567,21 @@ smb3_negotiate_rsize(struct cifs_tcon *t
 {
 	struct TCP_Server_Info *server = tcon->ses->server;
 	unsigned int rsize;
+#ifdef CONFIG_CIFS_SMB_DIRECT
+	struct smbdirect_socket_parameters sp;
+#endif
 
 	/* start with specified rsize, or default */
 	rsize = ctx->got_rsize ? ctx->vol_rsize : SMB3_DEFAULT_IOSIZE;
 	rsize = min_t(unsigned int, rsize, server->max_read);
 #ifdef CONFIG_CIFS_SMB_DIRECT
-	if (server->rdma) {
-		struct smbdirect_socket_parameters sp;
-
-		smbd_get_parameters(server, &sp);
+	/*
+	 * Without a connection there are no RDMA limits, the zeros would
+	 * underflow below. The caller keeps the limits of the last
+	 * connection, see cifs_negotiate_rsize(), and
+	 * cifs_renegotiate_iosize() applies the ones of the next one.
+	 */
+	if (server->rdma && smbd_get_parameters(server, &sp) == 0) {
 		if (server->sign)
 			/*
 			 * Account for SMB2 data transfer packet header and
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -403,17 +403,24 @@ static void smbd_put_socket(struct smbdi
  * The copy is done under server->srv_lock, which also prevents
  * server->smbd_conn from being destroyed, see smbd_destroy().
  *
- * If there's no connection (anymore), *sp is filled with zeros.
+ * If there's no connection (anymore), *sp is filled with zeros and
+ * -ENOTCONN is returned, the callers must not use the zeros as limits.
  */
-void smbd_get_parameters(struct TCP_Server_Info *server,
-			 struct smbdirect_socket_parameters *sp)
+int smbd_get_parameters(struct TCP_Server_Info *server,
+			struct smbdirect_socket_parameters *sp)
 {
+	int ret = 0;
+
 	spin_lock(&server->srv_lock);
-	if (server->smbd_conn && server->smbd_conn->socket)
+	if (server->smbd_conn && server->smbd_conn->socket) {
 		*sp = *smbdirect_socket_get_current_parameters(server->smbd_conn->socket);
-	else
+	} else {
 		memset(sp, 0, sizeof(*sp));
+		ret = -ENOTCONN;
+	}
 	spin_unlock(&server->srv_lock);
+
+	return ret;
 }
 
 struct smbd_connection *smbd_get_connection(
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -33,8 +33,8 @@ struct smbd_connection *smbd_get_connect
 void smbd_set_connection(struct TCP_Server_Info *server,
 			 struct smbd_connection *info);
 
-void smbd_get_parameters(struct TCP_Server_Info *server,
-			 struct smbdirect_socket_parameters *sp);
+int smbd_get_parameters(struct TCP_Server_Info *server,
+			struct smbdirect_socket_parameters *sp);
 
 /* Reconnect SMBDirect session */
 int smbd_reconnect(struct TCP_Server_Info *server);


