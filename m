Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914912;
	b=QHPJtzxgzmzovauJaEHysOgAUcfaCVVT7wZeCL9vhp3B1/Sz4Uvh2l8kzsn/rfysxJ1+
	 CdOmVAk3UhPbCeCWwbNdf0DXCnE0jUeekPbnxpJpkX7V0POvZuuf/EVMa6XJWG/1EfUTE
	 OCp+YVCAo7yJV+4fdIOuG/3cWU9ACLkJKdPkNs7W/+Y8i7uWeccFY8ahM0WOWZDlXPKLD
	 DoVA/N8oxmQ0m9FuBLaoAh7M2UPEhcLFPZyB7Nowi5oOS17UXNVFn1qfLNRYYFSDlhn4V
	 7MN4E+AlnPmaL+NJldPRT7dk01VpE2MytB5wti1R2KaBE2ucAUSjgfhyAI1YbzXaejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LtOgYrNXEb3DYqpv3PUSIct96aywwalHT6L/Qq1NvaE=;
	b=QC3DM6WsPvs+LZ6CPUCShLpnagPPfNCBUU42b66hAcuW/CVMmpkXji9lJq6PGXXc/ATS
	 vLsquJ5H+sTIBTBHZD3F4CvO0LbCT2OLodBaxMcs9R/h/+zWMZ4dAD6DSBok3HRSgNehB
	 pyJlLGPDaTLb/H95sDTgjLebefE3JPtCLo2bDBSqdePIDHIQwjZ6a0pY507Xu9Jv7Uuuu
	 IXTczavY42l6xag+tfOOPjy8+6GcL0wPTuAu8SWEirfyDw7r8q4O4zD/W4mYY/eA2qhDB
	 frfZNcL8vPN31xmdcDLtdbI9/oaM5t3scHfAaibS2BXLNED/8ZZXs64vUVc8iSGt42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+lv4Y7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334B260A3804;
	Thu, 10 Dec 2026 15:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+lv4Y7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89B771F0092B;
	Thu, 10 Dec 2026 15:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914912;
	bh=LtOgYrNXEb3DYqpv3PUSIct96aywwalHT6L/Qq1NvaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e+lv4Y7g7UPn8YQTb0mfLfqvP7M3O3X492eox9dBJ527tQbxOMVuxzCV3IWeuEORw
	 m5Dj4Y58U8wmvVdZZ3DHxEhKpSF2OlTyFh517HtR06mQv0BO/4qqF3cjfllQd98v6d
	 VDWOaLAcrplzQabpxwtJi2FKkjDljGvlKJGTjiJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Olga Kornievskaia <okorniev@redhat.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 387/592] NFSv4: remember that the server may send CB_NOTIFY_LOCK
Date: Thu, 10 Dec 2026 14:37:38 +0100
Message-ID: <20261210134042.137708257@linuxfoundation.org>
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

From: Olga Kornievskaia <okorniev@redhat.com>

[ Upstream commit 4fdc29eb6730207b4a6f63f81575c7aa5c2a4ff1 ]

Two processes contending for a POSIX lock on one file see occasional
acquisitions of almost exactly 1, 3 or 7 seconds when the client holds a
delegation, although the holder releases within microseconds.

nfs4_retry_setlk() only parks a waiter on clp->cl_lock_waitq when
NFS_STATE_MAY_NOTIFY_LOCK is set. Otherwise it uses
nfs4_retry_setlk_simple(), which has no waitqueue at all and sleeps on a
bare timeout starting at NFS4_LOCK_MINTIMEOUT and doubling, so a waiter
that loses one poll waits a second, then two, then four.

NFS_STATE_MAY_NOTIFY_LOCK is set in _nfs4_open_and_get_state() from the
OPEN reply rflags. It describes the server, but is recorded per
nfs4_state and can only be learned from a reply. Once a delegation is
held, further opens are satisfied from it with no OPEN on the wire, so
o_res.rflags is zero and the new state starts out believing no callback
can arrive, even though the open that obtained the delegation was told
otherwise.

Record the capability on the nfs_client the first time an OPEN reply
carries it, and apply it to every state built for that client.
nfs_client is the right scope: the flag describes one server,
CB_NOTIFY_LOCK arrives on that client's backchannel, and cl_lock_waitq
is per nfs_client.

This also covers a case the per-state flag misses. After the delegation
is recalled the state has neither NFS_DELEGATED_STATE nor
NFS_STATE_MAY_NOTIFY_LOCK, so locks go to the server and the server does
send CB_NOTIFY_LOCK, but the client is in the backoff loop and ignores
it.

Fixes: a8ce377a5db8 ("nfs: track whether server sets MAY_NOTIFY_LOCK flag")
Assisted-by: Claude Opus 5
Signed-off-by: Olga Kornievskaia <okorniev@redhat.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ sashal: Placed cl_may_notify_lock immediately after the CONFIG_NFS_V4_1 guard, inside the CONFIG_NFS_V4 guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/nfs4proc.c         | 2 ++
 include/linux/nfs_fs_sb.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index adc2af3328571..e45f330a803ac 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3156,6 +3156,8 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	if (server->caps & NFS_CAP_POSIX_LOCK)
 		set_bit(NFS_STATE_POSIX_LOCKS, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_MAY_NOTIFY_LOCK)
+		server->nfs_client->cl_may_notify_lock = true;
+	if (server->nfs_client->cl_may_notify_lock)
 		set_bit(NFS_STATE_MAY_NOTIFY_LOCK, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_PRESERVE_UNLINKED)
 		set_bit(NFS_INO_PRESERVE_UNLINKED, &NFS_I(state->inode)->flags);
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index 9b06695c79665..05b51c72422a4 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -118,6 +118,7 @@ struct nfs_client {
 #if IS_ENABLED(CONFIG_NFS_V4_1)
 	wait_queue_head_t	cl_lock_waitq;
 #endif /* CONFIG_NFS_V4_1 */
+	bool			cl_may_notify_lock;
 #endif /* CONFIG_NFS_V4 */
 
 	/* Our own IP address, as a null-terminated string.
-- 
2.53.0



