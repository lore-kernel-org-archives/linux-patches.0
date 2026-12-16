Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436379;
	b=eC5bo16cfcZSjXt/8Z7E0AKdrFU5pKaBfTt8EMyBBgH1HZ/EtPthz4mKDCQg2QJbfEI3
	 gP53m5QMgvvWPw52WHtB6581Z2Wg6QItPcvWpGjjSnuWLatK7PBiLOMQYwztfcD1rXVma
	 5JohhNUhknZOzqwYlvVbDebUt1znGWnPoOq1hcSaIkaUqRCc2rTDaNEcEHE5wSB5og3Ac
	 eC+uBTGdgYo3Q0q/5M+U0rJVim9j0UIquVuehmuEf2vschUxLZldCP2SS/QejGJIWw7ZH
	 uTqdjB8+tH5OTWk5N0nx0dHMXh5eyZ2LseQyo29P8xZouzH+hf2JfG62f2+NM43AfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mRJFg5uWW3Q7HWBuCzRIhIbP4EJZWUJskemhXMVw6iM=;
	b=n+5VXX2ZwDfdIyZRl+7lvo/Np210dPY5D8CU7qMtdobzoD9CnZty423weDBnDyapo/uC
	 h/YcByjQXUf+wfqMzCCP6CCloA3RgUW3x8/mnINYRTg77d1mqExSOeB5dYwDqoldWsF1e
	 oTk5OwaYp+nxj1f045kNOCQ/4btz1QigNwdEi8SRaU920nCSFL5RIMshiikct0EDzZ6QU
	 1dEMRH83O02ekvn+vQD9CaJkul0VBhabrrW1Uk0Cyl8ssuW+aWeus3Qf/0qPqMFuCMP4K
	 GUq7+pjvKIsvnpFp8HfLAJU9whK5AN2+9BXr98h9sGoIEeSSt+lSqq5wBi/MqEmjD1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQOUKzZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73D1606A320;
	Wed, 16 Dec 2026 15:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQOUKzZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06FFA1F00936;
	Wed, 16 Dec 2026 15:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436379;
	bh=mRJFg5uWW3Q7HWBuCzRIhIbP4EJZWUJskemhXMVw6iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qQOUKzZ708gH6tchNWInlUmQlN5jjuWhw7Oxrn9XhEod96naYDYRB3c0iLUL3hxCO
	 3iPS5rsoszjd1dwSn21oXaxAgwdm02R70q3iNKIU/5Xd8EmG1kf+fIjflmO18yVpKA
	 0X6t5wVcuoPzNFFnRN+Ss/bJAoXOpMAZ8JBDHmvo=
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
Subject: [PATCH 7.3 1036/1124] smb: client: pass server to smbd_register_mr()
Date: Wed, 16 Dec 2026 15:52:57 +0100
Message-ID: <20261216145408.714427845@linuxfoundation.org>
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

commit c9a9e9f1684dfc5ee7a5d68fe58b4bf638d06995 upstream.

This is a mechanical change of the prototype of smbd_register_mr()
to take a struct TCP_Server_Info *server instead of a
struct smbd_connection *, deriving server->smbd_conn inside the
function, with no change in behaviour. A following change uses this to
take a reference on server->smbd_conn's socket under server->srv_lock.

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
 fs/smb/client/smb2pdu.c   |    4 ++--
 fs/smb/client/smbdirect.c |    3 ++-
 fs/smb/client/smbdirect.h |    2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4703,7 +4703,7 @@ smb2_new_read_req(void **buf, unsigned i
 		struct smbdirect_buffer_descriptor_v1 *v1;
 		bool need_invalidate = server->dialect == SMB30_PROT_ID;
 
-		rdata->mr = smbd_register_mr(server->smbd_conn, &rdata->subreq.io_iter,
+		rdata->mr = smbd_register_mr(server, &rdata->subreq.io_iter,
 					     true, need_invalidate);
 		if (!rdata->mr) {
 			rc = -EAGAIN;
@@ -5338,7 +5338,7 @@ smb2_async_writev(struct cifs_io_subrequ
 		struct smbdirect_buffer_descriptor_v1 *v1;
 		bool need_invalidate = server->dialect == SMB30_PROT_ID;
 
-		wdata->mr = smbd_register_mr(server->smbd_conn, &wdata->subreq.io_iter,
+		wdata->mr = smbd_register_mr(server, &wdata->subreq.io_iter,
 					     false, need_invalidate);
 		if (!wdata->mr) {
 			rc = -EAGAIN;
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -516,10 +516,11 @@ int smbd_send(struct TCP_Server_Info *se
  * need_invalidate: true if this MR needs to be locally invalidated after I/O
  * return value: the MR registered, NULL if failed.
  */
-struct smbdirect_mr_io *smbd_register_mr(struct smbd_connection *info,
+struct smbdirect_mr_io *smbd_register_mr(struct TCP_Server_Info *server,
 				 struct iov_iter *iter,
 				 bool writing, bool need_invalidate)
 {
+	struct smbd_connection *info = server->smbd_conn;
 	struct smbdirect_socket *sc = info->socket;
 
 	if (!smbdirect_connection_is_connected(sc))
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -45,7 +45,7 @@ int smbd_send(struct TCP_Server_Info *se
 
 /* Interfaces to register and deregister MR for RDMA read/write */
 struct smbdirect_mr_io *smbd_register_mr(
-	struct smbd_connection *info, struct iov_iter *iter,
+	struct TCP_Server_Info *server, struct iov_iter *iter,
 	bool writing, bool need_invalidate);
 void smbd_mr_fill_buffer_descriptor(struct smbdirect_mr_io *mr,
 				    struct smbdirect_buffer_descriptor_v1 *v1);


