Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443621;
	b=aHlVtxzGDBvy5oSIJta9NXbf4nyfHa561aJUFGxNCZPoQss4glTwgHKWIv/dzB0OF0cl
	 To1NDLZF1wZG7cJWrdJIZGwfD74jLfX9bujdo7w8NRSbz8YyiAE7x/4C3BYtlFN+Lama/
	 kHT6dR7+FeN5EzuWyg0YwI6AdJkFcvkp+FLfihZ5XrZkiEGYfUWIVO4P74eJdmZtmYXt6
	 pX1pBrVZmYn2kwK/Noy/hKrxZCfhh2RDJdwOvXRdWqskYHQZqe6/J87qXFatUBnPIjZBI
	 P+G0inPXJOE4U6jgRZg5gdyZgY/xmnC6Bnwd0SLFOuKiLvU2Av6F+x9UfrdwIweLADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+j1/br/nLn61m9QtE5gDYJO/P6im3+CLhIGPIY8fZ5E=;
	b=4/zwtB52z9VlQ2Yhv8gMublI6X/SOFbJEa5p6iHjtpNJZ11t+GgwzIX76oHTnynr0XvO
	 /uypRTEE6n/i+rPUgJy6AkA4LoaMih+qip9GJ8sUt9s93OoEHVp6hkn839Ij/sf9lPEwa
	 e7B4btniZ8vcU3IlyKtaDUz7br02vd45/eV1sdQA9Q1IGJkcwAlshHEY6qWcqfokRVTZw
	 ReDWLithC5CpYK9CaH8weR3pTXbYs9NPVYzYCp0pwUR0OyEg2MmSnXLLQZaGDSpAISSgY
	 z6bfik/LG5NlIeWfiw41LT0LMJ7YXHVacB9/xARaU54E68fop/qOfghMeRPEcLr2LvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kq7QhY5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08BE606A31D;
	Wed, 16 Dec 2026 17:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kq7QhY5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ABA81F00936;
	Wed, 16 Dec 2026 17:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443621;
	bh=+j1/br/nLn61m9QtE5gDYJO/P6im3+CLhIGPIY8fZ5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kq7QhY5zcepJ3Z+8h5qpW28Gk9dofkeROiXc8J1OaNnd7O3OkiEm3YgKK+VFUB0Gf
	 laYROXBzvz/duuo2wq7KiekoRZMQ/IU7m+2XkyvWu7pfJpAxXFyZXhp4dXqoGp8Lie
	 rdKxIzSUMKURML7TYYP1xCXz8RPgR/DAqr02XZJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 444/631] vsock/bpf: do not count psock->ingress_skb as data to read
Date: Wed, 16 Dec 2026 15:50:20 +0100
Message-ID: <20261216145305.797882371@linuxfoundation.org>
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

From: Jerome Mohm <jrmmhm.kernel@eldare.de>

commit 68ece668d3d2b886f7bd7a81e1775661b9e27f4c upstream.

A blocking recv() on a vsock socket in a sockmap can keep sleeping
after its data has become readable, until its timeout or a signal.

vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
__vsock_recvmsg(), which waits for transport data and never looks at
ingress_msg, where a verdict program puts the data. This happens when
the socket is the target of an egress redirect and its peer does not
read: the socket's own data queues behind the redirected skbs.

Do not count ingress_skb (tcp_bpf does not either), so the reader
stays in vsock_msg_wait_data() until the backlog has moved the data to
ingress_msg. Before the prerequisite named in the stable tag that wait
held the socket lock, so this must not be backported without it.

One behaviour change, read in the code and not run: a stream read of
at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
waits for data, as it already does when ingress_skb is empty.

Found by the netdev Sashiko review of an earlier patch to this file.
A way to trigger it, an egress redirect to a socket whose peer does
not read, was found with the help of Anthropic's Claude. Reproduced on
an unmodified kernel in a VM over vsock loopback, with stream and
seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
with its data queued. With the fix it gets the data. The vsock
vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
and sockmap_redir tests pass but do not reach this case. I did not run
this case over the virtio transport and did not test a tree without
that prerequisite.

Fixes: 634f1a7110b4 ("vsock: support sockmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Link: https://patch.msgid.link/20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/vmw_vsock/vsock_bpf.c |    1 -
 1 file changed, 1 deletion(-)

--- a/net/vmw_vsock/vsock_bpf.c
+++ b/net/vmw_vsock/vsock_bpf.c
@@ -14,7 +14,6 @@
 
 #define vsock_sk_has_data(__sk, __psock)				\
 		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
-			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
 			!list_empty(&(__psock)->ingress_msg);		\
 		})
 


