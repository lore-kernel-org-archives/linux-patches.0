Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445674;
	b=rr6GBGHgR0N2PJv19Qh4lGHw66tHg53+WaAvoV/YLuHfM1rkxf1Q8pLPQmTSdEB1G7Vq
	 YW/Lqq8zb5nhCQm0N52hRYDk5ebv4j5YoTCyaKDbzOnD8K/sMZVnzK6K/+4kHOm8Ke32h
	 j+Bol4iRILvEBkzdsBMPIbJZ63mVS1aJaO/wPjAo1zDSW3ePpFAWLlr+yz2rdwr5m0Xpf
	 smmD2zDKTHVxqCsyJ4Sxe6B8fvAPRdXUWlSy+NPMc4LwPK+ZlOd6lQkQ5ILnkdwY1qHB4
	 /udThspSJVT2VCAQc1VjYdEbEUdkMhNOAsRmnUUgzeBmP7W+1DWQAUHXLg1KOBjOtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DRXKnXNzkbUCkFIhgWYSDB/Bq/ksWoDkk6IcHUXlUp0=;
	b=4zg9CGhvugHqUlPPXxd9eXateyGSjkqfoRkHGxtExziGtDEn+GJscBaiQ7lo+G2Gc9b1
	 LbLf8dQxiBS9D31U85ThWAE74eoDkT58htQ4iqLx3wdL4tqh25GDy/hczqIwlEpaVdWcz
	 05UEbE3k3f/NpV0pN74o1FXh7naHtTNM24pDUEePUyVwWOhiH2G+MfdS2s96V5HFhUzS7
	 k72+B8CrNo8MWxzX682Yw5nsYvFxMemX5awS8yEjXhv/cdqeYQQEu+nCVFdqh5pJsrJ2Y
	 GYbNqxxjWQ5gsyLpMmls1+TTL/tZEeEKVhwjwnDSII5J/Xt7bNQtlb16C6X7dFjRZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="z/Ukl679";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE50606A321;
	Wed, 16 Dec 2026 18:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z/Ukl679
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CA61F00936;
	Wed, 16 Dec 2026 18:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445674;
	bh=DRXKnXNzkbUCkFIhgWYSDB/Bq/ksWoDkk6IcHUXlUp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z/Ukl679Hd8L0dHpdl7LTwX4gXDx4swa0lnmkdY+8U3KBk5MDSBhHIgiNRw/fRilW
	 VTr5NFzz66UA9bkRyQ8cZzP62thEb7+XNE5cK+WfGr223rY1PIv2W7GKTjiSBBgCcK
	 In30GjXpi+sFfaM7cyGqauBhUqaiFNb/ZJwfaLJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.1 537/540] smb: client: unlock reconnect_mutex before putting session on terminate
Date: Wed, 16 Dec 2026 15:53:14 +0100
Message-ID: <20261216145300.997713761@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4024,8 +4024,8 @@ void smb2_reconnect_server(struct work_s
 
 	/* if the server is marked for termination, drop the ref count here */
 	if (server->terminate) {
-		cifs_put_tcp_session(server, true);
 		mutex_unlock(&pserver->reconnect_mutex);
+		cifs_put_tcp_session(server, true);
 		return;
 	}
 


