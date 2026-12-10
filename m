Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913341;
	b=px/ABvtBPNkLbmpKrw3PV72VpQTXdV3PYy4BpHBXE/EWbjx/RuVQG1HhMvL9bWKCJAZP
	 kV5ko71OucJer4L+7KmuAOlbwEslengWN7XxEmkCjzaz4FdjN4Z+dPtKsmGmjEswTqRF3
	 4cJCPSu0odSFXG5IgWmGoZ2K+JjGLlcEgmLoYYY1/n67+04PbmU65OP2869XqrMKiOoNK
	 DAhl/FyLTmCBsH4hOAqc8+CWgLSKyoyelbdVGTJmGs4SlGPm4im7Jf96tevWCO0dk94Mn
	 AD3Zsdcr1XkY4qGBSIq9PWyvygagifbjv/msCz4qA9XYAfiKqfeHvY353QIxlYSRlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pO5tRa6738zw6dKcx1szUetsTFjlPq68uAoDLG4D3kM=;
	b=450lghVEkuTcUfQkdOARavcglWls5A76cxDmamtIEOF6VzJnni2WUBTYSGzJ5ZrKu3ID
	 MMS7pDv5oFCK8LgYz9eCyPJO3sYezFwZnlazuTk0pPwB+l88r+ktMjpo2bXjpnAE8JXK2
	 2O3jx5sNH8yZTY1xexza8UqqjuyQInpdxhLwNkge43AxaRNq+ZVw5SilwxJXehjGLC3bQ
	 31Mq4Ny2QJ8CXU5xxysChqyHyyDkziVcWH5GxT/+LuzZoZOyfHhI049cp27+AN/hnffh6
	 z8YdnyGC/izHNpcsXf+GUmQOZ3wAvk16wpuXzaO7h6asI0pRmdWMb1Az28pWLMEby0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bTEpWmvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93374606A31D;
	Thu, 10 Dec 2026 14:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bTEpWmvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAC61F0092B;
	Thu, 10 Dec 2026 14:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913341;
	bh=pO5tRa6738zw6dKcx1szUetsTFjlPq68uAoDLG4D3kM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bTEpWmvQ2FJERjZzwCTFx9B/S2AV4+A6RyVppXcPXJHUUPT4qPbwF2YLrVp4B56Jw
	 MStR8uR9PNQmVVmow31t//IUr4ULk4TeH57wtm2fZ5KT0j3cJ6IUKzsJiUYmklgXH1
	 8/jTj1HKRykkXHzG/6VG2sOLqGeGdBE/2a43pIVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 435/588] smb: client: dont use read data that failed signature verification
Date: Thu, 10 Dec 2026 14:38:27 +0100
Message-ID: <20261210134042.997548568@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Adapted context: used ictx->remote_i_size and &ictx->inode instead of upstream's netfs_read_remote_i_size(inode) and a local inode variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2pdu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 318ca2c2aa178..846b6aada9912 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4721,6 +4721,8 @@ smb2_readv_callback(struct mid_q_entry *mid)
 					      rc);
 				rdata->subreq.error = rc;
 				rdata->result = rc;
+				/* the data can't be trusted, don't count it */
+				rdata->got_bytes = 0;
 
 				if (is_replayable_error(rc)) {
 					trace_netfs_sreq(&rdata->subreq, netfs_sreq_trace_io_retry_needed);
@@ -4799,9 +4801,8 @@ smb2_readv_callback(struct mid_q_entry *mid)
 			__set_bit(NETFS_SREQ_CLEAR_TAIL, &rdata->subreq.flags);
 	} else {
 		size_t trans = rdata->subreq.transferred + rdata->got_bytes;
-		if (trans < rdata->subreq.len &&
+		if (!rdata->result && trans < rdata->subreq.len &&
 		    rdata->subreq.start + trans >= ictx->remote_i_size) {
-			rdata->result = 0;
 			if (rdata->subreq.start + trans >= i_size_read(&ictx->inode))
 				__set_bit(NETFS_SREQ_HIT_EOF, &rdata->subreq.flags);
 			else
-- 
2.53.0



