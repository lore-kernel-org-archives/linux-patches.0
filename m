Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915035;
	b=gvxtSVB8tPcNt04/4sRtQse8vQy0pgIpBLUAtWaaVbke9/DOcAKSxZhtXiTKNOPuLgRE
	 MgfzLGBHsVgsU8FtslzzDNnpLffRApDQjpc7Qu+LafDAG2wezCpvtZ/qkYAEKQcjNHx1p
	 DdVnR1jBUTXSX8fSwvtuZxT2JY1EdpzJWqZ80ZzAhRhnM03DUe8LwuMp328ktqYdnqMpa
	 eyDEPweCKTUOCuTb6l2kRJrqV3BKmaC+wjCbOfDSdLt3dlrXxwlMNxlqF1Nf4WuLO/Dse
	 MWC6xtCCJtyLWSpJ2RD0ljYHibaZvI7zszeVcZ/HQM1Rm9eYYsuRo6qS6V5n9HRHJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7zERUR7c9V7AfJ/eYoovyLWTIYB/y1FYJ0zk95aWMU=;
	b=cmdkToBmawxA+OgvIEQvxMvJ4kq+4I0O5GTZD6xaaTtgm5hg1Wii5B9P/GmKYjyUT+0W
	 pjsq6OOCLVzckeUsi3jm5CZN3JbtzRLwXUzACzsHKCBWxKSQ9/bKuRF1T6QEZdN3RMDjk
	 UH6wM2ap88rZTjK7RTZ0Gn7XVlU/uG4T0QBlkN2eCAn8/7XArSUtQcc70xwO9Wv/fDncx
	 gLU2JiSE1xR+Nhsw35TuaapFp7NudsfsC0leNWwV/bUZD/3sNA4FatRl/FxKf+FQmKPXU
	 Huip3XvM2W/p//0Nq4A7zmVfpw4AwSl9zCPM0zxfeqvkm4ZwSrIbvTTx4DQQ2xaaS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IelZgfdu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE72606A31A;
	Thu, 10 Dec 2026 15:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IelZgfdu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0D81F00936;
	Thu, 10 Dec 2026 15:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915035;
	bh=A7zERUR7c9V7AfJ/eYoovyLWTIYB/y1FYJ0zk95aWMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IelZgfduD2hoZyaA/5lVyOQH7Ktsi45rxA6KOEOxEta/c4DB4e98aF969tGUxN+OT
	 pWr5HHxjWNSvVQFjPfFzDwW0KWV/S4GLEaXOXKt8sBHbqJah6qUxA04yHsCdt6VK1A
	 UlMo5tZhKU02EuGqjzasjqk+uQNcKkYSPACjBD4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 481/592] smb: client: dont use read data that failed signature verification
Date: Thu, 10 Dec 2026 14:39:12 +0100
Message-ID: <20261210134044.459438582@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit a1a0ef3ba8e802060bfc2b0ebf131a2cf98c3b71 ]

When smb2_readv_callback() finds a bad signature, it sets the error in
rdata->result but leaves rdata->got_bytes alone. Further down, a short
read that reaches the remote EOF clears the error again:

    size_t trans = rdata->subreq.transferred + rdata->got_bytes;
    if (trans < rdata->subreq.len &&
        rdata->subreq.start + trans >= netfs_read_remote_i_size(inode)) {
            rdata->result = 0;

and got_bytes is then added to subreq.transferred. So the last part of a
file, or all of a small one, is returned even though its signature is
wrong.

Clearing got_bytes is not enough on its own. If the read starts at or
past the cached remote size, for example because the file has grown on
the server since the size was last fetched, the check above still
matches and the error turns into EOF, or into a zero-filled tail when
NETFS_SREQ_CLEAR_TAIL is set.

Clear got_bytes when the signature check fails, as the retry path in the
same function already does, and only treat a short read as hitting the
remote EOF when the read itself succeeded. That is what commit
1da29f2c39b6 ("netfs, cifs: Fix handling of short DIO read") describes:
"clear the error if a short read occurred without error and the read-to
file position is now at the remote inode size".

Found with a static analysis tool and checked by hand.

Fixes: 1da29f2c39b6 ("netfs, cifs: Fix handling of short DIO read")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Stored the verifier error in rdata->result so the existing ictx->remote_i_size EOF check could use the upstream success guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2pdu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index c8d273cb3fb1d..522f3b10011e9 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4652,9 +4652,13 @@ smb2_readv_callback(struct mid_q_entry *mid)
 
 			iov_iter_truncate(&rqst.rq_iter, rdata->got_bytes);
 			rc = smb2_verify_signature(&rqst, server);
-			if (rc)
+			if (rc) {
 				cifs_tcon_dbg(VFS, "SMB signature verification returned error = %d\n",
-					 rc);
+					      rc);
+				rdata->result = rc;
+				/* the data can't be trusted, don't count it */
+				rdata->got_bytes = 0;
+			}
 		}
 		/* FIXME: should this be counted toward the initiating task? */
 		task_io_account_read(rdata->got_bytes);
@@ -4713,11 +4717,9 @@ smb2_readv_callback(struct mid_q_entry *mid)
 		rdata->result = 0;
 	} else {
 		size_t trans = rdata->subreq.transferred + rdata->got_bytes;
-		if (trans < rdata->subreq.len &&
-		    rdata->subreq.start + trans >= ictx->remote_i_size) {
+		if (!rdata->result && trans < rdata->subreq.len &&
+		    rdata->subreq.start + trans >= ictx->remote_i_size)
 			__set_bit(NETFS_SREQ_HIT_EOF, &rdata->subreq.flags);
-			rdata->result = 0;
-		}
 	}
 	trace_smb3_rw_credits(rreq_debug_id, subreq_debug_index, rdata->credits.value,
 			      server->credits, server->in_flight,
-- 
2.53.0



