Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436417;
	b=h6v60LXYi5cM+/NgIvOykRpB/wAbQpGPiTMCRJUvWeiyMf3IontZ30767pYZwkdSXyrM
	 Jzu8cd4oa9iy2DmP+TASvUhaRDJcw8PcAFbGXqC7rdQTmZ3Zah1bdzBze2l3OMsPcPa45
	 BUDnVJJx/wsRfkkDrXmlqXVQVBYXjHMLXUbTN+Z8pSzDwhK3ehNb9BCPWH1lLTIpcjXT9
	 W2aVzCWYArF62sLoS0kuhMwwPSEiJOrGkL/rG4zn65sruxeZuNhWWCKDInO+qjutOWHAM
	 84cVTO3foj9I6q0au4DGxdFkvv1YPQmhmxk6K68HYdeOzYKmTeWhUrAmU/dt+CloQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LhSoqY0mMZGySs30VOOg3vOTRwb/txsrg58zOTqiGXY=;
	b=OUHSQwtH/Wgxj66NTcV7BKXbdU3X4OmaKArboPFhNHg+T8YtbjQdby5vkXkehBaUZi6n
	 DtY5oVDeArQ3NT/LQGdNjDfuK6pm7M9JiqkX+aCDq4t9WGvU5Ig94BV8vK5clNwUzX7Bs
	 EHIehFmKFmjm3t0eEnRCkJzfgxmxZ2NFXuZwdXAbr6Ri+b9cyeJzpx1YAmbE7VxwF1h6g
	 D9zXb1DeL+P8Qi9WgIBTP53Y3Rw43iE6S3mPd5G9eRT9LwvlXIaYG21JcEuQ3Cgo1lG8v
	 pJSA+nO1nemPUi3A14Dg2W2kx13+LGpSep3togoKn6rptqewR77OZGb/UJoPQovO9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DMe2i6Pu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6C4606A32D;
	Wed, 16 Dec 2026 15:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DMe2i6Pu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D711F00936;
	Wed, 16 Dec 2026 15:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436416;
	bh=LhSoqY0mMZGySs30VOOg3vOTRwb/txsrg58zOTqiGXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DMe2i6PuE1uj4c1sabYeKPgCQH0P8NyAKjAIh+sldKmCvhelE2hhnDANOdkyV0b27
	 e9BL/4e+5Jlwa8b6aWllDcg98tVS2RwRxnd7f9bad99b5uUNcL8tuvfTTsD+XxQ9xR
	 lptbMsNhAUShjIhVke+fsn0Q3FSmcB+Ce9d6p8Wg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1048/1124] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Wed, 16 Dec 2026 15:53:09 +0100
Message-ID: <20261216145409.025982212@linuxfoundation.org>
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

commit c432ba0c7cfc60f36d26cb1740158b309b73ce0a upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/connection.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1165,8 +1165,9 @@ int smbdirect_connection_send_single_ite
 					       sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			ret = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (ret < 0)
-			goto credit_failed;
+			goto alloc_failed;
 
 		new_credits = smbdirect_connection_grant_recv_credits(sc);
 	}


