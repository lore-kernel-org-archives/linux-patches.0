Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440887;
	b=QRf59zTooscS6FrJVwHtk50acR1bNuQoZOOVdjAjLPuwui2PsI9loBPj4orELk3HH4No
	 ZHd432PsYAr7VLJbz54pbyXqU7ZxKUS9tf6yfD0J9Uy54jK4/gDbsFlXGhRdnwVsAKq8o
	 L3HdwlHY5UP5XtnCS2GvN9ow8tcACIwn4JTE1BspyIFstpJVAj0mEzUjqdwsvBKvPsdyN
	 RkDRmeVLBflkPOMDXmlIutR9BFZEroN6EBFlaHG2gKY9/vJ6HgHvThuaoQw2DFTj38XOm
	 t2sWbt67SX1SwfZ830CUyjBByy1vJzVW+e9SDXDCOw9XoCVhB9xM6eMPFj1CEa0/JQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsm7IaB9nFZmXKajKNDv0oGDqp7rJYCG8ubD3cnDMdA=;
	b=4EnHxC4UOc9vHV1jk8zK6umpbZ6i1dBFFoOOSn9+t2oHRGKJxuvPxdjXm+GTvnx9wjZ3
	 oVOoDMRG7J7LI8WJw+elVdUONuK7pV/uuuzMwHzsh4eU8CmruDoXz5JRzjYY6fDeRN2rR
	 Deh2gJ5yD9d2ngWCXkVEMwEFVwRoIjUWl6zQcvT+aANmbbt7ilKNS67B/sIcWHQxIe4TG
	 8tRhwWDSoi2BO6oNzkHTXMHSB1xGsyJW2f4TWzaJLzQ1Qtmk8X61gRvHM6p41bu+yIKqw
	 t5FBfnaRX7GudM1rQpksWIh9X9x6B2hNSuOUSOnQzxGKlu6osJWtIY2CrNzDjHaNu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvqVA3hx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710CB606A31D;
	Wed, 16 Dec 2026 17:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvqVA3hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC3F1F00936;
	Wed, 16 Dec 2026 17:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440887;
	bh=jsm7IaB9nFZmXKajKNDv0oGDqp7rJYCG8ubD3cnDMdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cvqVA3hxGo9pvQ4TfUNXU8qBhLHyJMOGILUDVz4+Oqf7YFwKyiglrdcTJ71eH9vfs
	 QMpz8QOiAfG1G2MlgmCUWBJJMtAK8sT1pq/vy7AnXeQpNL8Z7IviZATwW2w0ncwr/Z
	 cAwZZ8dOby8ngj593ps7r0KprM39cvo0eZI2ObBk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 221/747] net: Leave sk_stream_wait_memory() once the socket is dead
Date: Wed, 16 Dec 2026 15:44:51 +0100
Message-ID: <20261216145311.790033148@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 430775a30b1f2d3998d2201b74be0e8e502dedbf ]

When an sk_msg prog redirects data to the egress of another socket, the
sender calls tcp_sendmsg_locked() on that socket. The sender holds a
reference to the sock, but not to its file. Thus __tcp_close() can call
sock_orphan() while the sender sleeps in sk_stream_wait_memory().
sock_orphan() sets SOCK_DEAD and sets sk_wq to NULL.

After the sleep the loop continues and does not test SOCK_DEAD. The
subsequent sk_set_bit() can dereference the NULL sk_wq. The tests of sk_err
and sk_shutdown do not always stop the sender. sock_error() clears sk_err,
and __tcp_close() can call tcp_disconnect(), which clears sk_shutdown. The
sender then adds data to the write queue of the dead socket, and
inet_sock_destruct() warns.

Leave the loop with -EPIPE when the socket is dead after the sleep. The
function already tests SOCK_DEAD before remove_wait_queue() for the same
reason. A caller that has the socket open never sees SOCK_DEAD.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-9-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/stream.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/stream.c b/net/core/stream.c
index b16dfa568a2d5..3c155f89269b7 100644
--- a/net/core/stream.c
+++ b/net/core/stream.c
@@ -147,7 +147,11 @@ int sk_stream_wait_memory(struct sock *sk, long *timeo_p)
 				    (sk_stream_memory_free(sk) && !vm_wait),
 				    &wait);
 		sk->sk_write_pending--;
-		if (ret < 0)
+		/*
+		 * A sender which sockmap has redirected to sk does not keep it
+		 * open. A dead socket has no sk_wq.
+		 */
+		if (ret < 0 || sock_flag(sk, SOCK_DEAD))
 			goto do_error;
 
 		if (vm_wait) {
-- 
2.53.0



