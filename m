Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436376;
	b=FQiogpO7RU/btFhdDADRchGM2bLg4qmTIUx7hFJXTjGP57QUf2YuOktgu94Ag0sXvMsY
	 jMKk/AFVEsf0pywaz33rWNpMmt3H8mACtx33JvhnQ89X/IZxszb3ia+/mulv26xR+Rve+
	 QCre1dJSnooqoGriVWlZdAj//YULZ7ZHlRU0CyD5tMS6kOI2z0fj2+3UmOLAB5ZXbZwXc
	 7AorEB+1MVzKbaZJIHNwgtGmGVXHRFTid8egeYxIs8hcQFENrmRaC4ca+SgTFOYACM/GI
	 BfY27EH7eCnkjdKHp5IXYGa3/ZGK1xCDaKUYSUKRgSKAkJiwiFoaDd0EyYqd1RNXM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J453ci9tTCf6upJtIsUPqtkNwrZC309NVlAATu8Zjg8=;
	b=dmexZFDiJTWBA7maZyjyVFphcMVdDU2W0oQ3XCYXTVh/Udc5a3jS4RiinNSrGmy09ZsI
	 O3X8Xaxj33rtgcKAcPnTUxlNiL3KZYnhS4qLQNJmA/qX39bC07rT3ooCSYjCkFn4RJzaL
	 OK9AYGROVHhSO7/TbbdzF9etQ+s18PoCCqjrJiT7IGvmcEXyqjV/qvEPWTFXAfdqybCsB
	 jUVDoLAHmKu4YQbu4PSYcIDGMk2xJH4NhMCHk0Q4DcIKPci4q5N8l8bMDRlJunfJducvU
	 v/g+t+Kt2LqkGQkRvwei6NlgzxL6LXOprMA8Uojy6qZSc9wjx1+9c7OTb03omPvCbHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FJvrvdiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B8A606A31D;
	Wed, 16 Dec 2026 15:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FJvrvdiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222011F01562;
	Wed, 16 Dec 2026 15:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436376;
	bh=J453ci9tTCf6upJtIsUPqtkNwrZC309NVlAATu8Zjg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FJvrvdiOdwX8sjcllERTrqylh5Hq0CFiJYjMGnGsWJJZpSf/quTLNei64ZckWeHDg
	 SG5EbNVUBSbFGSc+MNLS8p0p7zVPfiU0jyiSYu5n935ub7RUI0NB4pK7Xa7NiV4ci/
	 iFmpUY3J38tYgDbAA0AhyN8VDivcupAhsmcJXi14=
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
Subject: [PATCH 7.3 1035/1124] smb: client: pass server to smbd_get_parameters()
Date: Wed, 16 Dec 2026 15:52:56 +0100
Message-ID: <20261216145408.688640443@linuxfoundation.org>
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

commit ce81d702fe7ddd408317e86a2d18ad79de84e3d4 upstream.

This is a mechanical change of the prototype of smbd_get_parameters()
to take a struct TCP_Server_Info *server instead of a
struct smbd_connection *, deriving server->smbd_conn inside the
function, with no change in behaviour. A following change uses this to
access server->smbd_conn under server->srv_lock.

smbd_get_connection() is called before the connection is published in
server->smbd_conn, so it uses
smbdirect_socket_get_current_parameters() directly.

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
 fs/smb/client/file.c      |    4 ++--
 fs/smb/client/smb2ops.c   |    4 ++--
 fs/smb/client/smbdirect.c |    8 +++++---
 fs/smb/client/smbdirect.h |    2 +-
 4 files changed, 10 insertions(+), 8 deletions(-)

--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -306,7 +306,7 @@ out:
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->smbd_conn) {
 		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server->smbd_conn);
+			smbd_get_parameters(server);
 
 		stream->sreq_max_segs = sp->max_frmr_depth;
 	}
@@ -455,7 +455,7 @@ static int cifs_prepare_read(struct netf
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->smbd_conn) {
 		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server->smbd_conn);
+			smbd_get_parameters(server);
 
 		rreq->io_streams[0].sreq_max_segs = sp->max_frmr_depth;
 	}
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -517,7 +517,7 @@ smb3_negotiate_wsize(struct cifs_tcon *t
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->rdma) {
 		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server->smbd_conn);
+			smbd_get_parameters(server);
 
 		if (server->sign)
 			/*
@@ -568,7 +568,7 @@ smb3_negotiate_rsize(struct cifs_tcon *t
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	if (server->rdma) {
 		const struct smbdirect_socket_parameters *sp =
-			smbd_get_parameters(server->smbd_conn);
+			smbd_get_parameters(server);
 
 		if (server->sign)
 			/*
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -340,8 +340,10 @@ socket_init_failed:
 	return NULL;
 }
 
-const struct smbdirect_socket_parameters *smbd_get_parameters(struct smbd_connection *conn)
+const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server)
 {
+	struct smbd_connection *conn = server->smbd_conn;
+
 	if (unlikely(!conn->socket)) {
 		static const struct smbdirect_socket_parameters zero_params;
 
@@ -369,7 +371,7 @@ try_again:
 	if (!ret)
 		return NULL;
 
-	sp = smbd_get_parameters(ret);
+	sp = smbdirect_socket_get_current_parameters(ret->socket);
 
 	server->rdma_readwrite_threshold =
 		rdma_readwrite_threshold > sp->max_fragmented_send_size ?
@@ -414,7 +416,7 @@ int smbd_send(struct TCP_Server_Info *se
 {
 	struct smbd_connection *info = server->smbd_conn;
 	struct smbdirect_socket *sc = info->socket;
-	const struct smbdirect_socket_parameters *sp = smbd_get_parameters(info);
+	const struct smbdirect_socket_parameters *sp = smbd_get_parameters(server);
 	struct smb_rqst *rqst;
 	struct iov_iter iter;
 	struct smbdirect_send_batch_storage bstorage;
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -31,7 +31,7 @@ struct smbd_connection {
 struct smbd_connection *smbd_get_connection(
 	struct TCP_Server_Info *server, struct sockaddr *dstaddr);
 
-const struct smbdirect_socket_parameters *smbd_get_parameters(struct smbd_connection *conn);
+const struct smbdirect_socket_parameters *smbd_get_parameters(struct TCP_Server_Info *server);
 
 /* Reconnect SMBDirect session */
 int smbd_reconnect(struct TCP_Server_Info *server);


