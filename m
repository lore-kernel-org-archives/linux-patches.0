Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436393;
	b=fjq1kCrvEC3BQRUcQUv03uFGq87W6PPsk/SmnDh9esEfZWWfu5ah/mAp2OZJLcaaWTyo
	 KzJhWU0trk6Qxa2TLpNttiiVGchSuWozVH1bIBa96sNDbmHbtYjdIQY+nkCMkP+9yGqic
	 S31P4Ukgeojwf6aa+CTFkL4a6n/BhqMuYPqJd+bkcLLxYOPKC9XU7TfF0kRl30dbBFvUq
	 6qfLDi6kKzl4Powae0B7ezLwuzjryjpdYicMaoxIWaR7ZjJn6GHuP+I6ETOOh8AAB5RbX
	 hvUK0NMikipPCIGmlBqNL8HBrNVDwTozGattTLNA8xRG7tXs/c/LN54TYZ2z5g890Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LMH8peR8oWE00nN4Qu/RGS0yvKRhqQgwKrC4TAsdYlk=;
	b=gVns5LSQbFwXOvanYzu/bVKknihn9GflK2x7hTfE4IJw8l15QKE5yXfqcie95YBAIpJL
	 aeL9tRZ0+5oE39DRn40jnQgmObvixms3maefpCn0q+TmHJiaim2ajOyj8xh3Ggb+YDqtQ
	 EtISRriAdAOrutmOTAGVRw3lYTrAOkInfIFHF5qFcI7XbNLi8j8a1lQpgoYYetdfwur4K
	 4oTvJzPX7dxY3EDV7ySoqZP9XFNQ6Ozy3ud7rprWwXffabSdxLIw7O0zAhWz+O5ROvxsx
	 n2Yi3PMUcU32g0JJGaNCCP6NdOJcciY05NglwdfnG6nZ7CzX/wn6SklUqPEWuwP5n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yp6R4gue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C159606A31D;
	Wed, 16 Dec 2026 15:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yp6R4gue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD481F01566;
	Wed, 16 Dec 2026 15:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436393;
	bh=LMH8peR8oWE00nN4Qu/RGS0yvKRhqQgwKrC4TAsdYlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yp6R4gueDZujbeiONA218tlwhMo1du1zIhqxQkCshaxzA5yfSNjJBJpBk00SMSTC8
	 sPzWBKTYWeDCcVqZNvW/LbbhBuYsdpsMh6GLCAs0Fsg91QAq4cyKebDxhRWXenzT7q
	 pjhf+4kadgye46iRPVnJCV8q2KPcku/h2ApuvSZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1041/1124] smb: client: change server->smbd_conn only under server->srv_lock
Date: Wed, 16 Dec 2026 15:53:02 +0100
Message-ID: <20261216145408.840496654@linuxfoundation.org>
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

commit 1795908f6fe010fba1699299c49f190b1899d55f upstream.

smbd_get_parameters(), smbd_register_mr() and smbd_debug_proc_show()
use server->smbd_conn without holding cifs_server_lock(), while
cifs_abort_connection() can destroy it via smbd_destroy() at any time,
which frees the smbd_connection and releases the smbdirect socket.
smbd_debug_proc_show() is called with cifs_tcp_ses_lock held, so
cifs_server_lock() can't be used there.

Change server->smbd_conn only under server->srv_lock, via the new
smbd_set_connection() and in smbd_destroy(), which now clears the
pointer under the lock before releasing the socket. This allows
readers to use server->smbd_conn under server->srv_lock.

cifs_get_tcp_session() calls smbd_destroy() on failure, also for
early failures before server->srv_lock is initialized, so only call
it if server->smbd_conn is set.

Fixes: b8aef8c8808c ("smb: client: make use of smbdirect_socket_create_kern()/smbdirect_socket_release()")
Cc: stable@vger.kernel.org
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
 fs/smb/client/connect.c   |   19 +++++++++++++------
 fs/smb/client/smbdirect.c |   27 +++++++++++++++++++++++----
 fs/smb/client/smbdirect.h |    4 ++++
 3 files changed, 40 insertions(+), 10 deletions(-)

