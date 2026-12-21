Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869795;
	b=VLbVnpvSoR09ERsMjB+znFUdDWQy7fE9MM58fGHtQEJ7pVsbowWQEmvCS3tCI4jrn5QB
	 SO0m3B2+nSekpVnCVvjoqXw4D9tuG2YV92lX7o6QNE7R6u3mBSjd/6Enaypba02alykUh
	 YK3NsNEYfRTTdjqtD7+Mq1/VIeRypsIkXqdBlCrYSEem2hhLBHw0pdZwT5SSstbFzL+Lt
	 i1BaR7mflT2Rio4vf1uPUp+8s6Z7HakWPbQIjAlqhfaJXZeeVLsqzgz8wandjDMJnkmv6
	 UYEkHXh/W0JT4T8+YqjXyl46+meopXTXvTKK/x8FcFFwTzkIlKKntZ/I/rqugIsgvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qiKPOI9Pk049Ey7sgjnS+pWRZ+fN6vXXJ3M0g5B3IB0=;
	b=GpQmM78ZJ9SzUlGX+lPcPUX98SB6VW0ysMVAWGE0ZKj6w0IFvFIKqXtpdoQwxk7i735+
	 C3ujFCWhKVIcjzwO0CmRvgxpDDtclSHF2BQKDlaasPJsjL69EjF7PhlRwFZrXn09URnVL
	 w+0xJJsQITNyrphy4DSQqTB5PLx2CHP9mLtdVwur9zI8HEa4z5/OowdX2ATtbv2GdRmiG
	 8RFu/uX/teIHXCluWglGkJVEB2IWM4v2XSnHnqRJtHh4ad7yMKftyxO0vFlOwgd08QM46
	 GgxuCMpGM55u3RCd75v5R9fRVtGwRXqCZ9nGKM/4aQxkD3jVjbgZed30YX9xwjxrB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JL7UwHpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EB6606A31A;
	Mon, 21 Dec 2026 16:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JL7UwHpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9EF81F000D9;
	Mon, 21 Dec 2026 16:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869795;
	bh=qiKPOI9Pk049Ey7sgjnS+pWRZ+fN6vXXJ3M0g5B3IB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JL7UwHpUPyDiK4MnjR7/f6jRxY5CItBFpmN5lN3IW1vHCP8R+QH967ta5I7EtdiVH
	 NK4hcznh7U4/YEqLaM2airwvF0L4WAWrme6R5jQMhtVlYYg8etOAZsN3VUC4XpwY4E
	 +XC40IU05jli3LtuLQynJcuc/1TY9an/TsBIir+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 124/336] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Mon, 21 Dec 2026 16:51:05 +0100
Message-ID: <20261221155106.217146764@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit c432ba0c7cfc60f36d26cb1740158b309b73ce0a ]

If smbdirect_connection_send_single_iter() got the last send credit
and has no recv credits to grant, it waits for the refill work or for
the peer to grant new credits. If that wait failed, it jumped to
credit_failed, which only gives back the local credit, so the send
credit it already took was lost.

As it was the last send credit, sc->send_io.credits.count stays at 0,
so every following send waits until the connection is torn down,
e.g. by the keepalive timeout.

Jump to alloc_failed instead, which also gives back the send credit.

The error paths of smbdirect_connection_send_single_iter() also don't
wake up the credit waiters and don't give back granted receive
credits, that is fixed by "smb: smbdirect: wake up the credit waiters
after a failed send" and "smb: smbdirect: give back granted receive
credits if a send fails".

Fixes: 8cf2bbac6281 ("smb: server: fix last send credit problem causing disconnects")
Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adapted the shared SMB Direct change to separate client and server implementations using their existing cleanup labels. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c      | 3 ++-
 fs/smb/server/transport_rdma.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index e2b20219ba2c7..5acbf17157545 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -1438,10 +1438,11 @@ static int smbd_post_send_iter(struct smbdirect_socket *sc,
 					      sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			rc = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (rc < 0) {
 			log_outgoing(ERR, "disconnected not sending on last credit\n");
 			rc = -EAGAIN;
-			goto err_wait_credit;
+			goto err_alloc;
 		}
 
 		new_credits = manage_credits_prior_sending(sc);
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index fed0c7db224f1..9875bc9cdbda2 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -1423,8 +1423,9 @@ static int smb_direct_post_send_data(struct smbdirect_socket *sc,
 					       sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			ret = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (ret < 0)
-			goto credit_failed;
+			goto header_failed;
 
 		new_credits = manage_credits_prior_sending(sc);
 	}
-- 
2.53.0



