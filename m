Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436368;
	b=TOKTdrtPz5Y0+tuRHrx/krCYOn4XUDGPiwAojTxY627oMqV8QBWSpt23oIdt8v+rkL60
	 IbFxHN9i1vKM2Q7xQnZiixzt9EpZbnHzSMr/3B7cBQKdfc1Z3XXgHZ8DQi6BIQdSKwFuz
	 hsTMDBrooaLEPU9xaqBeHvqmXDIoU2zpPW7c+UiuY4Q1W7nW9UYcnN3jJjX0FgLNwVtJm
	 j8Veg7w1lDj0Zh4vwAVejGkGoDSWsBpDPb+MZbg/Mz5lcj4Ka2pS5sKEJDtIRoNiM7W1U
	 br1nYLdk8btIj0uoWseSUjk1AnyZZYwMwQxqbI1KREZiq0AkdMpvd2xNgkvFpiZQYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r26OfYkkCyr0eQxCzDL/AGLpW7InWWjXU079v58QcYw=;
	b=Rl0fzRrflwBdDTN78mW5arZyQZfm0MrU02jeWFBhte7FS8NoXnH5cbDQ3FtiLS3BTNMq
	 pLJezQlRo+CKmlcJ3Oldd5JLORfbh3opK4I4Y4tFVkfGp+rFVeLs19j7emlmEyhm7OXXy
	 hvcP7BmKvjVwtasFVC3+KN2RYbZFX8sone/VepMITirbbt+hWnJxn2kZ9Rs+mJIAtjEuu
	 koEyd5HGv7IKcCaO2Z0qhee1/2iLDO//x6jmPaxKAEjY1D8jTjcPRKz3AjkesK4In3NW7
	 iT04bSdIxVHc3y03GkcKDLQVXAhEMmxY3p1fhwkmiFQvppELpPRx4tDkZd3nu4rVWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p/o3L2os";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328A4606A322;
	Wed, 16 Dec 2026 15:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p/o3L2os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF851F01562;
	Wed, 16 Dec 2026 15:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436368;
	bh=r26OfYkkCyr0eQxCzDL/AGLpW7InWWjXU079v58QcYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p/o3L2os/V1J7LAHf+zWrASOsLD44HglVzW6bAD5i3WYYLTBDdfKbVIrFMPcS/RO0
	 P4SV/IMHkHolxP4Uwee5TUbAOHfpo+ZBPZ+qmTGUm6ehKz8owrrNN8QzG7oNjXSmlR
	 2w7Dspcy6c55juAvptcV28WhUJ6dK1yC+Iu3xSX0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1032/1124] smb: client: fix little-endian values in diagnostic messages
Date: Wed, 16 Dec 2026 15:52:53 +0100
Message-ID: <20261216145408.610769382@linuxfoundation.org>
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

From: ZhangGuoDong <zhangguodong@kylinos.cn>

commit 48c30659359328e95ef83c8afe6c3b0a5f597788 upstream.

Convert to CPU byte order to avoid incorrect debug log
on big-endian architectures.

Signed-off-by: ZhangGuoDong <zhangguodong@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifsacl.c       |    3 ++-
 fs/smb/client/sess.c          |    2 +-
 fs/smb/client/smb1debug.c     |    5 +++--
 fs/smb/client/smb1misc.c      |    5 +++--
 fs/smb/client/smb2ops.c       |    5 +++--
 fs/smb/client/smb2pdu.c       |    5 +++--
 fs/smb/client/smb2transport.c |    7 ++++---
 fs/smb/client/transport.c     |    2 +-
 8 files changed, 20 insertions(+), 14 deletions(-)

--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -1375,7 +1375,8 @@ static int parse_sec_desc(struct cifs_sb
 	gsidoffset = le32_to_cpu(pntsd->gsidoffset);
 	dacloffset = le32_to_cpu(pntsd->dacloffset);
 	cifs_dbg(NOISY, "revision %d type 0x%x ooffset 0x%x goffset 0x%x sacloffset 0x%x dacloffset 0x%x\n",
-		 pntsd->revision, pntsd->type, osidoffset, gsidoffset,
+		 le16_to_cpu(pntsd->revision), le16_to_cpu(pntsd->type),
+		 osidoffset, gsidoffset,
 		 le32_to_cpu(pntsd->sacloffset), dacloffset);
 	fattr->cf_uid = cifs_sb->ctx->linux_uid;
 	fattr->cf_gid = cifs_sb->ctx->linux_gid;
--- a/fs/smb/client/sess.c
+++ b/fs/smb/client/sess.c
@@ -672,7 +672,7 @@ int decode_ntlmssp_challenge(char *bcc_p
 	}
 	if (pblob->MessageType != NtLmChallenge) {
 		cifs_dbg(VFS, "Incorrect message type %d\n",
-			 pblob->MessageType);
+			 le32_to_cpu(pblob->MessageType));
 		return -EINVAL;
 	}
 
