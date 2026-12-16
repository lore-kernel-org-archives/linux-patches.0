Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442537;
	b=l2ECA020h3h+4nsRTajMHYCxDFdLUo/MV2q0HvGI0BZzgcW0sPOYg1A/jBVK/gYC6ILk
	 OEtZb2mI1occEUHnLPDuKEqp6C7Jh2Ku9vo7qpxe9fPzv5fa8dUUW7QUkrqPQjRG2CXT6
	 kxg5VQMcXvKsvKnIl42fgHgSX6SecjuAKv4oxf639ztSY5+rwyk/ftEvYzG8vE/lP+52J
	 tDkbm4gxODOPNnfsDnygUXpuBa7A4t9hhj/RB/yaoDELnqM50jaMrUgr+9wISyhJ9e5AU
	 ONto/KXDflUaNr/50MgHHYgyFClKqPlq+dpemDRuQPeA3c44cUeXF6r8lX0Q+6H2+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xTzm9FjeUePQnqeyvgSJYnD2cznFNTt5lrvwFe3f/BA=;
	b=gaY1Vdy2QG88N93XglNHN5AYihYvQAQQPbbLuOBhVFyeGRVDfM7g6G4YBL5qlX4cIxMm
	 CalnRT/+LAKrIYSK29NHcKL7b8fR4WpXwmgUeWGIeSYYL1qkTeRswaGbkde9N61LKdKiT
	 7NQJv2pfiUTPzOnZc5ilWCiQ889FJwpbfM9LwGykI8/UKX+HqF302JjS8xy62SUwpHaNx
	 eEVf2xU+CjvjxwUCVz1uIsFMwFyGLd4FmPQo5Adz7sm2JjT3BwplAzrEhCxZO/jWrGL1R
	 a4Nu2AH7X9SLaGKu7OBgljUfTmU42lLFOEPAqtnV/c0g9v0kcZHadG7QKBtRlZ3KoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YNQVXc4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB377606A320;
	Wed, 16 Dec 2026 17:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YNQVXc4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C161F00936;
	Wed, 16 Dec 2026 17:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442537;
	bh=xTzm9FjeUePQnqeyvgSJYnD2cznFNTt5lrvwFe3f/BA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YNQVXc4O6q2+8y2MxhMIugQZ9iOGkWnyo+VtPNQuISGKZ7mtDYe1g82r93ABdqpch
	 Caty8PdvCR95WJF0p9iLzXzdBBr5EpybfMQ2a5e1Gs3ATTKXKiTrhlmZdSTBuTOdaN
	 ei0urSx+56KuIs20nvwSsechBwiYubH4mJws/ssU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicholas Carlini <nicholas@carlini.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 070/631] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Wed, 16 Dec 2026 15:44:06 +0100
Message-ID: <20261216145255.915333888@linuxfoundation.org>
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

From: Nicholas Carlini <nicholas@carlini.com>

commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.

__ksmbd_tree_conn_disconnect() drops the share_conf reference before
checking tree_conn->refcount. When someone uses SMB3 multichannel and
binds two connections to one session, a SESSION_LOGOFF on connection A
calls ksmbd_conn_wait_idle(conn) which only drains connection A's
request counter, not connection B's. This means there's a race condition:
requests already dispatched on connection B hold tree_conn references via
work->tcon. The disconnect path frees share_conf while those requests
are still walking work->tcon->share_conf, causing a use-after-free.

This fix combines the share_conf put with the tree_conn free so it
only happens when the last reference is dropped.

Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency")
Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
Acked-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.6.y. In 6.6 the disconnect body is open-coded in ksmbd_tree_conn_disconnect(). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 8f963602935cd..e1d53a563253d 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -98,8 +98,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -119,9 +121,10 @@ int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
 	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
 	ksmbd_release_tree_conn_id(sess, tree_conn->id);
-	ksmbd_share_config_put(tree_conn->share_conf);
-	if (atomic_dec_and_test(&tree_conn->refcount))
+	if (atomic_dec_and_test(&tree_conn->refcount)) {
+		ksmbd_share_config_put(tree_conn->share_conf);
 		kfree(tree_conn);
+	}
 	return ret;
 }
 
-- 
2.53.0



