Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436385;
	b=V48Avbx97kYp9G672TXLxhFRUxwMzXgvQIk6271DGXSm2rPKXwqbDOp6FhrozpdveQXr
	 VfCcx6sSYd7VVtRdvKqKXkTsJyHbgPJvz0QOlTLqDyztiMJ4WDw1ukNcvW0kCsN+0YSG1
	 l+nivOw+nzApr8xpvF/7wuNkivJtwBn3TpG/Xw93R9TjjA0GpxymGI2J5hODOlb2OcqC0
	 9RH/uyziR3a9xoT33m+kBsKV7FPDCcU1P9pif6UM1RVQZlGd68Yip+6NVcoxuqx/n3MWD
	 mcbS6dwt+vfPVi7M+UTlyydff7NGShLe/umnnPFa2LDuHGiC3Okop3s2FZ5dfjnE48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ssXFkVAS806RHzC4JJSQCs/ms8yKxgD3MZ9hV9OnMUY=;
	b=ZScvmQ2PmqRc6P1y2jHtnnTCZXwGMsaGXMaLeihf1u4qgbWYM4DWZorX1w5eLTEFVhe7
	 XJjcDzHGmhDPA7z/H5S++5HQFE3rr07OdZYAGRzhY14hDdeO47FS5LzSof4tQvh/ovXkP
	 My+d61yVtXf6Knd1Jr1r17Heh3vDbqbWFopF+nBFjoB3LRXNP/YNXdnLyxrXsL0GEkJkD
	 4/iG2znRs/h9WWdCu0nEx0IydhdBddhW3Vh0Lm71A58/yBpokat96PuUme6+B/Hk97nWq
	 /76p3KuLD1VqUnsPk32iQUsZ2Ms4MBhi1tI3m6+KTIfGA+iP732/S6EwHe7kAMqyWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OTxR5lXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A265606A32E;
	Wed, 16 Dec 2026 15:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OTxR5lXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6745B1F00936;
	Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436384;
	bh=ssXFkVAS806RHzC4JJSQCs/ms8yKxgD3MZ9hV9OnMUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OTxR5lXqjL4Iv2Q4On7H4dCmzmFdDwD4dDC2ptb/JA4+2ZJhbmcSDTZ39fJH8HXc3
	 8JrLvJqyv5SvSao6pqrtpanUi2rUK4qIQg7YKpsTyUQQSRYAoPUO4hHxfsY1PzcWZN
	 AizNSAcLu1IAkZUfVDlldpaTSkDjGLlQB8PFxUiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1038/1124] smb: client: unlock reconnect_mutex before putting session on terminate
Date: Wed, 16 Dec 2026 15:52:59 +0100
Message-ID: <20261216145408.764679722@linuxfoundation.org>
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

From: Elkin Cruz <elkin@google.com>

commit 61c581ea62ee3dcf348b5ba30448b993cf1c1c74 upstream.

In smb2_reconnect_server(), when server->terminate is set, the early
exit path calls cifs_put_tcp_session(server, true) while still holding
pserver->reconnect_mutex and unlocks pserver->reconnect_mutex
afterwards. Dropping the last session reference can free server (which
equals pserver for primary channels), causing mutex_unlock() to touch
freed memory; the normal done: label at the end of the same function
explicitly unlocks reconnect_mutex before calling cifs_put_tcp_session().

Unlock pserver->reconnect_mutex before calling cifs_put_tcp_session() in
the server->terminate branch as well.

Fixes: ee1d21794e55 ("cifs: handle when server stops supporting multichannel")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/smb2pdu.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4375,8 +4375,8 @@ void smb2_reconnect_server(struct work_s
 
 	/* if the server is marked for termination, drop the ref count here */
 	if (server->terminate) {
-		cifs_put_tcp_session(server, true);
 		mutex_unlock(&pserver->reconnect_mutex);
+		cifs_put_tcp_session(server, true);
 		return;
 	}
 


