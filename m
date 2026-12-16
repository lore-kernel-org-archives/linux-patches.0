Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439905;
	b=EDO8PPtnB4YHe1QCoJdiwZ2AKk0EuG4zn7hddXKsmi0pWWDyuBFXxBLUfEV/sjAiwK7a
	 oswUuHeK8pBoxfYDhZp1D0btJk5tymlSbEPtN7MGugT+AXphmN+Xg4Ad26gLx2GSd+XqQ
	 w7nLkBPs+IVTT5fH3dxNZqhPiDZtoA7vsf8GKnF6LAAvG+TMd6huoTgtINdewgd8VQvTz
	 oM0G78FDf6PR6uT4HrGZ1g+HzqhWbFrkfRmqK7qUPAoLVJdrL2i4tMAXEZFAW7r0shW8Z
	 Tr3QkfG+IJP2aSrHB6z17rDjXuBBRap5P2IPQgCS5OvYJ2iqPpimu53hbcHsSNkP8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fW4fDWGZQTDLGE5xB0JV09dBA32RywgAwvXi/4XkNbM=;
	b=UMPZlqSgo/zBnCofslls7G8Pz+Tvhws1fWEdmz4RM57jA3xJhF/FJ6FF0jSw5mWuIAE/
	 +wQBBSVQey/oHGtzNncScycO+QTY+ySQXGIKvk7HVl2i0w8kfcw43aPBDkaCt1/F1N838
	 lRPnmTZIKUTOLthGRaAyBhU7w/dknYMBn2yrEJS5/tPgAvG4/E2ptGsH56GH4zjfwRVbl
	 WAEL0SHacwuruydGLuCw2GlDUUHnbYXjX7qdP/zbP6NsEgBpW/C1oZ/sMncPxkSRdbN36
	 mgoKYq7CnzQxTrCqCFgXHfBp9elmkZdUN55qDeF7iidqlUJAFNctvmoOXFV8Ga2EHAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1O6G1gaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64047606A31D;
	Wed, 16 Dec 2026 16:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1O6G1gaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99231F00936;
	Wed, 16 Dec 2026 16:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439905;
	bh=fW4fDWGZQTDLGE5xB0JV09dBA32RywgAwvXi/4XkNbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1O6G1gaa6sk6Jg7KfPhqIlxVn51QZQrgZNRcvR0w3U/nHaaC8BSff7uXVZr8rJd76
	 brKDoQgwNUTNEdTEu+i/TuWJts1aKFnpq2f+A6fna0hqj/9bTJKZ0RdfI2XY2umasI
	 NOXqrzbKmmORPunmdTwC1r6ORm/sEr5ZmR3N1qWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18 863/986] smb: client: unlock reconnect_mutex before putting session on terminate
Date: Wed, 16 Dec 2026 15:52:02 +0100
Message-ID: <20261216145349.609091834@linuxfoundation.org>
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
@@ -4291,8 +4291,8 @@ void smb2_reconnect_server(struct work_s
 
 	/* if the server is marked for termination, drop the ref count here */
 	if (server->terminate) {
-		cifs_put_tcp_session(server, true);
 		mutex_unlock(&pserver->reconnect_mutex);
+		cifs_put_tcp_session(server, true);
 		return;
 	}
 


