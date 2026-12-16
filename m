Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444120;
	b=WZFRMMIIWJhWVDYy+gCRGKJIqadQBc21ij53E/c1JLLdQwwKG/A28YxZaaOgmVS/87JE
	 SbAuY4jea2HPIFgx0f9jkDpkVPGQAgq2u+GKM06MkIKV4rp5j6MHzK0WNCSKx/s3f/NZN
	 /mh7V48IInqdsz2jr/IoXbBH/fc40Ye77b7DDyQ2cIkIRW6ZJXMs7GlLueWHXluyg4Y81
	 p4s2Nweq/miT4NtqBaCJqobPl4gfqz60+gT+K5b4TWxw92JIvmSjXBaPnnXJtHK5vPp5y
	 RYD57HPwTxOSH9alWysuqGpRczjoLfkv9/AuJ5e0tsMJIYAFu9jlmnpHxQyWcpf7E5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PMjVxmrGGZQqGqnFyr/f8Cx2EXpuo8ZNiSom4PKnYw=;
	b=Zuwq9sZlVxpGELQqw0ks5jRmwWb3cYaBUC1/tpu77VL54uTksPJvaMJXrAzyhAfN55B2
	 4CCBllFw8D6wdPlhogHrBBvKKEgR70tuV5yIkcPU1B0XjN5gfJ0W+haDi5NVbuaiPqI0e
	 sRTjzVCd+4Lu2bM1MdFFkIaPHhnjY1R6VP7IAJJ9d3zvd0+E0IUNaUBCIFDtAfU6lgNgT
	 vI+cO2dUg3bcP85/kQ6P2ZjXj7yF5TI1oUVX21mQNOyi6s6eF8omF2pIex+aECWBblG0D
	 kvxh1f/RxwBHY6xIKzdDod6Zu5DdW0GvWFoQQkUpRQTepAb0oX6QlmAWE9qtTuHMZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFBP6CSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B05606A31D;
	Wed, 16 Dec 2026 18:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFBP6CSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AEE91F00936;
	Wed, 16 Dec 2026 18:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444119;
	bh=5PMjVxmrGGZQqGqnFyr/f8Cx2EXpuo8ZNiSom4PKnYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dFBP6CSNAtfJ2ANCA22loJfRvwKuEBVrbpnYMXMQLVd5zhK/PUhk+y5REEuWxUuuL
	 7A+FHnc4uvsdS6tkQIKrQxBbnte64GvC61QUhCCISpynNoJElgeQ/r8N5sPFX6+/SO
	 4x7CAaMhu5H1ezQ3GgyRjbHH6f3IZPtQtzRIU/JI=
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
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 6.6 628/631] smb: client: use a counter for the nonce of encrypted messages
Date: Wed, 16 Dec 2026 15:53:24 +0100
Message-ID: <20261216145310.984091950@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stefan Metzmacher <metze@samba.org>

commit 00f21240b7d35885ecc74437232e56523e04ad3f upstream.

The nonce of an encrypted message must not be used for any other
encrypted message within the session (MS-SMB2 3.1.4.3).
fill_transform_hdr() filled it with random bytes, which only makes a
collision unlikely: with 11 random bytes for AES-CCM and 12 for AES-GCM
the probability of a collision after n messages is about n^2 / 2^89 or
n^2 / 2^97. But with AES-CCM and AES-GCM a reused nonce reveals the XOR
of the two plaintexts and, for AES-GCM, the authentication key, which
allows forging messages.

Like Samba, use a 64-bit counter of the session for the first 8 bytes
of the nonce, followed by random bits chosen when the session is
allocated, 32 bits for AES-GCM and 24 bits for AES-CCM. This makes the
nonce unique for the session, also
when several channels encrypt in parallel, see smb3_new_enc_nonce().

fill_transform_hdr() now fails if the session isn't found, like
crypt_message() does when it looks up the encryption key.

Fixes: 026e93dc0a3e ("CIFS: Encrypt SMB3 requests before sending")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifsglob.h |    3 +
 fs/smb/client/misc.c     |    2 +
 fs/smb/client/smb2ops.c  |   73 +++++++++++++++++++++++++++++++++++++++++------
 3 files changed, 69 insertions(+), 9 deletions(-)

