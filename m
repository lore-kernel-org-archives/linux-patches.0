Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436382;
	b=xurqwZ92sXgS+QoB1c/MvEuc/j9PKW8EmGBqoQautkTgXtGnV7LWiHOBtPowmZA7N7Es
	 7NUvatyXyo704RZpJOZtj4GwlQC+qGeZaBZjQYzW1dJPySSgL+iBWxZ/MpFqSmbyZ8QKb
	 y3c6TEQb0ZiMCF6csIojShh9KTefcFObEKBZ79IRNd2oAmyK8FVLPCqrFvCXm+ppA2Le7
	 eeA/IUP27FrL1V5Fe3iMriXFZiFwQJ+fMpEQAWBcjF/wu+xnqV2Qd0cUWN1/8KADANGHA
	 /MejN6L/G3LJtSHqePKyPLmyMjvGaThwP8p+syV0poG4ylDrXkQ0Hu6AIr9JWsEFr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cIm6rx5lH7eSEyt0PZTLUS1IajCP+t2Mt+LjTEhY6LE=;
	b=39/WiNrPvcrfaG6Emk9zhifuit93N20eAhMSUg0SzYlwmoiaPdqAdNlZ6nHMdEwqiXN3
	 bccxsMKbClqFIqgM/Bg4QBtkmjYNp097eBQV8WKT6TuqyL8eGP8bEKELjpTi3BtW9p8bJ
	 R21cMbrej3JVD92iMN7jV6ygAP62/Na+GIbj8Vi17eGcnSjJ+DO34c1hnLl+k5BoTxQS7
	 1CD8bB6XaDE5sHj66/Ov0jsysnq9qieI4PyQfxBf9Jdm5S1k/vZripuRd96hoB51xN0V6
	 A8CamJWuQTjhj79S4nonXD6oVEOIpdQux7KLM62AF7pK9LaInjqevZSN8h+LKDSu24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x+xcnX2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC40606A327;
	Wed, 16 Dec 2026 15:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x+xcnX2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FC81F01568;
	Wed, 16 Dec 2026 15:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436382;
	bh=cIm6rx5lH7eSEyt0PZTLUS1IajCP+t2Mt+LjTEhY6LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x+xcnX2V8kJJFz2N1LCoiqBSLgsXULmuH/BCDsgdazifXkXlIHZLIVCTkCPyDzxKu
	 PBsu/BP+X4HleHLmABmNozGgEO7NCOTPm8JxkRaVyiWbkyIsrPnoGX/ofIgiNgCdSa
	 OCKkKhzepeJwyW+NjL7A+Es4dBH6qWckdzzQQtmU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Long Li <longli@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1037/1124] smb: client: return the real error from smbd_get_connection()
Date: Wed, 16 Dec 2026 15:52:58 +0100
Message-ID: <20261216145408.741095641@linuxfoundation.org>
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

commit 082c447bbf2b482e116c91af2883a606e91fadcc upstream.

