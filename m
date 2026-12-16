Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436387;
	b=thVZsfhr5MELqD8hO7I9cR/SFhyDWy6FK580ujhbaQnWsbFwfO5t0BDziR8s+2ThXhYE
	 9kT7T2TcA8t8DBf4s8YNw+65DPFadE2Rl165bYAm11Lft2ZpiCzVhaVEd67NYWiRMCWFy
	 fEuSPrf53M9J2w/+qgnh9395YHYh0EjURCA6J0LgFhq9knQZ+9cUlGRLBqmXCWI/S1t9y
	 dGT50+nmlwhjDkhRYGGZC8S/aNcGaJHt2OAKpVXTKe8KQcoWVp8ssxje9O+sQnWATbXpV
	 xxt8A3DrIzcKXE7a7aIIRAAZ8GPGtXZFuUwCof6CPHGJVBZoGBTbas1y4uxhA/viilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cKr1Myv97Y1LRp7yPyglBmV66UURKV+9TNdH5cBsU38=;
	b=H79fdCNLbjp701Q7kHKwhFkhfrsZcdqwjV/D/Zn2c1E4dgERhhA0uoSHAcH57IoKJAGp
	 7Z9e4McW/1/eghfL2qR880PFUOs9bplBCklX70KyiIxpxB08vqya+CXSN2PFEk4jd37q1
	 Q1V96rSIogDz+1yFH9uZWxLiLdZhfN1GOAISekjsJXqL2eumKtBzJ2sJh5IjZ2ENh9lQ1
	 kLcj6H6ukxpPraQw8SByQojvdZqavnLE5xXMRCuMzQ9hILt1OSGvh7BmAru7924GpyZf0
	 iljyO6rItv14wLv8y/PP/mVqs8WkpQXDKoPP0Hzmfe8F+U3ykhg0orYIBhh/x9xJhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUjyMYl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E68606A32E;
	Wed, 16 Dec 2026 15:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUjyMYl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6991F01567;
	Wed, 16 Dec 2026 15:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436387;
	bh=cKr1Myv97Y1LRp7yPyglBmV66UURKV+9TNdH5cBsU38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rUjyMYl783KFSISONWqiLXpC5pfFXvy0Z3bSuuynrJLWP64+oe4S4BuOHRylNUg3J
	 f0U6/ItHn1hoNGQlrzq5lCiJFF412u4bii+gwSyNWLEGvvMyu0n1TyXOhTj1ZLiTEM
	 LrBdFjcZpcafkbXqN/KDDnbVz9s+0o6Hq7/2XGLA=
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
Subject: [PATCH 7.3 1039/1124] smb: client: use a counter for the nonce of encrypted messages
Date: Wed, 16 Dec 2026 15:53:00 +0100
Message-ID: <20261216145408.789246570@linuxfoundation.org>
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
@@ -1095,6 +1095,9 @@ struct cifs_ses {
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
@@ -84,6 +84,8 @@ sesInfoAlloc(void)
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
@@ -4700,9 +4700,64 @@ smb2_dir_needs_close(struct cifsFileInfo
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
@@ -4711,12 +4766,10 @@ fill_transform_hdr(struct smb2_transform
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
@@ -4989,7 +5042,9 @@ smb3_init_transform_rq(struct TCP_Server
 	}
 
 	/* fill the 1st iov with a transform header */
-	fill_transform_hdr(tr_hdr, orig_len, old_rq, server->cipher_type);
+	rc = fill_transform_hdr(server, tr_hdr, orig_len, old_rq);
+	if (rc)
+		goto err_free;
 
 	rc = crypt_message(server, num_rqst, new_rq, 1, server->secmech.enc);
 	cifs_dbg(FYI, "Encrypt message returned %d\n", rc);