--- a/fs/smb/client/smb1debug.c
+++ b/fs/smb/client/smb1debug.c
@@ -15,8 +15,9 @@ void cifs_dump_detail(void *buf, size_t
 	struct smb_hdr *smb = buf;
 
 	cifs_dbg(VFS, "Cmd: %d Err: 0x%x Flags: 0x%x Flgs2: 0x%x Mid: %d Pid: %d Wct: %d\n",
-		 smb->Command, smb->Status.CifsError, smb->Flags,
-		 smb->Flags2, smb->Mid, smb->Pid, smb->WordCount);
+		 smb->Command, le32_to_cpu(smb->Status.CifsError),
+		 smb->Flags, le16_to_cpu(smb->Flags2), le16_to_cpu(smb->Mid),
+		 le16_to_cpu(smb->Pid), smb->WordCount);
 	if (!server->ops->check_message(buf, buf_len, server->total_read, server)) {
 		cifs_dbg(VFS, "smb buf %p len %u\n", smb,
 			 server->ops->calc_smb_size(smb));
--- a/fs/smb/client/smb1misc.c
+++ b/fs/smb/client/smb1misc.c
@@ -95,14 +95,15 @@ is_valid_oplock_break(char *buffer, stru
 			pnotify = (struct file_notify_information *)
 				((char *)&pSMBr->hdr.Protocol + data_offset);
 			cifs_dbg(FYI, "dnotify on %s Action: 0x%x\n",
-				 pnotify->FileName, pnotify->Action);
+				 pnotify->FileName,
+				 le32_to_cpu(pnotify->Action));
 			/*   cifs_dump_mem("Rcvd notify Data: ",buf,
 				sizeof(struct smb_hdr)+60); */
 			return true;
 		}
 		if (pSMBr->hdr.Status.CifsError) {
 			cifs_dbg(FYI, "notify err 0x%x\n",
-				 pSMBr->hdr.Status.CifsError);
+				 le32_to_cpu(pSMBr->hdr.Status.CifsError));
 			return true;
 		}
 		return false;
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -449,8 +449,9 @@ smb2_dump_detail(void *buf, size_t buf_l
 	struct smb2_hdr *shdr = (struct smb2_hdr *)buf;
 
 	cifs_server_dbg(VFS, "Cmd: %d Err: 0x%x Flags: 0x%x Mid: %llu Pid: %d\n",
-		 shdr->Command, shdr->Status, shdr->Flags, shdr->MessageId,
-		 shdr->Id.SyncId.ProcessId);
+		 le16_to_cpu(shdr->Command), le32_to_cpu(shdr->Status),
+		 le32_to_cpu(shdr->Flags), le64_to_cpu(shdr->MessageId),
+		 le32_to_cpu(shdr->Id.SyncId.ProcessId));
 	if (!server->ops->check_message(buf, buf_len, server->total_read, server)) {
 		cifs_server_dbg(VFS, "smb buf %p len %u\n", buf,
 				server->ops->calc_smb_size(buf));
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -277,7 +277,7 @@ smb2_reconnect(__le16 smb2_command, stru
 		if (smb2_command != SMB2_TREE_DISCONNECT) {
 			spin_unlock(&tcon->tc_lock);
 			cifs_tcon_dbg(FYI, "can not send cmd %d while umounting\n",
-				      smb2_command);
+				      le16_to_cpu(smb2_command));
 			return -ENODEV;
 		}
 	}
@@ -1271,7 +1271,8 @@ SMB2_negotiate(const unsigned int xid,
 		goto neg_exit;
 	}
 
-	cifs_dbg(FYI, "mode 0x%x\n", rsp->SecurityMode);
+	cifs_dbg(FYI, "%s: security mode 0x%x\n", __func__,
+		 le16_to_cpu(rsp->SecurityMode));
 
 	switch (dialect) {
 	case SMB20_PROT_ID:
--- a/fs/smb/client/smb2transport.c
+++ b/fs/smb/client/smb2transport.c
@@ -381,7 +381,7 @@ generate_smb3signingkey(struct cifs_ses
 	 */
 	cifs_dbg(VFS, "Session Id    %*ph\n", (int)sizeof(ses->Suid),
 			&ses->Suid);
-	cifs_dbg(VFS, "Cipher type   %d\n", server->cipher_type);
+	cifs_dbg(VFS, "Cipher type   %d\n", le16_to_cpu(server->cipher_type));
 	cifs_dbg(VFS, "Session Key   %*ph\n",
 		 (int)ses->auth_key.len, ses->auth_key.response);
 	cifs_dbg(VFS, "Signing Key   %*ph\n",
@@ -571,7 +571,7 @@ smb2_verify_signature(struct smb_rqst *r
 	/* Do not need to verify session setups with signature "BSRSPYL " */
 	if (memcmp(shdr->Signature, "BSRSPYL ", 8) == 0)
 		cifs_dbg(FYI, "dummy signature received for smb command 0x%x\n",
-			 shdr->Command);
+			 le16_to_cpu(shdr->Command));
 
 	/*
 	 * Save off the original signature so we can modify the smb and check
@@ -589,7 +589,8 @@ smb2_verify_signature(struct smb_rqst *r
 	if (crypto_memneq(server_response_sig, shdr->Signature,
 			  SMB2_SIGNATURE_SIZE)) {
 		cifs_dbg(VFS, "sign fail cmd 0x%x message id 0x%llx\n",
-			shdr->Command, shdr->MessageId);
+			 le16_to_cpu(shdr->Command),
+			 le64_to_cpu(shdr->MessageId));
 		return -EACCES;
 	} else
 		return 0;
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -102,7 +102,7 @@ void __release_mid(struct TCP_Server_Inf
 			       midEntry->when_sent, midEntry->when_received);
 		if (cifsFYI & CIFS_TIMER) {
 			pr_debug("slow rsp: cmd %d mid %llu A: 0x%lx S: 0x%lx R: 0x%lx\n",
-				 midEntry->command, midEntry->mid,
+				 smb_cmd, midEntry->mid,
 				 now - midEntry->when_alloc,
 				 now - midEntry->when_sent,
 				 now - midEntry->when_received);


