Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383048;
	b=vc9Wsi61AoV0DP63ReHT5gOx3/cThwRPrzIFeZPy5iZFrmR19FArlH1jBduf7AX7lOXV
	 tjlWhhxngAwq63BDRycFFzOXV0IqhXsI9Mgu2S+TVi6V+1LbIx/UwHKuEqyWwa3fNPGto
	 F/PsjcGMIo6Pkwvxrk3T9l0x2+OCNesqohJUv+FWbEs/RakLN31yFCIq9BdbG9lsysz1W
	 KIzLm1atucsM5ibsfbq9pM21Ig31tOJdUHZ2p0dz03ajgdS6BkAFJyHVecv6HBvwqZ8JE
	 8TURCWBPAl6puUcepACnthyC+DQacwHC779qsaqdleiI/kQZ/4Ds3PWZvj7Bmyn0nXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B2b1C94s7JCAUqwm6fMWam3S0LyDHoM7Fn1kaWlzGEo=;
	b=GBl3eolbbNWDz5AgXHVCXTVT6DDV3iRo88D91UCBM8ATvbP2lzFKktgMSzE2EPhPPtP+
	 vDSCCQS0XEHwKgDlvQBbxr4wdjWFwFoaARCrpEioKsGc4ZIqLwa/vXRlf/vVJX8C7sWAR
	 GLWjs08uuzccN7MfEl51spT3FMVxK9fi/q0zNInNSLe3ZJSjRkykyz0j1Icgdi6igNXJy
	 crOzVxMbxEuAmQQMMsy3Kf2Hlg/aCzqMFJGvD+dbnl8dmuJKDkObapGvkBHbmj3MmnnGV
	 PtKduAWFwnKiriUQpYofKsa+xQAjy/UPzOZe6Wvb4nhn2kcJ2gliVztCvORNREwZ0cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1nIywd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E67606A335;
	Fri,  4 Dec 2026 11:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1nIywd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69B11F00934;
	Fri,  4 Dec 2026 11:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383048;
	bh=B2b1C94s7JCAUqwm6fMWam3S0LyDHoM7Fn1kaWlzGEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q1nIywd1KEJHFoJCehRS1x33L2q+8jQ/jXNN0AVL4XNJjzQX7fc9mCSK5d5RMAryO
	 Aw0o7iFR5yzLB2qy3h/KwHMLXLH3/ePt3n7DsMR63ivYPeZTOvdWkBiMCMnJmW9eRP
	 xfmAXeDlbfzYUJYZL4CRTN7u8dxTqOyHtJeHu5qc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18 702/703] smb: client: dont give up writeback on the first replayable error
Date: Fri,  4 Dec 2026 19:10:01 +0900
Message-ID: <20261204100646.519714122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Paulo Alcantara <pc@manguebit.org>

commit 274dec866f0882ee5a0f3d58d4d5c31af0c02417 upstream.

Read and write retries follow the hard and retrans mount options, and
mounts are soft with no retrans by default.  For writeback this means
that a single replayable error, e.g. a reconnect while sending, fails
the subrequest and netfs ends writeback with its folios clean: the data
is gone, possibly long after write(2) succeeded, with only fsync(2) left
to notice.  NFS soft mounts, by comparison, wait minutes for a server to
answer before failing a request.

Keep retrying writeback on replayable errors, with exponential backoff:
forever on hard mounts, and on soft mounts for max(3, retrans) echo
intervals from the first failure - 3 minutes by default, the time after
which a silent server is considered unresponsive.  The window applies to
each write sent to the server, not to the whole writeback.  umount -f or
a shutdown still stops it right away.  Direct and unbuffered writes,
whose callers get the error, keep following the mount options.

Fixes: 2c1238a7477a ("cifs: make retry logic in read/write path consistent with other paths")
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifsglob.h  |    1 +
 fs/smb/client/file.c      |   21 +++++++++++++++++++++
 fs/smb/client/smb2ops.c   |    9 +--------
 fs/smb/client/smb2proto.h |    9 +++++++++
 4 files changed, 32 insertions(+), 8 deletions(-)

--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1511,6 +1511,7 @@ struct cifs_io_subrequest {
 	bool				replay;
 	unsigned int			retries;	/* number of retries so far */
 	unsigned int			cur_sleep;	/* time to sleep before replay */
+	unsigned long			retry_deadline;
 	struct kvec			iov[2];
 	struct TCP_Server_Info		*server;
 #ifdef CONFIG_CIFS_SMB_DIRECT
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -60,12 +60,33 @@ bool cifs_io_stopped(struct cifs_io_subr
 	return aborts && rwsem_is_contended(&sb->s_umount);
 }
 
+static bool cifs_writeback_retry_expired(struct cifs_io_subrequest *subreq,
+					 struct cifs_tcon *tcon)
+{
+	struct TCP_Server_Info *server = tcon->ses->server;
+	unsigned long window;
+
+	if (tcon->retry)
+		return false;
+	if (!subreq->retry_deadline) {
+		window = max(3U, server->retrans) * server->echo_interval;
+		subreq->retry_deadline = (jiffies + window) | 1;
+	}
+	return time_after(jiffies, subreq->retry_deadline);
+}
+
 bool cifs_io_should_replay(struct cifs_io_subrequest *subreq)
 {
 	struct cifs_tcon *tcon = tlink_tcon(subreq->req->cfile->tlink);
 
 	if (cifs_io_stopped(subreq))
 		return false;
+	if (subreq->rreq->origin == NETFS_WRITEBACK) {
+		if (cifs_writeback_retry_expired(subreq, tcon))
+			return false;
+		smb2_replay_backoff(&subreq->cur_sleep);
+		return true;
+	}
 	return smb2_should_replay(tcon, &subreq->retries, &subreq->cur_sleep);
 }
 
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -2923,14 +2923,7 @@ bool smb2_should_replay(struct cifs_tcon
 		return false;
 
 	if (tcon->retry || (*pretries)++ < tcon->ses->server->retrans) {
-		/* Update sleep time for exponential backoff */
-		if (!(*pcur_sleep))
-			(*pcur_sleep) = 1;
-		else {
-			(*pcur_sleep) = ((*pcur_sleep) << 1);
-			if ((*pcur_sleep) > CIFS_MAX_SLEEP)
-				(*pcur_sleep) = CIFS_MAX_SLEEP;
-		}
+		smb2_replay_backoff(pcur_sleep);
 		return true;
 	}
 
--- a/fs/smb/client/smb2proto.h
+++ b/fs/smb/client/smb2proto.h
@@ -126,6 +126,15 @@ extern void smb2_set_next_command(struct
 extern void smb2_set_related(struct smb_rqst *rqst);
 extern void smb2_set_replay(struct TCP_Server_Info *server,
 			    struct smb_rqst *rqst);
+
+static inline void smb2_replay_backoff(int *pcur_sleep)
+{
+	if (!*pcur_sleep)
+		*pcur_sleep = 1;
+	else
+		*pcur_sleep = min(*pcur_sleep << 1, CIFS_MAX_SLEEP);
+}
+
 extern bool smb2_should_replay(struct cifs_tcon *tcon,
 			  int *pretries,
 			  int *pcur_sleep);


