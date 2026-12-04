Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381029;
	b=RjvXBYndr33MgLnGOM/s1XRC/xvq1tgIEvjEG9bHe9FidJqOidiTwy2tws2yFxpWEsRA
	 Ugfa9lo1mBxt9Z22TlLXVwOnkOx+DModtwwE7uctq4T1AVWzCAO3IYvZeAI5O9z0Tf2+Y
	 oghPqMyYbC9XxOMuIyBJAQD5cRGhuT2bJjy/u02Xx7Ain6JVbhVCKtKMlJVT/eJZqdsxY
	 slpOA7ehQHGuk1C/Tx3Zda8VG/reoCbqYtpxAusGkglsY9LIBaw5nSX5iK0Tp6PhZtxs5
	 A7Ca/xZpPeUVIFhyDYwFbw1vT1Bqeg2rPaDQqzDMS+5JXkwqxjrMuc8k/Y+1yhyvpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/9LDlVvJDYOH0TsuuCq/ENyGkatKi8Oi9xgJrmNt9c0=;
	b=WhxMy6Xi5AYZBP0znSYYDnqH+rmw6UCAsR4OtYTaEwgcpJYfaAAGx6lbVFHipOVD3qna
	 gyuIPUr2DO6WfmYjI7Qy571MYtDunW4Y1pyhioej0guvTt+fGOlUDKaAB2plMV8tYK3o9
	 zWNUs9fUWTTkuJwK3N+c9CqoK8zVA0lxNpbWE8mXf7C4KVEBRo/AM167ne38lh15Zz18d
	 wEavrtJ2vWSLLB5eiRQNh2DWXkvydS5V0rzs9pr/5hGO+oihDLvL6aZH1tWEcVyUnLQYF
	 bib3jJtxm5+yq5hfkVl1NlBJEyDp5+9EcI8bfAKnQkfzq2IoFqGSHBE9o68/X82WTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vtRtxzLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECAE606A32C;
	Fri,  4 Dec 2026 10:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vtRtxzLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E07A1F000C2;
	Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381029;
	bh=/9LDlVvJDYOH0TsuuCq/ENyGkatKi8Oi9xgJrmNt9c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vtRtxzLUjO06ouZXqearPlgTWZKW9WJ9ffQ9lx2jb9zXh46aZaccGkvGSu9nHEgPY
	 HQWqswgbCXvCAktR/Lii2UXYqIqeCJde1ZLvNug69dnZTBu1igRq9ZSG4hVy8eQtJs
	 4x01HqqANb4rPmfq2XISYdtEvhwPkhP2jzH55kto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 7.3 525/742] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Fri,  4 Dec 2026 19:06:29 +0900
Message-ID: <20261204100649.116277223@linuxfoundation.org>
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

From: Axel Mierczuk <axel.mierczuk@1password.com>

commit 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9 upstream.

ip_vs_conn_out_get() does not filter templates. A template with
cport 0 is matched by a packet sent to client port 0 that traverses
the out hook, and handle_response() then runs ip_vs_set_state() and
the timeout update on a connection that must never see packets. A
backup server receives such templates over the unauthenticated sync
protocol. An ordinary connection scheduled for a client that uses
source port 0 has cport 0 as well and is matched the same way.

Apply the rule used by __ip_vs_conn_in_get(): a lookup for client
port 0 matches only connections flagged IP_VS_CONN_F_NO_CPORT, which
still wait for their cport, and a lookup for a nonzero client port
matches only connections without this flag. Test p->vport, which was
already compared with cp->cport, instead of reading cp->cport again.

ip_vs_ftp_out() relies on the first case: it looks up the data
connection with client port 0 to find the IP_VS_CONN_F_NO_CPORT entry
created for an earlier PASV or EPSV reply. That lookup keeps working.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/ipvs/ip_vs_conn.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -579,6 +579,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(co
 				    ip_vs_addr_equal(p->af, p->vaddr,
 						     &cp->caddr) &&
 				    ip_vs_addr_equal(p->af, p->caddr, saddr) &&
+				    (!p->vport ^
+				     (!(cp->flags & IP_VS_CONN_F_NO_CPORT))) &&
 				    p->protocol == cp->protocol) {
 					if (__ip_vs_conn_get(cp))
 						goto out;


