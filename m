Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380513;
	b=rH3oFMnNwqwrMhgcIePsigVqgGEBERIQHumfVxZhWdQjz2FT+7YwIqMEZhBbavdB/ApL
	 V5uMaQcLBlSgvXDK7c6DsggBQ9Ic+acllyxWMAfxNBk2QxG90/sgAADXQFuC9did3dqjA
	 dTkoi31z2e646Lmdgmv6g/hN/GOvGXylDQC++QUNCoCr+VqD43wWMk38P/zjN/gkMpG3z
	 83/SKqtWTKEx1272wVCU55fMhy3OKDBkFi6y7xRnXqufLlaGV7U9ta0HbP5dWe1PIIX4y
	 M0ryIdBklCSMB+OUbcRXuyve2wazst8Lvl79QKmkibzksdTjnasGAWvPeW8+UkLNBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y3qME3cSlBrZVWcEv8ptc9BCwHnZhZ9R3ATZn7ABC88=;
	b=S+bigvY81jJMI+54Iq55KXcciHbIhIlQG+rVZYRcxctAf5FrEnWelOq9F9vvgMYCZd7V
	 vtv7IsExPvnUB3YHO3FW9TrG65i2xyb9iBsQGPgx5YlJ05PcAMfUuvNEelRG3rGveRFDT
	 rxZ0X7rEqKOUrtXT8Agk64mdFne9+L3V3sNPGtcTyvZLdZg0EUFQ32T2nBteFuxG07wQX
	 8fegW+KKmhvMN9jmn1Ee+8ZkZ6f/WhGXF0NUkVy7Mv+rk+8Mn0gQ8RmU0mMMG9pENsqtT
	 fR7N9w07VmOcnjzZ4xXWt7IMPT4dwrjAsrYHiaa/3yeRpf39+tHe8ZWBgJC88iLHYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cG5LBJDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C914606A682;
	Fri,  4 Dec 2026 10:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cG5LBJDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972C01F00934;
	Fri,  4 Dec 2026 10:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380513;
	bh=Y3qME3cSlBrZVWcEv8ptc9BCwHnZhZ9R3ATZn7ABC88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cG5LBJDboW0JG/Wom9M6shufP2W8q7i4nNdkD5nmQhP2QlOXPiRivUGjHvAZafsHu
	 PiBI64KJvmymD/J+1aYO9MZVtyPa9t+auVgTi72Zafk+/VpAJC6RE+SirFk6j5hYW4
	 jiLdY3Fx8Yf0vzxSmOMwZvHZkEamH6WwVrKcS2gU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 304/742] bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
Date: Fri,  4 Dec 2026 19:02:48 +0900
Message-ID: <20261204100643.110031367@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 9abfa0ad4f7606619586187152a0479efd306b13 ]

The socket can leave its map and come back after the test of
SK_PSOCK_TX_ENABLED. sk_psock_get() takes a reference to the new psock
then, and the work puts the old one that has none left. The new one and
its socket are never freed.

Take the reference that is put.

Fixes: 8259eb0e06d8 ("bpf, sockmap: Avoid using sk_socket after free when sending")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-46-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 9d6cbde8ed1f1..c4bc16115c9e1 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -690,7 +690,7 @@ static void sk_psock_backlog(struct work_struct *work)
 	 * before sk_socket freed. If refcnt increment fails, it indicates
 	 * sock_map_close() completed with sk_socket potentially already freed.
 	 */
-	if (!sk_psock_get(psock->sk))
+	if (!refcount_inc_not_zero(&psock->refcnt))
 		return;
 	mutex_lock(&psock->work_mutex);
 	while ((skb = skb_peek(&psock->ingress_skb))) {
-- 
2.53.0



