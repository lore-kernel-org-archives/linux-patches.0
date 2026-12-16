Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442329;
	b=w8SuwK4qceqMbqgvHPMyz7EHMfVJKQsbgoCdxMBcC02kXpvr7HhU71I8jUh9d1+PLPHJ
	 IJHDqf+4JxEcia4quTQw5YJJHQEYusfOg0RTSuX0HTVIwriJXRw+P/Tc/mzdu321ZIhZM
	 zaAEkIGtaX92W5tPVKTcM4+0LIfmhwWZvaCS7rSvxOx4cpOdPi077+Njf9nzxDf5w9prg
	 cUqGPv5TV35n8hwp6DSG3VYQ48LEQ3DAIUKTigd62BgEvOjhVWQDHEc71TZY96QKasgik
	 R0eS3z4jOjZj4EdAzV0nJ31hFFz/nNC8b9WRg3+sP/AjOsw/kl1yKET94OeCF7wP/Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/gCseOKL8/dU2hEmrV1fiQN33jftDUdxSVixzvK7YeE=;
	b=OGFFIQTe5ezsC/e9FTvRZoAkohfMd4Lb7fp2noHHBUHr/eChDJuOxpIq091crwcumpdn
	 TMJa0VeY2TXW3mCYK8HCr4TXT27rOeznf+1D+3t0uEcpbsRutU4DZB/xc/JaaZrDe7bAt
	 dH8dxFNjwS17Z8Ehj0EtlHvaOQTXa7Zu7iUnI1DyU7+CjaCJPiOZGZkMsqwaBFbBE7Yl2
	 kxoEuM4O4ZqaWwFOSlwb12E2X3iVrKqA3gjKiWauPAOPgBRWcngwbjAJnk3vkkN76UIJC
	 U8vt5B/bHKjBgv9f2S+ivLUZMKKuz82OD807QOLMlpf+Eg2bUFBaBtZVjaEF4Bk+5Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MJY3I/sj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABBB606A320;
	Wed, 16 Dec 2026 17:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MJY3I/sj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD261F01562;
	Wed, 16 Dec 2026 17:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442329;
	bh=/gCseOKL8/dU2hEmrV1fiQN33jftDUdxSVixzvK7YeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MJY3I/sjjNdaeOC6VW6W6oNg2w6L/qgSBRiPjXQQY1ZSwfa4hDo1yJ0L/ZnGC51C8
	 2q7btPeFyZDAwLLiqYSh+6aPj/O3opr4FrfNwsPvhBnrMy3Tk15QRV6S8nLeiECNzA
	 ck5Bafh69jPi4X93GXoAWXGEGvD80NvfH7j7rCUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12 741/747] smb: client: unlock reconnect_mutex before putting session on terminate
Date: Wed, 16 Dec 2026 15:53:31 +0100
Message-ID: <20261216145325.119913170@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -4233,8 +4233,8 @@ void smb2_reconnect_server(struct work_s
 
 	/* if the server is marked for termination, drop the ref count here */
 	if (server->terminate) {
-		cifs_put_tcp_session(server, true);
 		mutex_unlock(&pserver->reconnect_mutex);
+		cifs_put_tcp_session(server, true);
 		return;
 	}
 