--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1861,20 +1861,22 @@ cifs_get_tcp_session(struct smb3_fs_cont
 	tcp_ses->echo_interval = ctx->echo_interval * HZ;
 
 	if (tcp_ses->rdma) {
+		struct smbd_connection *conn;
+
 #ifndef CONFIG_CIFS_SMB_DIRECT
 		cifs_dbg(VFS, "CONFIG_CIFS_SMB_DIRECT is not enabled\n");
 		rc = -ENOENT;
 		goto out_err_crypto_release;
 #endif
-		tcp_ses->smbd_conn = smbd_get_connection(
-			tcp_ses, (struct sockaddr *)&ctx->dstaddr);
-		if (!IS_ERR(tcp_ses->smbd_conn)) {
+		conn = smbd_get_connection(tcp_ses,
+					   (struct sockaddr *)&ctx->dstaddr);
+		if (!IS_ERR(conn)) {
+			smbd_set_connection(tcp_ses, conn);
 			cifs_dbg(VFS, "RDMA transport established\n");
 			rc = 0;
 			goto smbd_connected;
 		} else {
-			rc = PTR_ERR(tcp_ses->smbd_conn);
-			tcp_ses->smbd_conn = NULL;
+			rc = PTR_ERR(conn);
 			goto out_err_crypto_release;
 		}
 	}
@@ -1945,7 +1947,12 @@ out_err:
 		kfree(tcp_ses->leaf_fullpath);
 		if (tcp_ses->ssocket)
 			sock_release(tcp_ses->ssocket);
-		smbd_destroy(tcp_ses);
+		/*
+		 * srv_lock is not initialized yet for
+		 * the early gotos, but smbd_conn is NULL then.
+		 */
+		if (tcp_ses->smbd_conn)
+			smbd_destroy(tcp_ses);
 		kfree(tcp_ses);
 	}
 	return ERR_PTR(rc);
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -201,7 +201,17 @@ static int smbd_post_send_full_iter(stru
  */
 void smbd_destroy(struct TCP_Server_Info *server)
 {
-	struct smbd_connection *info = server->smbd_conn;
+	struct smbd_connection *info;
+
+	/*
+	 * server->smbd_conn is changed under server->srv_lock,
+	 * so that readers which don't hold cifs_server_lock()
+	 * can use it under server->srv_lock.
+	 */
+	spin_lock(&server->srv_lock);
+	info = server->smbd_conn;
+	server->smbd_conn = NULL;
+	spin_unlock(&server->srv_lock);
 
 	if (!info) {
 		log_rdma_event(INFO, "rdma session already destroyed\n");
@@ -211,7 +221,17 @@ void smbd_destroy(struct TCP_Server_Info
 	smbdirect_socket_release(info->socket);
 
 	kfree(info);
-	server->smbd_conn = NULL;
+}
+
+/*
+ * Publish a new connection, see smbd_destroy()
+ */
+void smbd_set_connection(struct TCP_Server_Info *server,
+			 struct smbd_connection *info)
+{
+	spin_lock(&server->srv_lock);
+	server->smbd_conn = info;
+	spin_unlock(&server->srv_lock);
 }
 
 /*
@@ -240,12 +260,11 @@ create_conn:
 	log_rdma_event(INFO, "creating rdma session\n");
 	conn = smbd_get_connection(server, (struct sockaddr *)&server->dstaddr);
 	if (IS_ERR(conn)) {
-		server->smbd_conn = NULL;
 		trace_smb3_smbd_connect_err(server->hostname, server->conn_id, &server->dstaddr);
 		return PTR_ERR(conn);
 	}
 
-	server->smbd_conn = conn;
+	smbd_set_connection(server, conn);
 	cifs_dbg(VFS, "RDMA transport re-established\n");
 	trace_smb3_smbd_connect_done(server->hostname, server->conn_id, &server->dstaddr);
 	return 0;
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -30,6 +30,8 @@ struct smbd_connection {
 /* Create a SMBDirect session */
 struct smbd_connection *smbd_get_connection(
 	struct TCP_Server_Info *server, struct sockaddr *dstaddr);
+void smbd_set_connection(struct TCP_Server_Info *server,
+			 struct smbd_connection *info);
 
 const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server);
 
@@ -58,6 +60,8 @@ void smbd_debug_proc_show(struct TCP_Ser
 struct smbd_connection {};
 static inline void *smbd_get_connection(
 	struct TCP_Server_Info *server, struct sockaddr *dstaddr) {return ERR_PTR(-EOPNOTSUPP); }
+static inline void smbd_set_connection(struct TCP_Server_Info *server,
+				       struct smbd_connection *info) {}
 static inline int smbd_reconnect(struct TCP_Server_Info *server) {return -1; }
 static inline void smbd_destroy(struct TCP_Server_Info *server) {}
 static inline int smbd_recv(struct smbd_connection *info, struct msghdr *msg) {return -1; }


