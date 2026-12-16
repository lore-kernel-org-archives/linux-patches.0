Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438059;
	b=G9hDn0J4PGa1qnh6tvxH2jEuvwLUp7Act168atalDsbwaSKcDGDnpmv1S2guv3nP/JmN
	 AsQxt58AbNnvb3VFmDuWF7mYTpngmyM0p3jkuZ0fsPSKgaBK8JWiNtNuR4r5Jlv6aqzoP
	 1ElTLvzdgEQYBwz2bRFktNFR4UnMlzZ6TzcPpr6w4cBAbRRysJpv44ELkBp9TcQAQsjoU
	 /uH+dM4xE8ZPg1ZIlTicTc+JZgtFv9TOlBsRxycZGrCpFFXnsL+mC+SPC5nX6JZ1oSqZh
	 AVvu0iWWgJsUp7jeVhiSjGvTFD+ydw0bzPxEWGKpfJrlL//SYnIx9A+eDp3/xXgyRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yp6kXAuhAKiS0/yCwkTmRs+AyabjXwV3MDJHe8HXa34=;
	b=v+n7Lm3SllQf5V+VRV1g9+iDPa/RIn4gpON8CY1F+Uw27grOmPSgBW5eR4XYTvVoqOYX
	 pmcWEHLP/DmLjF57k8dWtV5w40BrsGbDiiA6AjsEiIuvqmFokfwr/O5UtBklCCBFgi07U
	 dgF72HPKaTFO6KyZUuigdWZx1fGOHbSJcaEXZfHGEUCe2457eI32XirgnSQpSewrFNhVq
	 jiRWn1U/WQscilHK6hv2/iOHjU8FQOM7eIfqHf8ifeYLrNbThOlUgO/2FCueInFKnF8Cu
	 XlUUNyiBnLchuM16J1P6yWDBTEcKY0dJDTH6iUKIwoabew4Oiy8nYaMiKt6FGmN0iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pnZvzkc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCDE606A31D;
	Wed, 16 Dec 2026 16:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pnZvzkc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0C21F00936;
	Wed, 16 Dec 2026 16:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438059;
	bh=yp6kXAuhAKiS0/yCwkTmRs+AyabjXwV3MDJHe8HXa34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pnZvzkc/fALi2iRgzAG4ADosIoFOLvJ9B/PnGeGfdz7yGRS/5kz2DgMkqeNfKuIQf
	 /l3sOfu9UXv0KzuNQNy644lXzJKcWFOprWSXzcuiFTAISpJNO2yuxCKQ1kKkh47cEI
	 qaxI+F+ysf/IZmNEUTVL+HT4iC5YAqvccJMfxK90=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 207/986] bpf, sockmap: Dont copy 0 bytes into a full cork
Date: Wed, 16 Dec 2026 15:41:06 +0100
Message-ID: <20261216145334.433509799@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit a912358996f8f9ac16690c358b05bbcfc59f7666 ]

psock->cork is a ring. sk_msg_memcopy_from_iter() writes at sg.curr.
sk_msg_alloc() adds room at sg.end, where a full ring has a spare element.

When only a part of the data fits, tcp_bpf_sendmsg() copies this part and
flushes the cork. If nothing fits, it copies 0 bytes. This copy writes
nothing, but it moves sg.curr to sg.end and returns -ENOSPC. Thus sendmsg()
fails without a flush. sg.curr stays at sg.end, and from there a copy moves
it past the spare element. Then a copy can skip the first new element, and
the peer gets memory that nobody wrote.

Skip the copy when sk_msg_alloc() adds nothing, as tls_sw_sendmsg_locked()
does. This pass of the loop flushes the cork. The flush empties the element
at sg.curr, thus the copy in the next pass starts at the first new element.
Now sendmsg() on a full cork does not fail with ENOSPC. The prog runs on
less data than it wants to cork, as it does when a part fits.

The first Fixes tag is for the -ENOSPC without a flush. The commit in the
second tag added the spare element. Since then sg.curr can move past it.

Fixes: 604326b41a6f ("bpf, sockmap: convert to generic sk_msg interface")
Fixes: 031097d9e079 ("net: skmsg: fix TLS 1.3 crash with full sk_msg")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-12-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index e0b817f1b60cd..9b7771af5fb6f 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -617,8 +617,15 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			copy = msg_tx->sg.size - osize;
 		}
 
-		ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
-					       copy);
+		/*
+		 * copy is 0 if the ring of the cork was full already and its
+		 * last element could not be extended. Flush the cork below,
+		 * and let the next pass take the data.
+		 */
+		ret = 0;
+		if (copy)
+			ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter,
+						       msg_tx, copy);
 		if (ret < 0) {
 			sk_msg_trim(sk, msg_tx, osize);
 			err = ret;
-- 
2.53.0