smbd_get_connection() returned NULL on failure, so the callers had
to make up an error: mount returned -ENOENT ("No such file or
directory") and smbd_reconnect() as well, which hides the real
reason, e.g. -ECONNREFUSED or -ENODEV if the route to the server
uses a netdev without an RDMA device.

Return an ERR_PTR() instead. If both ports fail, return the error of
SMBD_PORT, unless it's -ENODEV, which is what the attempt with the
wrong device type returns, as SMBD_PORT only allows iWarp devices and
SMB_PORT doesn't allow them.

Fixes: 2f8946464b11 ("CIFS: SMBD: Upper layer connects to SMBDirect session")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Long Li <longli@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/connect.c   |    5 ++--
 fs/smb/client/smbdirect.c |   48 +++++++++++++++++++++++++++-------------------
 fs/smb/client/smbdirect.h |    2 -
 3 files changed, 33 insertions(+), 22 deletions(-)

--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1868,12 +1868,13 @@ cifs_get_tcp_session(struct smb3_fs_cont
 #endif
 		tcp_ses->smbd_conn = smbd_get_connection(
 			tcp_ses, (struct sockaddr *)&ctx->dstaddr);
-		if (tcp_ses->smbd_conn) {
+		if (!IS_ERR(tcp_ses->smbd_conn)) {
 			cifs_dbg(VFS, "RDMA transport established\n");
 			rc = 0;
 			goto smbd_connected;
 		} else {
-			rc = -ENOENT;
+			rc = PTR_ERR(tcp_ses->smbd_conn);
+			tcp_ses->smbd_conn = NULL;
 			goto out_err_crypto_release;
 		}
 	}
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -220,6 +220,8 @@ void smbd_destroy(struct TCP_Server_Info
  */
 int smbd_reconnect(struct TCP_Server_Info *server)
 {
+	struct smbd_connection *conn;
+
 	log_rdma_event(INFO, "reconnecting rdma session\n");
 
 	if (!server->smbd_conn) {
@@ -236,16 +238,17 @@ int smbd_reconnect(struct TCP_Server_Inf
 
 create_conn:
 	log_rdma_event(INFO, "creating rdma session\n");
-	server->smbd_conn = smbd_get_connection(
-		server, (struct sockaddr *) &server->dstaddr);
-
-	if (server->smbd_conn) {
-		cifs_dbg(VFS, "RDMA transport re-established\n");
-		trace_smb3_smbd_connect_done(server->hostname, server->conn_id, &server->dstaddr);
-		return 0;
+	conn = smbd_get_connection(server, (struct sockaddr *)&server->dstaddr);
+	if (IS_ERR(conn)) {
+		server->smbd_conn = NULL;
+		trace_smb3_smbd_connect_err(server->hostname, server->conn_id, &server->dstaddr);
+		return PTR_ERR(conn);
 	}
-	trace_smb3_smbd_connect_err(server->hostname, server->conn_id, &server->dstaddr);
-	return -ENOENT;
+
+	server->smbd_conn = conn;
+	cifs_dbg(VFS, "RDMA transport re-established\n");
+	trace_smb3_smbd_connect_done(server->hostname, server->conn_id, &server->dstaddr);
+	return 0;
 }
 
 /* Create a SMBD connection, called by upper layer */
@@ -302,7 +305,7 @@ static struct smbd_connection *_smbd_get
 
 	info = kzalloc_obj(*info);
 	if (!info)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 	ret = smbdirect_socket_create_kern(net, &sc);
 	if (ret)
 		goto socket_init_failed;
@@ -337,7 +340,7 @@ set_params_failed:
 	smbdirect_socket_release(sc);
 socket_init_failed:
 	kfree(info);
-	return NULL;
+	return ERR_PTR(ret);
 }
 
 const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server)
@@ -358,18 +361,25 @@ struct smbd_connection *smbd_get_connect
 {
 	struct smbd_connection *ret;
 	const struct smbdirect_socket_parameters *sp;
-	int port = SMBD_PORT;
 
-try_again:
-	ret = _smbd_get_connection(server, dstaddr, port);
+	ret = _smbd_get_connection(server, dstaddr, SMBD_PORT);
 
 	/* Try SMB_PORT if SMBD_PORT doesn't work */
-	if (!ret && port == SMBD_PORT) {
-		port = SMB_PORT;
-		goto try_again;
+	if (IS_ERR(ret)) {
+		struct smbd_connection *ret2;
+
+		ret2 = _smbd_get_connection(server, dstaddr, SMB_PORT);
+		/*
+		 * SMBD_PORT only allows iWarp devices and SMB_PORT
+		 * doesn't allow them, the attempt with the wrong
+		 * device type fails with -ENODEV, so we return
+		 * the error of the other one.
+		 */
+		if (!IS_ERR(ret2) || PTR_ERR(ret) == -ENODEV)
+			ret = ret2;
 	}
-	if (!ret)
-		return NULL;
+	if (IS_ERR(ret))
+		return ret;
 
 	sp = smbdirect_socket_get_current_parameters(ret->socket);
 
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -57,7 +57,7 @@ void smbd_debug_proc_show(struct TCP_Ser
 #define cifs_rdma_enabled(server)	0
 struct smbd_connection {};
 static inline void *smbd_get_connection(
-	struct TCP_Server_Info *server, struct sockaddr *dstaddr) {return NULL;}
+	struct TCP_Server_Info *server, struct sockaddr *dstaddr) {return ERR_PTR(-EOPNOTSUPP); }
 static inline int smbd_reconnect(struct TCP_Server_Info *server) {return -1; }
 static inline void smbd_destroy(struct TCP_Server_Info *server) {}
 static inline int smbd_recv(struct smbd_connection *info, struct msghdr *msg) {return -1; }


