Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436433;
	b=zf7SZ8xU5oMj7OYwmpO6AEKJqAiL6sdwpNoQnAjE8pbcniw4EiLNadSlyFsZMMC9nNw8
	 Czyps32luRhvRexI7B5kS60fyPhd88OwZPUNKZujZ8to0ArwubzSKVQC8h6JLWd7zdE00
	 7EQvYG5x9qzdfgo/CvmX9oeSu0zIUKb2D17uRVeV3Po4zk9sYKSlO1MQmwQemLsDWjvCG
	 53YmC6Hrm5Hqn94gd/c2bQrDF7j7DfVOaDNbE+V+fxwhFJgJkBiEr5h3t5ulK9fmMpYn7
	 kyQEp1pYRKetPUNXX+J8T081sw3N/np9GRw47YeSlrM82tLB4a854aDAaVWcMc/2hlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q9CsZaku8dVdSSx8aond/jXMoSotlyYGoZBea5V2Y4I=;
	b=3g3xupsiUcUjWaQmptCyhzpb4EX5ThIYqz/CcHMbXeywTItUJP7KC3tw84XSO/zg89J9
	 PNR7keU1XRAz8TpXPO9jGwc5+atAT86NVD7+S7Eyqd/e1JE1x1EZuj3cS3FTRLMtSIQnS
	 ycSm3btryf1ov2xwyFP5qU1Sa/t64M7F4/48+/Dtl7GXvJT2qvYIBJU6swtfHc8mb8sFn
	 M3Xt3ZEkyoytSh80tTCu2Kdz3F0YiW8neHkdV+kwzJKNfEY39RBriYSmuw0Izt6MAKegL
	 UdGFvDBmLKCcMQ+6XDojNVRSdQcexrFG+pbDcyv5iGKgxhIHlAgyOPiJVBNPPuWVtag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hU9EFurD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1582606A31D;
	Wed, 16 Dec 2026 15:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hU9EFurD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296B01F01562;
	Wed, 16 Dec 2026 15:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436433;
	bh=Q9CsZaku8dVdSSx8aond/jXMoSotlyYGoZBea5V2Y4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hU9EFurDFJTxNlzTmg/E1lY3je6Zv7Ja4DrbnC3jMfTnPPQbwX8bySn8ocFIAW10u
	 WhjvXmMwYcpGKjwTpit+64xmbNJi9T3zTetC2qhiUX8xWsv3FSuUSmN8p48KBn+sMM
	 XQVFU748WRhilNH4zQS7c7SCwOwIAEyFRrgnQevQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1053/1124] smb: smbdirect: dont accept new connections on a listener being torn down
Date: Wed, 16 Dec 2026 15:53:14 +0100
Message-ID: <20261216145409.159916582@linuxfoundation.org>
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

commit e6681bd5d22ad2e4e1086b7bbcc3ef36e40db174 upstream.

smbdirect_listen_rdma_event_handler() checks first_error of the
listener and then warns if the status is not
SMBDIRECT_SOCKET_LISTENING, but a concurrent teardown of the listener
can change the status in between, so the warning is not unexpected.

The teardown also walks the pending list of the listener under
listen.lock without the handler lock of the listener, which is held
while smbdirect_listen_connect_request() adds a new socket to that
list. A socket added after the walk was still accepted with
rdma_accept(), although the listener was already shut down.

Use SMBDIRECT_CHECK_STATUS_WARN() for the status check, which handles
a concurrent teardown without a warning, and check first_error of the
listener under listen.lock before adding the new socket to the pending
list. The teardown sets first_error before it walks the list under the
same lock, so either it finds the new socket and cleans it up, or the
new socket is not added and the connect request is rejected.

A socket on the pending list that is cleaned up while
smbdirect_accept_connect_request() is still running is handled by
"smb: smbdirect: don't let the connection setup overwrite a teardown
status".

Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c32e9d93-62f2-4b1e-9c3a-5c3325ce1081
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/listen.c |   19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -256,7 +256,12 @@ static int smbdirect_listen_rdma_event_h
 
 	switch (event->event) {
 	case RDMA_CM_EVENT_CONNECT_REQUEST:
-		WARN_ON_ONCE(lsc->status != SMBDIRECT_SOCKET_LISTENING);
+		/*
+		 * A concurrent teardown of the listener may have
+		 * changed the status since the first_error check above.
+		 */
+		if (SMBDIRECT_CHECK_STATUS_WARN(lsc, SMBDIRECT_SOCKET_LISTENING))
+			return -ECONNABORTED;
 
 		/*
 		 * In case of error return it and let the caller
@@ -380,6 +385,17 @@ static int smbdirect_listen_connect_requ
 	 * releases it.
 	 */
 	spin_lock_irqsave(&lsc->listen.lock, flags);
+	/*
+	 * The teardown of the listener sets first_error before it
+	 * walks the pending list under listen.lock, so either it
+	 * finds nsc there and cleans it up, or we see first_error
+	 * and don't add nsc anymore.
+	 */
+	if (READ_ONCE(lsc->first_error)) {
+		spin_unlock_irqrestore(&lsc->listen.lock, flags);
+		ret = -ECONNABORTED;
+		goto listener_teardown;
+	}
 	list_add_tail(&nsc->accept.list, &lsc->listen.pending);
 	WRITE_ONCE(nsc->accept.listener, lsc);
 	spin_unlock_irqrestore(&lsc->listen.lock, flags);
@@ -410,6 +426,7 @@ static int smbdirect_listen_connect_requ
 	 */
 	return 0;
 
+listener_teardown:
 set_settings_failed:
 set_params_failed:
 	/*