--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1064,6 +1064,9 @@ struct cifs_ses {
 	__u16 session_flags;
 	__u8 smb3signingkey[SMB3_SIGN_KEY_SIZE];
 	__u8 smb3encryptionkey[SMB3_ENC_DEC_KEY_SIZE];
+	/* see smb3_new_enc_nonce() */
+	atomic64_t enc_nonce_low;
+	u32 enc_nonce_high;
 	__u8 smb3decryptionkey[SMB3_ENC_DEC_KEY_SIZE];
 	__u8 preauth_sha_hash[SMB2_PREAUTH_HASH_SIZE];
 
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -83,6 +83,8 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->iface_lock);
 		INIT_LIST_HEAD(&ret_buf->iface_list);
 		spin_lock_init(&ret_buf->chan_lock);
+		get_random_bytes(&ret_buf->enc_nonce_high,
+				 sizeof(ret_buf->enc_nonce_high));
 	}
 	return ret_buf;
 }
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4308,9 +4308,64 @@ smb2_dir_needs_close(struct cifsFileInfo
 	return !cfile->invalidHandle;
 }
 
-static void
-fill_transform_hdr(struct smb2_transform_hdr *tr_hdr, unsigned int orig_len,
-		   struct smb_rqst *old_rq, __le16 cipher_type)
+/*
+ * The nonce of an encrypted message must not be used for any other encrypted
+ * message within the session (MS-SMB2 3.1.4.3), a random nonce only makes a
+ * collision unlikely, but with AES-GCM and AES-CCM a reused nonce reveals the
+ * XOR of the plaintexts and allows forgeries.
+ *
+ * So, like Samba, the nonce is a 64-bit counter of the session followed by
+ * random bits chosen when the session is allocated, 32 bits for AES-GCM and
+ * 24 bits for AES-CCM.
+ */
+static int smb3_new_enc_nonce(struct TCP_Server_Info *server,
+			      __u64 ses_id, __le16 cipher_type, u8 *nonce)
+{
+	struct cifs_ses *ses;
+	bool found = false;
+	u32 high = 0;
+	u64 low = 0;
+
+	if (SERVER_IS_CHAN(server))
+		server = server->primary_server;
+
+	spin_lock(&cifs_tcp_ses_lock);
+	list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
+		if (ses->Suid == ses_id) {
+			low = atomic64_inc_return(&ses->enc_nonce_low);
+			high = ses->enc_nonce_high;
+			found = true;
+			break;
+		}
+	}
+	spin_unlock(&cifs_tcp_ses_lock);
+
+	if (!found) {
+		trace_smb3_ses_not_found(ses_id);
+		return -EAGAIN;
+	}
+
+	/* the counter can't wrap in practice, but never reuse a nonce */
+	if (WARN_ON_ONCE(low == 0))
+		return -EIO;
+
+	put_unaligned_le64(low, nonce);
+	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
+	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM)) {
+		put_unaligned_le32(high, nonce + 8);
+	} else {
+		nonce[8] = high;
+		nonce[9] = high >> 8;
+		nonce[10] = high >> 16;
+	}
+
+	return 0;
+}
+
+static int fill_transform_hdr(struct TCP_Server_Info *server,
+			      struct smb2_transform_hdr *tr_hdr,
+			      unsigned int orig_len,
+			      struct smb_rqst *old_rq)
 {
 	struct smb2_hdr *shdr =
 			(struct smb2_hdr *)old_rq->rq_iov[0].iov_base;
@@ -4319,12 +4374,10 @@ fill_transform_hdr(struct smb2_transform
 	tr_hdr->ProtocolId = SMB2_TRANSFORM_PROTO_NUM;
 	tr_hdr->OriginalMessageSize = cpu_to_le32(orig_len);
 	tr_hdr->Flags = cpu_to_le16(0x01);
-	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
-	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM))
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_GCM_NONCE);
-	else
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_CCM_NONCE);
 	memcpy(&tr_hdr->SessionId, &shdr->SessionId, 8);
+
+	return smb3_new_enc_nonce(server, le64_to_cpu(shdr->SessionId),
+				  server->cipher_type, tr_hdr->Nonce);
 }
 
 static void *smb2_aead_req_alloc(struct crypto_aead *tfm, const struct smb_rqst *rqst,
@@ -4615,7 +4668,9 @@ smb3_init_transform_rq(struct TCP_Server
 	}
 
 	/* fill the 1st iov with a transform header */
-	fill_transform_hdr(tr_hdr, orig_len, old_rq, server->cipher_type);
+	rc = fill_transform_hdr(server, tr_hdr, orig_len, old_rq);
+	if (rc)
+		goto err_free;
 
 	rc = crypt_message(server, num_rqst, new_rq, 1, server->secmech.enc);
 	cifs_dbg(FYI, "Encrypt message returned %d\n", rc);


