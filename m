Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444114;
	b=vkD05rSrWfo5WqUlcKrFDMAwOf5zrON2WqWddJtXT7UCWd7bvXYYzJCkPcmMcSV5nd+S
	 4i1njSq/ACeh8NkEXp7xG+8Vx8kzODnu8wf88GyDSQLQHFCkT5PhG+1rDgtGHVx+t182t
	 cO4nwqmvB2qGfAOuc6yxbXjbsnCPPCsoSaYFCBSRNoQogsmb9NcEcfhOJrFzZbJLMl8Rn
	 aC5GOR9KXB8IiL/zl2l766rADNVR4M21g/QAC85jXs7yTeX/m3hDMT/5FG4L51QzsX8Sb
	 aYbh/GBNvYlI5Ho06Zvd28yI2KZAyWAkYJEQCVWhTrNCLfgPiJK7Vt2L0Sje9p/qgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6rUaeMh55U9UTZYC2nPsR2NnXlzKLjIIeG8vYohi+34=;
	b=U6i67v8AUtsxn/k2kpFjevS0W9wutxjaXy+v3Ovt5nKcWxChL5KoD8pzh5SI5ycMTcIu
	 mLlHlXxbaVuBuV+1Q6L/VynhNRMOEwFiHzGfWYvlxIm4CcE9dtuW8l86dIEAODnlH+P/s
	 PV4bFZlbm+j3xKCB2vlogwtPlEDBBpRM9EI7xt7bKa+z42kahTqv8gnziRSb/N6aQ49xv
	 eUXQRFPpqw4e1HrSGXCDfroOYV3Q1wHC4ymXW7q29K2WKfr/IFctYbZlLzeiGSz3ylI+y
	 gdJv7GMihlSrHx5NB3cJQ6TmbFcmLnwmI3X4EDV0krkiOxSjjpkMPQh69mupLjS4ovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxyDMMm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A74A606A31D;
	Wed, 16 Dec 2026 18:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxyDMMm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD2B1F00936;
	Wed, 16 Dec 2026 18:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444114;
	bh=6rUaeMh55U9UTZYC2nPsR2NnXlzKLjIIeG8vYohi+34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DxyDMMm8YuyHs6EU8rT1HoEaGfMSvusqd3Q1pbtHCW9cSzQ4A+uV/cydkJ3f6RJVm
	 WzMvR6be+Gbhg6NRh1oip3gqq8J+wSdrX1tb4B7l7qenlmafZzua6kP7CuQsXWsL/t
	 PDCxgrVEF1PeeiqLlmKfBp6Da1Lf3snvBRoRclUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.6 627/631] smb: client: unlock reconnect_mutex before putting session on terminate
Date: Wed, 16 Dec 2026 15:53:23 +0100
Message-ID: <20261216145310.946936624@linuxfoundation.org>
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
@@ -4229,8 +4229,8 @@ void smb2_reconnect_server(struct work_s
 
 	/* if the server is marked for termination, drop the ref count here */
 	if (server->terminate) {
-		cifs_put_tcp_session(server, true);
 		mutex_unlock(&pserver->reconnect_mutex);
+		cifs_put_tcp_session(server, true);
 		return;
 	}
 


