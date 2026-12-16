Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436734;
	b=Pmzvf3A64TvxUeZ025I+9692PO/zIPh9D72RbjudWS3OphCimdV3AWIpsKzq7tR840PO
	 7Kbv5mwtqURS4e7kmUFWMXmACC7V2C86AB1PefYe2mhAMMajhw8eJL5IEuIRzK+IzmgzY
	 zpAkLhMqP2IW2lmKcr//lU41PbCy6fw7ad+2HoRtYXW1J5sqPTUmDb+6128Y0cHQv8IoV
	 AMcNIpgA1f4Wto5NLbfXZEg0v7/A0D5ZbHtRoJB/b2j+hooso3tukDtSfm27FsDQSYIE7
	 UE/47u63RcLXGpY7QpNOZo0ENX7iJxrfRsS0m+3PFikmVGy3JgmcWI6NMgjaT0qMXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ThmkNCOKVdqGVXXkt8ekD113/11b+eeT+hVewCOKLlo=;
	b=mPqnBiis30heeX9xu9Lh87Ew7QQOi7dYjUj0tMg1U3BkVcHRZaPAqlSDZYVb8XcO8L1q
	 NKmpkUemhFEHorPp+FbdgIeKcUlFmlwbLAzUOXD0FWtscGPTaJfxOZkWV4C/05SKZscBk
	 Ir6QpT4ihp3LHVIdXWRvhGqMKrV2si7YovcZaEdGvQsoetN4fBb2Dr4Vwl3jkM3+TJP9g
	 SwEOewHUD3Alsl43fBZ7voXOFVZO/QqQ7UBt84yDa251Wlve3vvCAzpE6JvKJmKNIQ5pF
	 JMea39yeY+kdXGIYKAOqCM39u5/leWAMn7n1uo9oH2/Zs2zcrEiP7htUzPMkkJ9802w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C28zkDAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF2F606A31D;
	Wed, 16 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C28zkDAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E9D1F00936;
	Wed, 16 Dec 2026 15:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436734;
	bh=ThmkNCOKVdqGVXXkt8ekD113/11b+eeT+hVewCOKLlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C28zkDAYg0ayqwGzAAbkEUiKMyHwYZkaSl/AxG2vyrUgWg9J02fIoAVc79wBLQOEI
	 SjsGZHZWBfsT4wzGbMAUFDmTIAPnlp/RYC9MBVu5Fd8BqsUQ++xngVFjoRGVCCrctE
	 ur4FvgxdnvklwD3OtyrW11BTrVQTzteIXKF2cgKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicholas Carlini <nicholas@carlini.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 039/986] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Wed, 16 Dec 2026 15:38:18 +0100
Message-ID: <20261216145330.482774035@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.18.y. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 6d8f3ebcbc53d..c769902ec5547 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -103,8 +103,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -114,9 +116,10 @@ static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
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



